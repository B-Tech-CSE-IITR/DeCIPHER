/*
 * TEST: 4.3 Struct with Array Member
 * LEVEL: 4 - Structs & Layout
 * 
 * PURPOSE:
 * Test struct containing array member.
 * Validates array-in-struct layout and nested indexing.
 * 
 * EXPECTED FIELD OFFSETS:
 * - id: offset 0 (4 bytes)
 * - padding: 0 bytes (next member naturally aligned)
 * - values: offset 4 (20 bytes - array of 5 ints)
 * - Total size: 24 bytes
 * 
 * ALIGNMENT CONSTRAINTS:
 * - Struct aligned to 4 bytes (int alignment)
 * - Array follows id with no padding needed
 * - Each array element 4 bytes apart
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full struct with array in memory
 * -O1: Partial optimization possible
 * -O2: SROA limited by array (harder to scalarize)
 *      Array structure likely preserved
 * 
 * IR-LEVEL EXPECTATIONS:
 * %struct.Data = type { i32, [5 x i32] }
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %d = alloca %struct.Data, align 4
 *   
 *   ; Access: d.id
 *   %id.ptr = getelementptr inbounds %struct.Data, %struct.Data* %d, i32 0, i32 0
 *   store i32 42, i32* %id.ptr, align 4
 *   
 *   ; Access: d.values[0] (field 1, array index 0)
 *   %val0 = getelementptr inbounds %struct.Data, %struct.Data* %d, i32 0, i32 1, i32 0
 *   store i32 10, i32* %val0, align 4
 *   
 *   ; Access: d.values[2] (field 1, array index 2)
 *   %val2 = getelementptr inbounds %struct.Data, %struct.Data* %d, i32 0, i32 1, i32 2
 *   store i32 30, i32* %val2, align 4
 *   
 *   ; Access: d.values[4] (field 1, array index 4)
 *   %val4 = getelementptr inbounds %struct.Data, %struct.Data* %d, i32 0, i32 1, i32 4
 *   store i32 50, i32* %val4, align 4
 *   
 *   %load0 = load i32, i32* %val0, align 4
 *   %load2 = load i32, i32* %val2, align 4
 *   %sum = add nsw i32 %load0, %load2
 *   ret i32 %sum
 * }
 */

struct Data {
    int id;
    int values[5];
};

int main(void) {
    struct Data d;
    d.id = 42;
    d.values[0] = 10;
    d.values[2] = 30;
    d.values[4] = 50;
    
    return d.values[0] + d.values[2];
}
