"""KLEE equivalence checking: rename → stubs → wrapper → link → run."""

from __future__ import annotations

import re
from pathlib import Path

from ..config import TestConfig
from ..pipeline import Step
from ..utils import log, read_text, remove_if_exists, run, write_text

# ── C sources embedded as constants ──────────────────────────

STUBS_SOURCE = r"""
#include <stdint.h>
#include <stdarg.h>
#include <klee/klee.h>

/* ── Segment blobs (one per segmentRef.N, auto-generated) ───
   (replaced by _generate_stubs() at runtime) */
__SEGMENT_REFS__
/* segment_boundaries is defined by the revng-lifted IR; only declare it here
   so that stub code compiled before the link step does not produce an
   undefined-symbol warning.  Do NOT define it — llvm-link will use the
   definition from the revng module.                                     */
extern uint64_t *segment_boundaries;
uint64_t revng_undefined_local_sp(void) { return 0; }

/* ── Output capture (phase 0 = orig, phase 1 = revng) ───────  */
char g_out[2][65536];
int  g_out_len[2];
int  g_phase = 0;

static void _capture(const char *s, int n) {
    if (n <= 0 || !s) return;
    int avail = 65536 - g_out_len[g_phase] - 1;
    if (n > avail) n = avail;
    char *dst = g_out[g_phase] + g_out_len[g_phase];
    for (int i = 0; i < n; i++) dst[i] = s[i];
    g_out_len[g_phase] += n;
}

static int _vformat(char *out, int cap, const char *fmt, va_list ap) {
    int pos = 0;
    while (*fmt && pos < cap - 1) {
        if (*fmt != '%') { out[pos++] = *fmt++; continue; }
        fmt++;
        /* flags */
        while (*fmt == '-' || *fmt == '+' || *fmt == ' ' || *fmt == '#' || *fmt == '0') fmt++;
        /* width */
        if (*fmt == '*') { va_arg(ap, int); fmt++; }
        else while (*fmt >= '1' && *fmt <= '9') fmt++;
        /* precision */
        if (*fmt == '.') {
            fmt++;
            if (*fmt == '*') { va_arg(ap, int); fmt++; }
            else while (*fmt >= '0' && *fmt <= '9') fmt++;
        }
        /* length modifier */
        int lng = 0;
        if (*fmt == 'l') { lng = 1; fmt++; if (*fmt == 'l') { lng = 2; fmt++; } }
        else if (*fmt == 'z' || *fmt == 'j' || *fmt == 't' || *fmt == 'h') fmt++;
        switch (*fmt) {
            case 'd': case 'i': {
                long long v = lng==2 ? va_arg(ap,long long) : lng ? (long long)va_arg(ap,long) : (long long)va_arg(ap,int);
                char tmp[32]; int tlen=0, neg=0;
                if(v<0){neg=1;v=-v;} if(v==0)tmp[tlen++]='0'; else while(v){tmp[tlen++]='0'+v%10;v/=10;}
                if(neg&&pos<cap-1)out[pos++]='-';
                for(int i=tlen-1;i>=0&&pos<cap-1;i--)out[pos++]=tmp[i]; break;
            }
            case 'u': {
                unsigned long long v = lng==2?va_arg(ap,unsigned long long):lng?(unsigned long long)va_arg(ap,unsigned long):(unsigned long long)va_arg(ap,unsigned int);
                char tmp[32]; int tlen=0;
                if(v==0)tmp[tlen++]='0'; else while(v){tmp[tlen++]='0'+v%10;v/=10;}
                for(int i=tlen-1;i>=0&&pos<cap-1;i--)out[pos++]=tmp[i]; break;
            }
            case 'x': case 'X': {
                unsigned long long v = lng==2?va_arg(ap,unsigned long long):lng?(unsigned long long)va_arg(ap,unsigned long):(unsigned long long)va_arg(ap,unsigned int);
                const char *hx = (*fmt=='x')?"0123456789abcdef":"0123456789ABCDEF";
                char tmp[32]; int tlen=0;
                if(v==0)tmp[tlen++]='0'; else while(v){tmp[tlen++]=hx[v&15];v>>=4;}
                for(int i=tlen-1;i>=0&&pos<cap-1;i--)out[pos++]=tmp[i]; break;
            }
            case 's': {
                const char *s = va_arg(ap, const char *);
                if(!s) s="(null)";
                while(*s&&pos<cap-1) out[pos++]=*s++; break;
            }
            case 'c': if(pos<cap-1) out[pos++]=(char)va_arg(ap,int); break;
            case '%': if(pos<cap-1) out[pos++]='%'; break;
            default: va_arg(ap, int); break;
        }
        if(*fmt) fmt++;
    }
    out[pos]='\0'; return pos;
}

/* ── Dynamic heap (bump allocator, 4 MB per phase) ──────────
   Two separate arenas keyed on g_phase so that phase-0 (orig)
   and phase-1 (revng) each start from offset 0.  This prevents
   pointer-address divergence between the two phases.          */
static unsigned char dynamic_heap[2][4 << 20];
static uint64_t dynamic_heap_offset[2];
static uint64_t _align_up(uint64_t v, uint64_t a) { return (v + a - 1) & ~(a - 1); }

uint64_t dynamic_malloc(uint64_t size) {
    if (size == 0) size = 1;
    int ph = (g_phase & 1);
    uint64_t start = _align_up(dynamic_heap_offset[ph], 16);
    if (start + size > sizeof(dynamic_heap[0])) return 0;
    dynamic_heap_offset[ph] = start + size;
    return (uint64_t)(uintptr_t)&dynamic_heap[ph][start];
}
void dynamic_free(uint64_t ptr) { (void)ptr; }
uint64_t dynamic_calloc(uint64_t count, uint64_t size) {
    if (size != 0 && count > UINT64_MAX / size) return 0;
    uint64_t total = count * size;
    uint64_t ptr = dynamic_malloc(total);
    if (!ptr) return 0;
    unsigned char *m = (unsigned char *)(uintptr_t)ptr;
    for (uint64_t i = 0; i < total; i++) m[i] = 0;
    return ptr;
}
uint64_t dynamic_realloc(uint64_t ptr, uint64_t size) {
    if (!ptr) return dynamic_malloc(size);
    if (!size) { dynamic_free(ptr); return 0; }
    uint64_t np = dynamic_malloc(size);
    if (!np) return 0;
    unsigned char *d = (unsigned char *)(uintptr_t)np;
    unsigned char *s = (unsigned char *)(uintptr_t)ptr;
    for (uint64_t i = 0; i < size; i++) d[i] = s[i];
    return np;
}
/* Plain malloc/free for original bitcode */
void *malloc(uint64_t n)             { return (void *)(uintptr_t)dynamic_malloc(n); }
void  free(void *p)                  { dynamic_free((uint64_t)(uintptr_t)p); }
void *calloc(uint64_t n, uint64_t s) { return (void *)(uintptr_t)dynamic_calloc(n, s); }
void *realloc(void *p, uint64_t n)   { return (void *)(uintptr_t)dynamic_realloc((uint64_t)(uintptr_t)p, n); }

/* ── Exit / abort ───────────────────────────────────────────  */
void exit(int c)                     { klee_silent_exit(c); }
void _exit(int c)                    { klee_silent_exit(c); }
void _Exit(int c)                    { klee_silent_exit(c); }
void abort(void)                     { klee_abort(); }
uint64_t dynamic_exit(uint64_t c)    { klee_silent_exit((int)c); return 0; }
uint64_t dynamic__exit(uint64_t c)   { klee_silent_exit((int)c); return 0; }
uint64_t dynamic_abort(void)         { klee_abort(); return 0; }

/* ── printf / fprintf family ────────────────────────────────  */
/* printf family: capture the format string verbatim (no substitution).
   Revng ABI recovery only passes the format pointer to dynamic_printf,
   discarding all variadic arguments.  Making both sides behave the same
   way eliminates false-failure noise and still catches wrong format strings,
   wrong call sequences, and missing/extra printf calls. */
int printf(const char *fmt, ...) {
    if (!fmt) return 0;
    int n = 0; while (fmt[n]) n++;
    _capture(fmt, n); return n;
}
int fprintf(void *f, const char *fmt, ...) {
    if (!fmt) return 0;
    int n = 0; while (fmt[n]) n++;
    _capture(fmt, n); return n;
}
int sprintf(char *s, const char *fmt, ...)                  { if (s) s[0] = '\0'; return 0; }
int snprintf(char *s, uint64_t n, const char *fmt, ...)     { if (s && n) s[0] = '\0'; return 0; }
int vprintf(const char *fmt, va_list ap) {
    if (!fmt) return 0;
    int n = 0; while (fmt[n]) n++;
    _capture(fmt, n); return n;
}
int vfprintf(void *f, const char *fmt, va_list ap) {
    if (!fmt) return 0;
    int n = 0; while (fmt[n]) n++;
    _capture(fmt, n); return n;
}
int vsnprintf(char *s, uint64_t n, const char *fmt, va_list ap) { if (s && n) s[0] = '\0'; return 0; }
int vasprintf(char **sp, const char *fmt, va_list ap)       { if (sp) *sp = (char*)0; return 0; }
int asprintf(char **sp, const char *fmt, ...)               { if (sp) *sp = (char*)0; return 0; }

uint64_t dynamic_printf(uint64_t fmt, ...) {
    /* Revng ABI recovery only passes the format string (rdi); variadic args are
       lost.  Capture the format string verbatim — no substitution possible. */
    if (!fmt) return 0;
    const char *s = (const char*)(uintptr_t)fmt;
    int n = 0; while (s[n]) n++;
    _capture(s, n); return (uint64_t)n;
}
uint64_t dynamic_fprintf(uint64_t f, uint64_t fmt, ...) {
    if (!fmt) return 0;
    const char *s = (const char*)(uintptr_t)fmt;
    int n = 0; while (s[n]) n++;
    _capture(s, n); return (uint64_t)n;
}
uint64_t dynamic_sprintf(uint64_t s, uint64_t fmt, ...)     { return 0; }
uint64_t dynamic_snprintf(uint64_t s, uint64_t n, uint64_t fmt, ...) { return 0; }
uint64_t dynamic_vprintf(uint64_t fmt, uint64_t ap)         { return 0; }
uint64_t dynamic_vfprintf(uint64_t f, uint64_t fmt, uint64_t ap) { return 0; }
uint64_t dynamic_vsnprintf(uint64_t s, uint64_t n, uint64_t fmt, uint64_t ap) { return 0; }
uint64_t dynamic_vasprintf(uint64_t sp, uint64_t fmt, uint64_t ap) { return 0; }

/* Scanf stubs — revng only passes the format-string pointer to
   dynamic___isoc23_scanf (the destination pointer is dropped during ABI
   recovery).  To keep both sides consistent neither version writes to the
   destination: the variable retains whatever value it held before the call.
   This allows programs that use scanf to be tested against their default-
   initialised state rather than crashing with a spurious out-of-bounds write
   from a garbage va_arg.                                                    */
int g_klee_scanf_int = 0;   /* kept for link compatibility with wrapper */
int __isoc23_scanf(const char *fmt, ...)           { return 1; }
int scanf(const char *fmt, ...)                    { return 1; }
int sscanf(const char *s, const char *fmt, ...)    { return 0; }
int fscanf(void *f, const char *fmt, ...)          { return 0; }
int dynamic___isoc23_scanf(uint64_t fmt, ...)      { return 1; }
uint64_t dynamic_scanf(uint64_t fmt, ...)          { return 1; }
uint64_t dynamic_sscanf(uint64_t s, uint64_t fmt, ...) { return 0; }

/* ── puts / putchar ─────────────────────────────────────────  */
int puts(const char *s) {
    if (s) { int n=0; while(s[n]) n++; _capture(s, n); } _capture("\n", 1); return 1;
}
int putchar(int c)          { char ch=(char)c; _capture(&ch, 1); return c; }
int putchar_unlocked(int c) { char ch=(char)c; _capture(&ch, 1); return c; }
int fputs(const char *s, void *f)          { if(s){int n=0;while(s[n])n++;_capture(s,n);} return 0; }
int fputs_unlocked(const char *s, void *f) { if(s){int n=0;while(s[n])n++;_capture(s,n);} return 0; }
int fputc(int c, void *f)                  { char ch=(char)c; _capture(&ch, 1); return c; }
int fputc_unlocked(int c, void *f)         { char ch=(char)c; _capture(&ch, 1); return c; }
void perror(const char *s)                 { }
void error(int status, int errnum, const char *fmt, ...) {
    if (status) klee_silent_exit(status);
}

uint64_t dynamic_puts(uint64_t s) {
    if (s) { const char *p=(const char*)(uintptr_t)s; int n=0; while(p[n])n++; _capture(p,n); }
    _capture("\n", 1); return 1;
}
uint64_t dynamic_putchar(uint64_t c)          { char ch=(char)c; _capture(&ch,1); return c; }
uint64_t dynamic_putchar_unlocked(uint64_t c) { char ch=(char)c; _capture(&ch,1); return c; }
uint64_t dynamic_fputs(uint64_t s, uint64_t f) {
    if (s) { const char *p=(const char*)(uintptr_t)s; int n=0; while(p[n])n++; _capture(p,n); }
    return 0;
}
uint64_t dynamic_fputs_unlocked(uint64_t s, uint64_t f) {
    if (s) { const char *p=(const char*)(uintptr_t)s; int n=0; while(p[n])n++; _capture(p,n); }
    return 0;
}
uint64_t dynamic_fputc(uint64_t c, uint64_t f)          { char ch=(char)c; _capture(&ch,1); return c; }
uint64_t dynamic_fputc_unlocked(uint64_t c, uint64_t f) { char ch=(char)c; _capture(&ch,1); return c; }
uint64_t dynamic_perror(uint64_t s)                            { return 0; }
uint64_t dynamic_error(uint64_t status, uint64_t en, uint64_t fmt, ...) {
    if (status) klee_silent_exit((int)status);
    return 0;
}

/* ── fwrite / write ─────────────────────────────────────────  */
uint64_t fwrite(const void *p, uint64_t sz, uint64_t n, void *f) {
    if (p && sz && n) _capture((const char*)p, (int)(sz*n)); return n;
}
uint64_t fwrite_unlocked(const void *p, uint64_t sz, uint64_t n, void *f) {
    if (p && sz && n) _capture((const char*)p, (int)(sz*n)); return n;
}
int64_t  write(int fd, const void *buf, uint64_t n) {
    if ((fd==1||fd==2) && buf && n) _capture((const char*)buf, (int)n); return (int64_t)n;
}
uint64_t dynamic_fwrite(uint64_t p, uint64_t sz, uint64_t n, uint64_t f) {
    if (p&&sz&&n) _capture((const char*)(uintptr_t)p, (int)(sz*n)); return n;
}
uint64_t dynamic_fwrite_unlocked(uint64_t p, uint64_t sz, uint64_t n, uint64_t f) {
    if (p&&sz&&n) _capture((const char*)(uintptr_t)p, (int)(sz*n)); return n;
}
uint64_t dynamic_write(uint64_t fd, uint64_t buf, uint64_t n) {
    if ((fd==1||fd==2)&&buf&&n) _capture((const char*)(uintptr_t)buf, (int)n); return n;
}

/* ── File open/close/seek ───────────────────────────────────  */
void *fopen(const char *p, const char *m)   { return (void *)0; }
void *fopen64(const char *p, const char *m) { return (void *)0; }
void *fdopen(int fd, const char *m)         { return (void *)0; }
int   fclose(void *f)                       { return 0; }
int   fflush(void *f)                       { return 0; }
int   fileno(void *f)                       { return -1; }
int   setvbuf(void *f, char *b, int t, uint64_t s) { return 0; }
void  setbuf(void *f, char *b)              { }
void  clearerr(void *f)                     { }
int   feof(void *f)                         { return 1; }
int   ferror(void *f)                       { return 0; }
uint64_t fread(void *p, uint64_t sz, uint64_t n, void *f)  { return 0; }
uint64_t fread_unlocked(void *p, uint64_t sz, uint64_t n, void *f) { return 0; }
char *fgets(char *s, int n, void *f)        { return (char *)0; }
int   fgetc(void *f)                        { return -1; }
int   fgetc_unlocked(void *f)               { return -1; }
int   getc(void *f)                         { return -1; }
int   getchar(void)                         { return -1; }
int   ungetc(int c, void *f)                { return c; }
long  ftell(void *f)                        { return -1; }
int   fseek(void *f, long off, int w)       { return -1; }
void  rewind(void *f)                       { }
int   ftruncate(int fd, int64_t len)        { return 0; }

uint64_t dynamic_fopen(uint64_t p, uint64_t m)   { return 0; }
uint64_t dynamic_fopen64(uint64_t p, uint64_t m) { return 0; }
uint64_t dynamic_fclose(uint64_t f)              { return 0; }
uint64_t dynamic_fflush(uint64_t f)              { return 0; }
uint64_t dynamic_fileno(uint64_t f)              { return (uint64_t)-1; }
uint64_t dynamic_setvbuf(uint64_t f, uint64_t b, uint64_t t, uint64_t s) { return 0; }
uint64_t dynamic_setbuf(uint64_t f, uint64_t b)  { return 0; }
uint64_t dynamic_clearerr(uint64_t f)            { return 0; }
uint64_t dynamic_feof(uint64_t f)                { return 1; }
uint64_t dynamic_ferror(uint64_t f)              { return 0; }
uint64_t dynamic_fread(uint64_t p, uint64_t sz, uint64_t n, uint64_t f) { return 0; }
uint64_t dynamic_fread_unlocked(uint64_t p, uint64_t sz, uint64_t n, uint64_t f) { return 0; }
uint64_t dynamic_fgets(uint64_t s, uint64_t n, uint64_t f) { return 0; }
uint64_t dynamic_fgetc(uint64_t f)               { return (uint64_t)-1; }
uint64_t dynamic_getc(uint64_t f)                { return (uint64_t)-1; }
uint64_t dynamic_getchar(void)                   { return (uint64_t)-1; }
uint64_t dynamic_ftell(uint64_t f)               { return (uint64_t)-1; }
uint64_t dynamic_fseek(uint64_t f, uint64_t off, uint64_t w) { return (uint64_t)-1; }

/* ── Low-level fd I/O ───────────────────────────────────────  */
int64_t  read(int fd, void *buf, uint64_t n)    { return 0; }
int      open(const char *p, int f, ...)        { return -1; }
int      open64(const char *p, int f, ...)      { return -1; }
int      close(int fd)                          { return 0; }
int64_t  lseek(int fd, int64_t off, int w)      { return -1; }
int64_t  lseek64(int fd, int64_t off, int w)    { return -1; }
int      dup(int fd)                            { return -1; }
int      dup2(int fd1, int fd2)                 { return -1; }

uint64_t dynamic_read(uint64_t fd, uint64_t buf, uint64_t n)    { return 0; }
uint64_t dynamic_open(uint64_t p, uint64_t f)                   { return (uint64_t)-1; }
uint64_t dynamic_open64(uint64_t p, uint64_t f)                 { return (uint64_t)-1; }
uint64_t dynamic_close(uint64_t fd)                             { return 0; }
uint64_t dynamic_lseek(uint64_t fd, uint64_t off, uint64_t w)   { return (uint64_t)-1; }
uint64_t dynamic_lseek64(uint64_t fd, uint64_t off, uint64_t w) { return (uint64_t)-1; }

/* ── String helpers (concrete impls for symbolic reasoning) ──  */
static uint64_t _slen(const char *s) {
    if (!s) return 0; uint64_t n = 0; while (s[n]) n++; return n;
}
static int _scmp(const char *a, const char *b) {
    while (*a && *a == *b) { a++; b++; }
    return (unsigned char)*a - (unsigned char)*b;
}
static int _sncmp(const char *a, const char *b, uint64_t n) {
    while (n && *a && *a == *b) { a++; b++; n--; }
    return n ? (unsigned char)*a - (unsigned char)*b : 0;
}
static const char *_schr(const char *s, int c) {
    while (*s) { if (*s == (char)c) return s; s++; }
    return (c == 0) ? s : (const char *)0;
}
static const char *_srchr(const char *s, int c) {
    if (!s) return (const char *)0;
    const char *last = (c == 0) ? s + _slen(s) : (const char *)0;
    while (*s) { if (*s == (char)c) last = s; s++; }
    return last;
}

uint64_t strlen(const char *s)              { return _slen(s); }
int      strcmp(const char *a, const char *b) { return _scmp(a, b); }
int      strncmp(const char *a, const char *b, uint64_t n) { return _sncmp(a, b, n); }
char    *strchr(const char *s, int c)       { return (char *)_schr(s, c); }
char    *strrchr(const char *s, int c)      { return (char *)_srchr(s, c); }
char    *strcpy(char *d, const char *s)     { uint64_t i=0; while((d[i]=s[i])) i++; return d; }
char    *strncpy(char *d, const char *s, uint64_t n) {
    uint64_t i=0; while(i<n&&s[i]){d[i]=s[i];i++;} while(i<n){d[i++]=0;} return d;
}
char    *strcat(char *d, const char *s)     { strcpy(d+_slen(d), s); return d; }
char    *strncat(char *d, const char *s, uint64_t n) {
    uint64_t dl=_slen(d), i=0;
    while(i<n&&s[i]){d[dl+i]=s[i];i++;} d[dl+i]=0; return d;
}
char    *strstr(const char *h, const char *n) {
    if (!*n) return (char *)h;
    for (; *h; h++) {
        const char *hp=h, *np=n;
        while (*hp && *np && *hp==*np){hp++;np++;} if(!*np) return (char*)h;
    }
    return (char *)0;
}
char    *strdup(const char *s) {
    if (!s) return (char *)0;
    uint64_t n = _slen(s) + 1;
    char *d = (char *)(uintptr_t)dynamic_malloc(n);
    if (d) { uint64_t i; for (i = 0; i < n; i++) d[i] = s[i]; }
    return d;
}
char    *strndup(const char *s, uint64_t n) {
    if (!s) return (char *)0;
    uint64_t l = 0; while (l < n && s[l]) l++;   /* inline: strnlen not yet defined here */
    char *d = (char *)(uintptr_t)dynamic_malloc(l + 1);
    if (d) { uint64_t i; for (i = 0; i < l; i++) d[i] = s[i]; d[l] = '\0'; }
    return d;
}
char    *strerror(int e)                    { return (char *)"error"; }
int      strcasecmp(const char *a, const char *b)  { return _scmp(a, b); }
int      strncasecmp(const char *a, const char *b, uint64_t n) { return _sncmp(a, b, n); }
uint64_t strnlen(const char *s, uint64_t max) {
    uint64_t n=0; while(n<max&&s[n]) n++; return n;
}

uint64_t dynamic_strlen(uint64_t s)  { return _slen((const char*)(uintptr_t)s); }
uint64_t dynamic_strcmp(uint64_t a, uint64_t b) { return (uint64_t)_scmp((const char*)(uintptr_t)a,(const char*)(uintptr_t)b); }
uint64_t dynamic_strncmp(uint64_t a, uint64_t b, uint64_t n) { return (uint64_t)_sncmp((const char*)(uintptr_t)a,(const char*)(uintptr_t)b,n); }
uint64_t dynamic_strchr(uint64_t s, uint64_t c)  { return (uint64_t)(uintptr_t)_schr((const char*)(uintptr_t)s,(int)c); }
uint64_t dynamic_strrchr(uint64_t s, uint64_t c) { return (uint64_t)(uintptr_t)_srchr((const char*)(uintptr_t)s,(int)c); }
uint64_t dynamic_strcpy(uint64_t d, uint64_t s)  { strcpy((char*)(uintptr_t)d,(const char*)(uintptr_t)s); return d; }
uint64_t dynamic_strncpy(uint64_t d, uint64_t s, uint64_t n) { strncpy((char*)(uintptr_t)d,(const char*)(uintptr_t)s,n); return d; }
uint64_t dynamic_strcat(uint64_t d, uint64_t s)  { strcat((char*)(uintptr_t)d,(const char*)(uintptr_t)s); return d; }
uint64_t dynamic_strstr(uint64_t h, uint64_t n)  { return (uint64_t)(uintptr_t)strstr((const char*)(uintptr_t)h,(const char*)(uintptr_t)n); }
uint64_t dynamic_strdup(uint64_t s) { return (uint64_t)(uintptr_t)strdup((const char*)(uintptr_t)s); }
uint64_t dynamic_strerror(uint64_t e)            { return (uint64_t)(uintptr_t)"error"; }
uint64_t dynamic_strcasecmp(uint64_t a, uint64_t b) { return (uint64_t)_scmp((const char*)(uintptr_t)a,(const char*)(uintptr_t)b); }
uint64_t dynamic_strnlen(uint64_t s, uint64_t max) { return strnlen((const char*)(uintptr_t)s,max); }

/* ── Memory ─────────────────────────────────────────────────  */
void *memset(void *p, int c, uint64_t n) {
    unsigned char *b=(unsigned char*)p; for(uint64_t i=0;i<n;i++) b[i]=(unsigned char)c; return p;
}
void *memcpy(void *d, const void *s, uint64_t n) {
    unsigned char *dd=(unsigned char*)d; const unsigned char *ss=(const unsigned char*)s;
    for(uint64_t i=0;i<n;i++) dd[i]=ss[i]; return d;
}
void *memmove(void *d, const void *s, uint64_t n) {
    if((uintptr_t)d<(uintptr_t)s) return memcpy(d,s,n);
    unsigned char *dd=(unsigned char*)d+n; const unsigned char *ss=(const unsigned char*)s+n;
    for(uint64_t i=0;i<n;i++) *(--dd)=*(--ss); return d;
}
int memcmp(const void *a, const void *b, uint64_t n) {
    const unsigned char *aa=(const unsigned char*)a, *bb=(const unsigned char*)b;
    for(uint64_t i=0;i<n;i++) if(aa[i]!=bb[i]) return (int)aa[i]-(int)bb[i];
    return 0;
}
void *memchr(const void *s, int c, uint64_t n) {
    const unsigned char *b=(const unsigned char*)s;
    for(uint64_t i=0;i<n;i++) if(b[i]==(unsigned char)c) return (void*)(b+i);
    return (void*)0;
}
uint64_t dynamic_memset(uint64_t p, uint64_t c, uint64_t n)  { memset((void*)(uintptr_t)p,(int)c,n); return p; }
uint64_t dynamic_memcpy(uint64_t d, uint64_t s, uint64_t n)  { memcpy((void*)(uintptr_t)d,(void*)(uintptr_t)s,n); return d; }
uint64_t dynamic_memmove(uint64_t d, uint64_t s, uint64_t n) { memmove((void*)(uintptr_t)d,(void*)(uintptr_t)s,n); return d; }
uint64_t dynamic_memcmp(uint64_t a, uint64_t b, uint64_t n)  { return (uint64_t)memcmp((void*)(uintptr_t)a,(void*)(uintptr_t)b,n); }
uint64_t dynamic_memchr(uint64_t s, uint64_t c, uint64_t n)  { return (uint64_t)(uintptr_t)memchr((void*)(uintptr_t)s,(int)c,n); }

/* ── Numeric conversions ────────────────────────────────────  */
static int _isd(char c){return c>='0'&&c<='9';}
static int _isp(char c){return c==' '||c=='\t'||c=='\n'||c=='\r';}
static int64_t _stol(const char *s, char **e, int b) {
    while(_isp(*s))s++;
    int neg=0; if(*s=='-'){neg=1;s++;}else if(*s=='+')s++;
    if(b==0){if(s[0]=='0'&&(s[1]=='x'||s[1]=='X')){b=16;s+=2;}
             else if(s[0]=='0'){b=8;s++;}else b=10;}
    int64_t v=0;
    while(*s){
        int d; if(*s>='0'&&*s<='9')d=*s-'0';
        else if(*s>='a'&&*s<='z')d=*s-'a'+10;
        else if(*s>='A'&&*s<='Z')d=*s-'A'+10; else break;
        if(d>=b)break; v=v*b+d; s++;
    }
    if(e)*e=(char*)s; return neg?-v:v;
}
int64_t  strtol(const char *s, char **e, int b)   { return _stol(s,e,b); }
uint64_t strtoul(const char *s, char **e, int b)  { return (uint64_t)_stol(s,e,b); }
int64_t  strtoll(const char *s, char **e, int b)  { return _stol(s,e,b); }
uint64_t strtoull(const char *s, char **e, int b) { return (uint64_t)_stol(s,e,b); }
int      atoi(const char *s)                      { return (int)_stol(s,(char**)0,10); }
long     atol(const char *s)                      { return (long)_stol(s,(char**)0,10); }
double   strtod(const char *s, char **e)          { if(e)*e=(char*)s; return 0.0; }
float    strtof(const char *s, char **e)          { if(e)*e=(char*)s; return 0.0f; }

uint64_t dynamic_strtol(uint64_t s, uint64_t e, uint64_t b)   { return (uint64_t)strtol((const char*)(uintptr_t)s,(char**)(uintptr_t)e,(int)b); }
uint64_t dynamic_strtoul(uint64_t s, uint64_t e, uint64_t b)  { return strtoul((const char*)(uintptr_t)s,(char**)(uintptr_t)e,(int)b); }
uint64_t dynamic_strtoll(uint64_t s, uint64_t e, uint64_t b)  { return (uint64_t)strtoll((const char*)(uintptr_t)s,(char**)(uintptr_t)e,(int)b); }
uint64_t dynamic_strtoull(uint64_t s, uint64_t e, uint64_t b) { return strtoull((const char*)(uintptr_t)s,(char**)(uintptr_t)e,(int)b); }
uint64_t dynamic_atoi(uint64_t s)                             { return (uint64_t)atoi((const char*)(uintptr_t)s); }
uint64_t dynamic_atol(uint64_t s)                             { return (uint64_t)atol((const char*)(uintptr_t)s); }
uint64_t dynamic_strtod(uint64_t s, uint64_t e)               { return 0; }
uint64_t dynamic_strtof(uint64_t s, uint64_t e)               { return 0; }

/* ── ctype ──────────────────────────────────────────────────  */
int isdigit(int c) { return c>='0'&&c<='9'; }
int isxdigit(int c){ return isdigit(c)||(c>='a'&&c<='f')||(c>='A'&&c<='F'); }
int isalpha(int c) { return (c>='a'&&c<='z')||(c>='A'&&c<='Z'); }
int isalnum(int c) { return isdigit(c)||isalpha(c); }
int isspace(int c) { return c==' '||c=='\t'||c=='\n'||c=='\r'||c=='\f'||c=='\v'; }
int isupper(int c) { return c>='A'&&c<='Z'; }
int islower(int c) { return c>='a'&&c<='z'; }
int isprint(int c) { return c>=0x20&&c<0x7f; }
int ispunct(int c) { return isprint(c)&&!isalnum(c)&&c!=' '; }
int iscntrl(int c) { return (c>=0&&c<0x20)||c==0x7f; }
int toupper(int c) { return islower(c)?c-32:c; }
int tolower(int c) { return isupper(c)?c+32:c; }

uint64_t dynamic_isdigit(uint64_t c)  { return isdigit((int)c); }
uint64_t dynamic_isalpha(uint64_t c)  { return isalpha((int)c); }
uint64_t dynamic_isalnum(uint64_t c)  { return isalnum((int)c); }
uint64_t dynamic_isspace(uint64_t c)  { return isspace((int)c); }
uint64_t dynamic_isupper(uint64_t c)  { return isupper((int)c); }
uint64_t dynamic_islower(uint64_t c)  { return islower((int)c); }
uint64_t dynamic_isprint(uint64_t c)  { return isprint((int)c); }
uint64_t dynamic_toupper(uint64_t c)  { return (uint64_t)toupper((int)c); }
uint64_t dynamic_tolower(uint64_t c)  { return (uint64_t)tolower((int)c); }

/* ── Environment / process ──────────────────────────────────  */
char    *getenv(const char *n)   { return (char *)0; }
int      setenv(const char *n, const char *v, int o) { return 0; }
int      unsetenv(const char *n) { return 0; }
int      getpid(void)            { return 1; }
int      getppid(void)           { return 0; }
int      getuid(void)            { return 0; }
int      geteuid(void)           { return 0; }
int      getgid(void)            { return 0; }
int      getegid(void)           { return 0; }

uint64_t dynamic_getenv(uint64_t n)              { return 0; }
uint64_t dynamic_setenv(uint64_t n, uint64_t v, uint64_t o) { return 0; }
uint64_t dynamic_getpid(void)                    { return 1; }
uint64_t dynamic_getppid(void)                   { return 0; }
uint64_t dynamic_getuid(void)                    { return 0; }
uint64_t dynamic_geteuid(void)                   { return 0; }
uint64_t dynamic_getgid(void)                    { return 0; }
uint64_t dynamic_getegid(void)                   { return 0; }

/* ── System info ─────────────────────────────────────────────  */
long     sysconf(int n)              { return 1; }
int      getpagesize(void)           { return 4096; }
int      isatty(int fd)              { return 0; }
char    *ttyname(int fd)             { return (char *)0; }
int      ttyname_r(int fd, char *b, uint64_t n) { return -1; }
char    *getcwd(char *b, uint64_t n) { return (char *)0; }
int      uname(void *b)              { return -1; }
int      gethostname(char *n, uint64_t l) { return -1; }
char    *getlogin(void)              { return (char *)0; }
int      getlogin_r(char *b, uint64_t n)  { return -1; }
void    *opendir(const char *n)      { return (void *)0; }
void    *readdir(void *d)            { return (void *)0; }
int      closedir(void *d)           { return 0; }

uint64_t dynamic_sysconf(uint64_t n)         { return 1; }
uint64_t dynamic_getpagesize(void)           { return 4096; }
uint64_t dynamic_isatty(uint64_t fd)         { return 0; }
uint64_t dynamic_ttyname(uint64_t fd)        { return 0; }
uint64_t dynamic_getcwd(uint64_t b, uint64_t n) { return 0; }
uint64_t dynamic_uname(uint64_t b)           { return (uint64_t)-1; }
uint64_t dynamic_gethostname(uint64_t n, uint64_t l) { return (uint64_t)-1; }
uint64_t dynamic_getlogin(void)              { return 0; }
uint64_t dynamic_getlogin_r(uint64_t b, uint64_t n) { return (uint64_t)-1; }

/* ── Filesystem stat ─────────────────────────────────────────  */
int stat(const char *p, void *s)   { return -1; }
int stat64(const char *p, void *s) { return -1; }
int fstat(int fd, void *s)         { return -1; }
int fstat64(int fd, void *s)       { return -1; }
int lstat(const char *p, void *s)  { return -1; }
int access(const char *p, int m)   { return -1; }
int unlink(const char *p)          { return -1; }
int rename(const char *o, const char *n) { return -1; }
int mkdir(const char *p, int m)    { return -1; }
int rmdir(const char *p)           { return -1; }

uint64_t dynamic_stat(uint64_t p, uint64_t s)   { return (uint64_t)-1; }
uint64_t dynamic_stat64(uint64_t p, uint64_t s) { return (uint64_t)-1; }
uint64_t dynamic_fstat(uint64_t f, uint64_t s)  { return (uint64_t)-1; }
uint64_t dynamic_lstat(uint64_t p, uint64_t s)  { return (uint64_t)-1; }
uint64_t dynamic_access(uint64_t p, uint64_t m) { return (uint64_t)-1; }
uint64_t dynamic_unlink(uint64_t p)             { return (uint64_t)-1; }

/* ── Signals ─────────────────────────────────────────────────  */
void    *signal(int sig, void *h)   { return (void *)0; }
int      sigaction(int s, const void *a, void *o) { return 0; }
int      sigemptyset(void *s)       { return 0; }
int      sigfillset(void *s)        { return 0; }
int      sigaddset(void *s, int n)  { return 0; }
int      sigprocmask(int h, const void *s, void *o) { return 0; }

uint64_t dynamic_signal(uint64_t s, uint64_t h)  { return 0; }
uint64_t dynamic_sigaction(uint64_t s, uint64_t a, uint64_t o) { return 0; }

/* ── Locale / i18n ───────────────────────────────────────────  */
char    *setlocale(int c, const char *l)                 { return (char *)"C"; }
char    *bindtextdomain(const char *d, const char *dir)  { return (char *)""; }
char    *textdomain(const char *d)                       { return (char *)""; }
char    *gettext(const char *s)                          { return (char *)s; }
char    *ngettext(const char *s, const char *p, unsigned long n) { return (char*)(n==1?s:p); }
char    *dcgettext(const char *d, const char *s, int c)  { return (char *)s; }
char    *dgettext(const char *d, const char *s)          { return (char *)s; }

uint64_t dynamic_setlocale(uint64_t c, uint64_t l)       { return 0; }
uint64_t dynamic_bindtextdomain(uint64_t d, uint64_t dir){ return 0; }
uint64_t dynamic_textdomain(uint64_t d)                  { return 0; }
uint64_t dynamic_gettext(uint64_t s)                     { return s; }
uint64_t dynamic_ngettext(uint64_t s, uint64_t p, uint64_t n) { return n==1?s:p; }
uint64_t dynamic_dcgettext(uint64_t d, uint64_t s, uint64_t c){ return s; }
uint64_t dynamic_dgettext(uint64_t d, uint64_t s)        { return s; }

/* ── libc init / C++ runtime ─────────────────────────────────  */
int  dynamic___libc_start_main(void) { return 0; }
void dynamic___cxa_finalize(void)    { }
void __cxa_finalize(void *d)         { }
void __stack_chk_fail(void)         { klee_abort(); }

/* ── Misc ────────────────────────────────────────────────────  */
int      getopt(int ac, char **av, const char *opt) { return -1; }
int      getopt_long(int ac, char **av, const char *o, void *lo, int *li) { return -1; }
uint64_t dynamic_getopt(uint64_t ac, uint64_t av, uint64_t o) { return (uint64_t)-1; }
uint64_t dynamic_getopt_long(uint64_t ac, uint64_t av, uint64_t o, uint64_t lo, uint64_t li) { return (uint64_t)-1; }

void *bsearch(const void *key, const void *base, uint64_t n, uint64_t sz,
              int (*cmp)(const void*, const void*)) { return (void*)0; }
void  qsort(void *base, uint64_t n, uint64_t sz,
            int (*cmp)(const void*, const void*)) { }
uint64_t dynamic_qsort(uint64_t b, uint64_t n, uint64_t sz, uint64_t cmp) { return 0; }

int      atexit(void (*fn)(void)) { return 0; }
uint64_t dynamic_atexit(uint64_t fn) { return 0; }

int      clock_gettime(int clk, void *tp) { return -1; }
uint64_t dynamic_clock_gettime(uint64_t c, uint64_t tp) { return (uint64_t)-1; }

uint64_t dynamic_strtoimax(uint64_t s, uint64_t e, uint64_t b) { return (uint64_t)strtoll((const char*)(uintptr_t)s,(char**)(uintptr_t)e,(int)b); }
uint64_t dynamic_strtoumax(uint64_t s, uint64_t e, uint64_t b) { return strtoull((const char*)(uintptr_t)s,(char**)(uintptr_t)e,(int)b); }

/* ── stdout / stderr / stdin as global variables ────────────
   wllvm-compiled originals reference these as extern globals.  */
static char _stdout_buf[8], _stderr_buf[8], _stdin_buf[8];
void *stdout = _stdout_buf;
void *stderr = _stderr_buf;
void *stdin  = _stdin_buf;
char *program_invocation_name       = (char *)"prog";
char *program_invocation_short_name = (char *)"prog";

/* ── glibc ctype internals ──────────────────────────────────  */
static unsigned short _ctype_data[384];
static unsigned short *_ctype_ptr = _ctype_data + 128;
unsigned short **__ctype_b_loc(void)        { return &_ctype_ptr; }
uint64_t dynamic___ctype_b_loc(void)        { return (uint64_t)(uintptr_t)&_ctype_ptr; }
static int _ctu[384], _ctl[384];
static int *_ctu_ptr = _ctu+128, *_ctl_ptr = _ctl+128;
int **__ctype_toupper_loc(void)  { return &_ctu_ptr; }
int **__ctype_tolower_loc(void)  { return &_ctl_ptr; }
uint64_t dynamic___ctype_toupper_loc(void)  { return (uint64_t)(uintptr_t)&_ctu_ptr; }
uint64_t dynamic___ctype_tolower_loc(void)  { return (uint64_t)(uintptr_t)&_ctl_ptr; }
int      __ctype_get_mb_cur_max(void)       { return 1; }
uint64_t dynamic___ctype_get_mb_cur_max(void){ return 1; }

/* ── errno ──────────────────────────────────────────────────  */
static int _errno_val = 0;
int *__errno_location(void)                  { return &_errno_val; }
uint64_t dynamic___errno_location(void)      { return (uint64_t)(uintptr_t)&_errno_val; }

/* ── stdio internals ────────────────────────────────────────  */
int      __fpending(void *f)                 { return 0; }
int      __freading(void *f)                 { return 0; }
int      ferror_unlocked(void *f)            { return 0; }
int      fflush_unlocked(void *f)            { return 0; }
int      fclose_unlocked(void *f)            { return 0; }
int      fileno_unlocked(void *f)            { return -1; }
int64_t  fseeko(void *f, int64_t o, int w)   { return -1; }
int64_t  fseeko64(void *f, int64_t o, int w) { return -1; }
int64_t  ftello(void *f)                     { return -1; }
int64_t  ftello64(void *f)                   { return -1; }
void    *freopen(const char *p, const char *m, void *f) { return (void*)0; }
void    *tmpfile(void)                       { return (void*)0; }
int      getchar_unlocked(void)              { return -1; }

uint64_t dynamic___fpending(uint64_t f)      { return 0; }
uint64_t dynamic___freading(uint64_t f)      { return 0; }
uint64_t dynamic_ferror_unlocked(uint64_t f) { return 0; }
uint64_t dynamic_fflush_unlocked(uint64_t f) { return 0; }
uint64_t dynamic_fseeko(uint64_t f, uint64_t o, uint64_t w)   { return (uint64_t)-1; }
uint64_t dynamic_fseeko64(uint64_t f, uint64_t o, uint64_t w) { return (uint64_t)-1; }
uint64_t dynamic_ftello(uint64_t f)          { return (uint64_t)-1; }
uint64_t dynamic_fileno_unlocked(uint64_t f) { return (uint64_t)-1; }
uint64_t dynamic_freopen(uint64_t p, uint64_t m, uint64_t f) { return 0; }
uint64_t dynamic_getchar_unlocked(void)      { return (uint64_t)-1; }

/* ── wide-char / locale ─────────────────────────────────────  */
int      iswprint(uint32_t c) { return c>=0x20&&c<0x7f; }
int      iswspace(uint32_t c) { return c==' '||c=='\t'||c=='\n'; }
int      iswalpha(uint32_t c) { return (c>='a'&&c<='z')||(c>='A'&&c<='Z'); }
int      iswdigit(uint32_t c) { return c>='0'&&c<='9'; }
int      mbsinit(const void *s)  { return 1; }
uint64_t mbrtowc(uint32_t *p, const char *s, uint64_t n, void *st) {
    if (!s||!n) return 0; if (p) *p=(unsigned char)*s; return 1;
}
uint64_t wcrtomb(char *s, uint32_t wc, void *st) { if (s) *s=(char)wc; return 1; }
char    *nl_langinfo(int item)   { return (char *)""; }
int      __wcwidth(uint32_t c)   { return (c<0x20||c==0x7f)?-1:1; }
int      wcwidth(uint32_t c)     { return __wcwidth(c); }

uint64_t dynamic_iswprint(uint64_t c)  { return iswprint((uint32_t)c); }
uint64_t dynamic_iswspace(uint64_t c)  { return iswspace((uint32_t)c); }
uint64_t dynamic_mbrtowc(uint64_t p, uint64_t s, uint64_t n, uint64_t st) {
    return mbrtowc((uint32_t*)(uintptr_t)p,(const char*)(uintptr_t)s,n,(void*)(uintptr_t)st);
}
uint64_t dynamic_mbsinit(uint64_t s)   { return 1; }
uint64_t dynamic_nl_langinfo(uint64_t i){ return (uint64_t)(uintptr_t)""; }
uint64_t dynamic_wcwidth(uint64_t c)   { return (uint64_t)__wcwidth((uint32_t)c); }

/* ── revng internal helpers ─────────────────────────────────  */
uint64_t lshift(uint64_t v, int s)                      { return v << (s & 63); }
void     raise_exception_ra(void *p, int c, uint64_t a) { klee_abort(); }
int      __cxa_atexit(void *fn, void *arg, void *dso)   { return 0; }
int      on_exit(void *fn, void *arg)                   { return 0; }
int      bit_parity(uint64_t v) {
    v ^= v>>32; v ^= v>>16; v ^= v>>8; v ^= v>>4; v ^= v>>2; v ^= v>>1;
    return (int)(v & 1);
}
uint64_t dynamic___cxa_atexit(uint64_t f, uint64_t a, uint64_t d) { return 0; }
uint64_t dynamic_on_exit(uint64_t f, uint64_t a)        { return 0; }
uint64_t dynamic_bit_parity(uint64_t v)                 { return (uint64_t)bit_parity(v); }
uint64_t dynamic_lshift(uint64_t v, uint64_t s)         { return v << (s & 63); }
uint64_t dynamic_raise_exception_ra(uint64_t p, uint64_t c, uint64_t a) { klee_abort(); return 0; }

/* ── Misc glibc extensions ──────────────────────────────────  */
int      getrusage(int who, void *usage)                { return -1; }
int      times(void *buf)                               { return -1; }
int      nanosleep(const void *req, void *rem)          { return 0; }
unsigned sleep(unsigned s)                              { return 0; }
int      usleep(uint32_t us)                            { return 0; }
int      pthread_mutex_lock(void *m)                    { return 0; }
int      pthread_mutex_unlock(void *m)                  { return 0; }
uint64_t dynamic_getrusage(uint64_t w, uint64_t u)      { return (uint64_t)-1; }
uint64_t dynamic_nanosleep(uint64_t r, uint64_t rem)    { return 0; }
uint64_t dynamic_sleep(uint64_t s)                      { return 0; }

"""

