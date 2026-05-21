/*
 * TEST: 1.6 For Loop
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test canonical for-loop structure.
 * Validates initialization, condition, increment pattern.
 * 
 * EXPECTED CFG SHAPE:
 * - Entry with initialization
 * - Loop condition header
 * - Loop body
 * - Increment block
 * - Back edge to condition
 * - Exit block
 * - Standard for-loop CFG pattern
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full for-loop structure with all components
 * -O1: Loop optimizations (LICM, induction variable analysis)
 *      May merge increment into body
 * -O2: Aggressive loop optimization
 *      May unroll completely (small constant bound)
 *      May compute closed form (n*(n-1)/2)
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Separate init, cmp, body, inc sections
 * -O1: Streamlined loop, better register usage
 * -O2: May be fully unrolled or replaced with formula
 * 
 * IR-LEVEL EXPECTATIONS:
 * entry:
 *   br label %for.cond
 * 
 * for.cond:
 *   %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ]
 *   %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.inc ]
 *   %cmp = icmp slt i32 %i.0, 10
 *   br i1 %cmp, label %for.body, label %for.end
 * 
 * for.body:
 *   %add = add nsw i32 %sum.0, %i.0
 *   br label %for.inc
 * 
 * for.inc:
 *   %inc = add nsw i32 %i.0, 1
 *   br label %for.cond
 * 
 * for.end:
 *   ret i32 %sum.0
 */

int main(void) {
    int sum = 0;
    
    for (int i = 0; i < 10; i++) {
        sum = sum + i;
    }
    
    return sum;
}
