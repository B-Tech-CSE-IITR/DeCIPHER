/*
 * TEST: 1.5 Do-While Loop
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test do-while loop (loop with post-test condition).
 * Validates that loop body executes at least once before condition check.
 * 
 * EXPECTED CFG SHAPE:
 * - Entry block
 * - Loop body (executed before condition)
 * - Loop condition check at end
 * - Back edge from condition to body
 * - Exit block
 * - Distinguishing feature: body dominates condition
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full do-while structure preserved
 * -O1: May transform to while if provable
 *      Loop optimizations applied
 * -O2: May unroll, strength reduce
 *      Could optimize to closed-form if recognizable pattern
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Body first, then cmp and jl for back edge
 * -O1: Similar with better code scheduling
 * -O2: Possible unrolling or closed-form computation
 * 
 * IR-LEVEL EXPECTATIONS:
 * entry:
 *   br label %do.body
 * 
 * do.body:
 *   %sum.0 = phi i32 [ 0, %entry ], [ %add, %do.cond ]
 *   %i.0 = phi i32 [ 0, %entry ], [ %inc, %do.cond ]
 *   %add = add nsw i32 %sum.0, %i.0
 *   %inc = add nsw i32 %i.0, 1
 *   br label %do.cond
 * 
 * do.cond:
 *   %cmp = icmp slt i32 %inc, 10
 *   br i1 %cmp, label %do.body, label %do.end
 * 
 * do.end:
 *   ret i32 %add
 */

int main(void) {
    int i = 0;
    int sum = 0;
    
    do {
        sum = sum + i;
        i = i + 1;
    } while (i < 10);
    
    return sum;
}
