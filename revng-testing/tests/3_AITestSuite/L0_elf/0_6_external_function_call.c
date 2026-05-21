/*
 * TEST: 0.6 External Function Call (printf)
 * LEVEL: 0 - ELF & Execution Model
 * 
 * PURPOSE:
 * Test external function call to libc (printf).
 * Validates PLT/GOT mechanism, dynamic linking, and calling conventions.
 * 
 * EXPECTED STRUCTURAL PROPERTIES:
 * - .plt.got section with printf stub
 * - .got.plt entry for printf address
 * - R_X86_64_JUMP_SLOT relocation for printf
 * - String literal in .rodata
 * - Call instruction to printf@plt
 * 
 * RELOCATION EXPECTATIONS:
 * - R_X86_64_JUMP_SLOT for printf in .rela.plt
 * - R_X86_64_PC32 for string literal access
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Direct call to printf
 * -O1: Direct call, may optimize format string handling
 * -O2: May replace printf with puts (format string optimization)
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - lea for string address into %rdi (1st arg)
 * - call printf@plt
 * - PLT stub jumps through GOT
 * - Dynamic linker resolves on first call
 * - Return value in %eax (ignored here)
 * 
 * IR-LEVEL EXPECTATIONS:
 * - Declaration: declare i32 @printf(i8*, ...)
 * - String constant: @.str = private unnamed_addr constant [14 x i8] c"Hello, World!\0A\00"
 * - GEP to string: %1 = getelementptr inbounds [14 x i8], [14 x i8]* @.str, i64 0, i64 0
 * - Call: %2 = call i32 (i8*, ...) @printf(i8* %1)
 * - ret i32 0
 */

#include <stdio.h>

int main(void) {
    printf("Hello, World!\n");
    return 0;
}