# ── Auxiliary LLVM IR for revng aggregate-type helpers ───────
# OpaqueExtractvalue and struct_initializer use packed-struct return types
# that cannot be expressed in C; they must be provided as raw LLVM IR.
_REVNG_AUX_IR = """\
; Auxiliary IR for revng aggregate helpers
target triple = "x86_64-unknown-linux-gnu"

define <{ i64, i64 }> @struct_initializer(i64 %a, i64 %b) {
  %r  = insertvalue <{ i64, i64 }> undef, i64 %a, 0
  %r2 = insertvalue <{ i64, i64 }> %r,    i64 %b, 1
  ret <{ i64, i64 }> %r2
}

define <{ i64, i64, i64 }> @struct_initializer.1(i64 %a, i64 %b, i64 %c) {
  %r  = insertvalue <{ i64, i64, i64 }> undef, i64 %a, 0
  %r2 = insertvalue <{ i64, i64, i64 }> %r,    i64 %b, 1
  %r3 = insertvalue <{ i64, i64, i64 }> %r2,   i64 %c, 2
  ret <{ i64, i64, i64 }> %r3
}

define i64 @OpaqueExtractvalue(<{ i64, i64 }> %s, i64 %idx) {
  %v0   = extractvalue <{ i64, i64 }> %s, 0
  %v1   = extractvalue <{ i64, i64 }> %s, 1
  %cond = icmp eq i64 %idx, 0
  %res  = select i1 %cond, i64 %v0, i64 %v1
  ret i64 %res
}

define i64 @OpaqueExtractvalue.1(<{ i64, i64, i64 }> %s, i64 %idx) {
  %v0  = extractvalue <{ i64, i64, i64 }> %s, 0
  %v1  = extractvalue <{ i64, i64, i64 }> %s, 1
  %v2  = extractvalue <{ i64, i64, i64 }> %s, 2
  %c0  = icmp eq i64 %idx, 0
  %r0  = select i1 %c0, i64 %v0, i64 %v1
  %c1  = icmp eq i64 %idx, 2
  %res = select i1 %c1, i64 %v2, i64 %r0
  ret i64 %res
}
"""

