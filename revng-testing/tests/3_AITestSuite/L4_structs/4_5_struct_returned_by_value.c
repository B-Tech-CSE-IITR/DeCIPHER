/*
 * TEST: 4.5 Struct Returned by Value
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test struct returned by value from function.
 * Validates struct return conventions and value propagation.
 * 
 * EXPECTED FIELD OFFSETS:
 * - x: offset 0 (4 bytes)
 * - y: offset 4 (4 bytes)
 * - Total size: 8 bytes
 * 
 * ALIGNMENT CONSTRAINTS:
 * - Struct aligned to 4 bytes
 * - 8 bytes total fits in single register
 * 
 * CALLING CONVENTION:
 * - Small structs (≤16 bytes) returned in registers
 * - 8-byte struct returned in %rax
 * - Fields packed: x in lower 32 bits, y in upper 32 bits
 * - OR split across %eax and %edx
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Memory-based struct return (via hidden pointer)
 * -O1: Register-based return
 * -O2: SROA + inlining → fields propagated directly
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Pair = type { i32, i32 }
 * 
 * -O1:
 * define dso_local { i32, i32 } @make_pair(i32 %a, i32 %b) {
 * entry:
 *   %mrv0 = insertvalue { i32, i32 } undef, i32 %a, 0
 *   %mrv1 = insertvalue { i32, i32 } %mrv0, i32 %b, 1
 *   ret { i32, i32 } %mrv1
 * }
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %call = call { i32, i32 } @make_pair(i32 7, i32 14)
 *   %x = extractvalue { i32, i32 } %call, 0
 *   %y = extractvalue { i32, i32 } %call, 1
 *   %prod = mul nsw i32 %x, %y
 *   ret i32 %prod
 * }
 * 
 * -O2:
 * May inline and simplify to: ret i32 98
 */

struct Pair {
    int x;
    int y;
};

struct Pair make_pair(int a, int b) {
    struct Pair p;
    p.x = a;
    p.y = b;
    return p;
}

int main(void) {
    struct Pair p = make_pair(7, 14);
    return p.x * p.y;
}
