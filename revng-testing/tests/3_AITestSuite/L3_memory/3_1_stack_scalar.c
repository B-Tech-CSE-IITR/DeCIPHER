/*
 * TEST: 3.1 Stack Scalar
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test basic stack-allocated scalar variable.
 * Validates stack frame allocation and local variable access.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: Store x=42, Load x, Store y=x+8, Load y, return
 *      Total: 2 stores, 2 loads
 * -O1/-O2: May eliminate entirely with constant propagation
 * 
 * STACK OFFSET BEHAVIOR:
 * - Variable allocated on stack (negative offset from %rbp or %rsp)
 * - Typically [rbp-4] for first int, [rbp-8] for second
 * - Or [rsp+offset] with %rsp-relative addressing
 * 
 * GEP EXPECTATION IN IR:
 * - alloca instructions for stack variables
 * - No GEP needed (direct alloca pointers)
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Full stack allocation and memory operations
 * -O1: May keep in registers, eliminate loads
 * -O2: Full constant propagation → return 50 directly
 *      No stack allocation unless address taken
 * 
 * IR-LEVEL EXPECTATIONS:
 * -O0:
 * define dso_local i32 @main() {
 * entry:
 *   %x = alloca i32, align 4
 *   %y = alloca i32, align 4
 *   store i32 42, i32* %x, align 4
 *   %0 = load i32, i32* %x, align 4
 *   %add = add nsw i32 %0, 8
 *   store i32 %add, i32* %y, align 4
 *   %1 = load i32, i32* %y, align 4
 *   ret i32 %1
 * }
 * 
 * -O2:
 * define dso_local i32 @main() {
 * entry:
 *   ret i32 50
 * }
 */

int main(void) {
    int x = 42;
    int y = x + 8;
    return y;
}
