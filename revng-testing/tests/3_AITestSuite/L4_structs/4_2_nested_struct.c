/*
 * TEST: 4.2 Nested Struct
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test nested struct composition.
 * Validates struct-within-struct layout and nested field access.
 * 
 * EXPECTED FIELD OFFSETS:
 * Inner (Point):
 *   - x: offset 0 (4 bytes)
 *   - y: offset 4 (4 bytes)
 * 
 * Outer (Rectangle):
 *   - top_left: offset 0 (8 bytes - nested Point)
 *     - top_left.x: offset 0
 *     - top_left.y: offset 4
 *   - bottom_right: offset 8 (8 bytes - nested Point)
 *     - bottom_right.x: offset 8
 *     - bottom_right.y: offset 12
 *   - Total size: 16 bytes
 * 
 * ALIGNMENT CONSTRAINTS:
 * - Point aligned to 4 bytes
 * - Rectangle aligned to 4 bytes (largest nested member)
 * - No padding between Point members in Rectangle
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full nested struct in memory
 * -O1: Partial optimization
 * -O2: SROA flattens nested struct into scalars
 *      All 4 fields become independent
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Point = type { i32, i32 }
 * %struct.Rectangle = type { %struct.Point, %struct.Point }
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %rect = alloca %struct.Rectangle, align 4
 *   
 *   ; Access: rect.top_left.x (struct index 0, field index 0)
 *   %tl.x = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %rect, i32 0, i32 0, i32 0
 *   store i32 0, i32* %tl.x, align 4
 *   
 *   ; Access: rect.top_left.y (struct index 0, field index 1)
 *   %tl.y = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %rect, i32 0, i32 0, i32 1
 *   store i32 10, i32* %tl.y, align 4
 *   
 *   ; Access: rect.bottom_right.x (struct index 1, field index 0)
 *   %br.x = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %rect, i32 0, i32 1, i32 0
 *   store i32 100, i32* %br.x, align 4
 *   
 *   ; Access: rect.bottom_right.y (struct index 1, field index 1)
 *   %br.y = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %rect, i32 0, i32 1, i32 1
 *   store i32 50, i32* %br.y, align 4
 *   
 *   %load = load i32, i32* %br.x, align 4
 *   ret i32 %load
 * }
 */

struct Point {
    int x;
    int y;
};

struct Rectangle {
    struct Point top_left;
    struct Point bottom_right;
};

int main(void) {
    struct Rectangle rect;
    rect.top_left.x = 0;
    rect.top_left.y = 10;
    rect.bottom_right.x = 100;
    rect.bottom_right.y = 50;
    
    return rect.bottom_right.x;
}
