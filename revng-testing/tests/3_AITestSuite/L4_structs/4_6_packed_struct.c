/*
 * TEST: 4.6 Packed Struct (#pragma pack)
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test packed struct with no padding.
 * Validates tight packing and unaligned access handling.
 * 
 * EXPECTED FIELD OFFSETS (Packed):
 * - a: offset 0 (1 byte)
 * - b: offset 1 (4 bytes, unaligned!)
 * - c: offset 5 (1 byte)
 * - Total size: 6 bytes
 * 
 * EXPECTED FIELD OFFSETS (Normal):
 * - a: offset 0 (1 byte)
 * - padding: 3 bytes
 * - b: offset 4 (4 bytes, aligned)
 * - c: offset 8 (1 byte)
 * - padding: 3 bytes
 * - Total size: 12 bytes
 * 
 * ALIGNMENT CONSTRAINTS:
 * - Packed: No alignment, tight packing
 * - Members may be unaligned
 * - May require multiple smaller loads/stores on some architectures
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Respects packed layout, unaligned accesses
 * -O1/-O2: May optimize but must preserve memory layout
 *          Unaligned accesses may be split or handled specially
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Packed = type <{ i8, i32, i8 }>  ; Note: <{ }> for packed
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %ps = alloca %struct.Packed, align 1
 *   
 *   ; a at offset 0
 *   %a.ptr = getelementptr inbounds %struct.Packed, %struct.Packed* %ps, i32 0, i32 0
 *   store i8 10, i8* %a.ptr, align 1
 *   
 *   ; b at offset 1 (unaligned!)
 *   %b.ptr = getelementptr inbounds %struct.Packed, %struct.Packed* %ps, i32 0, i32 1
 *   store i32 2000, i32* %b.ptr, align 1
 *   
 *   ; c at offset 5
 *   %c.ptr = getelementptr inbounds %struct.Packed, %struct.Packed* %ps, i32 0, i32 2
 *   store i8 30, i8* %c.ptr, align 1
 *   
 *   %b.load = load i32, i32* %b.ptr, align 1
 *   ret i32 %b.load
 * }
 * 
 * NOTE: align 1 indicates unaligned access
 */

#pragma pack(push, 1)
struct Packed {
    char a;      // 1 byte at offset 0
    int b;       // 4 bytes at offset 1 (unaligned!)
    char c;      // 1 byte at offset 5
};
#pragma pack(pop)

int main(void) {
    struct Packed ps;
    ps.a = 10;
    ps.b = 2000;
    ps.c = 30;
    
    return ps.b;
}
