/*
 * FEATURE : Pointer arithmetic — pointer + integer, pointer difference
 * INPUTS  : idx  — argv[1][0] masked to [0, 3]  (4-element array)
 * OUTPUT  : element value XOR'd with the pointer-difference
 *
 * KLEE checks:
 *   - return-code equality for all 4 symbolic index values
 *   - GEP stride for int* must be sizeof(int) = 4 bytes
 *   - pointer + 1 advances by 4 bytes, NOT 1 byte
 *   - pointer difference recovers the original index
 *
 * Critical decompiler property:
 *   In LLVM IR, `getelementptr i32, i32* base, i64 idx` uses element-count
 *   offsets (i.e., it implicitly multiplies idx by sizeof(i32) = 4).
 *   If revng emits a byte-offset GEP (stride 1 instead of 4), the element
 *   access produces byte-level garbage and KLEE detects the divergence.
 *
 * Array contents (concrete, element-by-element to avoid memcpy):
 *   arr[0]=11  arr[1]=22  arr[2]=33  arr[3]=44
 */

static int ptr_ops(int idx)
{
    int arr[4];
    arr[0] = 11;
    arr[1] = 22;
    arr[2] = 33;
    arr[3] = 44;

    int *base = arr;
    int *p    = base + idx;    /* advances by idx * sizeof(int) bytes */
    int  val  = *p;            /* load at the computed address */
    int  diff = (int)(p - base); /* pointer difference == idx, not bytes */

    return val ^ (diff << 6);
}

int main(int argc, char **argv)
{
    /* Mask to [0, 3] — stays within the 4-element array. */
    int idx = (argc > 1) ? (int)((unsigned char)argv[1][0] & 0x03u) : 0;
    return ptr_ops(idx);
}
