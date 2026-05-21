#include <stdio.h>

/* Struct with bit-fields: the compiler packs sub-word fields into a single
   machine word using bit-masks and shifts.  Revng must recover the correct
   mask and shift for each field when lifting the store/load pattern.
   age:5  → 5-bit field [0..31]
   active:1 → single flag
   score:10 → 10-bit field [0..1023]
   All three fields fit in one 32-bit int (5+1+10=16 bits used). */
typedef struct {
    unsigned int age    : 5;
    unsigned int active : 1;
    unsigned int score  : 10;
} Profile;

int main(void) {
    Profile p;
    p.age    = 25;   /* fits in 5 bits: 25 */
    p.active = 1;
    p.score  = 850;  /* fits in 10 bits: 850 */

    printf("age=%u active=%u score=%u\n", p.age, p.active, p.score);

    /* Correct: 25 ^ (1<<5) ^ (850<<6) = 25 ^ 32 ^ 54400 = 54393 */
    return (int)p.age ^ ((int)p.active << 5) ^ ((int)p.score << 6);
}
