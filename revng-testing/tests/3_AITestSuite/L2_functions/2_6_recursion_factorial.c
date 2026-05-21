/*
 * TEST: 2.6 Recursion (Factorial-like)
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test recursive function call.
 * Validates stack growth, return address preservation, base case termination.
 * 
 * EXPECTED CALLING CONVENTION:
 * - Each recursive call creates new stack frame
 * - Return address saved for each level
 * - Parameters passed via registers (%edi)
 * - Stack must accommodate depth of recursion
 * 
 * REGISTER USAGE EXPECTATION:
 * - %edi for parameter 'n'
 * - %eax for return value
 * - Caller-saved registers must be preserved across recursive call
 * 
 * TAIL-CALL ELIMINATION POSSIBILITY:
 * - NOT tail-recursive (result used in multiplication)
 * - Cannot be converted to iteration
 * - Stack depth O(n)
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full recursion with stack frames
 * -O1: Optimized recursion, still recursive
 * -O2: Still recursive (not tail-recursive)
 *      May inline base cases
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - call factorial instruction
 * - imul on return value
 * - Stack growth with each call
 * 
 * IR-LEVEL EXPECTATIONS:
 * define dso_local i32 @factorial(i32 %n) {
 * entry:
 *   %cmp = icmp sle i32 %n, 1
 *   br i1 %cmp, label %if.then, label %if.else
 * 
 * if.then:
 *   ret i32 1
 * 
 * if.else:
 *   %sub = sub nsw i32 %n, 1
 *   %call = call i32 @factorial(i32 %sub)
 *   %mul = mul nsw i32 %n, %call
 *   ret i32 %mul
 * }
 */

int factorial(int n) {
    if (n <= 1) {
        return 1;
    }
    return n * factorial(n - 1);
}

int main(void) {
    return factorial(5);
}
