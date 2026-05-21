/*
 * TEST: 4.7 Alignment-Sensitive Struct
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test struct with mixed-size members requiring padding.
 * Validates alignment rules and padding insertion.
 * 
 * EXPECTED FIELD OFFSETS:
 * - a: offset 0 (1 byte)
 * - padding: 3 bytes (align next member to 4-byte boundary)
 * - b: offset 4 (4 bytes, aligned)
 * - c: offset 8 (1 byte)
 * - padding: 7 bytes (align next member to 8-byte boundary)
 * - d: offset 16 (8 bytes, aligned)
 * - Total size: 24 bytes
 * 
 * ALIGNMENT CONSTRAINTS:
 * - Overall alignment: 8 bytes (largest member - long long)
 * - char members: 1-byte alignment
 * - int member: 4-byte alignment
 * - long long member: 8-byte alignment
 * - Padding inserted to maintain alignment
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full struct with padding preserved
 * -O1/-O2: SROA may split into scalars
 *          Padding gaps not accessed
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Aligned = type { i8, [3 x i8], i32, i8, [7 x i8], i64 }
 * ; OR represented as: { i8, i32, i8, i64 } with implicit padding
 * 
 * define dso_local i64 @main() {
 * entry:
 *   %s = alloca %struct.Aligned, align 8
 *   
 *   ; a at offset 0
 *   %a.ptr = getelementptr inbounds %struct.Aligned, %struct.Aligned* %s, i32 0, i32 0
 *   store i8 1, i8* %a.ptr, align 8
 *   
 *   ; b at offset 4 (after padding)
 *   %b.ptr = getelementptr inbounds %struct.Aligned, %struct.Aligned* %s, i32 0, i32 1
 *   store i32 200, i32* %b.ptr, align 4
 *   
 *   ; c at offset 8
 *   %c.ptr = getelementptr inbounds %struct.Aligned, %struct.Aligned* %s, i32 0, i32 2
 *   store i8 3, i8* %c.ptr, align 8
 *   
 *   ; d at offset 16 (after padding)
 *   %d.ptr = getelementptr inbounds %struct.Aligned, %struct.Aligned* %s, i32 0, i32 3
 *   store i64 40000, i64* %d.ptr, align 8
 *   
 *   %d.load = load i64, i64* %d.ptr, align 8
 *   ret i64 %d.load
 * }
 */

struct Aligned {
    char a;        // offset 0
    int b;         // offset 4 (padded)
    char c;        // offset 8
    long long d;   // offset 16 (padded)
};

int main(void) {
    struct Aligned s;
    s.a = 1;
    s.b = 200;
    s.c = 3;
    s.d = 40000LL;
    
    return (int)s.d;
}
