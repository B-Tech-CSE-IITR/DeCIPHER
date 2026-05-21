# ALU Testing Suite — Semantic Preservation Under Lifting + Optimization

## 🎯 Purpose

This test suite validates **semantic preservation** in binary decompilation, not just "does arithmetic work."

### What We're Actually Testing:
- Integer and bitwise semantics across optimization levels
- Signed vs unsigned operation preservation after lifting
- Overflow behavior and UB-based transformations
- Bit-width handling and casting semantics
- Control flow + ALU fusion patterns
- Architecture-specific x86-64 semantics

### Why This Matters for CWE Detection:
- All higher-level constructs reduce to ALU + memory
- Optimizations aggressively rewrite arithmetic
- Integer overflow, sign bugs, and UB-based transformations directly affect vulnerability detection

---

## 📁 Test Structure

### **L1_basic/** — Basic Integer Arithmetic
Foundational ALU operations. Tests ADD/SUB/MUL/DIV lowering and flag handling.

| Test | Focus | Binary/IR Concern |
|------|-------|-------------------|
| `add_int.c` | int + int | ADD vs LEA, nsw handling |
| `add_long.c` | 64-bit addition | Full register usage |
| `add_unsigned.c` | Unsigned semantics | CF flag, nuw attributes |
| `add_mixed.c` | Mixed signed/unsigned | Type promotion handling |
| `add_overflow.c` | INT_MAX + 1, carry propagation | OF flag preservation |
| `sub_signed.c` | Signed underflow | Poison value generation? |
| `sub_unsigned.c` | Unsigned wrap | CF flag handling |
| `mul_signed.c` | IMUL semantics | Sign preservation |
| `mul_unsigned.c` | MUL semantics | No sign extension |
| `mul_power2.c` | Multiplication by 2, 4, 8... | Strength reduction (MUL → SHL) |
| `div_signed.c` | IDIV, RDX:RAX | sdiv lowering |
| `div_unsigned.c` | DIV instruction | udiv lowering |
| `div_negative.c` | Negative operands | Rounding toward zero |
| `mod_signed.c` | IDIV remainder | srem, sign of result |
| `mod_unsigned.c` | DIV remainder | urem lowering |

**Compile with:** `-O0`, `-O1`, `-O2`

---

### **L2_bitwise/** — Bitwise Operations
Critical for vulnerability detection and reverse engineering patterns.

| Test | Focus | Binary/IR Concern |
|------|-------|-------------------|
| `and_mask.c` | Masking, bit extraction | AND instruction, pattern recognition |
| `or_flags.c` | Flag setting | OR instruction |
| `xor_toggle.c` | Toggle bits, XOR-zero pattern | Optimizer recognition of x^x=0 |
| `not_complement.c` | Two's complement | NOT vs XOR -1 |
| `shl_basic.c` | Left shift | SHL, strength reduction |
| `shr_logical.c` | Logical right shift | lshr, zero-fill |
| `shr_arithmetic.c` | Arithmetic right shift | ashr, sign extension |
| `shift_beyond_width.c` | Shift >= width (UB) | Hardware behavior vs optimizer |

**Key Check:** Are `ashr` vs `lshr` distinguished correctly?

---

### **L3_compare/** — Comparison & Flag-Dependent Logic
Signed/unsigned confusion is a common vulnerability source.

| Test | Focus | Binary/IR Concern |
|------|-------|-------------------|
| `eq_basic.c` | Equality (==) | CMP + SETE, ZF flag, icmp eq |
| `ne_basic.c` | Inequality (!=) | icmp ne |
| `signed_lt.c` | Signed < | CMP + SETL, SF/OF flags, icmp slt |
| `signed_gt.c` | Signed > | icmp sgt |
| `unsigned_lt.c` | Unsigned < | CMP + SETB, CF flag, icmp ult |
| `unsigned_gt.c` | Unsigned > | icmp ugt |
| `mixed_compare.c` | Mixed signed/unsigned | **CRITICAL: Type promotion detection** |

**Critical:** Ensure signedness is preserved after lifting. Many vulnerability patterns rely on signed/unsigned confusion.

---

### **L4_cast/** — Width & Casting Semantics
Very important for x86-64.

| Test | Focus | Binary/IR Concern |
|------|-------|-------------------|
| `zext_u8_u32.c` | Zero-extension 8→32 | MOVZX, zext |
| `zext_u16_u64.c` | Zero-extension 16→64 | zext to 64-bit |
| `sext_i8_i32.c` | Sign-extension 8→32 | MOVSX, sext, sign bit propagation |
| `sext_i16_i64.c` | Sign-extension 16→64 | sext to 64-bit |
| `trunc_i64_i32.c` | Truncation 64→32 | trunc, data loss |
| `trunc_i32_i16.c` | Truncation 32→16 | Width preservation |
| `implicit_zext_x64.c` | **x86-64 specific** | 32-bit write clears upper 32 bits of 64-bit register |

**Edge Case:** Implicit zero-extension of EAX into RAX must be preserved.

---

### **L5_overflow/** — Overflow Behavior (Vulnerability-Relevant)
Tests patterns used in real vulnerability detection.

| Test | Focus | Binary/IR Concern |
|------|-------|-------------------|
| `checked_overflow.c` | Manual overflow check: `(a + b < a)` | CF flag, does optimizer preserve check? |
| `unsigned_wrap.c` | Intentional wrap behavior | nuw should NOT be present |
| `signed_overflow_ub.c` | UB exploitation by optimizer | nsw attribute, does -O2 remove checks? |
| `sadd_overflow.c` | Overflow detection intrinsics | llvm.sadd.with.overflow lowering |

**Critical at -O2:** Compiler may remove overflow checks due to UB. Detection passes must account for `add nsw` and intrinsics.

