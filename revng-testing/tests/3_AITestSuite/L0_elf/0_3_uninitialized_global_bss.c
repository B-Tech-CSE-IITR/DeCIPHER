/*
 * TEST: 0.3 Uninitialized Global (.bss)
 * LEVEL: 0 - ELF & Execution Model
 * 
 * PURPOSE:
 * Test uninitialized data placement in .bss section.
 * Validates zero-initialization semantics and bss section handling.
 * 
 * EXPECTED STRUCTURAL PROPERTIES:
 * - .bss section containing 'large_buffer' symbol
 * - 4096 bytes allocated but not stored in binary
 * - Runtime zero-initialization by loader
 * - Store instruction to write to buffer
 * 
 * RELOCATION EXPECTATIONS:
 * - R_X86_64_PC32 or R_X86_64_REX_GOTPCRELX for bss access (PIE)
 * - Absolute addressing at -fno-pie
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Straightforward store to computed address
 * -O1: Potential strength reduction on index calculation
 * -O2: May eliminate dead store if value never read back
 *      NOTE: volatile prevents elimination
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - Buffer address resolved via GOT or PC-relative
 * - lea for address calculation (base + offset)
 * - mov to write to computed location
 * 
 * IR-LEVEL EXPECTATIONS:
 * - Global definition: @large_buffer = dso_local global [1024 x i32] zeroinitializer
 * - GEP instruction: %1 = getelementptr inbounds [1024 x i32], [1024 x i32]* @large_buffer, i64 0, i64 42
 * - Store instruction: store i32 99, i32* %1
 * - Return: ret i32 0
 */

int large_buffer[1024];  // 4096 bytes in .bss

int main(void) {
    large_buffer[42] = 99;
    return 0;
}
