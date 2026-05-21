/*
 * TEST: 4.10 Large Struct (≥32 bytes)
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test large struct exceeding register return size.
 * Validates memory-based struct passing and return mechanisms.
 * 
 * EXPECTED FIELD OFFSETS:
 * - field1: offset 0 (4 bytes)
 * - field2: offset 4 (4 bytes)
 * - field3: offset 8 (4 bytes)
 * - field4: offset 12 (4 bytes)
 * - field5: offset 16 (4 bytes)
 * - field6: offset 20 (4 bytes)
 * - field7: offset 24 (4 bytes)
 * - field8: offset 28 (4 bytes)
 * - Total size: 32 bytes
 * 
 * ALIGNMENT CONSTRAINTS:
 * - Each field: 4-byte alignment
 * - Overall: 4-byte alignment
 * - No padding needed (all naturally aligned)
 * 
 * CALLING CONVENTION:
 * - Too large for register return (>16 bytes)
 * - Caller allocates space, passes hidden pointer in %rdi
 * - Function writes result to caller's memory
 * - Return address in %rax (same as input pointer)
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full memory-based struct operations
 * -O1: May optimize but structure large
 * -O2: SROA limited by size
 *      May inline function, eliminate some operations
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Large = type { i32, i32, i32, i32, i32, i32, i32, i32 }
 * 
 * -O0:
 * define dso_local void @make_large(%struct.Large* sret(%struct.Large) %agg.result, i32 %base) {
 * entry:
 *   %f1 = getelementptr inbounds %struct.Large, %struct.Large* %agg.result, i32 0, i32 0
 *   store i32 %base, i32* %f1, align 4
 *   %f2 = getelementptr inbounds %struct.Large, %struct.Large* %agg.result, i32 0, i32 1
 *   %mul1 = mul nsw i32 %base, 2
 *   store i32 %mul1, i32* %f2, align 4
 *   ; ... more fields ...
 *   ret void
 * }
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %s = alloca %struct.Large, align 4
 *   call void @make_large(%struct.Large* sret(%struct.Large) %s, i32 10)
 *   %f5 = getelementptr inbounds %struct.Large, %struct.Large* %s, i32 0, i32 4
 *   %val = load i32, i32* %f5, align 4
 *   ret i32 %val
 * }
 * 
 * NOTE: sret (struct return) attribute indicates memory-based return
 */

struct Large {
    int field1;
    int field2;
    int field3;
    int field4;
    int field5;
    int field6;
    int field7;
    int field8;
};

struct Large make_large(int base) {
    struct Large l;
    l.field1 = base * 1;
    l.field2 = base * 2;
    l.field3 = base * 3;
    l.field4 = base * 4;
    l.field5 = base * 5;
    l.field6 = base * 6;
    l.field7 = base * 7;
    l.field8 = base * 8;
    return l;
}

int main(void) {
    struct Large s = make_large(10);
    return s.field5;  // Should return 50
}
