/*
 * TEST: 3.2 Stack Array
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test stack-allocated array.
 * Validates array allocation and contiguous memory layout.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: 5 stores (initialization), 5 loads (reading), return
 * -O1/-O2: Operations retained, may optimize but array structure preserved
 * 
 * STACK OFFSET BEHAVIOR:
 * - Array allocated contiguously on stack
 * - 20 bytes for 5 integers (4 bytes each)
 * - Base address typically [rbp-20] or similar
 * - Elements accessed via base + (index * 4)
 * 
 * GEP EXPECTATION IN IR:
 * - Base: %arr = alloca [5 x i32]
 * - Access: getelementptr inbounds [5 x i32], [5 x i32]* %arr, i64 0, i64 <index>
 * - Each element access requires GEP
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full array with individual stores and loads
 * -O1: May optimize repeated patterns
 * -O2: SROA possible but limited by array indexing pattern
 *      May vectorize initialization if pattern recognized
 * 
 * IR-LEVEL EXPECTATIONS:
 * define dso_local i32 @main() {
 * entry:
 *   %arr = alloca [5 x i32], align 16
 *   %arrayidx0 = getelementptr inbounds [5 x i32], [5 x i32]* %arr, i64 0, i64 0
 *   store i32 10, i32* %arrayidx0, align 16
 *   %arrayidx1 = getelementptr inbounds [5 x i32], [5 x i32]* %arr, i64 0, i64 1
 *   store i32 20, i32* %arrayidx1, align 4
 *   ; ... more stores ...
 *   %load0 = load i32, i32* %arrayidx0, align 16
 *   ; ... more loads ...
 *   %sum = add nsw i32 ...
 *   ret i32 %sum
 * }
 */

int main(void) {
    int arr[5];
    arr[0] = 10;
    arr[1] = 20;
    arr[2] = 30;
    arr[3] = 40;
    arr[4] = 50;
    
    return arr[0] + arr[2] + arr[4];
}