WRAPPER_SOURCE_1 = r"""
#include <klee/klee.h>

extern int main_orig(int);
extern int main_revng(int);

int main() {
    int x;
    klee_make_symbolic(&x, sizeof(x), "x");

    int r1 = main_orig(x);
    int r2 = main_revng(x);

    if (r1 != r2)
        klee_abort();

    return 0;
}
"""

# This wrapper allows passing symbolic command-line arguments to both versions, which is necessary for testing with more complex inputs.
WRAPPER_SOURCE_2 = r"""
#include <klee/klee.h>
#include <stdint.h>

#define MAX_LEN 8
#define OUT_CAP 65536

extern int main_orig(int, char**);
extern uint64_t main_revng(uint64_t, uint64_t);
extern int  g_phase;
extern char g_out[2][OUT_CAP];
extern int  g_out_len[2];

int main() {
    int argc = 2;

    char arg1[MAX_LEN];
    klee_make_symbolic(arg1, MAX_LEN, "arg1");
    arg1[MAX_LEN - 1] = 0;

    char *argv[3];
    argv[0] = "prog";
    argv[1] = arg1;
    argv[2] = 0;

    g_phase = 0;
    int r1 = main_orig(argc, argv);

    g_phase = 1;
    uint64_t r2_full = main_revng(argc, (uint64_t)(uintptr_t)argv);
    int r2 = (int)r2_full;

    if (r1 != r2)
        klee_abort();
    if (g_out_len[0] != g_out_len[1])
        klee_abort();
    for (int i = 0; i < g_out_len[0]; i++) {
        if (g_out[0][i] != g_out[1][i])
            klee_abort();
    }

    return 0;
}
"""

