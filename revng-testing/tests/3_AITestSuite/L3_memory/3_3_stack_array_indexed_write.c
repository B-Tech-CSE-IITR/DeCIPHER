/*
 * TEST: 3.3 Stack Array Indexed Write
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test stack array with loop-based indexed writes.
 * Validates computed array indexing and memory address calculation.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: 10 stores (loop), 10 loads (sum loop), multiple index loads
 * -O1/-O2: May unroll loop, optimize indexing arithmetic
 * 
 * STACK OFFSET BEHAVIOR:
 * - Array base on stack
 * - Dynamic index calculation: base + (i * sizeof(int))
 * - lea instruction for address calculation
 * - mov to store computed value
 * 
 * GEP EXPECTATION IN IR:
 * - Loop induction variable used in GEP
 * - GEP: getelementptr [10 x i32], [10 x i32]* %arr, i64 0, i64 %i
 * - Address calculation within loop
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full loop structure with all operations
 * -O1: Loop optimizations, better indexing
 * -O2: May unroll loops completely
 *      May compute final sum directly (closed form)
 *      SROA limited by loop structure
 * 
 * IR-LEVEL EXPECTATIONS:
 * entry:
 *   %arr = alloca [10 x i32], align 16
 *   br label %for.cond
 * 
 * for.cond:
 *   %i = phi i32 [ 0, %entry ], [ %inc, %for.body ]
 *   %cmp = icmp slt i32 %i, 10
 *   br i1 %cmp, label %for.body, label %for.end
 * 
 * for.body:
 *   %mul = mul nsw i32 %i, 2
 *   %arrayidx = getelementptr inbounds [10 x i32], [10 x i32]* %arr, i64 0, i32 %i
 *   store i32 %mul, i32* %arrayidx, align 4
 *   %inc = add nsw i32 %i, 1
 *   br label %for.cond
 * 
 * ; ... second loop to sum ...
 */

int main(void) {
    int arr[10];
    
    // Initialize with loop
    for (int i = 0; i < 10; i++) {
        arr[i] = i * 2;
    }
    
    // Sum all elements
    int sum = 0;
    for (int i = 0; i < 10; i++) {
        sum = sum + arr[i];
    }
    
    return sum;
}
