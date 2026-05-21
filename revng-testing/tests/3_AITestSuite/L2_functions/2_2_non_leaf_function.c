/*
 * TEST: 2.2 Non-Leaf Function
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test non-leaf function (function that calls another function).
 * Validates stack frame creation and call preservation.
 * 
 * EXPECTED CALLING CONVENTION:
 * - Must preserve return address on stack
 * - May need to save caller-saved registers
 * - Stack alignment requirement (16-byte before call)
 * - Call instruction pushes return address
 * 
 * REGISTER USAGE EXPECTATION:
 * - %rsp adjusted for stack frame
 * - %rdi/%esi for parameters
 * - Return address at top of stack during call
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full stack frame with frame pointer
 * -O1: May eliminate frame pointer, keep stack ops
 * -O2: May inline helper, eliminate call entirely
 *      Tail call not possible (result used in computation)
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: Standard prologue, call helper, epilogue
 * -O1: Streamlined, possible leaf conversion if inlined
 * -O2: Likely fully inlined
 * 
 * IR-LEVEL EXPECTATIONS:
 * define dso_local i32 @helper(i32 %a, i32 %b) {
 * entry:
 *   %add = add nsw i32 %a, %b
 *   ret i32 %add
 * }
 * 
 * define dso_local i32 @compute(i32 %x) {
 * entry:
 *   %call = call i32 @helper(i32 %x, i32 10)
 *   %mul = mul nsw i32 %call, 2
 *   ret i32 %mul
 * }
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %call = call i32 @compute(i32 5)
 *   ret i32 %call
 * }
 */

int helper(int a, int b) {
    return a + b;
}

int compute(int x) {
    return helper(x, 10) * 2;
}

int main(void) {
    return compute(5);
}
