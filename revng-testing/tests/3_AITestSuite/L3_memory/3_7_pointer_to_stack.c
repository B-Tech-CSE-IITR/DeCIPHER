/*
 * TEST: 3.7 Pointer to Stack Variable
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test pointer to stack-allocated variable.
 * Validates address-of operator and indirect access through pointer.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: Direct store to x, store to ptr, load via ptr, load from x
 * -O1/-O2: May eliminate pointer indirection
 *          SROA may remove pointer entirely
 * 
 * STACK OFFSET BEHAVIOR:
 * - Variable 'x' on stack
 * - Pointer 'ptr' holds address of x
 * - Indirect store through pointer updates x
 * 
 * GEP EXPECTATION IN IR:
 * - No GEP for simple pointer (not indexing)
 * - Direct load/store through pointer
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full pointer operations preserved
 * -O1: May forward stores, optimize loads
 * -O2: SROA eliminates pointer, direct scalar operations
 *      Address-taken analysis determines optimization
 * 
 * IR-LEVEL EXPECTATIONS:
 * -O0:
 * define dso_local i32 @main() {
 * entry:
 *   %x = alloca i32, align 4
 *   %ptr = alloca i32*, align 8
 *   store i32 10, i32* %x, align 4
 *   store i32* %x, i32** %ptr, align 8
 *   %0 = load i32*, i32** %ptr, align 8
 *   store i32 20, i32* %0, align 4
 *   %1 = load i32, i32* %x, align 4
 *   ret i32 %1
 * }
 * 
 * -O2 (with SROA):
 * define dso_local i32 @main() {
 * entry:
 *   ret i32 20
 * }
 */

int main(void) {
    int x = 10;
    int *ptr = &x;
    *ptr = 20;
    return x;
}
