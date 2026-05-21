/*
 * TEST: 1.3 Nested If
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test nested conditional branching.
 * Validates CFG with multiple levels of nesting and dominance relationships.
 * 
 * EXPECTED CFG SHAPE:
 * - Entry block
 * - First-level branch (x > 10)
 * - Second-level branch (y > 20) inside then-block
 * - Multiple exit points or convergence
 * - Tree structure with 3+ basic blocks
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full nested structure preserved
 * -O1: May flatten some branches
 * -O2: May convert to boolean expressions with &&
 *      May use select instructions
 *      Could optimize to: return (x > 10 && y > 20) ? 2 : (x > 10) ? 1 : 0
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Two separate comparison and jump sequences
 * -O1: Similar with better code layout
 * -O2: May combine comparisons, use conditional moves
 * 
 * IR-LEVEL EXPECTATIONS:
 * Entry:
 *   %cmp1 = icmp sgt i32 %x, 10
 *   br i1 %cmp1, label %if.then, label %if.end
 * 
 * if.then:
 *   %cmp2 = icmp sgt i32 %y, 20
 *   br i1 %cmp2, label %if.then2, label %if.else2
 * 
 * if.then2:
 *   ret i32 2
 * 
 * if.else2:
 *   ret i32 1
 * 
 * if.end:
 *   ret i32 0
 */

int main(void) {
    int x = 15;
    int y = 25;
    
    if (x > 10) {
        if (y > 20) {
            return 2;
        } else {
            return 1;
        }
    } else {
        return 0;
    }
}
