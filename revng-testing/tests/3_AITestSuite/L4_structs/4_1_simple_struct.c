/*
 * TEST: 4.1 Simple Struct
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test basic struct definition and member access.
 * Validates struct layout, field offsets, and member access patterns.
 * 
 * EXPECTED FIELD OFFSETS:
 * - x: offset 0 (4 bytes)
 * - y: offset 4 (4 bytes)
 * - Total size: 8 bytes
 * - Alignment: 4 bytes (largest member)
 * 
 * ALIGNMENT CONSTRAINTS:
 * - Natural alignment for int (4 bytes)
 * - No padding needed (all members aligned)
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full struct in memory
 * -O1: May keep fields in registers
 * -O2: SROA (Scalar Replacement of Aggregates)
 *      Struct eliminated, fields become independent scalars
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Stack allocation, field stores at base+0 and base+4
 * -O1: More optimized memory access
 * -O2: No struct allocation, direct scalar operations
 * 
 * IR-LEVEL EXPECTATIONS:
 * -O0:
 * %struct.Point = type { i32, i32 }
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %p = alloca %struct.Point, align 4
 *   %x.ptr = getelementptr inbounds %struct.Point, %struct.Point* %p, i32 0, i32 0
 *   store i32 10, i32* %x.ptr, align 4
 *   %y.ptr = getelementptr inbounds %struct.Point, %struct.Point* %p, i32 0, i32 1
 *   store i32 20, i32* %y.ptr, align 4
 *   %x.load = load i32, i32* %x.ptr, align 4
 *   %y.load = load i32, i32* %y.ptr, align 4
 *   %sum = add nsw i32 %x.load, %y.load
 *   ret i32 %sum
 * }
 * 
 * -O2 (with SROA):
 * define dso_local i32 @main() {
 * entry:
 *   ret i32 30
 * }
 */

struct Point {
    int x;
    int y;
};

int main(void) {
    struct Point p;
    p.x = 10;
    p.y = 20;
    return p.x + p.y;
}
