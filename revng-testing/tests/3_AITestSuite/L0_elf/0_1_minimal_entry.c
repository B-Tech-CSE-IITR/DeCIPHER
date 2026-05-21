/*
 * TEST: 0.1 Minimal Entry
 * LEVEL: 0 - ELF & Execution Model
 * 
 * PURPOSE:
 * Test the absolute minimal valid ELF executable with single-return main.
 * No globals, no external calls, pure function entry/exit semantics.
 * 
 * EXPECTED STRUCTURAL PROPERTIES:
 * - .text section with single function (main)
 * - No .data section 
 * - No .bss section
 * - No .rodata section (beyond ELF metadata)
 * - Single basic block in CFG
 * - Direct return with constant
 * 
 * RELOCATION EXPECTATIONS:
 * - No relocations required (fully position-independent at IR level)
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: Straightforward prologue/epilogue, stack frame setup
 * -O1: Minimal prologue, likely no frame pointer
 * -O2: Minimal prologue, direct return instruction
 * 
 * BINARY-LEVEL BEHAVIOR:
 * - Entry at _start -> __libc_start_main -> main
 * - Single ret instruction in main body
 * - Return value in %eax (System V ABI)
 * 
 * IR-LEVEL EXPECTATIONS:
 * - Single function definition: i32 @main()
 * - Single basic block
 * - Terminator: ret i32 42
 * - No memory operations
 * - No function calls
 */

int main(void) {
    return 42;
}
