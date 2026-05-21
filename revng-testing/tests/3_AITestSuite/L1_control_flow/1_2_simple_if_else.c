/*
 * TEST: 1.2 Simple If/Else
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test basic conditional branching with if/else.
 * Validates two-way branch and basic block splitting.
 * 
 * EXPECTED CFG SHAPE:
 * - Entry block with comparison
 * - Two successor blocks (then/else)
 * - Single exit block with phi node or separate returns
 * - Structure: Entry -> {ThenBB, ElseBB} -> Exit
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full if/else with jumps, no optimization
 * -O1: May keep branching or convert to conditional move
 * -O2: Likely converted to SELECT instruction (cmov at x86)
 *      Form: result = (x > 10) ? 1 : 0
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: cmp, jle, mov sequences with two paths
 * -O1: Similar, possibly with better register allocation
 * -O2: cmp, setg, movzx (or cmov) - branchless
 * 
 * IR-LEVEL EXPECTATIONS:
 * -O0/-O1:
 *   %cmp = icmp sgt i32 %x, 10
 *   br i1 %cmp, label %if.then, label %if.else
 *   
 *   if.then:
 *     ret i32 1
 *   
 *   if.else:
 *     ret i32 0
 * 
 * -O2:
 *   %cmp = icmp sgt i32 %x, 10
 *   %result = select i1 %cmp, i32 1, i32 0
 *   ret i32 %result
 */

int main(void) {
    int x = 15;
    
    if (x > 10) {
        return 1;
    } else {
        return 0;
    }
}
