/*
 * TEST: 3.9 Multi-Level Pointer (int **)
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test double indirection with pointer-to-pointer.
 * Validates nested pointer dereferencing and address chains.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: Multiple stores for pointer setup, double-indirect store, loads
 * -O1/-O2: May simplify indirection levels
 *          SROA may eliminate intermediate pointers
 * 
 * STACK OFFSET BEHAVIOR:
 * - Three levels: value (int), pointer (int*), pointer-to-pointer (int**)
 * - All on stack at different offsets
 * - Double indirection: **pptr -> *ptr -> value
 * 
 * GEP EXPECTATION IN IR:
 * - No GEP (simple pointers, not arrays)
 * - Multiple load instructions for indirection
 * - Pointer chain traversal
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full multi-level indirection preserved
 * -O1: May simplify some indirection
 * -O2: SROA likely eliminates all pointers
 *      Reduces to direct scalar operations
 * 
 * IR-LEVEL EXPECTATIONS:
 * -O0:
 * define dso_local i32 @main() {
 * entry:
 *   %value = alloca i32, align 4
 *   %ptr = alloca i32*, align 8
 *   %pptr = alloca i32**, align 8
 *   
 *   store i32 42, i32* %value, align 4
 *   store i32* %value, i32** %ptr, align 8
 *   store i32** %ptr, i32*** %pptr, align 8
 *   
 *   %0 = load i32**, i32*** %pptr, align 8
 *   %1 = load i32*, i32** %0, align 8
 *   store i32 84, i32* %1, align 4
 *   
 *   %2 = load i32, i32* %value, align 4
 *   ret i32 %2
 * }
 * 
 * -O2:
 * define dso_local i32 @main() {
 * entry:
 *   ret i32 84
 * }
 */

int main(void) {
    int value = 42;
    int *ptr = &value;
    int **pptr = &ptr;
    
    **pptr = 84;  // Double indirection to modify value
    
    return value;
}
