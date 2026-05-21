/*
 * TEST: 3.5 Global Scalar Mutation
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test mutation of global scalar variable.
 * Validates global memory write and read operations.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: 1 store, 1 load
 * -O1/-O2: May optimize but must preserve global side effect
 * 
 * STACK OFFSET BEHAVIOR:
 * - Not applicable (global, not on stack)
 * - Stored in .data section
 * - RIP-relative or GOT-relative addressing
 * 
 * GEP EXPECTATION IN IR:
 * - No GEP (direct global access)
 * - Direct load/store to @global_counter
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Direct store and load
 * -O1: May forward store to load
 * -O2: May propagate value, but store must remain
 *      (global state change is observable)
 * 
 * IR-LEVEL EXPECTATIONS:
 * @global_counter = dso_local global i32 50, align 4
 * 
 * define dso_local i32 @main() {
 * entry:
 *   store i32 75, i32* @global_counter, align 4
 *   %0 = load i32, i32* @global_counter, align 4
 *   ret i32 %0
 * }
 * 
 * NOTE: Store cannot be eliminated - global mutation is observable
 */

int global_counter = 50;

int main(void) {
    global_counter = 75;
    return global_counter;
}
