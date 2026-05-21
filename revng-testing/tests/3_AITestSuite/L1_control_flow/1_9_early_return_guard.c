/*
 * TEST: 1.9 Early Return Guard
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test early return pattern (guard clause).
 * Validates multiple return points and short-circuit logic.
 * 
 * EXPECTED CFG SHAPE:
 * - Entry block
 * - Guard condition check
 * - Early return path
 * - Normal execution path
 * - Second return
 * - Two exit points from function
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Both return paths preserved
 * -O1: May keep structure or simplify
 * -O2: May merge returns, use select
 *      Could fully evaluate if inputs constant
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Test, conditional jump, two separate returns
 * -O1: Similar with better code
 * -O2: May use conditional move or evaluate statically
 * 
 * IR-LEVEL EXPECTATIONS:
 * entry:
 *   %cmp = icmp slt i32 %x, 0
 *   br i1 %cmp, label %if.then, label %if.end
 * 
 * if.then:
 *   ret i32 -1
 * 
 * if.end:
 *   %mul = mul nsw i32 %x, 2
 *   ret i32 %mul
 * 
 * OR (with optimization):
 *   %cmp = icmp slt i32 %x, 0
 *   %mul = mul nsw i32 %x, 2
 *   %result = select i1 %cmp, i32 -1, i32 %mul
 *   ret i32 %result
 */

int main(void) {
    int x = 10;
    
    if (x < 0) {
        return -1;  // Early return guard
    }
    
    // Normal path
    return x * 2;
}
