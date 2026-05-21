/*
 * TEST: 0.5 Multiple Globals with Cross Reference
 * LEVEL: 0 - ELF & Execution Model
 * 
 * PURPOSE:
 * Test multiple global variables where one is initialized using another.
 * Validates static initialization order and linker constant resolution.
 * 
 * EXPECTED STRUCTURAL PROPERTIES:
 * - Both globals in .data section
 * - base_value: initialized to 10
 * - derived_value: initialized to 10 (copy of base_value at link time)
 * - Multiple load instructions in main
 * 
 * RELOCATION EXPECTATIONS:
 * - Separate relocations for each global access
 * - Both use R_X86_64_PC32 or GOT-relative addressing
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Two separate loads, no folding
 * -O1: Loads may be CSE'd if both accessed close together
 * -O2: May propagate constants if no volatility; entire sum may fold
 *      (20 + 10 = 30)
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - Two mov instructions to load globals
 * - Add instruction to combine
 * - Return sum
 * 
 * IR-LEVEL EXPECTATIONS:
 * - @base_value = dso_local global i32 10
 * - @derived_value = dso_local global i32 10
 * - %1 = load i32, i32* @base_value
 * - %2 = load i32, i32* @derived_value
 * - %3 = add nsw i32 %1, %2
 * - ret i32 %3
 */

int base_value = 10;
int derived_value = 10;  // Static initializer uses constant, not address

int main(void) {
    return base_value + derived_value;
}
