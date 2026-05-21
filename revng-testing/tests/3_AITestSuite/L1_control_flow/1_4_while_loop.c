/*
 * TEST: 1.4 While Loop
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test while loop control flow with back edge.
 * Validates loop header, body, and exit edge.
 * 
 * EXPECTED CFG SHAPE:
 * - Entry block
 * - Loop header (condition check)
 * - Loop body
 * - Loop latch (back edge to header)
 * - Exit block
 * - Cycle in CFG: Header -> Body -> Header
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full loop structure with all operations
 * -O1: May perform loop-invariant code motion
 *      Induction variable analysis
 * -O2: May unroll small loops
 *      May vectorize if possible
 *      Strength reduction on induction variables
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: cmp, jge for loop exit, jmp for back edge
 * -O1: Better register allocation, reduced memory ops
 * -O2: Possible unrolling, vectorization
 * 
 * IR-LEVEL EXPECTATIONS:
 * entry:
 *   br label %while.cond
 * 
 * while.cond:
 *   %sum.0 = phi i32 [ 0, %entry ], [ %add, %while.body ]
 *   %i.0 = phi i32 [ 0, %entry ], [ %inc, %while.body ]
 *   %cmp = icmp slt i32 %i.0, 10
 *   br i1 %cmp, label %while.body, label %while.end
 * 
 * while.body:
 *   %add = add nsw i32 %sum.0, %i.0
 *   %inc = add nsw i32 %i.0, 1
 *   br label %while.cond
 * 
 * while.end:
 *   ret i32 %sum.0
 */

int main(void) {
    int i = 0;
    int sum = 0;
    
    while (i < 10) {
        sum = sum + i;
        i = i + 1;
    }
    
    return sum;
}
