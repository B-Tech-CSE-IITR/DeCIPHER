/*
 * TEST: 2.4 Return Struct by Value
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test returning small struct by value.
 * Validates struct return conventions (may use registers or memory).
 * 
 * EXPECTED CALLING CONVENTION:
 * - Small structs (≤16 bytes) returned in registers
 * - This struct (8 bytes: 2 x int32) fits in %rax
 * - x in lower 32 bits, y in upper 32 bits
 * - OR: x in %eax, y in %edx (depends on ABI interpretation)
 * 
 * REGISTER USAGE EXPECTATION:
 * - Return value split across registers
 * - No hidden pointer parameter for small structs
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: May use memory copy even for small struct
 * -O1: Register-based return
 * -O2: May eliminate struct entirely, propagate fields
 *      Scalar Replacement of Aggregates (SROA)
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Stack operations, possible memcpy
 * -O1: Register pack/unpack operations
 * -O2: Fields treated as independent scalars
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Point = type { i32, i32 }
 * 
 * define dso_local { i32, i32 } @make_point(i32 %a, i32 %b) {
 * entry:
 *   %retval.sroa.0 = alloca i32
 *   %retval.sroa.1 = alloca i32
 *   store i32 %a, i32* %retval.sroa.0
 *   store i32 %b, i32* %retval.sroa.1
 *   %load0 = load i32, i32* %retval.sroa.0
 *   %load1 = load i32, i32* %retval.sroa.1
 *   %mrv0 = insertvalue { i32, i32 } undef, i32 %load0, 0
 *   %mrv1 = insertvalue { i32, i32 } %mrv0, i32 %load1, 1
 *   ret { i32, i32 } %mrv1
 * }
 * 
 * OR (with SROA at -O2):
 * Simply: ret { i32, i32 } { i32 %a, i32 %b }
 */

struct Point {
    int x;
    int y;
};

struct Point make_point(int a, int b) {
    struct Point p;
    p.x = a;
    p.y = b;
    return p;
}

int main(void) {
    struct Point p = make_point(10, 20);
    return p.x + p.y;
}
