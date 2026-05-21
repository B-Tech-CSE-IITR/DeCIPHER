/*
 * TEST: 3.10 Pointer Arithmetic Within Bounds
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test pointer arithmetic for array traversal.
 * Validates pointer increment and offset calculation.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: Stores to initialize, pointer arithmetic, loads through pointer
 * -O1/-O2: May optimize but preserve semantics
 * 
 * STACK OFFSET BEHAVIOR:
 * - Array base on stack
 * - Pointer incremented by sizeof(int) * index
 * - *(ptr + n) equivalent to ptr[n]
 * 
 * GEP EXPECTATION IN IR:
 * - Initial: %ptr points to %arr[0]
 * - Arithmetic: getelementptr i32, i32* %ptr, i64 2 (for +2 offset)
 * - Access pattern through computed addresses
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full pointer arithmetic preserved
 * -O1: May convert to array indexing
 * -O2: May eliminate pointer, use direct array access
 *      SROA may scalarize array if profitable
 * 
 * IR-LEVEL EXPECTATIONS:
 * define dso_local i32 @main() {
 * entry:
 *   %arr = alloca [5 x i32], align 16
 *   
 *   ; Initialize
 *   %arrayidx0 = getelementptr inbounds [5 x i32], [5 x i32]* %arr, i64 0, i64 0
 *   store i32 5, i32* %arrayidx0, align 16
 *   ; ... more initialization ...
 *   
 *   ; Pointer to start
 *   %ptr = getelementptr inbounds [5 x i32], [5 x i32]* %arr, i64 0, i64 0
 *   
 *   ; Pointer arithmetic: ptr + 2
 *   %ptr.offset = getelementptr inbounds i32, i32* %ptr, i64 2
 *   %val1 = load i32, i32* %ptr.offset, align 8
 *   
 *   ; Pointer arithmetic: ptr + 4
 *   %ptr.offset2 = getelementptr inbounds i32, i32* %ptr, i64 4
 *   %val2 = load i32, i32* %ptr.offset2, align 16
 *   
 *   %sum = add nsw i32 %val1, %val2
 *   ret i32 %sum
 * }
 */

int main(void) {
    int arr[5] = {5, 10, 15, 20, 25};
    
    int *ptr = arr;
    
    int sum = *(ptr + 2) + *(ptr + 4);  // arr[2] + arr[4] = 15 + 25 = 40
    
    return sum;
}