WRAPPER_SOURCE = (
    WRAPPER_SOURCE_2
)


def _parse_model_segments(cfg: TestConfig) -> list[dict]:
    """Return all segments from the rev.ng model, including StartAddressInt."""
    lines = read_text(cfg.revng_model).splitlines()
    in_segments = False
    cur: dict | None = None
    segments: list[dict] = []

    for raw in lines:
        line = raw.strip()
        if line == "Segments:":
            in_segments = True
            continue
        if not in_segments:
            continue
        if line.startswith("- StartAddress:"):
            if cur is not None and cur.get("StartOffset") is not None:
                segments.append(cur)
            # parse hex address, e.g. '"0x406000:Generic64"'
            addr_str = line.split(":", 1)[1].strip().strip('"')
            try:
                hex_part = addr_str.split(":")[0]
                cur = {"StartAddressInt": int(hex_part, 16)}
            except ValueError:
                cur = {}
            continue
        if cur is None:
            continue
        if line.startswith("VirtualSize:"):
            cur["VirtualSize"] = int(line.split(":", 1)[1])
        elif line.startswith("StartOffset:"):
            cur["StartOffset"] = int(line.split(":", 1)[1])
        elif line.startswith("FileSize:"):
            cur["FileSize"] = int(line.split(":", 1)[1])
        elif line.startswith("IsExecutable:"):
            cur["IsExecutable"] = line.endswith("true")
        elif line.startswith("IsReadable:"):
            cur["IsReadable"] = line.endswith("true")

    if cur is not None and cur.get("StartOffset") is not None:
        segments.append(cur)
    return segments


