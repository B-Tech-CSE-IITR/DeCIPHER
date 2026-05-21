/*
 * TEST: 3.6 Global Array Mutation
 * LEVEL: 3 - Memory Model (Stack/Global)
 * 
 * PURPOSE:
 * Test mutation of global array elements.
 * Validates indexed access to global memory.
 * 
 * EXPECTED LOAD/STORE COUNT:
 * -O0: 3 stores, 1 load, return
 * -O1/-O2: Must preserve stores (global side effects)
 *          May optimize load
 * 
 * STACK OFFSET BEHAVIOR:
 * - Not applicable (global array in .data section)
 * - Base address in .data
 * - Index calculations relative to global base
 * 
 * GEP EXPECTATION IN IR:
 * - Base: @global_array
 * - Access: getelementptr inbounds [5 x i32], [5 x i32]* @global_array, i64 0, i64 <index>
 * - Multiple GEP operations for different indices
 * 
 * OPTIMIZATION SENSITIVITY:
 * -O0: All stores and loads preserved
 * -O1: May optimize load, stores remain
 * -O2: Stores must remain (observable global state)
 *      May propagate known value for load
 * 
 * IR-LEVEL EXPECTATIONS:
 * @global_array = dso_local global [5 x i32] zeroinitializer, align 16
 * 
 * define dso_local i32 @main() {
 * entry:
 *   %arrayidx0 = getelementptr inbounds [5 x i32], [5 x i32]* @global_array, i64 0, i64 0
 *   store i32 11, i32* %arrayidx0, align 16
 *   
 *   %arrayidx2 = getelementptr inbounds [5 x i32], [5 x i32]* @global_array, i64 0, i64 2
 *   store i32 33, i32* %arrayidx2, align 8
 *   
 *   %arrayidx4 = getelementptr inbounds [5 x i32], [5 x i32]* @global_array, i64 0, i64 4
 *   store i32 55, i32* %arrayidx4, align 16
 *   
 *   %load = load i32, i32* %arrayidx2, align 8
 *   ret i32 %load
 * }
 * 
 * NOTE: All stores must be preserved despite only [2] being read
 */

int global_array[5];

int main(void) {
    global_array[0] = 11;
    global_array[2] = 33;
    global_array[4] = 55;
    
    return global_array[2];
}
