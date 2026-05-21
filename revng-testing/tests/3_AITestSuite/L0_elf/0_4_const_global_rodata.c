/*
 * TEST: 0.4 Const Global (.rodata)
 * LEVEL: 0 - ELF & Execution Model
 * 
 * PURPOSE:
 * Test read-only data placement in .rodata section.
 * Validates const semantics and section write-protection.
 * 
 * EXPECTED STRUCTURAL PROPERTIES:
 * - .rodata section containing 'const_value' symbol
 * - Symbol marked as read-only in section flags
 * - Load instruction but no store permitted
 * - Section mapped with R-X permissions (read, no write)
 * 
 * RELOCATION EXPECTATIONS:
 * - R_X86_64_PC32 for rodata access (PIE)
 * - May use RIP-relative addressing
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Load from rodata, compute result
 * -O1: May propagate constant through load
 * -O2: Likely full constant propagation → return 42 directly
 *      (loaded value is known at compile time)
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - RIP-relative load from .rodata
 * - Multiply by 2 (shift left or imul)
 * - Return via %eax
 * 
 * IR-LEVEL EXPECTATIONS:
 * - Global definition: @const_value = dso_local constant i32 21
 * - Load instruction: %1 = load i32, i32* @const_value
 * - Multiply: %2 = mul nsw i32 %1, 2
 * - Return: ret i32 %2
 * 
 * NOTE: At -O2, may be fully folded to: ret i32 42
 */

const int const_value = 21;

int main(void) {
    return const_value * 2;
}