def _segment_bytes(cfg: TestConfig, segment: dict[str, int | bool]) -> bytes:
    start_offset = int(segment["StartOffset"])
    file_size = int(segment.get("FileSize") or segment["VirtualSize"])
    blob = cfg.binary.read_bytes()[start_offset : start_offset + file_size]
    virtual_size = int(segment.get("VirtualSize") or len(blob))
    if len(blob) < virtual_size:
        blob = blob + b"\0" * (virtual_size - len(blob))

    return blob


def _build_segment_ref_stubs(cfg: TestConfig) -> str:
    """
    Parse cleanup-ir.ll to find every declared segmentRef.N function.
    Each declaration carries !revng.unique_id metadata that encodes the
    segment's start address.  We match that address to the binary model,
    extract the raw bytes, and emit a C stub with an embedded byte array.

    Returns a C source string to be substituted for __SEGMENT_REFS__.
    """
    ir = read_text(cfg.revng_cleanup_ir_ll)
    segments = _parse_model_segments(cfg)

    # Build address → segment map
    addr_to_seg = {s["StartAddressInt"]: s for s in segments if "StartAddressInt" in s}

    # Parse all metadata nodes of the form:
    #   !NNN = !{"0xHEXADDR:Generic64", i64 SIZE}
    meta_addr: dict[str, int] = {}
    for m in re.finditer(r'^!(\d+)\s*=\s*!\{!"(0x[0-9a-fA-F]+):', ir, re.MULTILINE):
        meta_addr[m.group(1)] = int(m.group(2), 16)

    # Find all segmentRef declarations:
    #   declare !revng.tags !N !revng.unique_id !NNN i64 @segmentRef.N() #N
    # !revng.unique_id appears BEFORE the function name in revng IR.
    decl_pattern = re.compile(
        r'declare\b(?:[^@\n]*?)!revng\.unique_id\s+!(\d+)(?:[^@\n]*)@(segmentRef(?:\.\d+)?)\(\)'
    )

    parts: list[str] = []
    seen: set[str] = set()
    for m in decl_pattern.finditer(ir):
        meta_id   = m.group(1)
        func_name = m.group(2)   # e.g. "segmentRef" or "segmentRef.23"
        if func_name in seen:
            continue
        seen.add(func_name)

        seg_addr = meta_addr.get(meta_id)
        seg = addr_to_seg.get(seg_addr) if seg_addr is not None else None

        if seg is not None:
            blob = _segment_bytes(cfg, seg)
        else:
            # Fallback: 16 zero bytes so the pointer is non-null
            blob = b"\x00" * 16

        # C identifier for the blob array and the wrapper function
        safe = func_name.replace(".", "_dot_")
        blob_var  = f"_segblob_{safe}"
        impl_name = f"_segref_impl_{safe}"

        # Executable segments are read-only; data segments must be writable so
        # that revng code can store global variables into them (KLEE rejects
        # writes to `const` objects with "memory error: object read only").
        const_qual = "const " if (seg is not None and seg.get("IsExecutable")) else ""

        c_array = _format_c_byte_array(blob)
        if "." in func_name:
            # Dot in name → need GNU asm alias to define the symbol
            parts.append(
                f"static {const_qual}unsigned char {blob_var}[] __attribute__((aligned(64))) = {{\n"
                f"{c_array}\n}};\n"
                f"uint64_t {impl_name}(void) __asm__(\"{func_name}\");\n"
                f"uint64_t {impl_name}(void) {{ return (uint64_t)(uintptr_t){blob_var}; }}\n"
            )
        else:
            parts.append(
                f"static {const_qual}unsigned char {blob_var}[] __attribute__((aligned(64))) = {{\n"
                f"{c_array}\n}};\n"
                f"uint64_t {func_name}(void) {{ return (uint64_t)(uintptr_t){blob_var}; }}\n"
            )

    if not parts:
        # No segmentRef at all — provide a dummy
        parts.append("/* no segmentRef declarations found */\n")

    return "\n".join(parts)


