/*
 * TEST: 3.4 Stack Buffer Boundary Test (Safe Version)
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test array access near boundaries (first and last elements).
 * Validates correct boundary indexing without buffer overflow.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: 2 stores, 2 loads, return
 * -O1/-O2: May optimize but must preserve semantics
 * 
 * STACK OFFSET BEHAVIOR:
 * - Array of 10 elements (40 bytes)
 * - First element: base + 0
 * - Last element: base + 36 (9 * 4)
 * - Both accesses within allocated bounds
 * 
 * GEP EXPECTATION IN IR:
 * - GEP with index 0: first element
 * - GEP with index 9: last element
 * - Both within [0, 9] bounds
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Direct array access as written
 * -O1: May optimize but array structure preserved
 * -O2: SROA may split array into scalars
 *      Could optimize to return constant
 * 
 * IR-LEVEL EXPECTATIONS:
 * define dso_local i32 @main() {
 * entry:
 *   %buffer = alloca [10 x i32], align 16
 *   
 *   %first = getelementptr inbounds [10 x i32], [10 x i32]* %buffer, i64 0, i64 0
 *   store i32 100, i32* %first, align 16
 *   
 *   %last = getelementptr inbounds [10 x i32], [10 x i32]* %buffer, i64 0, i64 9
 *   store i32 200, i32* %last, align 4
 *   
 *   %load.first = load i32, i32* %first, align 16
 *   %load.last = load i32, i32* %last, align 4
 *   %sum = add nsw i32 %load.first, %load.last
 *   ret i32 %sum
 * }
 * 
 * NOTE: No buffer overflow - all accesses within bounds
 */

int main(void) {
    int buffer[10];
    
    buffer[0] = 100;  // First element
    buffer[9] = 200;  // Last element (valid)
    
    return buffer[0] + buffer[9];
}
