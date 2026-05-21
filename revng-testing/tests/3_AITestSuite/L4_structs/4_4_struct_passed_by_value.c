/*
 * TEST: 4.4 Struct Passed by Value
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test struct passed by value to function.
 * Validates struct copying and parameter passing conventions.
 * 
 * EXPECTED FIELD OFFSETS:
 * - a: offset 0 (4 bytes)
 * - b: offset 4 (4 bytes)
 * - c: offset 8 (4 bytes)
 * - Total size: 12 bytes
 * 
 * ALIGNMENT CONSTRAINTS:
 * - Struct aligned to 4 bytes
 * - Total 12 bytes fits in two registers (System V ABI)
 * 
 * CALLING CONVENTION:
 * - Small structs (≤16 bytes) passed in registers
 * - Fields split across %rdi (8 bytes) and %rsi (4 bytes)
 * - OR coerced to integer registers
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: May pass via stack even if small
 * -O1: Register-based passing
 * -O2: SROA + inlining → struct disappears entirely
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Triple = type { i32, i32, i32 }
 * 
 * -O0 (byval):
 * define dso_local i32 @sum_triple(%struct.Triple* byval(%struct.Triple) %t) {
 * entry:
 *   %a.ptr = getelementptr inbounds %struct.Triple, %struct.Triple* %t, i32 0, i32 0
 *   %a = load i32, i32* %a.ptr, align 4
 *   %b.ptr = getelementptr inbounds %struct.Triple, %struct.Triple* %t, i32 0, i32 1
 *   %b = load i32, i32* %b.ptr, align 4
 *   %c.ptr = getelementptr inbounds %struct.Triple, %struct.Triple* %t, i32 0, i32 2
 *   %c = load i32, i32* %c.ptr, align 4
 *   %sum1 = add nsw i32 %a, %b
 *   %sum2 = add nsw i32 %sum1, %c
 *   ret i32 %sum2
 * }
 * 
 * -O1 (coerced):
 * define dso_local i32 @sum_triple(i64 %t.coerce0, i32 %t.coerce1) {
 * entry:
 *   ; Extract fields from coerced registers
 *   ; ...
 * }
 */

struct Triple {
    int a;
    int b;
    int c;
};

int sum_triple(struct Triple t) {
    return t.a + t.b + t.c;
}

int main(void) {
    struct Triple t;
    t.a = 5;
    t.b = 10;
    t.c = 15;
    return sum_triple(t);
}