---

### **L6_constfold/** — Constant Folding Stress
Ensures analysis doesn't depend on visible arithmetic surviving.

| Test | Focus | Optimization Concern |
|------|-------|---------------------|
| `const_expr.c` | Pure constant expressions | At -O2, does arithmetic vanish? |
| `mixed_const_var.c` | Partial constant folding | Algebraic simplification, strength reduction |
| `dead_arithmetic.c` | Unused computations | Dead code elimination, control flow removal |

**Test Goal:** Analysis must work even when entire ALU expressions are optimized away.

---

### **L7_pointer/** — Pointer Arithmetic
Critical for buffer overflow detection.

| Test | Focus | Binary/IR Concern |
|------|-------|-------------------|
| `ptr_base_offset.c` | Base + offset | LEA instruction, getelementptr |
| `array_indexing.c` | Array index patterns | Scale-index-base addressing, LEA with scale |
| `struct_field_access.c` | Struct member offset | getelementptr vs manual offset calculation |
| `oob_pointer_arith.c` | Out-of-bounds pointer arithmetic | Pattern detection for buffer overflows |

**Check:**
- Is GEP canonical?
- Does revng produce raw pointer arithmetic instead?

---

### **L8_bitfield/** — Bitfield & Mask-Based Patterns
Important for reverse engineering.

| Test | Focus | Pattern |
|------|-------|---------|
| `extract_bits.c` | Bit range extraction | `(x >> shift) & mask` |
| `combine_fields.c` | Bit packing | `(a << shift) \| b` |
| `packed_struct.c` | Manual struct packing | Recognizing packed data structures |

**Ensure:** Analysis recognizes bit extraction and packing idioms.

---

### **L9_branchless/** — ALU + Control Flow Fusion

| Test | Focus | Binary/IR Concern |
|------|-------|-------------------|
| `arith_in_branch.c` | Arithmetic in conditionals | Flag dependencies, branch prediction |
| `ternary_op.c` | Ternary operator `? :` | select in IR, CMOV lowering |
| `branchless_arith.c` | SETcc + arithmetic | Boolean arithmetic patterns |
| `cmov_pattern.c` | Conditional move | CMOV recognition and preservation |

**Test:** Can you detect comparison-based overflow patterns even when branchless?

---

### **L10_arch_specific/** — x86-64 Edge Cases

| Test | Focus | x86-64 Specific |
|------|-------|-----------------|
| `mix_64_32_arith.c` | 64-bit vs 32-bit mixing | Register aliasing (RAX/EAX) |
| `implicit_upper_clear.c` | **Critical** | 32-bit write clears upper 32 bits |
| `rdx_rax_div.c` | Division dependency | IDIV uses RDX:RAX as 128-bit dividend |
| `lea_patterns.c` | LEA for arithmetic | LEA used instead of ADD/MUL |

**Critical Things Many Tools Miss:**
- Implicit zero-extension on x86-64
- Arithmetic fused into addressing modes (LEA)

---

## 🔬 Cross-Cutting Validation Checklist

For each ALU test, verify:

1. ✅ **Bit Width:** Does lifted IR preserve correct bit width?
2. ✅ **Signedness:** Are signed vs unsigned ops distinguishable?
3. ✅ **Optimization Impact:** Does -O2 change semantic shape?
4. ✅ **Overflow Flags:** Are overflow flags representable?
5. ✅ **UB Exploitation:** Is UB exploited by optimizer?
6. ✅ **Comparison Canon:** Are comparisons canonical?
7. ✅ **Arithmetic Chains:** Are chains merged or split?
8. ✅ **Const Folding:** Does constant folding eliminate observable behavior?

---

## 🛠 Compilation Instructions

Each test should be compiled with multiple optimization levels:

```bash
# -O0: No optimization (baseline)
gcc -O0 -o test_O0 test.c

# -O1: Basic optimization
gcc -O1 -o test_O1 test.c

# -O2: Aggressive optimization
gcc -O2 -o test_O2 test.c
```

Target architecture: **x86-64**

No debug info: Compile **without `-g`** to simulate real-world binaries.

---

## 📊 Usage in Testing Framework

### Test Execution Pattern:

1. Compile each `.c` file at `-O0`, `-O1`, `-O2`
2. Lift binary to IR using revng
3. Run vulnerability detection passes
4. Compare semantic preservation:
   - Are operations correctly typed?
   - Are overflow patterns detected?
   - Are signedness issues caught?

### Expected Output:

Each test contains `printf()` statements for validation. Compare:
- Source execution output
- Lifted IR execution output (if possible)
- Semantic equivalence verification

---

## ⚠ Critical Findings to Report

- **Signedness Loss:** Signed ops misidentified as unsigned (or vice versa)
- **Overflow Check Removal:** Security-critical checks optimized away
- **Width Mismatch:** Operations on wrong bit widths
- **Flag Loss:** Overflow/carry flags not preserved
- **Implicit Semantics:** x86-64 implicit zero-extension not modeled
- **Pattern Misidentification:** LEA, CMOV, bit extraction not recognized

---

## 📚 References

- **CWE-190:** Integer Overflow
- **CWE-191:** Integer Underflow
- **CWE-195:** Signed to Unsigned Conversion Error
- **CWE-196:** Unsigned to Signed Conversion Error
- **CWE-197:** Numeric Truncation Error

---

## 🚀 Next Steps

After validating ALU operations:
1. Extend to **memory operations** (loads/stores)
2. Add **control flow** patterns (loops, switches)
3. Include **function call** semantics
4. Test **multi-file** and **library interactions**

---

**Test Suite Version:** 1.0  
**Target Architecture:** x86-64  
**Date:** February 2026  
**Purpose:** Semantic preservation validation for binary decompilation and vulnerability detection