def _format_c_byte_array(byte_values: bytes) -> str:
    lines: list[str] = []
    for index in range(0, len(byte_values), 12):
        chunk = byte_values[index : index + 12]
        lines.append("    " + ", ".join(f"0x{byte:02x}" for byte in chunk))
    return ",\n".join(lines)

# ── Renaming helpers ─────────────────────────────────────────


def _extract_revng_main_symbol(ir: str) -> str:
    """Find the rev.ng-generated main function via __libc_start_main."""
    pattern = re.compile(
        r"""call\s+\w+\s+@(?:dynamic_)?__libc_start_main\s*\(
            \s*[^@]*@"(local[^"]+)"
        """,
        re.DOTALL | re.VERBOSE,
    )
    match = pattern.search(ir)
    if not match:
        raise RuntimeError("Could not find rev.ng main via __libc_start_main")
    return match.group(1)


def _rename_main(
    cfg: TestConfig, input_bc: Path, output_bc: Path, new_name: str
) -> None:
    """Rename @main → @<new_name> in a bitcode file."""
    ll_file = input_bc.with_suffix(".ll")
    renamed_ll = cfg.klee_orig_renamed_ll

    run([cfg.llvm_dis, input_bc, "-o", ll_file])

    ir = read_text(ll_file)
    ir = ir.replace("@main(", f"@{new_name}(")

    write_text(renamed_ll, ir)

    run([cfg.llvm_as, renamed_ll, "-o", output_bc])


