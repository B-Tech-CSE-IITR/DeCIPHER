/*
 * TEST: 1.8 Loop with Continue
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test loop with continue statement (skip to next iteration).
 * Validates control flow that bypasses part of loop body.
 * 
 * EXPECTED CFG SHAPE:
 * - Loop header
 * - Loop body split at continue point
 * - Continue creates edge to increment section
 * - Normal path continues through rest of body
 * - Both paths converge at increment
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full continue jump preserved
 * -O1: May restructure control flow
 * -O2: May optimize or eliminate if condition provable
 *      Could merge paths if beneficial
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Conditional jump over remaining body code
 * -O1: Streamlined with better layout
 * -O2: May restructure or predicate
 * 
 * IR-LEVEL EXPECTATIONS:
 * for.cond:
 *   %sum.0 = phi i32 [ 0, %entry ], [ %sum.1, %for.inc ]
 *   %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.inc ]
 *   %cmp = icmp slt i32 %i.0, 10
 *   br i1 %cmp, label %for.body, label %for.end
 * 
 * for.body:
 *   %rem = srem i32 %i.0, 2
 *   %cmp.even = icmp eq i32 %rem, 0
 *   br i1 %cmp.even, label %for.inc, label %if.odd
 * 
 * if.odd:
 *   %add = add nsw i32 %sum.0, %i.0
 *   br label %for.inc
 * 
 * for.inc:
 *   %sum.1 = phi i32 [ %sum.0, %for.body ], [ %add, %if.odd ]
 *   %inc = add nsw i32 %i.0, 1
 *   br label %for.cond
 * 
 * for.end:
 *   ret i32 %sum.0
 */

int main(void) {
    int sum = 0;
    
    for (int i = 0; i < 10; i++) {
        if (i % 2 == 0) {
            continue;  // Skip even numbers
        }
        sum = sum + i;  // Only add odd numbers
    }
    
    return sum;
}
