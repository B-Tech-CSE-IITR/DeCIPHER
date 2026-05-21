/*
 * TEST: 1.10 Dense Switch (0-5)
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test dense switch statement with consecutive case values.
 * Validates jump table generation in binary.
 * 
 * EXPECTED CFG SHAPE:
 * - Entry with switch instruction
 * - 6 case blocks (0-5)
 * - Default block
 * - Multiple successor edges from switch
 * - Potential jump table in .rodata
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Series of comparisons and jumps
 * -O1: May generate jump table for dense cases
 * -O2: Jump table likely (address table lookup)
 *      Range check followed by indexed jump
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Multiple cmp/je instruction pairs
 * -O1/-O2: Jump table approach:
 *   - Compare against max value
 *   - Index into table of addresses
 *   - Indirect jump through table
 *   - Table in .rodata section
 * 
 * IR-LEVEL EXPECTATIONS:
 * entry:
 *   switch i32 %x, label %sw.default [
 *     i32 0, label %sw.bb0
 *     i32 1, label %sw.bb1
 *     i32 2, label %sw.bb2
 *     i32 3, label %sw.bb3
 *     i32 4, label %sw.bb4
 *     i32 5, label %sw.bb5
 *   ]
 * 
 * sw.bb0: ret i32 10
 * sw.bb1: ret i32 20
 * sw.bb2: ret i32 30
 * sw.bb3: ret i32 40
 * sw.bb4: ret i32 50
 * sw.bb5: ret i32 60
 * sw.default: ret i32 0
 */

int main(void) {
    int x = 3;
    
    switch (x) {
        case 0:
            return 10;
        case 1:
            return 20;
        case 2:
            return 30;
        case 3:
            return 40;
        case 4:
            return 50;
        case 5:
            return 60;
        default:
            return 0;
    }
}
