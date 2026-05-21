/*
 * TEST: 2.7 Static Local Variable Inside Function
 * LEVEL: 2 - Function Semantics
 * 
 * PURPOSE:
 * Test function with static local variable.
 * Validates that static locals persist across function calls.
 * 
 * EXPECTED CALLING CONVENTION:
 * - Static local stored in .data or .bss section
 * - Not on stack (unlike auto variables)
 * - Initialized once at program start
 * - Same memory location across all calls
 * 
 * REGISTER USAGE EXPECTATION:
 * - Standard parameter passing
 * - Global memory access for static variable
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Load and store to static memory on each call
 * -O1: May optimize repeated accesses
 * -O2: Cannot eliminate (observable side effect across calls)
 *      Memory operations preserved
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - Static variable in .data section
 * - RIP-relative or GOT-relative addressing
 * - Load, modify, store pattern
 * 
 * IR-LEVEL EXPECTATIONS:
 * @counter.count = internal global i32 0
 * 
 * define dso_local i32 @counter() {
 * entry:
 *   %0 = load i32, i32* @counter.count
 *   %inc = add nsw i32 %0, 1
 *   store i32 %inc, i32* @counter.count
 *   ret i32 %inc
 * }
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %call1 = call i32 @counter()  ; returns 1
 *   %call2 = call i32 @counter()  ; returns 2
 *   %call3 = call i32 @counter()  ; returns 3
 *   ret i32 %call3
 * }
 */

int counter(void) {
    static int count = 0;
    count++;
    return count;
}

int main(void) {
    counter();  // 1
    counter();  // 2
    return counter();  // 3
}
