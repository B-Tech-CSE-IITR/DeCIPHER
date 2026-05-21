/*
 * TEST: 4.8 Bitfield Struct
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test struct with bitfields.
 * Validates bitfield packing, shift/mask operations, and bit-level access.
 * 
 * EXPECTED FIELD OFFSETS:
 * All fields packed into single int (4 bytes):
 * - flag: bits 0-0 (1 bit)
 * - type: bits 1-4 (4 bits)
 * - value: bits 5-14 (10 bits)
 * - (unused: bits 15-31)
 * - Total size: 4 bytes
 * 
 * ALIGNMENT CONSTRAINTS:
 * - Struct aligned to 4 bytes (int alignment)
 * - All bitfields in single storage unit
 * 
 * SHIFT/MASK BEHAVIOR:
 * - flag: mask 0x1, shift 0
 * - type: mask 0x1E, shift 1 (or mask 0xF after shift)
 * - value: mask 0x7FE0, shift 5 (or mask 0x3FF after shift)
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Individual load, shift, mask operations for each access
 * -O1/-O2: May optimize shift/mask sequences
 *          Could combine operations
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Flags = type { i32 }  ; Single int storage
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %f = alloca %struct.Flags, align 4
 *   %0 = bitcast %struct.Flags* %f to i32*
 *   
 *   ; Write flag (bit 0): value 1
 *   %1 = load i32, i32* %0, align 4
 *   %2 = and i32 %1, -2         ; Clear bit 0
 *   %3 = or i32 %2, 1           ; Set bit 0 to 1
 *   store i32 %3, i32* %0, align 4
 *   
 *   ; Write type (bits 1-4): value 5
 *   %4 = load i32, i32* %0, align 4
 *   %5 = and i32 %4, -31        ; Clear bits 1-4
 *   %6 = or i32 %5, 10          ; Set bits to 5 << 1
 *   store i32 %6, i32* %0, align 4
 *   
 *   ; Write value (bits 5-14): value 100
 *   %7 = load i32, i32* %0, align 4
 *   %8 = and i32 %7, -32737     ; Clear bits 5-14
 *   %9 = or i32 %8, 3200        ; Set bits to 100 << 5
 *   store i32 %9, i32* %0, align 4
 *   
 *   ; Read value (extract bits 5-14)
 *   %10 = load i32, i32* %0, align 4
 *   %11 = lshr i32 %10, 5
 *   %12 = and i32 %11, 1023
 *   ret i32 %12
 * }
 */

struct Flags {
    unsigned int flag : 1;    // 1 bit
    unsigned int type : 4;    // 4 bits
    unsigned int value : 10;  // 10 bits
};

int main(void) {
    struct Flags f;
    f.flag = 1;
    f.type = 5;
    f.value = 100;
    
    return f.value;
}
