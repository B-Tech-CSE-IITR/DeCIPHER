/*
 * TEST: 2.3 Multiple Arguments (≥6, forcing stack args)
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test function with 7 arguments to force stack-based parameter passing.
 * System V ABI passes first 6 integer args in registers, rest on stack.
 * 
 * EXPECTED CALLING CONVENTION:
 * - Args 1-6 in registers: %rdi, %rsi, %rdx, %rcx, %r8, %r9
 * - Arg 7 on stack at [rsp + 8] (after return address)
 * - Caller must align stack to 16 bytes before call
 * - Callee accesses stack arguments
 * 
 * REGISTER USAGE EXPECTATION:
 * - All 6 integer argument registers used
 * - Stack access for 7th argument
 * - %rax for return value
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: All arguments stored to stack locals, then loaded
 * -O1: Direct register and stack access
 * -O2: May inline, eliminating call overhead
 *      Constant folding possible
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: 6 mov instructions for register args + stack load for 7th
 * -O1: Direct computation from registers + stack
 * -O2: Likely inlined and folded
 * 
 * IR-LEVEL EXPECTATIONS:
 * define dso_local i32 @sum_seven(i32 %a, i32 %b, i32 %c, i32 %d, i32 %e, i32 %f, i32 %g) {
 * entry:
 *   %add1 = add nsw i32 %a, %b
 *   %add2 = add nsw i32 %add1, %c
 *   %add3 = add nsw i32 %add2, %d
 *   %add4 = add nsw i32 %add3, %e
 *   %add5 = add nsw i32 %add4, %f
 *   %add6 = add nsw i32 %add5, %g
 *   ret i32 %add6
 * }
 * 
 * NOTE: 7th argument (%g) comes from stack in assembly
 */

int sum_seven(int a, int b, int c, int d, int e, int f, int g) {
    return a + b + c + d + e + f + g;
}

int main(void) {
    return sum_seven(1, 2, 3, 4, 5, 6, 7);
}
