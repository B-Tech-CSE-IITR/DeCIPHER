/*
 * TEST: 3.8 Pointer to Global Variable
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test pointer to global variable.
 * Validates pointer to data section memory and indirect global access.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: Store to ptr, load ptr, indirect store, load from global
 * -O1/-O2: May optimize pointer access
 *          Store through pointer must remain (global side effect)
 * 
 * STACK OFFSET BEHAVIOR:
 * - Pointer variable on stack (holds address)
 * - Points to global in .data section
 * - Indirect store affects global memory
 * 
 * GEP EXPECTATION IN IR:
 * - No GEP (direct global pointer)
 * - Pointer stores address of global
 * - Indirect store through pointer
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full pointer dereferencing
 * -O1: May simplify to direct global access
 * -O2: Likely optimized to direct global store
 *      Pointer variable may be eliminated
 * 
 * IR-LEVEL EXPECTATIONS:
 * @global_var = dso_local global i32 100, align 4
 * 
 * -O0:
 * define dso_local i32 @main() {
 * entry:
 *   %ptr = alloca i32*, align 8
 *   store i32* @global_var, i32** %ptr, align 8
 *   %0 = load i32*, i32** %ptr, align 8
 *   store i32 200, i32* %0, align 4
 *   %1 = load i32, i32* @global_var, align 4
 *   ret i32 %1
 * }
 * 
 * -O2:
 * define dso_local i32 @main() {
 * entry:
 *   store i32 200, i32* @global_var, align 4
 *   ret i32 200
 * }
 */

int global_var = 100;

int main(void) {
    int *ptr = &global_var;
    *ptr = 200;
    return global_var;
}