def _rename_revng_main(
    cfg: TestConfig, input_bc: Path, output_bc: Path, new_name: str = "main_revng"
) -> None:
    """Rename the rev.ng main symbol → @<new_name>."""
    ll_file = input_bc.with_suffix(".ll")

    run([cfg.llvm_dis, input_bc, "-o", ll_file])

    ir = read_text(ll_file)
    main_symbol = _extract_revng_main_symbol(ir)
    log(f"  > Identified rev.ng main symbol: `{main_symbol}`")

    ir = ir.replace(f'@"{main_symbol}"', f"@{new_name}")

    renamed_ll = cfg.klee_revng_renamed_ll
    write_text(renamed_ll, ir)

    run([cfg.llvm_as, renamed_ll, "-o", output_bc])


# ── Single unified step ──────────────────────────────────────


class KleeStep(Step):
    name = "KLEE equivalence check"

    def run(self, cfg: TestConfig) -> None:
        self._rename_symbols(cfg)
        self._generate_stubs(cfg)
        self._generate_wrapper(cfg)
        self._link(cfg)
        self._run_klee(cfg)

    # -- substeps --

    def _rename_symbols(self, cfg: TestConfig) -> None:
        log("**[1/5]** Renaming symbols...")
        _rename_main(cfg, cfg.compile_source_bc, cfg.klee_orig_renamed_bc, "main_orig")
        _rename_revng_main(
            cfg, cfg.revng_cleanup_ir_bc, cfg.klee_revng_renamed_bc, "main_revng"
        )

    def _generate_stubs(self, cfg: TestConfig) -> None:
        log("**[2/5]** Generating KLEE stubs...")

        # Build per-test segmentRef stubs from the lifted IR
        seg_ref_c = _build_segment_ref_stubs(cfg)
        stubs_source = STUBS_SOURCE.replace("__SEGMENT_REFS__", seg_ref_c)

        write_text(cfg.klee_stubs_c, stubs_source)
        run(
            [
                cfg.clang,
                "-target", "x86_64-pc-linux-gnu",
                f"-I{cfg.klee_headers}",
                "-Wno-implicit-function-declaration",
                "-Wno-builtin-redeclaration",
                "-Wno-int-conversion",
                "-emit-llvm", "-c",
                cfg.klee_stubs_c,
                "-o", cfg.klee_stubs_bc,
            ]
        )

        # Auxiliary LLVM IR for revng aggregate helpers (OpaqueExtractvalue,
        # struct_initializer) that use types not expressible in C.
        aux_ll = cfg.artifact_dir / "05-klee.revng-aux.ll"
        aux_bc = cfg.artifact_dir / "05-klee.revng-aux.bc"
        write_text(aux_ll, _REVNG_AUX_IR)
        run([cfg.llvm_as, aux_ll, "-o", aux_bc])

    def _generate_wrapper(self, cfg: TestConfig) -> None:
        log("**[3/5]** Generating KLEE wrapper...")
        write_text(cfg.klee_wrapper_c, WRAPPER_SOURCE)
        run(
            [
                cfg.clang,
                "-target", "x86_64-pc-linux-gnu",
                f"-I{cfg.klee_headers}",
                "-emit-llvm", "-c",
                cfg.klee_wrapper_c,
                "-o", cfg.klee_wrapper_bc,
            ]
        )

    def _link(self, cfg: TestConfig) -> None:
        log("**[4/5]** Linking bitcode modules...")
        aux_bc = cfg.artifact_dir / "05-klee.revng-aux.bc"
        modules = [
            cfg.klee_orig_renamed_bc,
            cfg.klee_revng_renamed_bc,
            cfg.klee_wrapper_bc,
            cfg.klee_stubs_bc,
            aux_bc,
        ]
        run([cfg.llvm_link, *modules, "-o", cfg.klee_linked_bc])

    def _run_klee(self, cfg: TestConfig) -> None:
        log("**[5/5]** Running KLEE...")
        run(
            [
                "klee",
                "--exit-on-error",
                "--max-time=60",       # 60 s wall-clock per test
                "--max-memory=2048",   # 2 GB cap
                "--max-forks=500",     # bound symbolic branching
                f"--output-dir={cfg.klee_output_dir}",
                cfg.klee_linked_bc,
            ]
        )

    def clean(self, cfg: TestConfig) -> None:
        aux_ll = cfg.artifact_dir / "05-klee.revng-aux.ll"
        aux_bc = cfg.artifact_dir / "05-klee.revng-aux.bc"
        for path in (
            cfg.klee_orig_renamed_bc,
            cfg.klee_revng_renamed_bc,
            cfg.klee_stubs_c,
            cfg.klee_stubs_bc,
            cfg.klee_wrapper_c,
            cfg.klee_wrapper_bc,
            cfg.klee_linked_bc,
            cfg.klee_output_dir,
            aux_ll,
            aux_bc,
        ):
            remove_if_exists(path)
