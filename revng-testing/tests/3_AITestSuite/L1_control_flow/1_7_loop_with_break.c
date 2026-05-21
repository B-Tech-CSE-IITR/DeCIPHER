/*
 * TEST: 1.7 Loop with Break
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test loop with early exit via break statement.
 * Validates multiple exit edges from loop.
 * 
 * EXPECTED CFG SHAPE:
 * - Loop header
 * - Loop body with conditional
 * - Break creates early exit edge
 * - Normal loop exit
 * - Two paths to exit: break and normal completion
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full structure with break jump
 * -O1: May optimize condition checks
 * -O2: May determine break always/never taken if provable
 *      Could transform loop structure
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Inner jge to break, outer jl for loop continuation
 * -O1: Streamlined jumps
 * -O2: May optimize based on break condition analysis
 * 
 * IR-LEVEL EXPECTATIONS:
 * for.cond:
 *   %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ]
 *   %i.0 = phi i32 [ 0, %entry ], [ %inc, %for.inc ]
 *   %cmp = icmp slt i32 %i.0, 20
 *   br i1 %cmp, label %for.body, label %for.end
 * 
 * for.body:
 *   %add = add nsw i32 %sum.0, %i.0
 *   %cmp.break = icmp sgt i32 %add, 50
 *   br i1 %cmp.break, label %for.end, label %for.inc
 * 
 * for.inc:
 *   %inc = add nsw i32 %i.0, 1
 *   br label %for.cond
 * 
 * for.end:
 *   %sum.final = phi i32 [ %sum.0, %for.cond ], [ %add, %for.body ]
 *   ret i32 %sum.final
 */

int main(void) {
    int sum = 0;
    
    for (int i = 0; i < 20; i++) {
        sum = sum + i;
        if (sum > 50) {
            break;
        }
    }
    
    return sum;
}
