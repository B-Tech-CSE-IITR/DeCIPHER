/*
 * TEST: 0.7 Static Linking Compatible (Standalone)
 * LEVEL: 0 - ELF & Execution Model
 * 
 * PURPOSE:
 * Test fully standalone code with no libc dependency.
 * Can be statically linked without external dependencies.
 * Uses volatile to prevent optimization elimination.
 * 
 * EXPECTED STRUCTURAL PROPERTIES:
 * - .text section only (plus minimal metadata)
 * - .data section for global_state
 * - No .plt or .got sections
 * - No dynamic relocations
 * - No external symbol references
 * 
 * RELOCATION EXPECTATIONS:
 * - R_X86_64_PC32 for global access (PIE mode)
 * - Can compile with -static successfully
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Load, modify, store sequence preserved
 * -O1: May optimize arithmetic, but store remains
 * -O2: volatile forces memory operations to remain
 *      Cannot eliminate due to observable side effect
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - Load from global_state
 * - Add 10
 * - Store back to global_state
 * - Return modified value
 * - All operations preserved due to volatile
 * 
 * IR-LEVEL EXPECTATIONS:
 * - @global_state = dso_local global i32 0
 * - %1 = load volatile i32, i32* @global_state
 * - %2 = add nsw i32 %1, 10
 * - store volatile i32 %2, i32* @global_state
 * - ret i32 %2
 * 
 * NOTE: volatile prevents dead store elimination
 */

volatile int global_state = 0;

int main(void) {
    global_state = global_state + 10;
    return global_state;
}
