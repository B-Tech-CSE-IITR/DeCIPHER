/*
 * TEST: 4.9 Struct with Padding Gap
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test struct demonstrating explicit padding gap.
 * Validates that padding bytes are properly accounted for but not accessed.
 * 
 * EXPECTED FIELD OFFSETS:
 * - x: offset 0 (2 bytes)
 * - padding: 2 bytes (to align z)
 * - z: offset 4 (4 bytes, aligned)
 * - Total size: 8 bytes
 * 
 * ALIGNMENT CONSTRAINTS:
 * - short: 2-byte alignment
 * - int: 4-byte alignment
 * - Padding inserted between x and z
 * - Overall struct: 4-byte alignment
 * 
 * PADDING ANALYSIS:
 * - Bytes 2-3 are padding (not accessed)
 * - Necessary to align z to 4-byte boundary
 * - May contain indeterminate values
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full struct with padding gap
 * -O1/-O2: SROA may eliminate struct
 *          Padding never accessed or generated
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Padded = type { i16, [2 x i8], i32 }
 * ; OR: { i16, i32 } with implicit padding
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %s = alloca %struct.Padded, align 4
 *   
 *   ; x at offset 0
 *   %x.ptr = getelementptr inbounds %struct.Padded, %struct.Padded* %s, i32 0, i32 0
 *   store i16 42, i16* %x.ptr, align 4
 *   
 *   ; [Padding at offsets 2-3 - never accessed]
 *   
 *   ; z at offset 4
 *   %z.ptr = getelementptr inbounds %struct.Padded, %struct.Padded* %s, i32 0, i32 1
 *   store i32 1000, i32* %z.ptr, align 4
 *   
 *   %x.load = load i16, i16* %x.ptr, align 4
 *   %x.ext = sext i16 %x.load to i32
 *   %z.load = load i32, i32* %z.ptr, align 4
 *   %sum = add nsw i32 %x.ext, %z.load
 *   ret i32 %sum
 * }
 * 
 * NOTE: Padding bytes at offsets 2-3 are never loaded or stored
 */

struct Padded {
    short x;  // 2 bytes at offset 0
    int z;    // 4 bytes at offset 4 (2 bytes padding between)
};

int main(void) {
    struct Padded s;
    s.x = 42;
    s.z = 1000;
    
    return s.x + s.z;
}
