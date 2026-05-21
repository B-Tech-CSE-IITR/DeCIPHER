/*
 * TEST: 2.9 Inline Candidate
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test small function that is candidate for inlining.
 * Validates that simple functions can be inlined to eliminate call overhead.
 * 
 * EXPECTED CALLING CONVENTION:
 * - Without inlining: Standard register-based call
 * - With inlining: No call instruction, body copied to call site
 * - Call graph edge disappears with inlining
 * 
 * REGISTER USAGE EXPECTATION:
 * - Without inlining: %edi/%esi for params, %eax for return
 * - With inlining: Direct register operations at call site
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Never inlined, full function call
 * -O1: May inline (heuristic-based)
 * -O2: Almost certainly inlined (small, single use or hot path)
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: call instruction to multiply
 * -O1: Possibly inlined
 * -O2: Inlined, no call instruction, direct imul operations
 * 
 * IR-LEVEL EXPECTATIONS:
 * Without inlining:
 * define dso_local i32 @multiply(i32 %a, i32 %b) {
 * entry:
 *   %mul = mul nsw i32 %a, %b
 *   ret i32 %mul
 * }
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %call = call i32 @multiply(i32 7, i32 6)
 *   ret i32 %call
 * }
 * 
 * With inlining (-O2):
 * define dso_local i32 @main() {
 * entry:
 *   %mul = mul nsw i32 7, 6
 *   ret i32 %mul
 * }
 * ; multiply function may not appear or marked as available_externally
 */

int multiply(int a, int b) {
    return a * b;
}

int main(void) {
    return multiply(7, 6);
}
