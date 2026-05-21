/*
 * TEST: 2.5 Pass Struct by Value
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test passing small struct by value as parameter.
 * Validates struct parameter passing (register or memory).
 * 
 * EXPECTED CALLING CONVENTION:
 * - Small structs (≤16 bytes, appropriate alignment) passed in registers
 * - Fields split across available registers
 * - This struct (8 bytes) may go in %rdi (whole) or %edi + %esi (split)
 * 
 * REGISTER USAGE EXPECTATION:
 * - Struct fields passed in integer registers
 * - Caller packs struct into registers
 * - Callee unpacks from registers
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: May pass via stack even if small
 * -O1: Register-based passing
 * -O2: SROA eliminates struct, passes scalar fields
 *      Function may be inlined
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Stack operations for struct handling
 * -O1: Register moves for struct components
 * -O2: Treated as two separate integer parameters
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Point = type { i32, i32 }
 * 
 * define dso_local i32 @sum_point(i32 %p.coerce0, i32 %p.coerce1) {
 * entry:
 *   %add = add nsw i32 %p.coerce0, %p.coerce1
 *   ret i32 %add
 * }
 * 
 * OR (at -O0, non-coerced):
 * define dso_local i32 @sum_point(%struct.Point* byval(%struct.Point) %p) {
 * entry:
 *   %x = getelementptr inbounds %struct.Point, %struct.Point* %p, i32 0, i32 0
 *   %x.val = load i32, i32* %x
 *   %y = getelementptr inbounds %struct.Point, %struct.Point* %p, i32 0, i32 1
 *   %y.val = load i32, i32* %y
 *   %add = add nsw i32 %x.val, %y.val
 *   ret i32 %add
 * }
 */

struct Point {
    int x;
    int y;
};

int sum_point(struct Point p) {
    return p.x + p.y;
}

int main(void) {
    struct Point p;
    p.x = 15;
    p.y = 25;
    return sum_point(p);
}
