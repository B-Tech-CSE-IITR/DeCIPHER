/*
 * TEST: 2.8 Tail-Call Candidate
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test tail-recursive function eligible for tail-call optimization.
 * Validates that tail calls can be converted to jumps.
 * 
 * EXPECTED CALLING CONVENTION:
 * - Without TCO: Standard call with stack frame
 * - With TCO: jmp instead of call, reuses stack frame
 * - Parameters updated in place
 * - No return address stacking (jump, not call)
 * 
 * TAIL-CALL ELIMINATION POSSIBILITY:
 * - YES: Recursive call is in tail position
 * - Can be converted to iteration (loop)
 * - Stack depth O(1) with TCO
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full recursive calls, no TCO
 * -O1: May apply TCO, convert to iteration
 * -O2: Likely TCO applied, or full loop conversion
 *      Stack growth eliminated
 * 
 * BINARY-LEVEL BEHAVIOR:
 * -O0: call instruction with stack growth
 * -O1/-O2: jmp instruction (tail call) or loop
 * 
 * IR-LEVEL EXPECTATIONS:
 * Without TCO:
 * define dso_local i32 @sum_helper(i32 %n, i32 %acc) {
 * entry:
 *   %cmp = icmp sle i32 %n, 0
 *   br i1 %cmp, label %if.then, label %if.else
 * 
 * if.then:
 *   ret i32 %acc
 * 
 * if.else:
 *   %sub = sub nsw i32 %n, 1
 *   %add = add nsw i32 %acc, %n
 *   %call = call i32 @sum_helper(i32 %sub, i32 %add)
 *   ret i32 %call
 * }
 * 
 * With TCO:
 * The call becomes: tail call i32 @sum_helper(...)
 * Or converted to loop entirely
 */

int sum_helper(int n, int acc) {
    if (n <= 0) {
        return acc;
    }
    return sum_helper(n - 1, acc + n);  // Tail call
}

int sum_to_n(int n) {
    return sum_helper(n, 0);
}

int main(void) {
    return sum_to_n(10);
}
