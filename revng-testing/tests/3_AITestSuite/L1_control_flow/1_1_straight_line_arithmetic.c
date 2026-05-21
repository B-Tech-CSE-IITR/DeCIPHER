/*
 * TEST: 1.1 Straight-Line Arithmetic
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test pure straight-line code with no branches.
 * Validates basic block without any control flow changes.
 * 
 * EXPECTED CFG SHAPE:
 * - Single basic block
 * - Entry -> single BB -> Exit
 * - No branch instructions
 * - No conditional jumps
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: All operations executed sequentially as written
 * -O1: Constant folding may occur
 * -O2: Entire computation likely folded to single constant (75)
 *      unless volatility prevents it
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Multiple mov/add/sub/imul instructions
 * -O1: Reduced instruction count, some folding
 * -O2: Likely just "mov $75, %eax; ret"
 * 
 * IR-LEVEL EXPECTATIONS:
 * - Single basic block in main
 * - Sequence of arithmetic operations:
 *   %1 = add i32 10, 20          ; 30
 *   %2 = sub i32 %1, 5           ; 25
 *   %3 = mul i32 %2, 3           ; 75
 *   ret i32 %3
 * 
 * NOTE: Use volatile operations to preserve sequence at all optimization levels
 */

int main(void) {
    int a = 10;
    int b = 20;
    int c = a + b;
    int d = c - 5;
    int e = d * 3;
    return e;
}
