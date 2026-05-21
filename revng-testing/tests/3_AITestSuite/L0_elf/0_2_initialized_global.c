/*
 * TEST: 0.2 Initialized Global
 * LEVEL: 0 - ELF & Execution Model
 * 
 * PURPOSE:
 * Test initialized global variable placement in .data section.
 * Validates proper symbol resolution and data section generation.
 * 
 * EXPECTED STRUCTURAL PROPERTIES:
 * - .data section containing 'global_value' symbol
 * - Symbol table entry with STT_OBJECT type
 * - Initialized to 100 at load time
 * - Load instruction in main to read global
 * 
 * RELOCATION EXPECTATIONS:
 * - R_X86_64_PC32 or R_X86_64_REX_GOTPCRELX for global access (PIE)
 * - Absolute address reference at -fno-pie
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Direct load from memory, no optimization
 * -O1: Load hoisted if used multiple times
 * -O2: May propagate constant if global not volatile; entire computation may fold
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - Global lives at fixed offset in .data
 * - mov instruction loads from .data section
 * - Add with immediate follows
 * 
 * IR-LEVEL EXPECTATIONS:
 * - Global definition: @global_value = dso_local global i32 100
 * - Load instruction: %1 = load i32, i32* @global_value
 * - Add instruction: %2 = add nsw i32 %1, 5
 * - Return: ret i32 %2
 */

int global_value = 100;

int main(void) {
    return global_value + 5;
}
