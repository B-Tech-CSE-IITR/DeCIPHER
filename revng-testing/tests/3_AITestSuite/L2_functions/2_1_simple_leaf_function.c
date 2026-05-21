/*
 * TEST: 2.1 Simple Leaf Function
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test simple leaf function (calls no other functions).
 * Validates basic function call/return with register-based parameter passing.
 * 
 * EXPECTED CALLING CONVENTION:
 * - System V AMD64 ABI
 * - First arg in %edi (32-bit) or %rdi (64-bit)
 * - Return value in %eax
 * - No stack frame needed (leaf function)
 * - No callee-saved register preservation
 * 
 * REGISTER USAGE EXPECTATION:
 * - %edi: input parameter 'x'
 * - %eax: return value
 * - No other registers modified
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full prologue/epilogue even for leaf
 * -O1: Minimal or no prologue/epilogue
 * -O2: May inline into caller
 *      No frame pointer
 *      Direct computation
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: push %rbp, mov %rsp,%rbp, ..., pop %rbp, ret
 * -O1: Arithmetic ops directly, ret
 * -O2: Often inlined completely
 * 
 * IR-LEVEL EXPECTATIONS:
 * define dso_local i32 @add_five(i32 %x) {
 * entry:
 *   %add = add nsw i32 %x, 5
 *   ret i32 %add
 * }
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %call = call i32 @add_five(i32 10)
 *   ret i32 %call
 * }
 */

int add_five(int x) {
    return x + 5;
}

int main(void) {
    return add_five(10);
}
