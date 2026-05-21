/*
 * TEST: 0.8 PIE-Compatible Test
 * LEVEL: 0 - ELF & Execution Model
 * 
 * PURPOSE:
 * Test Position Independent Executable compilation.
 * Validates that code works correctly with ASLR and position-independent code generation.
 * 
 * EXPECTED STRUCTURAL PROPERTIES:
 * - Must compile with -fPIE -pie
 * - RIP-relative addressing for global access
 * - No absolute address references
 * - GOT-based or PC-relative relocations only
 * 
 * RELOCATION EXPECTATIONS:
 * - R_X86_64_REX_GOTPCRELX or R_X86_64_PC32 for globals
 * - R_X86_64_GLOB_DAT for dynamic symbols
 * - No R_X86_64_64 (absolute) relocations
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Separate load operations for each global
 * -O1: May CSE repeated loads
 * -O2: May propagate known values, but volatility prevents full elimination
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - lea instructions with RIP-relative addressing
 * - mov with [rip + offset] for global access
 * - All addressing position-independent
 * - Binary can load at any address
 * 
 * IR-LEVEL EXPECTATIONS:
 * - @pie_global_a = dso_local global i32 15
 * - @pie_global_b = dso_local global i32 27
 * - %1 = load i32, i32* @pie_global_a
 * - %2 = load i32, i32* @pie_global_b
 * - %3 = add nsw i32 %1, %2
 * - ret i32 %3
 * 
 * COMPILATION:
 * gcc -fPIE -pie -O0 test.c -o test
 * Verify with: readelf -l test | grep INTERP
 */

int pie_global_a = 15;
int pie_global_b = 27;

int main(void) {
    return pie_global_a + pie_global_b;
}
