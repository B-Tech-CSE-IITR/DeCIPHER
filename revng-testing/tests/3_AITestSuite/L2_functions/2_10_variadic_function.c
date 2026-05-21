/*
 * TEST: 2.10 Variadic Function (printf-style wrapper)
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test variadic function (variable number of arguments).
 * Validates va_list handling and variadic calling convention.
 * 
 * EXPECTED CALLING CONVENTION:
 * - Fixed arguments in registers (format string in %rdi)
 * - Variable arguments follow fixed args
 * - va_list implementation uses register save area and overflow area
 * - May use %al to indicate number of vector registers used (0 for integers)
 * 
 * REGISTER USAGE EXPECTATION:
 * - %rdi: format parameter (first fixed arg)
 * - %rsi, %rdx, %rcx, %r8, %r9: variadic integer args (if ≤6 total args)
 * - Overflow on stack if >6 args
 * - %rax (%al specifically): FP register count for variadics
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full va_list manipulation
 * -O1: Simplified va_arg access
 * -O2: May optimize if call site known
 *      Could inline and eliminate va_list entirely
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - va_start allocates register save area
 * - va_arg accesses from save area or overflow
 * - Special prologue for variadic functions
 * 
 * IR-LEVEL EXPECTATIONS:
 * define dso_local i32 @sum_variadic(i32 %count, ...) {
 * entry:
 *   %args = alloca i8*, align 8
 *   %args.ptr = bitcast i8** %args to i8*
 *   call void @llvm.va_start(i8* %args.ptr)
 *   ; ... loop to extract args ...
 *   call void @llvm.va_end(i8* %args.ptr)
 *   ret i32 %sum
 * }
 * 
 * declare void @llvm.va_start(i8*)
 * declare void @llvm.va_end(i8*)
 */

#include <stdarg.h>

int sum_variadic(int count, ...) {
    va_list args;
    va_start(args, count);
    
    int sum = 0;
    for (int i = 0; i < count; i++) {
        sum += va_arg(args, int);
    }
    
    va_end(args);
    return sum;
}

int main(void) {
    return sum_variadic(4, 10, 20, 30, 40);  // Should return 100
}
