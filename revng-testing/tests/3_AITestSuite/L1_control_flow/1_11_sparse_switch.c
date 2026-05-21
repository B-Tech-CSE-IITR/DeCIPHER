/*
 * TEST: 1.11 Sparse Switch (1, 100, 1000)
 * LEVEL: 1 - Control Flow
 * 
 * PURPOSE:
 * Test sparse switch statement with non-consecutive case values.
 * Validates binary search tree or comparison chain generation.
 * 
 * EXPECTED CFG SHAPE:
 * - Entry with switch logic
 * - 3 case blocks with sparse values
 * - Default block
 * - No jump table (values too sparse)
 * - Binary decision tree or comparison chain
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Linear comparison chain (if-else chain)
 * -O1: May use binary search tree approach
 * -O2: Likely binary search tree for sparse cases:
 *      - Compare with middle value
 *      - Branch to upper/lower subtree
 *      - More efficient than linear scan
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Series of cmp/je with cascading jumps
 * -O1/-O2: Binary search structure:
 *   - cmp with 100 (middle value)
 *   - If equal, jump to case
 *   - If less, compare with 1
 *   - If greater, compare with 1000
 * 
 * IR-LEVEL EXPECTATIONS:
 * entry:
 *   switch i32 %x, label %sw.default [
 *     i32 1, label %sw.bb1
 *     i32 100, label %sw.bb100
 *     i32 1000, label %sw.bb1000
 *   ]
 * 
 * OR (with binary search lowering):
 * entry:
 *   %cmp1 = icmp eq i32 %x, 100
 *   br i1 %cmp1, label %sw.bb100, label %check.lower
 * 
 * check.lower:
 *   %cmp2 = icmp slt i32 %x, 100
 *   br i1 %cmp2, label %check.1, label %check.1000
 * 
 * [... binary tree structure ...]
 */

int main(void) {
    int x = 100;
    
    switch (x) {
        case 1:
            return 10;
        case 100:
            return 20;
        case 1000:
            return 30;
        default:
            return 0;
    }
}
