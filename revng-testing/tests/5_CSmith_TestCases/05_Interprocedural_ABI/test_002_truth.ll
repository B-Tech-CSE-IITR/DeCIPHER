; ModuleID = '/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/05_Interprocedural_ABI/test_002.c'
source_filename = "/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/05_Interprocedural_ABI/test_002.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%union.U0 = type { i64 }

@.str = private unnamed_addr constant [2 x i8] c"1\00", align 1
@g_2 = internal global i32 0, align 4
@.str.1 = private unnamed_addr constant [4 x i8] c"g_2\00", align 1
@g_3 = internal global i32 -10, align 4
@.str.2 = private unnamed_addr constant [4 x i8] c"g_3\00", align 1
@g_19 = internal global i32 1896730643, align 4
@.str.3 = private unnamed_addr constant [5 x i8] c"g_19\00", align 1
@g_23 = internal global [10 x i32] [i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1], align 16
@.str.4 = private unnamed_addr constant [8 x i8] c"g_23[i]\00", align 1
@.str.5 = private unnamed_addr constant [14 x i8] c"index = [%d]\0A\00", align 1
@g_46 = internal global i32 -6, align 4
@.str.6 = private unnamed_addr constant [5 x i8] c"g_46\00", align 1
@g_66 = internal global i32 137261269, align 4
@.str.7 = private unnamed_addr constant [5 x i8] c"g_66\00", align 1
@.str.8 = private unnamed_addr constant [8 x i8] c"g_82.f0\00", align 1
@g_102 = internal global [5 x i8] c"<<<<<", align 1
@.str.9 = private unnamed_addr constant [9 x i8] c"g_102[i]\00", align 1
@g_126 = internal global i16 18411, align 2
@.str.10 = private unnamed_addr constant [6 x i8] c"g_126\00", align 1
@g_137 = internal global [2 x [5 x [4 x i8]]] [[5 x [4 x i8]] [[4 x i8] c"HyHH", [4 x i8] c"yy\0Dy", [4 x i8] c"yHHy", [4 x i8] c"HyHH", [4 x i8] c"yy\0Dy"], [5 x [4 x i8]] [[4 x i8] c"yHHy", [4 x i8] c"HyHH", [4 x i8] c"yy\0DH", [4 x i8] c"H\0D\0DH", [4 x i8] c"\0DH\0D\0D"]], align 16
@.str.11 = private unnamed_addr constant [15 x i8] c"g_137[i][j][k]\00", align 1
@.str.12 = private unnamed_addr constant [22 x i8] c"index = [%d][%d][%d]\0A\00", align 1
@g_155 = internal global i16 1, align 2
@.str.13 = private unnamed_addr constant [6 x i8] c"g_155\00", align 1
@g_169 = internal global [8 x i32] [i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1], align 16
@.str.14 = private unnamed_addr constant [9 x i8] c"g_169[i]\00", align 1
@g_171 = internal global i16 -20366, align 2
@.str.15 = private unnamed_addr constant [6 x i8] c"g_171\00", align 1
@g_207 = internal global i32 0, align 4
@.str.16 = private unnamed_addr constant [6 x i8] c"g_207\00", align 1
@g_211 = internal global i32 -1079394864, align 4
@.str.17 = private unnamed_addr constant [6 x i8] c"g_211\00", align 1
@g_225 = internal global i8 1, align 1
@.str.18 = private unnamed_addr constant [6 x i8] c"g_225\00", align 1
@g_231 = internal global i32 3, align 4
@.str.19 = private unnamed_addr constant [6 x i8] c"g_231\00", align 1
@g_247 = internal global i64 2743775260374897353, align 8
@.str.20 = private unnamed_addr constant [6 x i8] c"g_247\00", align 1
@.str.21 = private unnamed_addr constant [9 x i8] c"g_249.f0\00", align 1
@.str.22 = private unnamed_addr constant [9 x i8] c"g_252.f0\00", align 1
@g_273 = internal global i32 616017576, align 4
@.str.23 = private unnamed_addr constant [6 x i8] c"g_273\00", align 1
@g_313 = internal global i32 433412461, align 4
@.str.24 = private unnamed_addr constant [6 x i8] c"g_313\00", align 1
@g_316 = internal global i8 -5, align 1
@.str.25 = private unnamed_addr constant [6 x i8] c"g_316\00", align 1
@.str.26 = private unnamed_addr constant [15 x i8] c"g_321[i][j].f0\00", align 1
@.str.27 = private unnamed_addr constant [18 x i8] c"index = [%d][%d]\0A\00", align 1
@g_348 = internal global i32 1, align 4
@.str.28 = private unnamed_addr constant [6 x i8] c"g_348\00", align 1
@.str.29 = private unnamed_addr constant [9 x i8] c"g_359.f0\00", align 1
@g_371 = internal global i8 95, align 1
@.str.30 = private unnamed_addr constant [6 x i8] c"g_371\00", align 1
@g_434 = internal global [3 x i16] [i16 -918, i16 -918, i16 -918], align 2
@.str.31 = private unnamed_addr constant [9 x i8] c"g_434[i]\00", align 1
@g_542 = internal global i16 2, align 2
@.str.32 = private unnamed_addr constant [6 x i8] c"g_542\00", align 1
@g_563 = internal global [2 x i16] [i16 1, i16 1], align 2
@.str.33 = private unnamed_addr constant [9 x i8] c"g_563[i]\00", align 1
@g_575 = internal global i32 -887057468, align 4
@.str.34 = private unnamed_addr constant [6 x i8] c"g_575\00", align 1
@g_577 = internal global i32 -1123221371, align 4
@.str.35 = private unnamed_addr constant [6 x i8] c"g_577\00", align 1
@g_579 = internal global i32 -6, align 4
@.str.36 = private unnamed_addr constant [6 x i8] c"g_579\00", align 1
@g_581 = internal global i32 0, align 4
@.str.37 = private unnamed_addr constant [6 x i8] c"g_581\00", align 1
@.str.38 = private unnamed_addr constant [9 x i8] c"g_589.f0\00", align 1
@.str.39 = private unnamed_addr constant [9 x i8] c"g_591.f0\00", align 1
@.str.40 = private unnamed_addr constant [9 x i8] c"g_593.f0\00", align 1
@.str.41 = private unnamed_addr constant [9 x i8] c"g_595.f0\00", align 1
@.str.42 = private unnamed_addr constant [18 x i8] c"g_596[i][j][k].f0\00", align 1
@.str.43 = private unnamed_addr constant [9 x i8] c"g_597.f0\00", align 1
@.str.44 = private unnamed_addr constant [9 x i8] c"g_598.f0\00", align 1
@.str.45 = private unnamed_addr constant [6 x i8] c"g_611\00", align 1
@.str.46 = private unnamed_addr constant [9 x i8] c"g_674.f0\00", align 1
@g_721 = internal global i16 1, align 2
@.str.47 = private unnamed_addr constant [6 x i8] c"g_721\00", align 1
@g_749 = internal global i32 -5, align 4
@.str.48 = private unnamed_addr constant [6 x i8] c"g_749\00", align 1
@g_764 = internal global i64 -1, align 8
@.str.49 = private unnamed_addr constant [6 x i8] c"g_764\00", align 1
@.str.50 = private unnamed_addr constant [15 x i8] c"g_783[i][j].f0\00", align 1
@.str.51 = private unnamed_addr constant [6 x i8] c"g_849\00", align 1
@g_1001 = internal global i32 438287685, align 4
@.str.52 = private unnamed_addr constant [7 x i8] c"g_1001\00", align 1
@g_1092 = internal global [10 x [6 x [1 x i32]]] [[6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]], [6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]], [6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]], [6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]], [6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]], [6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]], [6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]], [6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]], [6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]], [6 x [1 x i32]] [[1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1], [1 x i32] [i32 1]]], align 16
@.str.53 = private unnamed_addr constant [16 x i8] c"g_1092[i][j][k]\00", align 1
@g_1100 = internal global i32 -843626674, align 4
@.str.54 = private unnamed_addr constant [7 x i8] c"g_1100\00", align 1
@g_1164 = internal global i32 34977549, align 4
@.str.55 = private unnamed_addr constant [7 x i8] c"g_1164\00", align 1
@g_1361 = internal global i64 0, align 8
@.str.56 = private unnamed_addr constant [7 x i8] c"g_1361\00", align 1
@.str.57 = private unnamed_addr constant [10 x i8] c"g_1406.f0\00", align 1
@.str.58 = private unnamed_addr constant [10 x i8] c"g_1476.f0\00", align 1
@g_1601 = internal global i64 0, align 8
@.str.59 = private unnamed_addr constant [7 x i8] c"g_1601\00", align 1
@g_1677 = internal global i64 -5, align 8
@.str.60 = private unnamed_addr constant [7 x i8] c"g_1677\00", align 1
@g_1704 = internal global i32 -1, align 4
@.str.61 = private unnamed_addr constant [7 x i8] c"g_1704\00", align 1
@.str.62 = private unnamed_addr constant [7 x i8] c"g_1782\00", align 1
@.str.63 = private unnamed_addr constant [13 x i8] c"g_1846[i].f0\00", align 1
@.str.64 = private unnamed_addr constant [19 x i8] c"g_2092[i][j][k].f0\00", align 1
@g_2120 = internal global [7 x [6 x i16]] [[6 x i16] [i16 730, i16 -30121, i16 -30121, i16 730, i16 -30121, i16 -30121], [6 x i16] [i16 730, i16 -30121, i16 -30121, i16 730, i16 -30121, i16 -30121], [6 x i16] [i16 730, i16 -30121, i16 -30121, i16 730, i16 -30121, i16 -30121], [6 x i16] [i16 730, i16 -30121, i16 -30121, i16 730, i16 -30121, i16 -30121], [6 x i16] [i16 730, i16 -30121, i16 -30121, i16 730, i16 -30121, i16 -30121], [6 x i16] [i16 730, i16 -30121, i16 -30121, i16 730, i16 -30121, i16 -30121], [6 x i16] [i16 730, i16 -30121, i16 -30121, i16 730, i16 -30121, i16 -30121]], align 16
@.str.65 = private unnamed_addr constant [13 x i8] c"g_2120[i][j]\00", align 1
@g_2124 = internal global [3 x i64] [i64 7902056573068028201, i64 7902056573068028201, i64 7902056573068028201], align 16
@.str.66 = private unnamed_addr constant [10 x i8] c"g_2124[i]\00", align 1
@.str.67 = private unnamed_addr constant [10 x i8] c"g_2128.f0\00", align 1
@.str.68 = private unnamed_addr constant [13 x i8] c"g_2255[i].f0\00", align 1
@.str.69 = private unnamed_addr constant [16 x i8] c"g_2332[i][j].f0\00", align 1
@.str.70 = private unnamed_addr constant [10 x i8] c"g_2333.f0\00", align 1
@.str.71 = private unnamed_addr constant [13 x i8] c"g_2334[i].f0\00", align 1
@.str.72 = private unnamed_addr constant [10 x i8] c"g_2335.f0\00", align 1
@g_2341 = internal global i64 0, align 8
@.str.73 = private unnamed_addr constant [7 x i8] c"g_2341\00", align 1
@g_2342 = internal global i64 7, align 8
@.str.74 = private unnamed_addr constant [7 x i8] c"g_2342\00", align 1
@g_2524 = internal global i16 3, align 2
@.str.75 = private unnamed_addr constant [7 x i8] c"g_2524\00", align 1
@g_2548 = internal global i8 7, align 1
@.str.76 = private unnamed_addr constant [7 x i8] c"g_2548\00", align 1
@g_2590 = internal global i8 4, align 1
@.str.77 = private unnamed_addr constant [7 x i8] c"g_2590\00", align 1
@.str.78 = private unnamed_addr constant [10 x i8] c"g_2596.f0\00", align 1
@.str.79 = private unnamed_addr constant [13 x i8] c"g_2598[i].f0\00", align 1
@g_2751 = internal constant [5 x [1 x [8 x i32]]] [[1 x [8 x i32]] [[8 x i32] [i32 1879906828, i32 1879906828, i32 1157380082, i32 1879906828, i32 1879906828, i32 1157380082, i32 1879906828, i32 1879906828]], [1 x [8 x i32]] [[8 x i32] [i32 4, i32 1879906828, i32 4, i32 4, i32 1879906828, i32 4, i32 4, i32 4]], [1 x [8 x i32]] [[8 x i32] [i32 4, i32 1157380082, i32 1157380082, i32 4, i32 1157380082, i32 1157380082, i32 4, i32 1157380082]], [1 x [8 x i32]] [[8 x i32] [i32 4, i32 4, i32 1879906828, i32 4, i32 4, i32 1879906828, i32 4, i32 4]], [1 x [8 x i32]] [[8 x i32] [i32 1157380082, i32 4, i32 1157380082, i32 1157380082, i32 4, i32 1157380082, i32 1157380082, i32 4]]], align 16
@.str.80 = private unnamed_addr constant [16 x i8] c"g_2751[i][j][k]\00", align 1
@g_2837 = internal global [3 x [5 x [3 x i16]]] [[5 x [3 x i16]] [[3 x i16] [i16 1, i16 -21460, i16 -3], [3 x i16] [i16 9, i16 0, i16 15116], [3 x i16] [i16 15116, i16 -3, i16 -31982], [3 x i16] [i16 -21460, i16 -13833, i16 -25182], [3 x i16] [i16 15116, i16 -8421, i16 -28464]], [5 x [3 x i16]] [[3 x i16] [i16 9, i16 9, i16 -18165], [3 x i16] [i16 1, i16 9, i16 0], [3 x i16] [i16 -3, i16 -8421, i16 9], [3 x i16] [i16 -20240, i16 -13833, i16 0], [3 x i16] [i16 -28464, i16 -3, i16 9]], [5 x [3 x i16]] [[3 x i16] [i16 1, i16 0, i16 0], [3 x i16] [i16 -31959, i16 -21460, i16 -18165], [3 x i16] [i16 -31959, i16 -18165, i16 -28464], [3 x i16] [i16 1, i16 1, i16 -25182], [3 x i16] [i16 -28464, i16 -20240, i16 -31982]]], align 16
@.str.81 = private unnamed_addr constant [16 x i8] c"g_2837[i][j][k]\00", align 1
@.str.82 = private unnamed_addr constant [13 x i8] c"g_3052[i].f0\00", align 1
@g_3099 = internal global [3 x i32] zeroinitializer, align 4
@.str.83 = private unnamed_addr constant [10 x i8] c"g_3099[i]\00", align 1
@g_3100 = internal global i8 -47, align 1
@.str.84 = private unnamed_addr constant [7 x i8] c"g_3100\00", align 1
@g_3215 = internal global i8 68, align 1
@.str.85 = private unnamed_addr constant [7 x i8] c"g_3215\00", align 1
@.str.86 = private unnamed_addr constant [16 x i8] c"g_3233[i][j].f0\00", align 1
@.str.87 = private unnamed_addr constant [7 x i8] c"g_3294\00", align 1
@g_3335 = internal global i16 -18098, align 2
@.str.88 = private unnamed_addr constant [7 x i8] c"g_3335\00", align 1
@g_3479 = internal global i32 -2, align 4
@.str.89 = private unnamed_addr constant [7 x i8] c"g_3479\00", align 1
@g_3480 = internal global i32 -3, align 4
@.str.90 = private unnamed_addr constant [7 x i8] c"g_3480\00", align 1
@g_3568 = internal global i64 -2887628517348222569, align 8
@.str.91 = private unnamed_addr constant [7 x i8] c"g_3568\00", align 1
@.str.92 = private unnamed_addr constant [10 x i8] c"g_3598.f0\00", align 1
@.str.93 = private unnamed_addr constant [10 x i8] c"g_3613.f0\00", align 1
@crc32_context = internal global i32 -1, align 4
@crc32_tab = internal global [256 x i32] zeroinitializer, align 16
@g_22 = internal global ptr getelementptr (i8, ptr @g_23, i64 28), align 8
@__const.func_24.l_3641 = private unnamed_addr constant [10 x [9 x i32]] [[9 x i32] [i32 8, i32 0, i32 1388845122, i32 -123649810, i32 -441241711, i32 709139603, i32 1, i32 1, i32 1465401484], [9 x i32] [i32 8, i32 1388845122, i32 1878872214, i32 0, i32 -2067246670, i32 -2067246670, i32 0, i32 1878872214, i32 1388845122], [9 x i32] [i32 0, i32 1887472879, i32 1878872214, i32 0, i32 7, i32 0, i32 -441241711, i32 1541192056, i32 -1448048953], [9 x i32] [i32 -6, i32 -2067246670, i32 1388845122, i32 1541192056, i32 1, i32 -1986192215, i32 -1, i32 0, i32 1541192056], [9 x i32] [i32 -1610840465, i32 1887472879, i32 -123649810, i32 1, i32 1, i32 -123649810, i32 1887472879, i32 -1610840465, i32 1], [9 x i32] [i32 -1610840465, i32 1388845122, i32 1, i32 -123649810, i32 -7, i32 8, i32 6, i32 1, i32 1465401484], [9 x i32] [i32 -6, i32 0, i32 -1448048953, i32 6, i32 -2067246670, i32 8, i32 1, i32 -1448048953, i32 1], [9 x i32] [i32 0, i32 -9, i32 1, i32 1, i32 -9, i32 0, i32 -7, i32 -1448048953, i32 1541192056], [9 x i32] [i32 8, i32 -2067246670, i32 6, i32 -1448048953, i32 0, i32 -6, i32 -1, i32 1, i32 -1448048953], [9 x i32] [i32 8, i32 -7, i32 -123649810, i32 1, i32 1388845122, i32 -1610840465, i32 -7, i32 -1610840465, i32 1388845122]], align 16
@__const.func_24.l_3646 = private unnamed_addr constant [10 x [10 x [2 x ptr]]] [[10 x [2 x ptr]] [[2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124]], [10 x [2 x ptr]] [[2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568]], [10 x [2 x ptr]] [[2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568]], [10 x [2 x ptr]] [[2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124]], [10 x [2 x ptr]] [[2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568]], [10 x [2 x ptr]] [[2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568]], [10 x [2 x ptr]] [[2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124]], [10 x [2 x ptr]] [[2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568]], [10 x [2 x ptr]] [[2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568]], [10 x [2 x ptr]] [[2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_3568], [2 x ptr] [ptr @g_2341, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 8), ptr @g_2124], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_3568], [2 x ptr] [ptr @g_3568, ptr @g_3568], [2 x ptr] [ptr getelementptr (i8, ptr @g_2124, i64 16), ptr @g_2124], [2 x ptr] [ptr @g_3568, ptr @g_2124], [2 x ptr] [ptr @g_2341, ptr @g_2124], [2 x ptr] [ptr @g_3568, ptr getelementptr (i8, ptr @g_2124, i64 8)]]], align 16
@__const.func_24.l_3647 = private unnamed_addr constant [6 x i32] [i32 -7, i32 -7, i32 -1, i32 -7, i32 -7, i32 -1], align 16
@g_322 = internal global ptr @g_323, align 8
@g_798 = internal global ptr @g_136, align 8
@g_2702 = internal global [9 x [9 x ptr]] [[9 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_2548, ptr @g_2548, ptr @g_2548, ptr @g_2590], [9 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_2548, ptr @g_2548, ptr @g_2548, ptr @g_2590], [9 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_2548, ptr @g_2548, ptr @g_2548, ptr @g_2590], [9 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_2548, ptr @g_2548, ptr @g_2548, ptr @g_2590], [9 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_2548, ptr @g_2548, ptr @g_2548, ptr @g_2590], [9 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_2548, ptr @g_2548, ptr @g_2548, ptr @g_2590], [9 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_2548, ptr @g_2548, ptr @g_2548, ptr @g_2590], [9 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_2548, ptr @g_2548, ptr @g_2548, ptr @g_2590], [9 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_2548, ptr @g_2548, ptr @g_2548, ptr @g_2590]], align 16
@g_1939 = internal global ptr null, align 8
@g_2600 = internal global ptr @g_150, align 8
@g_1936 = internal global ptr @g_1937, align 8
@g_3657 = internal global ptr null, align 8
@g_931 = internal global ptr @g_477, align 8
@__const.func_24.l_3674 = private unnamed_addr constant [7 x [4 x i32]] [[4 x i32] [i32 -1, i32 387102304, i32 387102304, i32 -1], [4 x i32] [i32 387102304, i32 -1, i32 -2091026348, i32 1119021617], [4 x i32] [i32 387102304, i32 -2091026348, i32 387102304, i32 0], [4 x i32] [i32 -1, i32 1119021617, i32 0, i32 0], [4 x i32] [i32 -2091026348, i32 -2091026348, i32 291298739, i32 1119021617], [4 x i32] [i32 1119021617, i32 -1, i32 291298739, i32 -1], [4 x i32] [i32 -2091026348, i32 387102304, i32 0, i32 291298739]], align 16
@g_1204 = internal global ptr @g_247, align 8
@g_1257 = internal global ptr @g_1204, align 8
@g_2738 = internal global ptr @g_2739, align 8
@g_848 = internal global ptr @g_849, align 8
@g_323 = internal global ptr null, align 8
@g_136 = internal global ptr getelementptr (i8, ptr @g_137, i64 24), align 8
@g_2740 = internal global ptr @g_247, align 8
@__const.func_44.l_3275 = private unnamed_addr constant [8 x i64] [i64 7364608826982659851, i64 7364608826982659851, i64 7364608826982659851, i64 7364608826982659851, i64 7364608826982659851, i64 7364608826982659851, i64 7364608826982659851, i64 7364608826982659851], align 16
@g_1938 = internal global ptr @g_1939, align 8
@g_151 = internal global ptr @g_126, align 8
@g_2300 = internal global ptr @g_2301, align 8
@__const.func_44.l_3639 = private unnamed_addr constant [10 x [3 x [8 x i16]]] [[3 x [8 x i16]] [[8 x i16] [i16 1, i16 -4507, i16 -6, i16 -17715, i16 -8, i16 1, i16 0, i16 0], [8 x i16] [i16 -22250, i16 -5512, i16 14013, i16 -8, i16 -8, i16 14013, i16 -5512, i16 -22250], [8 x i16] [i16 1, i16 -22250, i16 5, i16 0, i16 -4507, i16 -5512, i16 -6, i16 7465]], [3 x [8 x i16]] [[8 x i16] [i16 28105, i16 -1, i16 1, i16 -5512, i16 0, i16 -5512, i16 1, i16 -1], [8 x i16] [i16 1, i16 -22250, i16 7465, i16 -20551, i16 1, i16 14013, i16 -4507, i16 1], [8 x i16] [i16 -1, i16 -5512, i16 -8, i16 -4507, i16 1, i16 1, i16 -4507, i16 -8]], [3 x [8 x i16]] [[8 x i16] [i16 -4507, i16 -4507, i16 7465, i16 14013, i16 -17715, i16 5, i16 1, i16 28105], [8 x i16] [i16 -17715, i16 5, i16 1, i16 28105, i16 -6, i16 -8, i16 -6, i16 28105], [8 x i16] [i16 5, i16 7465, i16 5, i16 14013, i16 0, i16 -1, i16 -5512, i16 -8]], [3 x [8 x i16]] [[8 x i16] [i16 -20551, i16 1, i16 14013, i16 -4507, i16 1, i16 0, i16 0, i16 1], [8 x i16] [i16 -20551, i16 -6, i16 -6, i16 -20551, i16 0, i16 -4507, i16 28105, i16 -1], [8 x i16] [i16 5, i16 0, i16 -4507, i16 -5512, i16 -6, i16 7465, i16 -1, i16 7465]], [3 x [8 x i16]] [[8 x i16] [i16 -17715, i16 0, i16 28105, i16 0, i16 -17715, i16 -4507, i16 -20551, i16 -22250], [8 x i16] [i16 -4507, i16 -6, i16 -17715, i16 -8, i16 1, i16 0, i16 0, i16 0], [8 x i16] [i16 -1, i16 1, i16 -17715, i16 -17715, i16 1, i16 -1, i16 -20551, i16 1]], [3 x [8 x i16]] [[8 x i16] [i16 1, i16 7465, i16 28105, i16 -22250, i16 0, i16 -8, i16 -1, i16 -4507], [8 x i16] [i16 28105, i16 5, i16 -4507, i16 -22250, i16 -4507, i16 5, i16 28105, i16 1], [8 x i16] [i16 1, i16 -4507, i16 1, i16 5, i16 -17715, i16 14013, i16 7465, i16 -4507]], [3 x [8 x i16]] [[8 x i16] [i16 -20551, i16 -1, i16 1, i16 -17715, i16 -17715, i16 1, i16 -1, i16 -20551], [8 x i16] [i16 -6, i16 -20551, i16 0, i16 -4507, i16 28105, i16 -1, i16 1, i16 -5512], [8 x i16] [i16 -22250, i16 0, i16 -8, i16 -1, i16 -4507, i16 -1, i16 -8, i16 0]], [3 x [8 x i16]] [[8 x i16] [i16 14013, i16 -20551, i16 -5512, i16 1, i16 -6, i16 1, i16 28105, i16 -8], [8 x i16] [i16 0, i16 -1, i16 -17715, i16 28105, i16 14013, i16 14013, i16 28105, i16 -17715], [8 x i16] [i16 28105, i16 28105, i16 -5512, i16 1, i16 5, i16 0, i16 -8, i16 -22250]], [3 x [8 x i16]] [[8 x i16] [i16 5, i16 0, i16 -8, i16 -22250, i16 1, i16 -17715, i16 1, i16 -22250], [8 x i16] [i16 0, i16 -5512, i16 0, i16 1, i16 7465, i16 0, i16 -1, i16 -17715], [8 x i16] [i16 1, i16 -6, i16 1, i16 28105, i16 -8, i16 7465, i16 7465, i16 -8]], [3 x [8 x i16]] [[8 x i16] [i16 1, i16 1, i16 1, i16 1, i16 7465, i16 28105, i16 -22250, i16 0], [8 x i16] [i16 0, i16 -4507, i16 28105, i16 -1, i16 1, i16 -5512, i16 0, i16 -5512], [8 x i16] [i16 5, i16 -4507, i16 -22250, i16 -4507, i16 5, i16 28105, i16 1, i16 -20551]]], align 16
@constinit = private global [6 x ptr] [ptr getelementptr (i8, ptr @g_169, i64 4), ptr null, ptr @g_66, ptr @g_348, ptr @g_211, ptr @g_3], align 8
@constinit.94 = private global [6 x ptr] [ptr @g_348, ptr @g_273, ptr @g_211, ptr getelementptr (i8, ptr @g_169, i64 12), ptr @g_46, ptr @g_46], align 8
@constinit.95 = private global [6 x ptr] [ptr @g_66, ptr getelementptr (i8, ptr @g_169, i64 28), ptr @g_348, ptr @g_211, ptr @g_211, ptr getelementptr (i8, ptr @g_169, i64 4)], align 8
@constinit.96 = private global [6 x ptr] [ptr null, ptr @g_46, ptr @g_348, ptr @g_348, ptr @g_211, ptr @g_66], align 8
@constinit.97 = private global [6 x ptr] [ptr @g_66, ptr @g_66, ptr @g_348, ptr getelementptr (i8, ptr @g_169, i64 12), ptr @g_66, ptr @g_211], align 8
@constinit.98 = private global [6 x ptr] [ptr @g_3, ptr @g_348, ptr @g_3, ptr @g_46, ptr getelementptr (i8, ptr @g_169, i64 24), ptr @g_273], align 8
@constinit.99 = private global [6 x ptr] [ptr @g_273, ptr getelementptr (i8, ptr @g_169, i64 24), ptr @g_348, ptr @g_211, ptr @g_211, ptr @g_46], align 8
@constinit.100 = private global [6 x ptr] [ptr @g_46, ptr @g_348, ptr @g_348, ptr @g_273, ptr @g_348, ptr @g_348], align 8
@constinit.101 = private global [6 x ptr] [ptr getelementptr (i8, ptr @g_169, i64 20), ptr null, ptr @g_46, ptr @g_348, ptr @g_66, ptr @g_273], align 8
@constinit.102 = private global [6 x ptr] [ptr @g_3, ptr null, ptr @g_348, ptr @g_46, ptr @g_3, ptr null], align 8
@constinit.103 = private global [6 x ptr] [ptr @g_273, ptr null, ptr @g_273, ptr @g_46, ptr @g_66, ptr @g_273], align 8
@constinit.104 = private global [6 x ptr] [ptr @g_46, ptr getelementptr (i8, ptr @g_169, i64 12), ptr @g_273, ptr @g_273, ptr getelementptr (i8, ptr @g_169, i64 12), ptr @g_46], align 8
@constinit.105 = private global [6 x ptr] [ptr getelementptr (i8, ptr @g_169, i64 20), ptr @g_348, ptr getelementptr (i8, ptr @g_169, i64 12), ptr @g_348, ptr @g_66, ptr null], align 8
@g_215 = internal global [8 x [2 x [3 x ptr]]] [[2 x [3 x ptr]] [[3 x ptr] [ptr @g_66, ptr getelementptr (i8, ptr @g_169, i64 24), ptr null], [3 x ptr] [ptr null, ptr getelementptr (i8, ptr @g_169, i64 24), ptr @g_66]], [2 x [3 x ptr]] [[3 x ptr] [ptr getelementptr (i8, ptr @g_169, i64 24), ptr @g_169, ptr @g_169], [3 x ptr] [ptr null, ptr null, ptr @g_66]], [2 x [3 x ptr]] [[3 x ptr] [ptr @g_66, ptr null, ptr null], [3 x ptr] [ptr @g_66, ptr @g_66, ptr getelementptr (i8, ptr @g_169, i64 24)]], [2 x [3 x ptr]] [[3 x ptr] [ptr null, ptr @g_3, ptr null], [3 x ptr] [ptr getelementptr (i8, ptr @g_169, i64 24), ptr @g_66, ptr @g_66]], [2 x [3 x ptr]] [[3 x ptr] [ptr null, ptr null, ptr @g_66], [3 x ptr] [ptr @g_66, ptr null, ptr null]], [2 x [3 x ptr]] [[3 x ptr] [ptr @g_169, ptr @g_169, ptr getelementptr (i8, ptr @g_169, i64 24)], [3 x ptr] [ptr @g_66, ptr getelementptr (i8, ptr @g_169, i64 24), ptr null]], [2 x [3 x ptr]] [[3 x ptr] [ptr null, ptr getelementptr (i8, ptr @g_169, i64 24), ptr @g_66], [3 x ptr] [ptr getelementptr (i8, ptr @g_169, i64 24), ptr @g_169, ptr @g_169]], [2 x [3 x ptr]] [[3 x ptr] [ptr null, ptr null, ptr @g_66], [3 x ptr] [ptr @g_66, ptr null, ptr null]]], align 16
@g_1043 = internal global ptr getelementptr (i8, ptr @g_215, i64 136), align 8
@__const.func_44.l_3230 = private unnamed_addr constant [6 x ptr] [ptr @g_1043, ptr @g_1043, ptr @g_1043, ptr @g_1043, ptr @g_1043, ptr @g_1043], align 16
@g_847 = internal global ptr @g_848, align 8
@g_3228 = internal global ptr @g_3229, align 8
@g_2692 = internal global ptr @g_2693, align 8
@g_1047 = internal global ptr @g_1043, align 8
@g_797 = internal global ptr @g_798, align 8
@g_1239 = internal global ptr @g_150, align 8
@g_1749 = internal global ptr @g_1470, align 8
@__const.func_44.l_3289 = private unnamed_addr constant [4 x [1 x [10 x i32]]] [[1 x [10 x i32]] [[10 x i32] [i32 7, i32 -1842503518, i32 7, i32 1480205712, i32 -1842503518, i32 4, i32 4, i32 -1842503518, i32 1480205712, i32 7]], [1 x [10 x i32]] [[10 x i32] [i32 -974097137, i32 -974097137, i32 -669680265, i32 -1842503518, i32 1855450742, i32 -669680265, i32 1855450742, i32 -1842503518, i32 -669680265, i32 -974097137]], [1 x [10 x i32]] [[10 x i32] [i32 1855450742, i32 4, i32 7, i32 1855450742, i32 1480205712, i32 1480205712, i32 1855450742, i32 7, i32 4, i32 1855450742]], [1 x [10 x i32]] [[10 x i32] [i32 7, i32 -974097137, i32 4, i32 1480205712, i32 -974097137, i32 1480205712, i32 4, i32 -974097137, i32 7, i32 7]]], align 16
@g_1684 = internal global ptr null, align 8
@g_1695 = internal global ptr @g_1601, align 8
@g_2746 = internal global ptr @g_2747, align 8
@g_2093 = internal global ptr @g_1204, align 8
@g_1470 = internal global ptr @g_1100, align 8
@g_150 = internal global ptr @g_151, align 8
@__const.func_44.l_3376 = private unnamed_addr constant [3 x [7 x i32]] [[7 x i32] [i32 -3, i32 -1, i32 -3, i32 1, i32 1, i32 -3, i32 -1], [7 x i32] [i32 8, i32 3, i32 0, i32 0, i32 3, i32 8, i32 3], [7 x i32] [i32 -3, i32 1, i32 1, i32 -3, i32 -1, i32 -3, i32 1]], align 16
@g_1694 = internal global [8 x ptr] [ptr @g_1695, ptr @g_1695, ptr null, ptr @g_1695, ptr @g_1695, ptr null, ptr @g_1695, ptr @g_1695], align 16
@g_1256 = internal global ptr @g_1257, align 8
@__const.func_44.l_3490 = private unnamed_addr constant [3 x [8 x [2 x ptr]]] [[8 x [2 x ptr]] [[2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr @g_1256], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr @g_1256], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr @g_1256]], [8 x [2 x ptr]] [[2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr @g_1256], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr @g_1256], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr null]], [8 x [2 x ptr]] [[2 x ptr] [ptr @g_1256, ptr @g_1256], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr @g_1256], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr null], [2 x ptr] [ptr @g_1256, ptr @g_1256], [2 x ptr] [ptr @g_1256, ptr null]]], align 16
@__const.func_44.l_3554 = private unnamed_addr constant [7 x i64] [i64 5801341251833266848, i64 5801341251833266848, i64 5801341251833266848, i64 5801341251833266848, i64 5801341251833266848, i64 5801341251833266848, i64 5801341251833266848], align 16
@__const.func_44.l_3579 = private unnamed_addr constant [1 x [4 x i32]] [[4 x i32] [i32 1893187751, i32 1893187751, i32 1893187751, i32 1893187751]], align 16
@g_2810 = internal global ptr @g_2811, align 8
@__const.func_44.l_3469 = private unnamed_addr constant [8 x i32] [i32 -2062020797, i32 -2062020797, i32 -2062020797, i32 -2062020797, i32 -2062020797, i32 -2062020797, i32 -2062020797, i32 -2062020797], align 16
@__const.func_44.l_3478 = private unnamed_addr constant [9 x [10 x [2 x i32]]] [[10 x [2 x i32]] [[2 x i32] [i32 -5, i32 1308716424], [2 x i32] [i32 1577039235, i32 -8], [2 x i32] [i32 1308716424, i32 1773210326], [2 x i32] [i32 -925548026, i32 1577039235], [2 x i32] [i32 -1265350772, i32 405448007], [2 x i32] [i32 405448007, i32 0], [2 x i32] [i32 25743324, i32 1], [2 x i32] [i32 1, i32 -925548026], [2 x i32] [i32 -1, i32 395576917], [2 x i32] [i32 1773210326, i32 395576917]], [10 x [2 x i32]] [[2 x i32] [i32 -1, i32 -925548026], [2 x i32] [i32 1, i32 1], [2 x i32] [i32 25743324, i32 0], [2 x i32] [i32 405448007, i32 405448007], [2 x i32] [i32 -8, i32 395576917], [2 x i32] [i32 -1265350772, i32 0], [2 x i32] [i32 1773210326, i32 163862344], [2 x i32] [i32 395576917, i32 1773210326], [2 x i32] [i32 1904682234, i32 1], [2 x i32] [i32 1904682234, i32 1773210326]], [10 x [2 x i32]] [[2 x i32] [i32 395576917, i32 163862344], [2 x i32] [i32 1773210326, i32 0], [2 x i32] [i32 -1265350772, i32 395576917], [2 x i32] [i32 -8, i32 -5], [2 x i32] [i32 -5, i32 405448007], [2 x i32] [i32 -925548026, i32 -1316934777], [2 x i32] [i32 -1995479258, i32 -1265350772], [2 x i32] [i32 25743324, i32 1], [2 x i32] [i32 0, i32 1], [2 x i32] [i32 25743324, i32 -1265350772]], [10 x [2 x i32]] [[2 x i32] [i32 -1995479258, i32 -1316934777], [2 x i32] [i32 -925548026, i32 405448007], [2 x i32] [i32 -5, i32 -5], [2 x i32] [i32 -8, i32 395576917], [2 x i32] [i32 -1265350772, i32 0], [2 x i32] [i32 1773210326, i32 163862344], [2 x i32] [i32 395576917, i32 1773210326], [2 x i32] [i32 1904682234, i32 1], [2 x i32] [i32 1904682234, i32 1773210326], [2 x i32] [i32 395576917, i32 163862344]], [10 x [2 x i32]] [[2 x i32] [i32 1773210326, i32 0], [2 x i32] [i32 -1265350772, i32 395576917], [2 x i32] [i32 -8, i32 -5], [2 x i32] [i32 -5, i32 405448007], [2 x i32] [i32 -925548026, i32 -1316934777], [2 x i32] [i32 -1995479258, i32 -1265350772], [2 x i32] [i32 25743324, i32 1], [2 x i32] [i32 0, i32 1], [2 x i32] [i32 25743324, i32 -1265350772], [2 x i32] [i32 -1995479258, i32 -1316934777]], [10 x [2 x i32]] [[2 x i32] [i32 -925548026, i32 405448007], [2 x i32] [i32 -5, i32 -5], [2 x i32] [i32 -8, i32 395576917], [2 x i32] [i32 -1265350772, i32 0], [2 x i32] [i32 1773210326, i32 163862344], [2 x i32] [i32 395576917, i32 1773210326], [2 x i32] [i32 1904682234, i32 1], [2 x i32] [i32 1904682234, i32 1773210326], [2 x i32] [i32 395576917, i32 163862344], [2 x i32] [i32 1773210326, i32 0]], [10 x [2 x i32]] [[2 x i32] [i32 -1265350772, i32 395576917], [2 x i32] [i32 -8, i32 -5], [2 x i32] [i32 -5, i32 405448007], [2 x i32] [i32 -925548026, i32 -1316934777], [2 x i32] [i32 -1995479258, i32 -1265350772], [2 x i32] [i32 25743324, i32 1], [2 x i32] [i32 0, i32 1], [2 x i32] [i32 25743324, i32 -1265350772], [2 x i32] [i32 -1995479258, i32 -1316934777], [2 x i32] [i32 -925548026, i32 405448007]], [10 x [2 x i32]] [[2 x i32] [i32 -5, i32 -5], [2 x i32] [i32 -8, i32 395576917], [2 x i32] [i32 -1265350772, i32 0], [2 x i32] [i32 1773210326, i32 163862344], [2 x i32] [i32 395576917, i32 1773210326], [2 x i32] [i32 1904682234, i32 1], [2 x i32] [i32 1904682234, i32 1773210326], [2 x i32] [i32 395576917, i32 163862344], [2 x i32] [i32 1773210326, i32 0], [2 x i32] [i32 -1265350772, i32 395576917]], [10 x [2 x i32]] [[2 x i32] [i32 -8, i32 -5], [2 x i32] [i32 -5, i32 405448007], [2 x i32] [i32 -925548026, i32 -1316934777], [2 x i32] [i32 -1995479258, i32 -1265350772], [2 x i32] [i32 25743324, i32 1], [2 x i32] [i32 0, i32 1], [2 x i32] [i32 25743324, i32 -1265350772], [2 x i32] [i32 -1995479258, i32 -1316934777], [2 x i32] [i32 -925548026, i32 405448007], [2 x i32] [i32 -5, i32 -5]]], align 16
@g_2693 = internal global [6 x ptr] [ptr @g_1042, ptr @g_1042, ptr @g_1042, ptr @g_1042, ptr @g_1042, ptr @g_1042], align 16
@__const.func_44.l_3483 = private unnamed_addr constant [9 x i8] c"\0C\0C\0C\0C\0C\0C\0C\0C\0C", align 1
@g_573 = internal global [4 x [6 x [6 x ptr]]] [[6 x [6 x ptr]] [[6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr null, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr null, ptr @g_580, ptr @g_580, ptr null], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr null]], [6 x [6 x ptr]] [[6 x ptr] [ptr @g_580, ptr @g_580, ptr null, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_574, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_574], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_574], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr null, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr null, ptr @g_580, ptr @g_580, ptr null]], [6 x [6 x ptr]] [[6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr null], [6 x ptr] [ptr @g_580, ptr @g_580, ptr null, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_574, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_574]], [6 x [6 x ptr]] [[6 x ptr] [ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr null, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr null, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_574, ptr @g_580, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_580, ptr null, ptr @g_580, ptr @g_580, ptr @g_580], [6 x ptr] [ptr @g_580, ptr @g_574, ptr @g_580, ptr @g_580, ptr @g_580, ptr null]]], align 16
@g_3229 = internal global ptr @g_1256, align 8
@g_3459 = internal global ptr @g_3460, align 8
@g_1588 = internal global ptr getelementptr (i8, ptr @g_1589, i64 32), align 8
@__const.func_44.l_3570 = private unnamed_addr constant [3 x [9 x [3 x i32]]] [[9 x [3 x i32]] [[3 x i32] [i32 -1, i32 784428940, i32 -3], [3 x i32] [i32 -1, i32 -10, i32 -1113982061], [3 x i32] [i32 1, i32 1, i32 1], [3 x i32] [i32 -1113982061, i32 1624612196, i32 1], [3 x i32] [i32 -1249697248, i32 1, i32 226698773], [3 x i32] [i32 -10, i32 226698773, i32 90054867], [3 x i32] [i32 1, i32 -1249697248, i32 226698773], [3 x i32] [i32 -2085321556, i32 -2028368632, i32 1], [3 x i32] [i32 1, i32 0, i32 1]], [9 x [3 x i32]] [[3 x i32] [i32 -2, i32 1, i32 -1113982061], [3 x i32] [i32 1, i32 -6, i32 -3], [3 x i32] [i32 1624612196, i32 -6, i32 0], [3 x i32] [i32 -1795650868, i32 1, i32 -1795650868], [3 x i32] [i32 -1, i32 0, i32 -6], [3 x i32] [i32 -1607832308, i32 -2028368632, i32 784428940], [3 x i32] [i32 -1267783762, i32 -1249697248, i32 1], [3 x i32] [i32 -6, i32 226698773, i32 -10], [3 x i32] [i32 -1267783762, i32 1, i32 -2]], [9 x [3 x i32]] [[3 x i32] [i32 -1607832308, i32 1624612196, i32 -2028368632], [3 x i32] [i32 -1, i32 1, i32 -1], [3 x i32] [i32 -1795650868, i32 -10, i32 0], [3 x i32] [i32 1624612196, i32 784428940, i32 0], [3 x i32] [i32 1, i32 -1, i32 -1], [3 x i32] [i32 -2, i32 -1267783762, i32 -2028368632], [3 x i32] [i32 1, i32 707124489, i32 -2], [3 x i32] [i32 -2085321556, i32 1102318887, i32 -10], [3 x i32] [i32 1, i32 -3, i32 1]]], align 16
@__const.func_44.l_3596 = private unnamed_addr constant [2 x [4 x ptr]] [[4 x ptr] [ptr @g_2693, ptr getelementptr (i8, ptr @g_2693, i64 24), ptr @g_2693, ptr getelementptr (i8, ptr @g_2693, i64 24)], [4 x ptr] [ptr getelementptr (i8, ptr @g_2693, i64 24), ptr @g_2693, ptr @g_2693, ptr getelementptr (i8, ptr @g_2693, i64 24)]], align 16
@g_3609 = internal global ptr @g_3610, align 8
@__const.func_50.l_3162 = private unnamed_addr constant [9 x i32] [i32 -1457133576, i32 -1457133576, i32 -1457133576, i32 -1457133576, i32 -1457133576, i32 -1457133576, i32 -1457133576, i32 -1457133576, i32 -1457133576], align 16
@__const.func_50.l_3199 = private unnamed_addr constant [7 x [8 x [4 x ptr]]] [[8 x [4 x ptr]] [[4 x ptr] [ptr @g_3100, ptr @g_3100, ptr @g_2590, ptr null], [4 x ptr] [ptr @g_3100, ptr @g_2590, ptr @g_225, ptr @g_3100], [4 x ptr] [ptr @g_2548, ptr @g_3100, ptr @g_3100, ptr null], [4 x ptr] [ptr @g_3100, ptr @g_2590, ptr @g_3100, ptr null], [4 x ptr] [ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr null], [4 x ptr] [ptr @g_225, ptr null, ptr @g_2590, ptr null], [4 x ptr] [ptr @g_2590, ptr null, ptr null, ptr @g_2590], [4 x ptr] [ptr @g_3100, ptr @g_2548, ptr @g_3100, ptr null]], [8 x [4 x ptr]] [[4 x ptr] [ptr null, ptr @g_2590, ptr @g_2590, ptr @g_3100], [4 x ptr] [ptr null, ptr @g_2590, ptr @g_3100, ptr @g_3100], [4 x ptr] [ptr @g_3100, ptr @g_3100, ptr null, ptr null], [4 x ptr] [ptr @g_2590, ptr @g_2548, ptr @g_2590, ptr @g_3100], [4 x ptr] [ptr @g_225, ptr @g_3100, ptr @g_2548, ptr null], [4 x ptr] [ptr @g_2590, ptr null, ptr @g_3100, ptr @g_2548], [4 x ptr] [ptr @g_3100, ptr @g_3100, ptr @g_3100, ptr @g_3100], [4 x ptr] [ptr @g_2548, ptr null, ptr @g_225, ptr @g_3100]], [8 x [4 x ptr]] [[4 x ptr] [ptr @g_3100, ptr @g_2548, ptr @g_2590, ptr null], [4 x ptr] [ptr @g_3100, ptr @g_225, ptr null, ptr null], [4 x ptr] [ptr @g_2590, ptr @g_2548, ptr @g_225, ptr @g_3100], [4 x ptr] [ptr null, ptr null, ptr @g_2548, ptr @g_3100], [4 x ptr] [ptr @g_3100, ptr @g_3100, ptr null, ptr @g_2548], [4 x ptr] [ptr null, ptr null, ptr @g_2590, ptr null], [4 x ptr] [ptr @g_2548, ptr @g_3100, ptr @g_2590, ptr @g_3100], [4 x ptr] [ptr null, ptr @g_2548, ptr null, ptr null]], [8 x [4 x ptr]] [[4 x ptr] [ptr @g_3100, ptr @g_3100, ptr null, ptr @g_3100], [4 x ptr] [ptr @g_3100, ptr @g_2590, ptr @g_2590, ptr @g_3100], [4 x ptr] [ptr @g_3100, ptr @g_2590, ptr @g_2590, ptr null], [4 x ptr] [ptr @g_3100, ptr @g_2548, ptr null, ptr @g_2590], [4 x ptr] [ptr @g_3100, ptr null, ptr null, ptr null], [4 x ptr] [ptr null, ptr null, ptr @g_2590, ptr null], [4 x ptr] [ptr @g_2548, ptr @g_2590, ptr @g_2590, ptr null], [4 x ptr] [ptr null, ptr @g_2590, ptr null, ptr null]], [8 x [4 x ptr]] [[4 x ptr] [ptr @g_3100, ptr @g_3100, ptr @g_2548, ptr @g_3100], [4 x ptr] [ptr null, ptr @g_2590, ptr @g_225, ptr null], [4 x ptr] [ptr @g_2590, ptr @g_3100, ptr null, ptr @g_225], [4 x ptr] [ptr @g_3100, ptr @g_3100, ptr @g_2590, ptr null], [4 x ptr] [ptr @g_3100, ptr @g_2590, ptr @g_225, ptr @g_3100], [4 x ptr] [ptr @g_2548, ptr @g_3100, ptr @g_3100, ptr null], [4 x ptr] [ptr @g_3100, ptr @g_2590, ptr @g_3100, ptr null], [4 x ptr] [ptr @g_2590, ptr @g_2590, ptr @g_2548, ptr null]], [8 x [4 x ptr]] [[4 x ptr] [ptr @g_225, ptr null, ptr @g_2590, ptr null], [4 x ptr] [ptr @g_2590, ptr null, ptr null, ptr @g_2590], [4 x ptr] [ptr @g_3100, ptr @g_2548, ptr @g_3100, ptr null], [4 x ptr] [ptr null, ptr @g_2590, ptr @g_2590, ptr @g_3100], [4 x ptr] [ptr @g_3100, ptr @g_3100, ptr null, ptr @g_2590], [4 x ptr] [ptr @g_3100, ptr @g_3100, ptr @g_3100, ptr @g_225], [4 x ptr] [ptr @g_3100, ptr @g_3100, ptr @g_2548, ptr @g_225], [4 x ptr] [ptr null, ptr @g_3100, ptr @g_2590, ptr null]], [8 x [4 x ptr]] [[4 x ptr] [ptr @g_2548, ptr @g_225, ptr @g_2590, ptr @g_2590], [4 x ptr] [ptr @g_2590, ptr null, ptr null, ptr @g_2590], [4 x ptr] [ptr @g_3100, ptr null, ptr @g_2590, ptr @g_3100], [4 x ptr] [ptr null, ptr @g_3100, ptr @g_2590, ptr @g_3100], [4 x ptr] [ptr @g_3100, ptr null, ptr @g_225, ptr @g_3100], [4 x ptr] [ptr @g_2548, ptr @g_3100, ptr @g_225, ptr @g_3100], [4 x ptr] [ptr null, ptr null, ptr @g_2590, ptr @g_2590], [4 x ptr] [ptr @g_2590, ptr null, ptr @g_3100, ptr @g_2590]]], align 16
@__const.func_50.l_3206 = private unnamed_addr constant [2 x [7 x [3 x ptr]]] [[7 x [3 x ptr]] [[3 x ptr] [ptr @g_66, ptr null, ptr @g_273], [3 x ptr] zeroinitializer, [3 x ptr] [ptr @g_46, ptr @g_66, ptr @g_273], [3 x ptr] [ptr @g_46, ptr @g_46, ptr @g_66], [3 x ptr] [ptr null, ptr @g_66, ptr @g_66], [3 x ptr] [ptr @g_66, ptr null, ptr @g_273], [3 x ptr] zeroinitializer], [7 x [3 x ptr]] [[3 x ptr] [ptr @g_46, ptr @g_66, ptr @g_273], [3 x ptr] [ptr @g_46, ptr @g_46, ptr @g_66], [3 x ptr] [ptr null, ptr @g_66, ptr @g_66], [3 x ptr] [ptr @g_66, ptr null, ptr @g_273], [3 x ptr] zeroinitializer, [3 x ptr] [ptr @g_46, ptr @g_66, ptr @g_273], [3 x ptr] [ptr @g_46, ptr @g_46, ptr @g_66]]], align 16
@g_2572 = internal global ptr null, align 8
@__const.func_53.l_3044 = private unnamed_addr constant [4 x ptr] [ptr @g_273, ptr @g_273, ptr @g_273, ptr @g_273], align 16
@g_1042 = internal global ptr @g_1043, align 8
@__const.func_53.l_3113 = private unnamed_addr constant [10 x i32] [i32 5, i32 5, i32 5, i32 5, i32 5, i32 5, i32 5, i32 5, i32 5, i32 5], align 16
@__const.func_53.l_3065 = private unnamed_addr constant [8 x [9 x i32]] [[9 x i32] [i32 252301329, i32 -10, i32 252301329, i32 -801516807, i32 -10, i32 1978395264, i32 1978395264, i32 -10, i32 -801516807], [9 x i32] [i32 252301329, i32 -10, i32 252301329, i32 -801516807, i32 -10, i32 1978395264, i32 1978395264, i32 -10, i32 -801516807], [9 x i32] [i32 252301329, i32 -10, i32 252301329, i32 -801516807, i32 -10, i32 1978395264, i32 1978395264, i32 -10, i32 -801516807], [9 x i32] [i32 252301329, i32 -10, i32 252301329, i32 -801516807, i32 -10, i32 1978395264, i32 1978395264, i32 -10, i32 -801516807], [9 x i32] [i32 252301329, i32 -10, i32 252301329, i32 -801516807, i32 -10, i32 1978395264, i32 1978395264, i32 -10, i32 -801516807], [9 x i32] [i32 252301329, i32 -10, i32 252301329, i32 -801516807, i32 -10, i32 1978395264, i32 1978395264, i32 -10, i32 -801516807], [9 x i32] [i32 252301329, i32 -10, i32 252301329, i32 -801516807, i32 -10, i32 1978395264, i32 1978395264, i32 -10, i32 -801516807], [9 x i32] [i32 252301329, i32 -10, i32 252301329, i32 -801516807, i32 -10, i32 1978395264, i32 1978395264, i32 -10, i32 -801516807]], align 16
@g_2571 = internal global ptr @g_2572, align 8
@__const.func_53.l_3157 = private unnamed_addr constant [3 x [8 x [2 x i8]]] [[8 x [2 x i8]] [[2 x i8] c"\BE\00", [2 x i8] c"\00\BE", [2 x i8] zeroinitializer, [2 x i8] c"\BE\00", [2 x i8] c"\00\FA", [2 x i8] c"\BE\BE", [2 x i8] c"\FA\BE", [2 x i8] c"\BE\FA"], [8 x [2 x i8]] [[2 x i8] c"\BE\BE", [2 x i8] c"\FA\BE", [2 x i8] c"\BE\FA", [2 x i8] c"\BE\BE", [2 x i8] c"\FA\BE", [2 x i8] c"\BE\FA", [2 x i8] c"\BE\BE", [2 x i8] c"\FA\BE"], [8 x [2 x i8]] [[2 x i8] c"\BE\FA", [2 x i8] c"\BE\BE", [2 x i8] c"\FA\BE", [2 x i8] c"\BE\FA", [2 x i8] c"\BE\BE", [2 x i8] c"\FA\BE", [2 x i8] c"\BE\FA", [2 x i8] c"\BE\BE"]], align 16
@g_478 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_594 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -95, i8 92, i8 -1, i8 37, [4 x i8] undef }, align 8
@__const.func_60.l_80 = private unnamed_addr constant [10 x ptr] [ptr @g_81, ptr @g_81, ptr @g_81, ptr @g_81, ptr @g_81, ptr @g_81, ptr @g_81, ptr @g_81, ptr @g_81, ptr @g_81], align 16
@__const.func_60.l_2588 = private unnamed_addr constant [5 x i32] [i32 -1, i32 -1, i32 -1, i32 -1, i32 -1], align 16
@g_2701 = internal global ptr getelementptr (i8, ptr @g_2702, i64 72), align 8
@g_2747 = internal global ptr @g_2748, align 8
@g_2748 = internal global ptr @g_2749, align 8
@g_2749 = internal global ptr @g_2750, align 8
@g_2750 = internal constant ptr getelementptr (i8, ptr @g_2751, i64 72), align 8
@g_590 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_599 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 8, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_2301 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_251 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_81 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 2, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_1203 = internal global ptr @g_1204, align 8
@g_2331 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -38, i8 -15, i8 -31, i8 48, [4 x i8] undef }, align 8
@g_592 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -70, i8 -114, i8 45, i8 2, [4 x i8] undef }, align 8
@g_2811 = internal global ptr @g_1239, align 8
@g_2565 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -90, i8 -11, i8 -104, i8 20, [4 x i8] undef }, align 8
@g_580 = internal global ptr @g_581, align 8
@g_574 = internal global ptr @g_575, align 8
@g_3460 = internal global ptr null, align 8
@g_1589 = internal global [5 x ptr] [ptr @g_1590, ptr @g_1590, ptr @g_1590, ptr @g_1590, ptr @g_1590], align 16
@g_1590 = internal global ptr @g_316, align 8
@g_2257 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -9, i8 -1, i8 -1, i8 63, [4 x i8] undef }, align 8
@g_3610 = internal global ptr @g_3611, align 8
@g_3611 = internal global ptr getelementptr (i8, ptr @g_3612, i64 16), align 8
@g_3612 = internal global [4 x ptr] [ptr @g_3613, ptr @g_3613, ptr @g_3613, ptr @g_3613], align 16
@g_1937 = internal constant ptr @g_1938, align 8
@g_477 = internal global ptr @g_478, align 8
@g_250 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_3041 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -49, i8 -56, i8 90, i8 61, [4 x i8] undef }, align 8
@g_2739 = internal constant [5 x ptr] [ptr @g_2740, ptr @g_2740, ptr @g_2740, ptr @g_2740, ptr @g_2740], align 16
@g_849 = internal constant i32 -4, align 4
@g_600 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_1935 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 31, i8 12, i8 -8, i8 26, [4 x i8] undef }, align 8
@.str.121 = private unnamed_addr constant [36 x i8] c"...checksum after hashing %s : %lX\0A\00", align 1
@g_82 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_249 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 125, i8 33, i8 56, i8 51, [4 x i8] undef }, align 8
@g_252 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 9, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_321 = internal global [6 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 9, i8 0, i8 0, i8 0, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -67, i8 13, i8 41, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -67, i8 13, i8 41, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 9, i8 0, i8 0, i8 0, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -67, i8 13, i8 41, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -67, i8 13, i8 41, [4 x i8] undef }]], align 16
@g_359 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -42, i8 99, i8 59, i8 27, [4 x i8] undef }, align 8
@g_589 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -1, i8 -1, i8 -1, i8 63, [4 x i8] undef }, align 8
@g_591 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -59, i8 -20, i8 -75, i8 25, [4 x i8] undef }, align 8
@g_593 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -1, i8 -1, i8 -1, i8 63, [4 x i8] undef }, align 8
@g_595 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 28, i8 -104, i8 60, [4 x i8] undef }, align 8
@g_596 = internal global [5 x [6 x [6 x { i8, i8, i8, i8, [4 x i8] }]]] [[6 x [6 x { i8, i8, i8, i8, [4 x i8] }]] [[6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }]], [6 x [6 x { i8, i8, i8, i8, [4 x i8] }]] [[6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }]], [6 x [6 x { i8, i8, i8, i8, [4 x i8] }]] [[6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }]], [6 x [6 x { i8, i8, i8, i8, [4 x i8] }]] [[6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }]], [6 x [6 x { i8, i8, i8, i8, [4 x i8] }]] [[6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 58, i8 -114, i8 -74, i8 34, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 1, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 15, i8 -44, i8 -54, i8 1, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -5, i8 -27, i8 43, i8 15, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -5, i8 -27, i8 43, i8 15, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 15, i8 -44, i8 -54, i8 1, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 105, i8 121, i8 32, i8 2, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -22, i8 -116, i8 74, i8 42, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -5, i8 -27, i8 43, i8 15, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 7, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -22, i8 -116, i8 74, i8 42, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 15, i8 -44, i8 -54, i8 1, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 119, i8 -28, i8 122, i8 20, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -5, i8 -27, i8 43, i8 15, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 105, i8 121, i8 32, i8 2, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -22, i8 -116, i8 74, i8 42, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 105, i8 121, i8 32, i8 2, [4 x i8] undef }]]], align 16
@g_597 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 34, i8 2, i8 -126, i8 54, [4 x i8] undef }, align 8
@g_598 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 27, i8 -99, i8 48, i8 49, [4 x i8] undef }, align 8
@g_674 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_783 = internal global [8 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -17, i8 -93, i8 21, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 -81, i8 -122, i8 -41, i8 61, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -17, i8 -93, i8 21, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -17, i8 -93, i8 21, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 -81, i8 -122, i8 -41, i8 61, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -17, i8 -93, i8 21, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -17, i8 -93, i8 21, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 -81, i8 -122, i8 -41, i8 61, [4 x i8] undef }]], align 16
@g_1406 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 3, i8 45, i8 -124, i8 8, [4 x i8] undef }, align 8
@g_1476 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_1846 = internal global [5 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 95, i8 14, i8 -29, i8 57, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 95, i8 14, i8 -29, i8 57, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 95, i8 14, i8 -29, i8 57, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 95, i8 14, i8 -29, i8 57, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 95, i8 14, i8 -29, i8 57, [4 x i8] undef }], align 16
@g_2092 = internal global [7 x [1 x [1 x { i8, i8, i8, i8, [4 x i8] }]]] [[1 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }]], [1 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }]], [1 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 5, i8 -91, i8 -103, i8 58, [4 x i8] undef }]], [1 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }]], [1 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }]], [1 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 5, i8 -91, i8 -103, i8 58, [4 x i8] undef }]], [1 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }]]], align 16
@g_2128 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 18, i8 -128, i8 72, i8 1, [4 x i8] undef }, align 8
@g_2255 = internal global [8 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 -101, i8 98, i8 119, i8 25, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -83, i8 -103, i8 126, i8 23, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -83, i8 -103, i8 126, i8 23, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -101, i8 98, i8 119, i8 25, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -83, i8 -103, i8 126, i8 23, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -83, i8 -103, i8 126, i8 23, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -101, i8 98, i8 119, i8 25, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -83, i8 -103, i8 126, i8 23, [4 x i8] undef }], align 16
@g_2332 = internal global [3 x [1 x { i8, i8, i8, i8, [4 x i8] }]] [[1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 45, i8 -71, i8 48, i8 46, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 45, i8 -71, i8 48, i8 46, [4 x i8] undef }], [1 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 45, i8 -71, i8 48, i8 46, [4 x i8] undef }]], align 16
@g_2333 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, align 8
@g_2334 = internal global [7 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -20, i8 119, i8 18, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -20, i8 119, i8 18, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -20, i8 119, i8 18, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -20, i8 119, i8 18, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -20, i8 119, i8 18, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -20, i8 119, i8 18, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -20, i8 119, i8 18, [4 x i8] undef }], align 16
@g_2335 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -8, i8 -1, i8 -1, i8 63, [4 x i8] undef }, align 8
@g_2596 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -1, i8 -1, i8 -1, i8 63, [4 x i8] undef }, align 8
@g_2598 = internal global [9 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -94, i8 105, i8 -66, i8 50, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -94, i8 105, i8 -66, i8 50, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -94, i8 105, i8 -66, i8 50, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -94, i8 105, i8 -66, i8 50, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -94, i8 105, i8 -66, i8 50, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -94, i8 105, i8 -66, i8 50, [4 x i8] undef }], align 16
@g_3052 = internal global [8 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 0, i8 0, i8 0, i8 0, [4 x i8] undef }], align 16
@g_3233 = internal global [2 x [6 x { i8, i8, i8, i8, [4 x i8] }]] [[6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 -4, i8 -1, i8 -1, i8 63, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -87, i8 113, i8 62, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 126, i8 -55, i8 108, i8 32, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -87, i8 113, i8 62, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -4, i8 -1, i8 -1, i8 63, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -4, i8 -1, i8 -1, i8 63, [4 x i8] undef }], [6 x { i8, i8, i8, i8, [4 x i8] }] [{ i8, i8, i8, i8, [4 x i8] } { i8 9, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -87, i8 113, i8 62, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 82, i8 -87, i8 113, i8 62, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 9, i8 0, i8 0, i8 0, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 -2, i8 -1, i8 -1, i8 63, [4 x i8] undef }, { i8, i8, i8, i8, [4 x i8] } { i8 9, i8 0, i8 0, i8 0, [4 x i8] undef }]], align 16
@g_3598 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 -7, i8 -1, i8 -1, i8 63, [4 x i8] undef }, align 8
@g_3613 = internal global { i8, i8, i8, i8, [4 x i8] } { i8 124, i8 -13, i8 -30, i8 38, [4 x i8] undef }, align 8
@.str.152 = private unnamed_addr constant [15 x i8] c"checksum = %X\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  store i32 0, ptr %9, align 4
  %10 = load i32, ptr %4, align 4
  %11 = icmp eq i32 %10, 2
  br i1 %11, label %12, label %19

12:                                               ; preds = %2
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds ptr, ptr %13, i64 1
  %15 = load ptr, ptr %14, align 8
  %16 = call i32 @strcmp(ptr noundef %15, ptr noundef @.str) #5
  %17 = icmp eq i32 %16, 0
  br i1 %17, label %18, label %19

18:                                               ; preds = %12
  store i32 1, ptr %9, align 4
  br label %19

19:                                               ; preds = %18, %12, %2
  call void @platform_main_begin()
  call void @crc32_gentab()
  %20 = call zeroext i16 @func_1()
  %21 = load volatile i32, ptr @g_2, align 4
  %22 = sext i32 %21 to i64
  %23 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %22, ptr noundef @.str.1, i32 noundef %23)
  %24 = load i32, ptr @g_3, align 4
  %25 = sext i32 %24 to i64
  %26 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %25, ptr noundef @.str.2, i32 noundef %26)
  %27 = load i32, ptr @g_19, align 4
  %28 = zext i32 %27 to i64
  %29 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %28, ptr noundef @.str.3, i32 noundef %29)
  store i32 0, ptr %6, align 4
  br label %30

30:                                               ; preds = %46, %19
  %31 = load i32, ptr %6, align 4
  %32 = icmp slt i32 %31, 10
  br i1 %32, label %33, label %49

33:                                               ; preds = %30
  %34 = load i32, ptr %6, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds [10 x i32], ptr @g_23, i64 0, i64 %35
  %37 = load i32, ptr %36, align 4
  %38 = zext i32 %37 to i64
  %39 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %38, ptr noundef @.str.4, i32 noundef %39)
  %40 = load i32, ptr %9, align 4
  %41 = icmp ne i32 %40, 0
  br i1 %41, label %42, label %45

42:                                               ; preds = %33
  %43 = load i32, ptr %6, align 4
  %44 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %43)
  br label %45

45:                                               ; preds = %42, %33
  br label %46

46:                                               ; preds = %45
  %47 = load i32, ptr %6, align 4
  %48 = add nsw i32 %47, 1
  store i32 %48, ptr %6, align 4
  br label %30, !llvm.loop !6

49:                                               ; preds = %30
  %50 = load i32, ptr @g_46, align 4
  %51 = sext i32 %50 to i64
  %52 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %51, ptr noundef @.str.6, i32 noundef %52)
  %53 = load i32, ptr @g_66, align 4
  %54 = sext i32 %53 to i64
  %55 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %54, ptr noundef @.str.7, i32 noundef %55)
  %56 = load volatile i32, ptr @g_82, align 8
  %57 = and i32 %56, 1073741823
  %58 = zext i32 %57 to i64
  %59 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %58, ptr noundef @.str.8, i32 noundef %59)
  store i32 0, ptr %6, align 4
  br label %60

60:                                               ; preds = %76, %49
  %61 = load i32, ptr %6, align 4
  %62 = icmp slt i32 %61, 5
  br i1 %62, label %63, label %79

63:                                               ; preds = %60
  %64 = load i32, ptr %6, align 4
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds [5 x i8], ptr @g_102, i64 0, i64 %65
  %67 = load i8, ptr %66, align 1
  %68 = zext i8 %67 to i64
  %69 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %68, ptr noundef @.str.9, i32 noundef %69)
  %70 = load i32, ptr %9, align 4
  %71 = icmp ne i32 %70, 0
  br i1 %71, label %72, label %75

72:                                               ; preds = %63
  %73 = load i32, ptr %6, align 4
  %74 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %73)
  br label %75

75:                                               ; preds = %72, %63
  br label %76

76:                                               ; preds = %75
  %77 = load i32, ptr %6, align 4
  %78 = add nsw i32 %77, 1
  store i32 %78, ptr %6, align 4
  br label %60, !llvm.loop !8

79:                                               ; preds = %60
  %80 = load i16, ptr @g_126, align 2
  %81 = sext i16 %80 to i64
  %82 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %81, ptr noundef @.str.10, i32 noundef %82)
  store i32 0, ptr %6, align 4
  br label %83

83:                                               ; preds = %123, %79
  %84 = load i32, ptr %6, align 4
  %85 = icmp slt i32 %84, 2
  br i1 %85, label %86, label %126

86:                                               ; preds = %83
  store i32 0, ptr %7, align 4
  br label %87

87:                                               ; preds = %119, %86
  %88 = load i32, ptr %7, align 4
  %89 = icmp slt i32 %88, 5
  br i1 %89, label %90, label %122

90:                                               ; preds = %87
  store i32 0, ptr %8, align 4
  br label %91

91:                                               ; preds = %115, %90
  %92 = load i32, ptr %8, align 4
  %93 = icmp slt i32 %92, 4
  br i1 %93, label %94, label %118

94:                                               ; preds = %91
  %95 = load i32, ptr %6, align 4
  %96 = sext i32 %95 to i64
  %97 = getelementptr inbounds [2 x [5 x [4 x i8]]], ptr @g_137, i64 0, i64 %96
  %98 = load i32, ptr %7, align 4
  %99 = sext i32 %98 to i64
  %100 = getelementptr inbounds [5 x [4 x i8]], ptr %97, i64 0, i64 %99
  %101 = load i32, ptr %8, align 4
  %102 = sext i32 %101 to i64
  %103 = getelementptr inbounds [4 x i8], ptr %100, i64 0, i64 %102
  %104 = load i8, ptr %103, align 1
  %105 = zext i8 %104 to i64
  %106 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %105, ptr noundef @.str.11, i32 noundef %106)
  %107 = load i32, ptr %9, align 4
  %108 = icmp ne i32 %107, 0
  br i1 %108, label %109, label %114

109:                                              ; preds = %94
  %110 = load i32, ptr %6, align 4
  %111 = load i32, ptr %7, align 4
  %112 = load i32, ptr %8, align 4
  %113 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %110, i32 noundef %111, i32 noundef %112)
  br label %114

114:                                              ; preds = %109, %94
  br label %115

115:                                              ; preds = %114
  %116 = load i32, ptr %8, align 4
  %117 = add nsw i32 %116, 1
  store i32 %117, ptr %8, align 4
  br label %91, !llvm.loop !9

118:                                              ; preds = %91
  br label %119

119:                                              ; preds = %118
  %120 = load i32, ptr %7, align 4
  %121 = add nsw i32 %120, 1
  store i32 %121, ptr %7, align 4
  br label %87, !llvm.loop !10

122:                                              ; preds = %87
  br label %123

123:                                              ; preds = %122
  %124 = load i32, ptr %6, align 4
  %125 = add nsw i32 %124, 1
  store i32 %125, ptr %6, align 4
  br label %83, !llvm.loop !11

126:                                              ; preds = %83
  %127 = load i16, ptr @g_155, align 2
  %128 = zext i16 %127 to i64
  %129 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %128, ptr noundef @.str.13, i32 noundef %129)
  store i32 0, ptr %6, align 4
  br label %130

130:                                              ; preds = %146, %126
  %131 = load i32, ptr %6, align 4
  %132 = icmp slt i32 %131, 8
  br i1 %132, label %133, label %149

133:                                              ; preds = %130
  %134 = load i32, ptr %6, align 4
  %135 = sext i32 %134 to i64
  %136 = getelementptr inbounds [8 x i32], ptr @g_169, i64 0, i64 %135
  %137 = load i32, ptr %136, align 4
  %138 = sext i32 %137 to i64
  %139 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %138, ptr noundef @.str.14, i32 noundef %139)
  %140 = load i32, ptr %9, align 4
  %141 = icmp ne i32 %140, 0
  br i1 %141, label %142, label %145

142:                                              ; preds = %133
  %143 = load i32, ptr %6, align 4
  %144 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %143)
  br label %145

145:                                              ; preds = %142, %133
  br label %146

146:                                              ; preds = %145
  %147 = load i32, ptr %6, align 4
  %148 = add nsw i32 %147, 1
  store i32 %148, ptr %6, align 4
  br label %130, !llvm.loop !12

149:                                              ; preds = %130
  %150 = load i16, ptr @g_171, align 2
  %151 = zext i16 %150 to i64
  %152 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %151, ptr noundef @.str.15, i32 noundef %152)
  %153 = load i32, ptr @g_207, align 4
  %154 = zext i32 %153 to i64
  %155 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %154, ptr noundef @.str.16, i32 noundef %155)
  %156 = load i32, ptr @g_211, align 4
  %157 = sext i32 %156 to i64
  %158 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %157, ptr noundef @.str.17, i32 noundef %158)
  %159 = load i8, ptr @g_225, align 1
  %160 = sext i8 %159 to i64
  %161 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %160, ptr noundef @.str.18, i32 noundef %161)
  %162 = load i32, ptr @g_231, align 4
  %163 = sext i32 %162 to i64
  %164 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %163, ptr noundef @.str.19, i32 noundef %164)
  %165 = load i64, ptr @g_247, align 8
  %166 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %165, ptr noundef @.str.20, i32 noundef %166)
  %167 = load volatile i32, ptr @g_249, align 8
  %168 = and i32 %167, 1073741823
  %169 = zext i32 %168 to i64
  %170 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %169, ptr noundef @.str.21, i32 noundef %170)
  %171 = load volatile i32, ptr @g_252, align 8
  %172 = and i32 %171, 1073741823
  %173 = zext i32 %172 to i64
  %174 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %173, ptr noundef @.str.22, i32 noundef %174)
  %175 = load i32, ptr @g_273, align 4
  %176 = sext i32 %175 to i64
  %177 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %176, ptr noundef @.str.23, i32 noundef %177)
  %178 = load i32, ptr @g_313, align 4
  %179 = zext i32 %178 to i64
  %180 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %179, ptr noundef @.str.24, i32 noundef %180)
  %181 = load i8, ptr @g_316, align 1
  %182 = zext i8 %181 to i64
  %183 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %182, ptr noundef @.str.25, i32 noundef %183)
  store i32 0, ptr %6, align 4
  br label %184

184:                                              ; preds = %213, %149
  %185 = load i32, ptr %6, align 4
  %186 = icmp slt i32 %185, 6
  br i1 %186, label %187, label %216

187:                                              ; preds = %184
  store i32 0, ptr %7, align 4
  br label %188

188:                                              ; preds = %209, %187
  %189 = load i32, ptr %7, align 4
  %190 = icmp slt i32 %189, 1
  br i1 %190, label %191, label %212

191:                                              ; preds = %188
  %192 = load i32, ptr %6, align 4
  %193 = sext i32 %192 to i64
  %194 = getelementptr inbounds [6 x [1 x %union.U0]], ptr @g_321, i64 0, i64 %193
  %195 = load i32, ptr %7, align 4
  %196 = sext i32 %195 to i64
  %197 = getelementptr inbounds [1 x %union.U0], ptr %194, i64 0, i64 %196
  %198 = load volatile i32, ptr %197, align 8
  %199 = and i32 %198, 1073741823
  %200 = zext i32 %199 to i64
  %201 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %200, ptr noundef @.str.26, i32 noundef %201)
  %202 = load i32, ptr %9, align 4
  %203 = icmp ne i32 %202, 0
  br i1 %203, label %204, label %208

204:                                              ; preds = %191
  %205 = load i32, ptr %6, align 4
  %206 = load i32, ptr %7, align 4
  %207 = call i32 (ptr, ...) @printf(ptr noundef @.str.27, i32 noundef %205, i32 noundef %206)
  br label %208

208:                                              ; preds = %204, %191
  br label %209

209:                                              ; preds = %208
  %210 = load i32, ptr %7, align 4
  %211 = add nsw i32 %210, 1
  store i32 %211, ptr %7, align 4
  br label %188, !llvm.loop !13

212:                                              ; preds = %188
  br label %213

213:                                              ; preds = %212
  %214 = load i32, ptr %6, align 4
  %215 = add nsw i32 %214, 1
  store i32 %215, ptr %6, align 4
  br label %184, !llvm.loop !14

216:                                              ; preds = %184
  %217 = load i32, ptr @g_348, align 4
  %218 = sext i32 %217 to i64
  %219 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %218, ptr noundef @.str.28, i32 noundef %219)
  %220 = load volatile i32, ptr @g_359, align 8
  %221 = and i32 %220, 1073741823
  %222 = zext i32 %221 to i64
  %223 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %222, ptr noundef @.str.29, i32 noundef %223)
  %224 = load i8, ptr @g_371, align 1
  %225 = zext i8 %224 to i64
  %226 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %225, ptr noundef @.str.30, i32 noundef %226)
  store i32 0, ptr %6, align 4
  br label %227

227:                                              ; preds = %243, %216
  %228 = load i32, ptr %6, align 4
  %229 = icmp slt i32 %228, 3
  br i1 %229, label %230, label %246

230:                                              ; preds = %227
  %231 = load i32, ptr %6, align 4
  %232 = sext i32 %231 to i64
  %233 = getelementptr inbounds [3 x i16], ptr @g_434, i64 0, i64 %232
  %234 = load i16, ptr %233, align 2
  %235 = zext i16 %234 to i64
  %236 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %235, ptr noundef @.str.31, i32 noundef %236)
  %237 = load i32, ptr %9, align 4
  %238 = icmp ne i32 %237, 0
  br i1 %238, label %239, label %242

239:                                              ; preds = %230
  %240 = load i32, ptr %6, align 4
  %241 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %240)
  br label %242

242:                                              ; preds = %239, %230
  br label %243

243:                                              ; preds = %242
  %244 = load i32, ptr %6, align 4
  %245 = add nsw i32 %244, 1
  store i32 %245, ptr %6, align 4
  br label %227, !llvm.loop !15

246:                                              ; preds = %227
  %247 = load i16, ptr @g_542, align 2
  %248 = zext i16 %247 to i64
  %249 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %248, ptr noundef @.str.32, i32 noundef %249)
  store i32 0, ptr %6, align 4
  br label %250

250:                                              ; preds = %266, %246
  %251 = load i32, ptr %6, align 4
  %252 = icmp slt i32 %251, 2
  br i1 %252, label %253, label %269

253:                                              ; preds = %250
  %254 = load i32, ptr %6, align 4
  %255 = sext i32 %254 to i64
  %256 = getelementptr inbounds [2 x i16], ptr @g_563, i64 0, i64 %255
  %257 = load i16, ptr %256, align 2
  %258 = sext i16 %257 to i64
  %259 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %258, ptr noundef @.str.33, i32 noundef %259)
  %260 = load i32, ptr %9, align 4
  %261 = icmp ne i32 %260, 0
  br i1 %261, label %262, label %265

262:                                              ; preds = %253
  %263 = load i32, ptr %6, align 4
  %264 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %263)
  br label %265

265:                                              ; preds = %262, %253
  br label %266

266:                                              ; preds = %265
  %267 = load i32, ptr %6, align 4
  %268 = add nsw i32 %267, 1
  store i32 %268, ptr %6, align 4
  br label %250, !llvm.loop !16

269:                                              ; preds = %250
  %270 = load volatile i32, ptr @g_575, align 4
  %271 = zext i32 %270 to i64
  %272 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %271, ptr noundef @.str.34, i32 noundef %272)
  %273 = load volatile i32, ptr @g_577, align 4
  %274 = zext i32 %273 to i64
  %275 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %274, ptr noundef @.str.35, i32 noundef %275)
  %276 = load volatile i32, ptr @g_579, align 4
  %277 = zext i32 %276 to i64
  %278 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %277, ptr noundef @.str.36, i32 noundef %278)
  %279 = load volatile i32, ptr @g_581, align 4
  %280 = zext i32 %279 to i64
  %281 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %280, ptr noundef @.str.37, i32 noundef %281)
  %282 = load volatile i32, ptr @g_589, align 8
  %283 = and i32 %282, 1073741823
  %284 = zext i32 %283 to i64
  %285 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %284, ptr noundef @.str.38, i32 noundef %285)
  %286 = load volatile i32, ptr @g_591, align 8
  %287 = and i32 %286, 1073741823
  %288 = zext i32 %287 to i64
  %289 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %288, ptr noundef @.str.39, i32 noundef %289)
  %290 = load volatile i32, ptr @g_593, align 8
  %291 = and i32 %290, 1073741823
  %292 = zext i32 %291 to i64
  %293 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %292, ptr noundef @.str.40, i32 noundef %293)
  %294 = load volatile i32, ptr @g_595, align 8
  %295 = and i32 %294, 1073741823
  %296 = zext i32 %295 to i64
  %297 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %296, ptr noundef @.str.41, i32 noundef %297)
  store i32 0, ptr %6, align 4
  br label %298

298:                                              ; preds = %339, %269
  %299 = load i32, ptr %6, align 4
  %300 = icmp slt i32 %299, 5
  br i1 %300, label %301, label %342

301:                                              ; preds = %298
  store i32 0, ptr %7, align 4
  br label %302

302:                                              ; preds = %335, %301
  %303 = load i32, ptr %7, align 4
  %304 = icmp slt i32 %303, 6
  br i1 %304, label %305, label %338

305:                                              ; preds = %302
  store i32 0, ptr %8, align 4
  br label %306

306:                                              ; preds = %331, %305
  %307 = load i32, ptr %8, align 4
  %308 = icmp slt i32 %307, 6
  br i1 %308, label %309, label %334

309:                                              ; preds = %306
  %310 = load i32, ptr %6, align 4
  %311 = sext i32 %310 to i64
  %312 = getelementptr inbounds [5 x [6 x [6 x %union.U0]]], ptr @g_596, i64 0, i64 %311
  %313 = load i32, ptr %7, align 4
  %314 = sext i32 %313 to i64
  %315 = getelementptr inbounds [6 x [6 x %union.U0]], ptr %312, i64 0, i64 %314
  %316 = load i32, ptr %8, align 4
  %317 = sext i32 %316 to i64
  %318 = getelementptr inbounds [6 x %union.U0], ptr %315, i64 0, i64 %317
  %319 = load volatile i32, ptr %318, align 8
  %320 = and i32 %319, 1073741823
  %321 = zext i32 %320 to i64
  %322 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %321, ptr noundef @.str.42, i32 noundef %322)
  %323 = load i32, ptr %9, align 4
  %324 = icmp ne i32 %323, 0
  br i1 %324, label %325, label %330

325:                                              ; preds = %309
  %326 = load i32, ptr %6, align 4
  %327 = load i32, ptr %7, align 4
  %328 = load i32, ptr %8, align 4
  %329 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %326, i32 noundef %327, i32 noundef %328)
  br label %330

330:                                              ; preds = %325, %309
  br label %331

331:                                              ; preds = %330
  %332 = load i32, ptr %8, align 4
  %333 = add nsw i32 %332, 1
  store i32 %333, ptr %8, align 4
  br label %306, !llvm.loop !17

334:                                              ; preds = %306
  br label %335

335:                                              ; preds = %334
  %336 = load i32, ptr %7, align 4
  %337 = add nsw i32 %336, 1
  store i32 %337, ptr %7, align 4
  br label %302, !llvm.loop !18

338:                                              ; preds = %302
  br label %339

339:                                              ; preds = %338
  %340 = load i32, ptr %6, align 4
  %341 = add nsw i32 %340, 1
  store i32 %341, ptr %6, align 4
  br label %298, !llvm.loop !19

342:                                              ; preds = %298
  %343 = load volatile i32, ptr @g_597, align 8
  %344 = and i32 %343, 1073741823
  %345 = zext i32 %344 to i64
  %346 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %345, ptr noundef @.str.43, i32 noundef %346)
  %347 = load volatile i32, ptr @g_598, align 8
  %348 = and i32 %347, 1073741823
  %349 = zext i32 %348 to i64
  %350 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %349, ptr noundef @.str.44, i32 noundef %350)
  %351 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef -5171916151746357165, ptr noundef @.str.45, i32 noundef %351)
  %352 = load volatile i32, ptr @g_674, align 8
  %353 = and i32 %352, 1073741823
  %354 = zext i32 %353 to i64
  %355 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %354, ptr noundef @.str.46, i32 noundef %355)
  %356 = load i16, ptr @g_721, align 2
  %357 = sext i16 %356 to i64
  %358 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %357, ptr noundef @.str.47, i32 noundef %358)
  %359 = load i32, ptr @g_749, align 4
  %360 = zext i32 %359 to i64
  %361 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %360, ptr noundef @.str.48, i32 noundef %361)
  %362 = load i64, ptr @g_764, align 8
  %363 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %362, ptr noundef @.str.49, i32 noundef %363)
  store i32 0, ptr %6, align 4
  br label %364

364:                                              ; preds = %393, %342
  %365 = load i32, ptr %6, align 4
  %366 = icmp slt i32 %365, 8
  br i1 %366, label %367, label %396

367:                                              ; preds = %364
  store i32 0, ptr %7, align 4
  br label %368

368:                                              ; preds = %389, %367
  %369 = load i32, ptr %7, align 4
  %370 = icmp slt i32 %369, 1
  br i1 %370, label %371, label %392

371:                                              ; preds = %368
  %372 = load i32, ptr %6, align 4
  %373 = sext i32 %372 to i64
  %374 = getelementptr inbounds [8 x [1 x %union.U0]], ptr @g_783, i64 0, i64 %373
  %375 = load i32, ptr %7, align 4
  %376 = sext i32 %375 to i64
  %377 = getelementptr inbounds [1 x %union.U0], ptr %374, i64 0, i64 %376
  %378 = load volatile i32, ptr %377, align 8
  %379 = and i32 %378, 1073741823
  %380 = zext i32 %379 to i64
  %381 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %380, ptr noundef @.str.50, i32 noundef %381)
  %382 = load i32, ptr %9, align 4
  %383 = icmp ne i32 %382, 0
  br i1 %383, label %384, label %388

384:                                              ; preds = %371
  %385 = load i32, ptr %6, align 4
  %386 = load i32, ptr %7, align 4
  %387 = call i32 (ptr, ...) @printf(ptr noundef @.str.27, i32 noundef %385, i32 noundef %386)
  br label %388

388:                                              ; preds = %384, %371
  br label %389

389:                                              ; preds = %388
  %390 = load i32, ptr %7, align 4
  %391 = add nsw i32 %390, 1
  store i32 %391, ptr %7, align 4
  br label %368, !llvm.loop !20

392:                                              ; preds = %368
  br label %393

393:                                              ; preds = %392
  %394 = load i32, ptr %6, align 4
  %395 = add nsw i32 %394, 1
  store i32 %395, ptr %6, align 4
  br label %364, !llvm.loop !21

396:                                              ; preds = %364
  %397 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef -4, ptr noundef @.str.51, i32 noundef %397)
  %398 = load i32, ptr @g_1001, align 4
  %399 = zext i32 %398 to i64
  %400 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %399, ptr noundef @.str.52, i32 noundef %400)
  store i32 0, ptr %6, align 4
  br label %401

401:                                              ; preds = %441, %396
  %402 = load i32, ptr %6, align 4
  %403 = icmp slt i32 %402, 10
  br i1 %403, label %404, label %444

404:                                              ; preds = %401
  store i32 0, ptr %7, align 4
  br label %405

405:                                              ; preds = %437, %404
  %406 = load i32, ptr %7, align 4
  %407 = icmp slt i32 %406, 6
  br i1 %407, label %408, label %440

408:                                              ; preds = %405
  store i32 0, ptr %8, align 4
  br label %409

409:                                              ; preds = %433, %408
  %410 = load i32, ptr %8, align 4
  %411 = icmp slt i32 %410, 1
  br i1 %411, label %412, label %436

412:                                              ; preds = %409
  %413 = load i32, ptr %6, align 4
  %414 = sext i32 %413 to i64
  %415 = getelementptr inbounds [10 x [6 x [1 x i32]]], ptr @g_1092, i64 0, i64 %414
  %416 = load i32, ptr %7, align 4
  %417 = sext i32 %416 to i64
  %418 = getelementptr inbounds [6 x [1 x i32]], ptr %415, i64 0, i64 %417
  %419 = load i32, ptr %8, align 4
  %420 = sext i32 %419 to i64
  %421 = getelementptr inbounds [1 x i32], ptr %418, i64 0, i64 %420
  %422 = load i32, ptr %421, align 4
  %423 = zext i32 %422 to i64
  %424 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %423, ptr noundef @.str.53, i32 noundef %424)
  %425 = load i32, ptr %9, align 4
  %426 = icmp ne i32 %425, 0
  br i1 %426, label %427, label %432

427:                                              ; preds = %412
  %428 = load i32, ptr %6, align 4
  %429 = load i32, ptr %7, align 4
  %430 = load i32, ptr %8, align 4
  %431 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %428, i32 noundef %429, i32 noundef %430)
  br label %432

432:                                              ; preds = %427, %412
  br label %433

433:                                              ; preds = %432
  %434 = load i32, ptr %8, align 4
  %435 = add nsw i32 %434, 1
  store i32 %435, ptr %8, align 4
  br label %409, !llvm.loop !22

436:                                              ; preds = %409
  br label %437

437:                                              ; preds = %436
  %438 = load i32, ptr %7, align 4
  %439 = add nsw i32 %438, 1
  store i32 %439, ptr %7, align 4
  br label %405, !llvm.loop !23

440:                                              ; preds = %405
  br label %441

441:                                              ; preds = %440
  %442 = load i32, ptr %6, align 4
  %443 = add nsw i32 %442, 1
  store i32 %443, ptr %6, align 4
  br label %401, !llvm.loop !24

444:                                              ; preds = %401
  %445 = load i32, ptr @g_1100, align 4
  %446 = zext i32 %445 to i64
  %447 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %446, ptr noundef @.str.54, i32 noundef %447)
  %448 = load i32, ptr @g_1164, align 4
  %449 = zext i32 %448 to i64
  %450 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %449, ptr noundef @.str.55, i32 noundef %450)
  %451 = load volatile i64, ptr @g_1361, align 8
  %452 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %451, ptr noundef @.str.56, i32 noundef %452)
  %453 = load volatile i32, ptr @g_1406, align 8
  %454 = and i32 %453, 1073741823
  %455 = zext i32 %454 to i64
  %456 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %455, ptr noundef @.str.57, i32 noundef %456)
  %457 = load volatile i32, ptr @g_1476, align 8
  %458 = and i32 %457, 1073741823
  %459 = zext i32 %458 to i64
  %460 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %459, ptr noundef @.str.58, i32 noundef %460)
  %461 = load i64, ptr @g_1601, align 8
  %462 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %461, ptr noundef @.str.59, i32 noundef %462)
  %463 = load i64, ptr @g_1677, align 8
  %464 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %463, ptr noundef @.str.60, i32 noundef %464)
  %465 = load i32, ptr @g_1704, align 4
  %466 = zext i32 %465 to i64
  %467 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %466, ptr noundef @.str.61, i32 noundef %467)
  %468 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef 28436, ptr noundef @.str.62, i32 noundef %468)
  store i32 0, ptr %6, align 4
  br label %469

469:                                              ; preds = %486, %444
  %470 = load i32, ptr %6, align 4
  %471 = icmp slt i32 %470, 5
  br i1 %471, label %472, label %489

472:                                              ; preds = %469
  %473 = load i32, ptr %6, align 4
  %474 = sext i32 %473 to i64
  %475 = getelementptr inbounds [5 x %union.U0], ptr @g_1846, i64 0, i64 %474
  %476 = load volatile i32, ptr %475, align 8
  %477 = and i32 %476, 1073741823
  %478 = zext i32 %477 to i64
  %479 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %478, ptr noundef @.str.63, i32 noundef %479)
  %480 = load i32, ptr %9, align 4
  %481 = icmp ne i32 %480, 0
  br i1 %481, label %482, label %485

482:                                              ; preds = %472
  %483 = load i32, ptr %6, align 4
  %484 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %483)
  br label %485

485:                                              ; preds = %482, %472
  br label %486

486:                                              ; preds = %485
  %487 = load i32, ptr %6, align 4
  %488 = add nsw i32 %487, 1
  store i32 %488, ptr %6, align 4
  br label %469, !llvm.loop !25

489:                                              ; preds = %469
  store i32 0, ptr %6, align 4
  br label %490

490:                                              ; preds = %531, %489
  %491 = load i32, ptr %6, align 4
  %492 = icmp slt i32 %491, 7
  br i1 %492, label %493, label %534

493:                                              ; preds = %490
  store i32 0, ptr %7, align 4
  br label %494

494:                                              ; preds = %527, %493
  %495 = load i32, ptr %7, align 4
  %496 = icmp slt i32 %495, 1
  br i1 %496, label %497, label %530

497:                                              ; preds = %494
  store i32 0, ptr %8, align 4
  br label %498

498:                                              ; preds = %523, %497
  %499 = load i32, ptr %8, align 4
  %500 = icmp slt i32 %499, 1
  br i1 %500, label %501, label %526

501:                                              ; preds = %498
  %502 = load i32, ptr %6, align 4
  %503 = sext i32 %502 to i64
  %504 = getelementptr inbounds [7 x [1 x [1 x %union.U0]]], ptr @g_2092, i64 0, i64 %503
  %505 = load i32, ptr %7, align 4
  %506 = sext i32 %505 to i64
  %507 = getelementptr inbounds [1 x [1 x %union.U0]], ptr %504, i64 0, i64 %506
  %508 = load i32, ptr %8, align 4
  %509 = sext i32 %508 to i64
  %510 = getelementptr inbounds [1 x %union.U0], ptr %507, i64 0, i64 %509
  %511 = load volatile i32, ptr %510, align 8
  %512 = and i32 %511, 1073741823
  %513 = zext i32 %512 to i64
  %514 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %513, ptr noundef @.str.64, i32 noundef %514)
  %515 = load i32, ptr %9, align 4
  %516 = icmp ne i32 %515, 0
  br i1 %516, label %517, label %522

517:                                              ; preds = %501
  %518 = load i32, ptr %6, align 4
  %519 = load i32, ptr %7, align 4
  %520 = load i32, ptr %8, align 4
  %521 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %518, i32 noundef %519, i32 noundef %520)
  br label %522

522:                                              ; preds = %517, %501
  br label %523

523:                                              ; preds = %522
  %524 = load i32, ptr %8, align 4
  %525 = add nsw i32 %524, 1
  store i32 %525, ptr %8, align 4
  br label %498, !llvm.loop !26

526:                                              ; preds = %498
  br label %527

527:                                              ; preds = %526
  %528 = load i32, ptr %7, align 4
  %529 = add nsw i32 %528, 1
  store i32 %529, ptr %7, align 4
  br label %494, !llvm.loop !27

530:                                              ; preds = %494
  br label %531

531:                                              ; preds = %530
  %532 = load i32, ptr %6, align 4
  %533 = add nsw i32 %532, 1
  store i32 %533, ptr %6, align 4
  br label %490, !llvm.loop !28

534:                                              ; preds = %490
  store i32 0, ptr %6, align 4
  br label %535

535:                                              ; preds = %563, %534
  %536 = load i32, ptr %6, align 4
  %537 = icmp slt i32 %536, 7
  br i1 %537, label %538, label %566

538:                                              ; preds = %535
  store i32 0, ptr %7, align 4
  br label %539

539:                                              ; preds = %559, %538
  %540 = load i32, ptr %7, align 4
  %541 = icmp slt i32 %540, 6
  br i1 %541, label %542, label %562

542:                                              ; preds = %539
  %543 = load i32, ptr %6, align 4
  %544 = sext i32 %543 to i64
  %545 = getelementptr inbounds [7 x [6 x i16]], ptr @g_2120, i64 0, i64 %544
  %546 = load i32, ptr %7, align 4
  %547 = sext i32 %546 to i64
  %548 = getelementptr inbounds [6 x i16], ptr %545, i64 0, i64 %547
  %549 = load i16, ptr %548, align 2
  %550 = sext i16 %549 to i64
  %551 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %550, ptr noundef @.str.65, i32 noundef %551)
  %552 = load i32, ptr %9, align 4
  %553 = icmp ne i32 %552, 0
  br i1 %553, label %554, label %558

554:                                              ; preds = %542
  %555 = load i32, ptr %6, align 4
  %556 = load i32, ptr %7, align 4
  %557 = call i32 (ptr, ...) @printf(ptr noundef @.str.27, i32 noundef %555, i32 noundef %556)
  br label %558

558:                                              ; preds = %554, %542
  br label %559

559:                                              ; preds = %558
  %560 = load i32, ptr %7, align 4
  %561 = add nsw i32 %560, 1
  store i32 %561, ptr %7, align 4
  br label %539, !llvm.loop !29

562:                                              ; preds = %539
  br label %563

563:                                              ; preds = %562
  %564 = load i32, ptr %6, align 4
  %565 = add nsw i32 %564, 1
  store i32 %565, ptr %6, align 4
  br label %535, !llvm.loop !30

566:                                              ; preds = %535
  store i32 0, ptr %6, align 4
  br label %567

567:                                              ; preds = %582, %566
  %568 = load i32, ptr %6, align 4
  %569 = icmp slt i32 %568, 3
  br i1 %569, label %570, label %585

570:                                              ; preds = %567
  %571 = load i32, ptr %6, align 4
  %572 = sext i32 %571 to i64
  %573 = getelementptr inbounds [3 x i64], ptr @g_2124, i64 0, i64 %572
  %574 = load i64, ptr %573, align 8
  %575 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %574, ptr noundef @.str.66, i32 noundef %575)
  %576 = load i32, ptr %9, align 4
  %577 = icmp ne i32 %576, 0
  br i1 %577, label %578, label %581

578:                                              ; preds = %570
  %579 = load i32, ptr %6, align 4
  %580 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %579)
  br label %581

581:                                              ; preds = %578, %570
  br label %582

582:                                              ; preds = %581
  %583 = load i32, ptr %6, align 4
  %584 = add nsw i32 %583, 1
  store i32 %584, ptr %6, align 4
  br label %567, !llvm.loop !31

585:                                              ; preds = %567
  %586 = load volatile i32, ptr @g_2128, align 8
  %587 = and i32 %586, 1073741823
  %588 = zext i32 %587 to i64
  %589 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %588, ptr noundef @.str.67, i32 noundef %589)
  store i32 0, ptr %6, align 4
  br label %590

590:                                              ; preds = %607, %585
  %591 = load i32, ptr %6, align 4
  %592 = icmp slt i32 %591, 8
  br i1 %592, label %593, label %610

593:                                              ; preds = %590
  %594 = load i32, ptr %6, align 4
  %595 = sext i32 %594 to i64
  %596 = getelementptr inbounds [8 x %union.U0], ptr @g_2255, i64 0, i64 %595
  %597 = load volatile i32, ptr %596, align 8
  %598 = and i32 %597, 1073741823
  %599 = zext i32 %598 to i64
  %600 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %599, ptr noundef @.str.68, i32 noundef %600)
  %601 = load i32, ptr %9, align 4
  %602 = icmp ne i32 %601, 0
  br i1 %602, label %603, label %606

603:                                              ; preds = %593
  %604 = load i32, ptr %6, align 4
  %605 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %604)
  br label %606

606:                                              ; preds = %603, %593
  br label %607

607:                                              ; preds = %606
  %608 = load i32, ptr %6, align 4
  %609 = add nsw i32 %608, 1
  store i32 %609, ptr %6, align 4
  br label %590, !llvm.loop !32

610:                                              ; preds = %590
  store i32 0, ptr %6, align 4
  br label %611

611:                                              ; preds = %640, %610
  %612 = load i32, ptr %6, align 4
  %613 = icmp slt i32 %612, 3
  br i1 %613, label %614, label %643

614:                                              ; preds = %611
  store i32 0, ptr %7, align 4
  br label %615

615:                                              ; preds = %636, %614
  %616 = load i32, ptr %7, align 4
  %617 = icmp slt i32 %616, 1
  br i1 %617, label %618, label %639

618:                                              ; preds = %615
  %619 = load i32, ptr %6, align 4
  %620 = sext i32 %619 to i64
  %621 = getelementptr inbounds [3 x [1 x %union.U0]], ptr @g_2332, i64 0, i64 %620
  %622 = load i32, ptr %7, align 4
  %623 = sext i32 %622 to i64
  %624 = getelementptr inbounds [1 x %union.U0], ptr %621, i64 0, i64 %623
  %625 = load volatile i32, ptr %624, align 8
  %626 = and i32 %625, 1073741823
  %627 = zext i32 %626 to i64
  %628 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %627, ptr noundef @.str.69, i32 noundef %628)
  %629 = load i32, ptr %9, align 4
  %630 = icmp ne i32 %629, 0
  br i1 %630, label %631, label %635

631:                                              ; preds = %618
  %632 = load i32, ptr %6, align 4
  %633 = load i32, ptr %7, align 4
  %634 = call i32 (ptr, ...) @printf(ptr noundef @.str.27, i32 noundef %632, i32 noundef %633)
  br label %635

635:                                              ; preds = %631, %618
  br label %636

636:                                              ; preds = %635
  %637 = load i32, ptr %7, align 4
  %638 = add nsw i32 %637, 1
  store i32 %638, ptr %7, align 4
  br label %615, !llvm.loop !33

639:                                              ; preds = %615
  br label %640

640:                                              ; preds = %639
  %641 = load i32, ptr %6, align 4
  %642 = add nsw i32 %641, 1
  store i32 %642, ptr %6, align 4
  br label %611, !llvm.loop !34

643:                                              ; preds = %611
  %644 = load volatile i32, ptr @g_2333, align 8
  %645 = and i32 %644, 1073741823
  %646 = zext i32 %645 to i64
  %647 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %646, ptr noundef @.str.70, i32 noundef %647)
  store i32 0, ptr %6, align 4
  br label %648

648:                                              ; preds = %665, %643
  %649 = load i32, ptr %6, align 4
  %650 = icmp slt i32 %649, 7
  br i1 %650, label %651, label %668

651:                                              ; preds = %648
  %652 = load i32, ptr %6, align 4
  %653 = sext i32 %652 to i64
  %654 = getelementptr inbounds [7 x %union.U0], ptr @g_2334, i64 0, i64 %653
  %655 = load volatile i32, ptr %654, align 8
  %656 = and i32 %655, 1073741823
  %657 = zext i32 %656 to i64
  %658 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %657, ptr noundef @.str.71, i32 noundef %658)
  %659 = load i32, ptr %9, align 4
  %660 = icmp ne i32 %659, 0
  br i1 %660, label %661, label %664

661:                                              ; preds = %651
  %662 = load i32, ptr %6, align 4
  %663 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %662)
  br label %664

664:                                              ; preds = %661, %651
  br label %665

665:                                              ; preds = %664
  %666 = load i32, ptr %6, align 4
  %667 = add nsw i32 %666, 1
  store i32 %667, ptr %6, align 4
  br label %648, !llvm.loop !35

668:                                              ; preds = %648
  %669 = load volatile i32, ptr @g_2335, align 8
  %670 = and i32 %669, 1073741823
  %671 = zext i32 %670 to i64
  %672 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %671, ptr noundef @.str.72, i32 noundef %672)
  %673 = load i64, ptr @g_2341, align 8
  %674 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %673, ptr noundef @.str.73, i32 noundef %674)
  %675 = load i64, ptr @g_2342, align 8
  %676 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %675, ptr noundef @.str.74, i32 noundef %676)
  %677 = load i16, ptr @g_2524, align 2
  %678 = sext i16 %677 to i64
  %679 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %678, ptr noundef @.str.75, i32 noundef %679)
  %680 = load i8, ptr @g_2548, align 1
  %681 = sext i8 %680 to i64
  %682 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %681, ptr noundef @.str.76, i32 noundef %682)
  %683 = load i8, ptr @g_2590, align 1
  %684 = sext i8 %683 to i64
  %685 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %684, ptr noundef @.str.77, i32 noundef %685)
  %686 = load volatile i32, ptr @g_2596, align 8
  %687 = and i32 %686, 1073741823
  %688 = zext i32 %687 to i64
  %689 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %688, ptr noundef @.str.78, i32 noundef %689)
  store i32 0, ptr %6, align 4
  br label %690

690:                                              ; preds = %707, %668
  %691 = load i32, ptr %6, align 4
  %692 = icmp slt i32 %691, 9
  br i1 %692, label %693, label %710

693:                                              ; preds = %690
  %694 = load i32, ptr %6, align 4
  %695 = sext i32 %694 to i64
  %696 = getelementptr inbounds [9 x %union.U0], ptr @g_2598, i64 0, i64 %695
  %697 = load volatile i32, ptr %696, align 8
  %698 = and i32 %697, 1073741823
  %699 = zext i32 %698 to i64
  %700 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %699, ptr noundef @.str.79, i32 noundef %700)
  %701 = load i32, ptr %9, align 4
  %702 = icmp ne i32 %701, 0
  br i1 %702, label %703, label %706

703:                                              ; preds = %693
  %704 = load i32, ptr %6, align 4
  %705 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %704)
  br label %706

706:                                              ; preds = %703, %693
  br label %707

707:                                              ; preds = %706
  %708 = load i32, ptr %6, align 4
  %709 = add nsw i32 %708, 1
  store i32 %709, ptr %6, align 4
  br label %690, !llvm.loop !36

710:                                              ; preds = %690
  store i32 0, ptr %6, align 4
  br label %711

711:                                              ; preds = %751, %710
  %712 = load i32, ptr %6, align 4
  %713 = icmp slt i32 %712, 5
  br i1 %713, label %714, label %754

714:                                              ; preds = %711
  store i32 0, ptr %7, align 4
  br label %715

715:                                              ; preds = %747, %714
  %716 = load i32, ptr %7, align 4
  %717 = icmp slt i32 %716, 1
  br i1 %717, label %718, label %750

718:                                              ; preds = %715
  store i32 0, ptr %8, align 4
  br label %719

719:                                              ; preds = %743, %718
  %720 = load i32, ptr %8, align 4
  %721 = icmp slt i32 %720, 8
  br i1 %721, label %722, label %746

722:                                              ; preds = %719
  %723 = load i32, ptr %6, align 4
  %724 = sext i32 %723 to i64
  %725 = getelementptr inbounds [5 x [1 x [8 x i32]]], ptr @g_2751, i64 0, i64 %724
  %726 = load i32, ptr %7, align 4
  %727 = sext i32 %726 to i64
  %728 = getelementptr inbounds [1 x [8 x i32]], ptr %725, i64 0, i64 %727
  %729 = load i32, ptr %8, align 4
  %730 = sext i32 %729 to i64
  %731 = getelementptr inbounds [8 x i32], ptr %728, i64 0, i64 %730
  %732 = load i32, ptr %731, align 4
  %733 = zext i32 %732 to i64
  %734 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %733, ptr noundef @.str.80, i32 noundef %734)
  %735 = load i32, ptr %9, align 4
  %736 = icmp ne i32 %735, 0
  br i1 %736, label %737, label %742

737:                                              ; preds = %722
  %738 = load i32, ptr %6, align 4
  %739 = load i32, ptr %7, align 4
  %740 = load i32, ptr %8, align 4
  %741 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %738, i32 noundef %739, i32 noundef %740)
  br label %742

742:                                              ; preds = %737, %722
  br label %743

743:                                              ; preds = %742
  %744 = load i32, ptr %8, align 4
  %745 = add nsw i32 %744, 1
  store i32 %745, ptr %8, align 4
  br label %719, !llvm.loop !37

746:                                              ; preds = %719
  br label %747

747:                                              ; preds = %746
  %748 = load i32, ptr %7, align 4
  %749 = add nsw i32 %748, 1
  store i32 %749, ptr %7, align 4
  br label %715, !llvm.loop !38

750:                                              ; preds = %715
  br label %751

751:                                              ; preds = %750
  %752 = load i32, ptr %6, align 4
  %753 = add nsw i32 %752, 1
  store i32 %753, ptr %6, align 4
  br label %711, !llvm.loop !39

754:                                              ; preds = %711
  store i32 0, ptr %6, align 4
  br label %755

755:                                              ; preds = %795, %754
  %756 = load i32, ptr %6, align 4
  %757 = icmp slt i32 %756, 3
  br i1 %757, label %758, label %798

758:                                              ; preds = %755
  store i32 0, ptr %7, align 4
  br label %759

759:                                              ; preds = %791, %758
  %760 = load i32, ptr %7, align 4
  %761 = icmp slt i32 %760, 5
  br i1 %761, label %762, label %794

762:                                              ; preds = %759
  store i32 0, ptr %8, align 4
  br label %763

763:                                              ; preds = %787, %762
  %764 = load i32, ptr %8, align 4
  %765 = icmp slt i32 %764, 3
  br i1 %765, label %766, label %790

766:                                              ; preds = %763
  %767 = load i32, ptr %6, align 4
  %768 = sext i32 %767 to i64
  %769 = getelementptr inbounds [3 x [5 x [3 x i16]]], ptr @g_2837, i64 0, i64 %768
  %770 = load i32, ptr %7, align 4
  %771 = sext i32 %770 to i64
  %772 = getelementptr inbounds [5 x [3 x i16]], ptr %769, i64 0, i64 %771
  %773 = load i32, ptr %8, align 4
  %774 = sext i32 %773 to i64
  %775 = getelementptr inbounds [3 x i16], ptr %772, i64 0, i64 %774
  %776 = load i16, ptr %775, align 2
  %777 = zext i16 %776 to i64
  %778 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %777, ptr noundef @.str.81, i32 noundef %778)
  %779 = load i32, ptr %9, align 4
  %780 = icmp ne i32 %779, 0
  br i1 %780, label %781, label %786

781:                                              ; preds = %766
  %782 = load i32, ptr %6, align 4
  %783 = load i32, ptr %7, align 4
  %784 = load i32, ptr %8, align 4
  %785 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %782, i32 noundef %783, i32 noundef %784)
  br label %786

786:                                              ; preds = %781, %766
  br label %787

787:                                              ; preds = %786
  %788 = load i32, ptr %8, align 4
  %789 = add nsw i32 %788, 1
  store i32 %789, ptr %8, align 4
  br label %763, !llvm.loop !40

790:                                              ; preds = %763
  br label %791

791:                                              ; preds = %790
  %792 = load i32, ptr %7, align 4
  %793 = add nsw i32 %792, 1
  store i32 %793, ptr %7, align 4
  br label %759, !llvm.loop !41

794:                                              ; preds = %759
  br label %795

795:                                              ; preds = %794
  %796 = load i32, ptr %6, align 4
  %797 = add nsw i32 %796, 1
  store i32 %797, ptr %6, align 4
  br label %755, !llvm.loop !42

798:                                              ; preds = %755
  store i32 0, ptr %6, align 4
  br label %799

799:                                              ; preds = %816, %798
  %800 = load i32, ptr %6, align 4
  %801 = icmp slt i32 %800, 8
  br i1 %801, label %802, label %819

802:                                              ; preds = %799
  %803 = load i32, ptr %6, align 4
  %804 = sext i32 %803 to i64
  %805 = getelementptr inbounds [8 x %union.U0], ptr @g_3052, i64 0, i64 %804
  %806 = load volatile i32, ptr %805, align 8
  %807 = and i32 %806, 1073741823
  %808 = zext i32 %807 to i64
  %809 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %808, ptr noundef @.str.82, i32 noundef %809)
  %810 = load i32, ptr %9, align 4
  %811 = icmp ne i32 %810, 0
  br i1 %811, label %812, label %815

812:                                              ; preds = %802
  %813 = load i32, ptr %6, align 4
  %814 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %813)
  br label %815

815:                                              ; preds = %812, %802
  br label %816

816:                                              ; preds = %815
  %817 = load i32, ptr %6, align 4
  %818 = add nsw i32 %817, 1
  store i32 %818, ptr %6, align 4
  br label %799, !llvm.loop !43

819:                                              ; preds = %799
  store i32 0, ptr %6, align 4
  br label %820

820:                                              ; preds = %836, %819
  %821 = load i32, ptr %6, align 4
  %822 = icmp slt i32 %821, 3
  br i1 %822, label %823, label %839

823:                                              ; preds = %820
  %824 = load i32, ptr %6, align 4
  %825 = sext i32 %824 to i64
  %826 = getelementptr inbounds [3 x i32], ptr @g_3099, i64 0, i64 %825
  %827 = load i32, ptr %826, align 4
  %828 = sext i32 %827 to i64
  %829 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %828, ptr noundef @.str.83, i32 noundef %829)
  %830 = load i32, ptr %9, align 4
  %831 = icmp ne i32 %830, 0
  br i1 %831, label %832, label %835

832:                                              ; preds = %823
  %833 = load i32, ptr %6, align 4
  %834 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %833)
  br label %835

835:                                              ; preds = %832, %823
  br label %836

836:                                              ; preds = %835
  %837 = load i32, ptr %6, align 4
  %838 = add nsw i32 %837, 1
  store i32 %838, ptr %6, align 4
  br label %820, !llvm.loop !44

839:                                              ; preds = %820
  %840 = load i8, ptr @g_3100, align 1
  %841 = sext i8 %840 to i64
  %842 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %841, ptr noundef @.str.84, i32 noundef %842)
  %843 = load i8, ptr @g_3215, align 1
  %844 = sext i8 %843 to i64
  %845 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %844, ptr noundef @.str.85, i32 noundef %845)
  store i32 0, ptr %6, align 4
  br label %846

846:                                              ; preds = %875, %839
  %847 = load i32, ptr %6, align 4
  %848 = icmp slt i32 %847, 2
  br i1 %848, label %849, label %878

849:                                              ; preds = %846
  store i32 0, ptr %7, align 4
  br label %850

850:                                              ; preds = %871, %849
  %851 = load i32, ptr %7, align 4
  %852 = icmp slt i32 %851, 6
  br i1 %852, label %853, label %874

853:                                              ; preds = %850
  %854 = load i32, ptr %6, align 4
  %855 = sext i32 %854 to i64
  %856 = getelementptr inbounds [2 x [6 x %union.U0]], ptr @g_3233, i64 0, i64 %855
  %857 = load i32, ptr %7, align 4
  %858 = sext i32 %857 to i64
  %859 = getelementptr inbounds [6 x %union.U0], ptr %856, i64 0, i64 %858
  %860 = load volatile i32, ptr %859, align 8
  %861 = and i32 %860, 1073741823
  %862 = zext i32 %861 to i64
  %863 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %862, ptr noundef @.str.86, i32 noundef %863)
  %864 = load i32, ptr %9, align 4
  %865 = icmp ne i32 %864, 0
  br i1 %865, label %866, label %870

866:                                              ; preds = %853
  %867 = load i32, ptr %6, align 4
  %868 = load i32, ptr %7, align 4
  %869 = call i32 (ptr, ...) @printf(ptr noundef @.str.27, i32 noundef %867, i32 noundef %868)
  br label %870

870:                                              ; preds = %866, %853
  br label %871

871:                                              ; preds = %870
  %872 = load i32, ptr %7, align 4
  %873 = add nsw i32 %872, 1
  store i32 %873, ptr %7, align 4
  br label %850, !llvm.loop !45

874:                                              ; preds = %850
  br label %875

875:                                              ; preds = %874
  %876 = load i32, ptr %6, align 4
  %877 = add nsw i32 %876, 1
  store i32 %877, ptr %6, align 4
  br label %846, !llvm.loop !46

878:                                              ; preds = %846
  %879 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef 940982221, ptr noundef @.str.87, i32 noundef %879)
  %880 = load i16, ptr @g_3335, align 2
  %881 = sext i16 %880 to i64
  %882 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %881, ptr noundef @.str.88, i32 noundef %882)
  %883 = load i32, ptr @g_3479, align 4
  %884 = sext i32 %883 to i64
  %885 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %884, ptr noundef @.str.89, i32 noundef %885)
  %886 = load i32, ptr @g_3480, align 4
  %887 = sext i32 %886 to i64
  %888 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %887, ptr noundef @.str.90, i32 noundef %888)
  %889 = load i64, ptr @g_3568, align 8
  %890 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %889, ptr noundef @.str.91, i32 noundef %890)
  %891 = load volatile i32, ptr @g_3598, align 8
  %892 = and i32 %891, 1073741823
  %893 = zext i32 %892 to i64
  %894 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %893, ptr noundef @.str.92, i32 noundef %894)
  %895 = load volatile i32, ptr @g_3613, align 8
  %896 = and i32 %895, 1073741823
  %897 = zext i32 %896 to i64
  %898 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %897, ptr noundef @.str.93, i32 noundef %898)
  %899 = load i32, ptr @crc32_context, align 4
  %900 = zext i32 %899 to i64
  %901 = xor i64 %900, 4294967295
  %902 = trunc i64 %901 to i32
  %903 = load i32, ptr %9, align 4
  call void @platform_main_end(i32 noundef %902, i32 noundef %903)
  ret i32 0
}

; Function Attrs: nounwind willreturn memory(read)
declare i32 @strcmp(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @platform_main_begin() #0 {
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @crc32_gentab() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 -306674912, ptr %2, align 4
  store i32 0, ptr %3, align 4
  br label %5

5:                                                ; preds = %33, %0
  %6 = load i32, ptr %3, align 4
  %7 = icmp slt i32 %6, 256
  br i1 %7, label %8, label %36

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4
  store i32 %9, ptr %1, align 4
  store i32 8, ptr %4, align 4
  br label %10

10:                                               ; preds = %25, %8
  %11 = load i32, ptr %4, align 4
  %12 = icmp sgt i32 %11, 0
  br i1 %12, label %13, label %28

13:                                               ; preds = %10
  %14 = load i32, ptr %1, align 4
  %15 = and i32 %14, 1
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %17, label %21

17:                                               ; preds = %13
  %18 = load i32, ptr %1, align 4
  %19 = lshr i32 %18, 1
  %20 = xor i32 %19, -306674912
  store i32 %20, ptr %1, align 4
  br label %24

21:                                               ; preds = %13
  %22 = load i32, ptr %1, align 4
  %23 = lshr i32 %22, 1
  store i32 %23, ptr %1, align 4
  br label %24

24:                                               ; preds = %21, %17
  br label %25

25:                                               ; preds = %24
  %26 = load i32, ptr %4, align 4
  %27 = add nsw i32 %26, -1
  store i32 %27, ptr %4, align 4
  br label %10, !llvm.loop !47

28:                                               ; preds = %10
  %29 = load i32, ptr %1, align 4
  %30 = load i32, ptr %3, align 4
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds [256 x i32], ptr @crc32_tab, i64 0, i64 %31
  store i32 %29, ptr %32, align 4
  br label %33

33:                                               ; preds = %28
  %34 = load i32, ptr %3, align 4
  %35 = add nsw i32 %34, 1
  store i32 %35, ptr %3, align 4
  br label %5, !llvm.loop !48

36:                                               ; preds = %5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @func_1() #0 {
  %1 = alloca i64, align 8
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  store i64 -1970036688755868569, ptr %1, align 8
  store ptr getelementptr inbounds ([10 x i32], ptr @g_23, i64 0, i64 7), ptr %2, align 8
  store i32 0, ptr @g_3, align 4
  br label %10

10:                                               ; preds = %81, %0
  %11 = load i32, ptr @g_3, align 4
  %12 = icmp sgt i32 %11, 14
  br i1 %12, label %13, label %84

13:                                               ; preds = %10
  store i64 -1851021354307706482, ptr %3, align 8
  store ptr @g_19, ptr %4, align 8
  store ptr %2, ptr %5, align 8
  store i32 1540072113, ptr %6, align 4
  store ptr null, ptr %7, align 8
  store ptr null, ptr %8, align 8
  store ptr @g_3480, ptr %9, align 8
  %14 = load i64, ptr %3, align 8
  %15 = load i64, ptr %1, align 8
  %16 = trunc i64 %15 to i32
  %17 = load i64, ptr %3, align 8
  %18 = load ptr, ptr %4, align 8
  store i32 -1439501322, ptr %18, align 4
  %19 = load i32, ptr @g_3, align 4
  %20 = sext i32 %19 to i64
  %21 = load volatile ptr, ptr @g_22, align 8
  %22 = load ptr, ptr %4, align 8
  %23 = icmp eq ptr getelementptr inbounds ([10 x i32], ptr @g_23, i64 0, i64 7), %22
  %24 = zext i1 %23 to i32
  %25 = trunc i32 %24 to i16
  %26 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %25, i16 noundef signext -1)
  %27 = load i32, ptr @g_23, align 16
  %28 = zext i32 %27 to i64
  %29 = icmp slt i64 %28, -4
  %30 = zext i1 %29 to i32
  %31 = sext i32 %30 to i64
  %32 = load i64, ptr %3, align 8
  %33 = icmp ule i64 %31, %32
  %34 = zext i1 %33 to i32
  %35 = load i32, ptr @g_3, align 4
  %36 = sext i32 %35 to i64
  %37 = load i32, ptr getelementptr inbounds ([10 x i32], ptr @g_23, i64 0, i64 7), align 4
  %38 = call i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %36, i32 noundef %37)
  %39 = trunc i64 %38 to i32
  %40 = call i32 @safe_mod_func_uint32_t_u_u(i32 noundef %39, i32 noundef -443625283)
  %41 = load ptr, ptr %2, align 8
  %42 = load i64, ptr %1, align 8
  %43 = trunc i64 %42 to i8
  %44 = load i32, ptr @g_3, align 4
  %45 = trunc i32 %44 to i8
  %46 = call ptr @func_24(i16 noundef signext 9171, ptr noundef %41, ptr noundef getelementptr inbounds ([10 x i32], ptr @g_23, i64 0, i64 3), i8 noundef zeroext %43, i8 noundef signext %45)
  %47 = load ptr, ptr %5, align 8
  store ptr %46, ptr %47, align 8
  %48 = icmp eq ptr %21, %46
  %49 = zext i1 %48 to i32
  %50 = sext i32 %49 to i64
  %51 = load i32, ptr %6, align 4
  %52 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %50, i32 noundef %51)
  %53 = trunc i64 %52 to i32
  %54 = call i64 @func_11(i32 noundef %16, i64 noundef %17, i32 noundef -1439501322, i64 noundef %20, i32 noundef %53)
  %55 = icmp ne i64 %54, 0
  br i1 %55, label %56, label %57

56:                                               ; preds = %13
  br label %57

57:                                               ; preds = %56, %13
  %58 = phi i1 [ false, %13 ], [ true, %56 ]
  %59 = zext i1 %58 to i32
  %60 = sext i32 %59 to i64
  %61 = icmp eq i64 %14, %60
  %62 = zext i1 %61 to i32
  %63 = sext i32 %62 to i64
  %64 = icmp sle i64 89, %63
  %65 = zext i1 %64 to i32
  %66 = trunc i32 %65 to i16
  %67 = load i64, ptr %1, align 8
  %68 = trunc i64 %67 to i16
  %69 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %66, i16 noundef zeroext %68)
  %70 = zext i16 %69 to i64
  %71 = load i64, ptr %3, align 8
  %72 = trunc i64 %71 to i32
  %73 = call i64 @safe_lshift_func_uint64_t_u_s(i64 noundef %70, i32 noundef %72)
  %74 = load i64, ptr %1, align 8
  %75 = xor i64 %73, %74
  %76 = load ptr, ptr %9, align 8
  %77 = load i32, ptr %76, align 4
  %78 = sext i32 %77 to i64
  %79 = xor i64 %78, %75
  %80 = trunc i64 %79 to i32
  store i32 %80, ptr %76, align 4
  br label %81

81:                                               ; preds = %57
  %82 = load i32, ptr @g_3, align 4
  %83 = add nsw i32 %82, 1
  store i32 %83, ptr @g_3, align 4
  br label %10, !llvm.loop !49

84:                                               ; preds = %10
  %85 = load i64, ptr %1, align 8
  %86 = trunc i64 %85 to i16
  ret i16 %86
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @transparent_crc(i64 noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store i64 %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load i64, ptr %4, align 8
  call void @crc32_8bytes(i64 noundef %7)
  %8 = load i32, ptr %6, align 4
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %10, label %16

10:                                               ; preds = %3
  %11 = load ptr, ptr %5, align 8
  %12 = load i32, ptr @crc32_context, align 4
  %13 = zext i32 %12 to i64
  %14 = xor i64 %13, 4294967295
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.121, ptr noundef %11, i64 noundef %14)
  br label %16

16:                                               ; preds = %10, %3
  ret void
}

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @platform_main_end(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = call i32 (ptr, ...) @printf(ptr noundef @.str.152, i32 noundef %5)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_lshift_func_uint64_t_u_s(i64 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %16, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp sge i32 %8, 32
  br i1 %9, label %16, label %10

10:                                               ; preds = %7
  %11 = load i64, ptr %3, align 8
  %12 = load i32, ptr %4, align 4
  %13 = zext i32 %12 to i64
  %14 = lshr i64 -1, %13
  %15 = icmp ugt i64 %11, %14
  br i1 %15, label %16, label %18

16:                                               ; preds = %10, %7, %2
  %17 = load i64, ptr %3, align 8
  br label %23

18:                                               ; preds = %10
  %19 = load i64, ptr %3, align 8
  %20 = load i32, ptr %4, align 4
  %21 = zext i32 %20 to i64
  %22 = shl i64 %19, %21
  br label %23

23:                                               ; preds = %18, %16
  %24 = phi i64 [ %17, %16 ], [ %22, %18 ]
  ret i64 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %0, i16 noundef zeroext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i16, align 2
  store i16 %0, ptr %3, align 2
  store i16 %1, ptr %4, align 2
  %5 = load i16, ptr %4, align 2
  %6 = zext i16 %5 to i32
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %2
  %9 = load i16, ptr %3, align 2
  %10 = zext i16 %9 to i32
  br label %17

11:                                               ; preds = %2
  %12 = load i16, ptr %3, align 2
  %13 = zext i16 %12 to i32
  %14 = load i16, ptr %4, align 2
  %15 = zext i16 %14 to i32
  %16 = sdiv i32 %13, %15
  br label %17

17:                                               ; preds = %11, %8
  %18 = phi i32 [ %10, %8 ], [ %16, %11 ]
  %19 = trunc i32 %18 to i16
  ret i16 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @func_11(i32 noundef %0, i64 noundef %1, i32 noundef %2, i64 noundef %3, i32 noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca i64, align 8
  %8 = alloca i32, align 4
  %9 = alloca i64, align 8
  %10 = alloca i32, align 4
  %11 = alloca i8, align 1
  store i32 %0, ptr %6, align 4
  store i64 %1, ptr %7, align 8
  store i32 %2, ptr %8, align 4
  store i64 %3, ptr %9, align 8
  store i32 %4, ptr %10, align 4
  store i8 0, ptr %11, align 1
  %12 = load i8, ptr %11, align 1
  %13 = sext i8 %12 to i64
  ret i64 %13
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_rshift_func_int64_t_s_s(i64 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i64, ptr %3, align 8
  %6 = icmp slt i64 %5, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp slt i32 %8, 0
  br i1 %9, label %13, label %10

10:                                               ; preds = %7
  %11 = load i32, ptr %4, align 4
  %12 = icmp sge i32 %11, 32
  br i1 %12, label %13, label %15

13:                                               ; preds = %10, %7, %2
  %14 = load i64, ptr %3, align 8
  br label %20

15:                                               ; preds = %10
  %16 = load i64, ptr %3, align 8
  %17 = load i32, ptr %4, align 4
  %18 = zext i32 %17 to i64
  %19 = ashr i64 %16, %18
  br label %20

20:                                               ; preds = %15, %13
  %21 = phi i64 [ %14, %13 ], [ %19, %15 ]
  ret i64 %21
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @func_24(i16 noundef signext %0, ptr noundef %1, ptr noundef %2, i8 noundef zeroext %3, i8 noundef signext %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i16, align 2
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i8, align 1
  %11 = alloca i8, align 1
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca [10 x [9 x i32]], align 16
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca [10 x [10 x [2 x ptr]]], align 16
  %20 = alloca [6 x i32], align 16
  %21 = alloca i64, align 8
  %22 = alloca ptr, align 8
  %23 = alloca ptr, align 8
  %24 = alloca ptr, align 8
  %25 = alloca [2 x ptr], align 16
  %26 = alloca i32, align 4
  %27 = alloca ptr, align 8
  %28 = alloca ptr, align 8
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca [5 x i8], align 1
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca i64, align 8
  %36 = alloca [7 x [4 x i32]], align 16
  %37 = alloca i32, align 4
  %38 = alloca i32, align 4
  %39 = alloca i8, align 1
  %40 = alloca i32, align 4
  %41 = alloca i32, align 4
  store i16 %0, ptr %7, align 2
  store ptr %1, ptr %8, align 8
  store ptr %2, ptr %9, align 8
  store i8 %3, ptr %10, align 1
  store i8 %4, ptr %11, align 1
  store i32 1, ptr %12, align 4
  store ptr null, ptr %13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %14, ptr align 16 @__const.func_24.l_3641, i64 360, i1 false)
  store ptr @g_249, ptr %15, align 8
  store ptr null, ptr %16, align 8
  store ptr @g_3598, ptr %17, align 8
  store ptr @g_2255, ptr %18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %19, ptr align 16 @__const.func_24.l_3646, i64 1600, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %20, ptr align 16 @__const.func_24.l_3647, i64 24, i1 false)
  store i64 -287810864624052480, ptr %21, align 8
  store ptr @g_542, ptr %22, align 8
  store ptr @g_322, ptr %23, align 8
  store ptr @g_798, ptr %24, align 8
  store i32 1, ptr %26, align 4
  store ptr getelementptr inbounds ([9 x [9 x ptr]], ptr @g_2702, i64 0, i64 1), ptr %27, align 8
  store ptr @g_1939, ptr %28, align 8
  store i32 0, ptr %29, align 4
  br label %42

42:                                               ; preds = %49, %5
  %43 = load i32, ptr %29, align 4
  %44 = icmp slt i32 %43, 2
  br i1 %44, label %45, label %52

45:                                               ; preds = %42
  %46 = load i32, ptr %29, align 4
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds [2 x ptr], ptr %25, i64 0, i64 %47
  store ptr %24, ptr %48, align 8
  br label %49

49:                                               ; preds = %45
  %50 = load i32, ptr %29, align 4
  %51 = add nsw i32 %50, 1
  store i32 %51, ptr %29, align 4
  br label %42, !llvm.loop !50

52:                                               ; preds = %42
  %53 = load i32, ptr %12, align 4
  %54 = load ptr, ptr %9, align 8
  %55 = call signext i8 @func_44(ptr noundef %54)
  %56 = sext i8 %55 to i64
  %57 = icmp sgt i64 0, %56
  %58 = zext i1 %57 to i32
  %59 = trunc i32 %58 to i16
  %60 = load ptr, ptr @g_2600, align 8
  %61 = load ptr, ptr %60, align 8
  %62 = load ptr, ptr %61, align 8
  store i16 %59, ptr %62, align 2
  %63 = load ptr, ptr %13, align 8
  %64 = load i64, ptr %21, align 8
  %65 = add i64 %64, 1
  store i64 %65, ptr %21, align 8
  %66 = load i8, ptr %11, align 1
  %67 = sext i8 %66 to i16
  %68 = load ptr, ptr %22, align 8
  store i16 %67, ptr %68, align 2
  %69 = load i8, ptr %11, align 1
  %70 = load i8, ptr %11, align 1
  %71 = sext i8 %70 to i32
  %72 = load ptr, ptr @g_1936, align 8
  %73 = load ptr, ptr %72, align 8
  %74 = icmp ne ptr %73, @g_322
  br i1 %74, label %79, label %75

75:                                               ; preds = %52
  %76 = load i8, ptr %10, align 1
  %77 = zext i8 %76 to i32
  %78 = icmp ne i32 %77, 0
  br label %79

79:                                               ; preds = %75, %52
  %80 = phi i1 [ true, %52 ], [ %78, %75 ]
  %81 = zext i1 %80 to i32
  %82 = icmp sge i32 %71, %81
  %83 = zext i1 %82 to i32
  %84 = load ptr, ptr %24, align 8
  store ptr %84, ptr @g_3657, align 8
  %85 = icmp ne ptr %84, null
  br i1 %85, label %87, label %86

86:                                               ; preds = %79
  br label %87

87:                                               ; preds = %86, %79
  %88 = phi i1 [ true, %79 ], [ true, %86 ]
  %89 = zext i1 %88 to i32
  %90 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %67, i16 noundef zeroext 13174)
  %91 = zext i16 %90 to i32
  %92 = getelementptr inbounds [10 x [9 x i32]], ptr %14, i64 0, i64 1
  %93 = getelementptr inbounds [9 x i32], ptr %92, i64 0, i64 3
  store i32 %91, ptr %93, align 4
  %94 = icmp ne i32 %91, 0
  br i1 %94, label %95, label %96

95:                                               ; preds = %87
  br label %96

96:                                               ; preds = %95, %87
  %97 = phi i1 [ false, %87 ], [ true, %95 ]
  %98 = zext i1 %97 to i32
  %99 = load i16, ptr %7, align 2
  %100 = sext i16 %99 to i32
  %101 = call i64 @func_37(i32 noundef %53, i16 noundef signext %59, ptr noundef %63, i64 noundef %65, i32 noundef %100)
  %102 = load ptr, ptr @g_931, align 8
  store ptr null, ptr %102, align 8
  %103 = load i32, ptr %12, align 4
  %104 = icmp sge i32 1, %103
  %105 = zext i1 %104 to i32
  %106 = load i8, ptr %11, align 1
  %107 = sext i8 %106 to i64
  %108 = and i64 -5, %107
  %109 = load i32, ptr %26, align 4
  %110 = load i16, ptr %7, align 2
  %111 = sext i16 %110 to i32
  %112 = icmp sgt i32 %109, %111
  %113 = zext i1 %112 to i32
  %114 = sext i32 %113 to i64
  %115 = icmp ult i64 %114, -5787428486156481025
  %116 = zext i1 %115 to i32
  %117 = load i8, ptr %11, align 1
  %118 = sext i8 %117 to i32
  %119 = xor i32 %116, %118
  %120 = sext i32 %119 to i64
  %121 = icmp eq i64 124, %120
  %122 = zext i1 %121 to i32
  %123 = sext i32 %122 to i64
  %124 = icmp eq i64 5, %123
  %125 = zext i1 %124 to i32
  %126 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef %105, i32 noundef %125)
  %127 = getelementptr inbounds [10 x [9 x i32]], ptr %14, i64 0, i64 3
  %128 = getelementptr inbounds [9 x i32], ptr %127, i64 0, i64 6
  %129 = load i32, ptr %128, align 4
  %130 = or i32 %129, %126
  store i32 %130, ptr %128, align 4
  store i16 0, ptr @g_250, align 8
  br label %131

131:                                              ; preds = %262, %96
  %132 = load i16, ptr @g_250, align 8
  %133 = sext i16 %132 to i32
  %134 = icmp sle i32 %133, 8
  br i1 %134, label %135, label %267

135:                                              ; preds = %131
  store i32 -7, ptr %33, align 4
  store i32 0, ptr %34, align 4
  br label %136

136:                                              ; preds = %143, %135
  %137 = load i32, ptr %34, align 4
  %138 = icmp slt i32 %137, 5
  br i1 %138, label %139, label %146

139:                                              ; preds = %136
  %140 = load i32, ptr %34, align 4
  %141 = sext i32 %140 to i64
  %142 = getelementptr inbounds [5 x i8], ptr %32, i64 0, i64 %141
  store i8 1, ptr %142, align 1
  br label %143

143:                                              ; preds = %139
  %144 = load i32, ptr %34, align 4
  %145 = add nsw i32 %144, 1
  store i32 %145, ptr %34, align 4
  br label %136, !llvm.loop !51

146:                                              ; preds = %136
  store i16 8, ptr @g_3041, align 8
  br label %147

147:                                              ; preds = %232, %146
  %148 = load i16, ptr @g_3041, align 8
  %149 = sext i16 %148 to i32
  %150 = icmp sge i32 %149, 1
  br i1 %150, label %151, label %237

151:                                              ; preds = %147
  store i64 7, ptr %35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %36, ptr align 16 @__const.func_24.l_3674, i64 112, i1 false)
  %152 = load ptr, ptr @g_1204, align 8
  %153 = load i64, ptr %152, align 8
  %154 = add i64 %153, -1
  store i64 %154, ptr %152, align 8
  %155 = load i8, ptr %11, align 1
  %156 = sext i8 %155 to i64
  %157 = xor i64 -1, %156
  %158 = icmp ule i64 %154, zext (i1 icmp eq (ptr getelementptr inbounds ([9 x [9 x ptr]], ptr @g_2702, i64 0, i64 1), ptr getelementptr (i8, ptr @g_2702, i64 72)) to i64)
  br i1 %158, label %189, label %159

159:                                              ; preds = %151
  %160 = load i8, ptr %11, align 1
  %161 = sext i8 %160 to i32
  %162 = load ptr, ptr %28, align 8
  %163 = icmp eq ptr null, %162
  %164 = zext i1 %163 to i32
  %165 = load i16, ptr %7, align 2
  %166 = sext i16 %165 to i32
  %167 = icmp eq i32 %164, %166
  %168 = zext i1 %167 to i32
  %169 = sext i32 %168 to i64
  %170 = getelementptr inbounds [5 x i8], ptr %32, i64 0, i64 3
  %171 = load i8, ptr %170, align 1
  %172 = and i64 %169, 704708512
  %173 = load ptr, ptr @g_1257, align 8
  %174 = load ptr, ptr %173, align 8
  %175 = load i64, ptr %174, align 8
  %176 = xor i64 %172, %175
  %177 = load i8, ptr %10, align 1
  %178 = zext i8 %177 to i32
  %179 = icmp sle i32 %161, %178
  %180 = zext i1 %179 to i32
  %181 = trunc i32 %180 to i16
  %182 = getelementptr inbounds [5 x i8], ptr %32, i64 0, i64 0
  %183 = load i8, ptr %182, align 1
  %184 = sext i8 %183 to i16
  %185 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %181, i16 noundef zeroext %184)
  %186 = zext i16 %185 to i64
  %187 = and i64 %186, -5342092281932339171
  %188 = icmp ne i64 %187, 0
  br label %189

189:                                              ; preds = %159, %151
  %190 = phi i1 [ true, %151 ], [ %188, %159 ]
  %191 = zext i1 %190 to i32
  %192 = load i8, ptr %10, align 1
  %193 = zext i8 %192 to i64
  %194 = icmp sgt i64 %193, 110
  %195 = zext i1 %194 to i32
  %196 = sext i32 %195 to i64
  %197 = load i64, ptr %35, align 8
  %198 = and i64 %197, %196
  store i64 %198, ptr %35, align 8
  %199 = load ptr, ptr @g_2738, align 8
  %200 = load ptr, ptr %199, align 8
  %201 = load ptr, ptr %200, align 8
  %202 = load i64, ptr %201, align 8
  %203 = getelementptr inbounds [5 x i8], ptr %32, i64 0, i64 0
  %204 = load i8, ptr %203, align 1
  %205 = sext i8 %204 to i64
  %206 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %202, i64 noundef %205)
  %207 = getelementptr inbounds [5 x i8], ptr %32, i64 0, i64 3
  %208 = load i8, ptr %207, align 1
  %209 = icmp ne i8 %208, 0
  %210 = xor i1 %209, true
  %211 = zext i1 %210 to i32
  %212 = sext i32 %211 to i64
  %213 = icmp ugt i64 %206, %212
  %214 = zext i1 %213 to i32
  %215 = load i32, ptr %33, align 4
  %216 = and i32 %215, %214
  store i32 %216, ptr %33, align 4
  %217 = load i8, ptr %11, align 1
  %218 = load i8, ptr %11, align 1
  %219 = sext i8 %218 to i32
  %220 = getelementptr inbounds [10 x [9 x i32]], ptr %14, i64 0, i64 4
  %221 = getelementptr inbounds [9 x i32], ptr %220, i64 0, i64 0
  store i32 %219, ptr %221, align 16
  %222 = getelementptr inbounds [7 x [4 x i32]], ptr %36, i64 0, i64 3
  %223 = getelementptr inbounds [4 x i32], ptr %222, i64 0, i64 0
  %224 = load i32, ptr %223, align 16
  %225 = or i32 %224, %219
  store i32 %225, ptr %223, align 16
  %226 = getelementptr inbounds [7 x [4 x i32]], ptr %36, i64 0, i64 3
  %227 = getelementptr inbounds [4 x i32], ptr %226, i64 0, i64 0
  %228 = load i32, ptr %227, align 16
  %229 = icmp ne i32 %228, 0
  br i1 %229, label %230, label %231

230:                                              ; preds = %189
  br label %232

231:                                              ; preds = %189
  br label %232

232:                                              ; preds = %231, %230
  %233 = load i16, ptr @g_3041, align 8
  %234 = sext i16 %233 to i32
  %235 = sub nsw i32 %234, 1
  %236 = trunc i32 %235 to i16
  store i16 %236, ptr @g_3041, align 8
  br label %147, !llvm.loop !52

237:                                              ; preds = %147
  %238 = load ptr, ptr @g_848, align 8
  %239 = load i32, ptr %238, align 4
  %240 = icmp ne i32 %239, 0
  br i1 %240, label %241, label %242

241:                                              ; preds = %237
  br label %262

242:                                              ; preds = %237
  store i8 0, ptr @g_2590, align 1
  br label %243

243:                                              ; preds = %256, %242
  %244 = load i8, ptr @g_2590, align 1
  %245 = sext i8 %244 to i32
  %246 = icmp sle i32 %245, 8
  br i1 %246, label %247, label %261

247:                                              ; preds = %243
  store i64 2, ptr @g_600, align 8
  br label %248

248:                                              ; preds = %252, %247
  %249 = load i64, ptr @g_600, align 8
  %250 = icmp ule i64 %249, 8
  br i1 %250, label %251, label %255

251:                                              ; preds = %248
  store ptr @g_1704, ptr %6, align 8
  br label %280

252:                                              ; No predecessors!
  %253 = load i64, ptr @g_600, align 8
  %254 = add i64 %253, 1
  store i64 %254, ptr @g_600, align 8
  br label %248, !llvm.loop !53

255:                                              ; preds = %248
  br label %256

256:                                              ; preds = %255
  %257 = load i8, ptr @g_2590, align 1
  %258 = sext i8 %257 to i32
  %259 = add nsw i32 %258, 1
  %260 = trunc i32 %259 to i8
  store i8 %260, ptr @g_2590, align 1
  br label %243, !llvm.loop !54

261:                                              ; preds = %243
  br label %262

262:                                              ; preds = %261, %241
  %263 = load i16, ptr @g_250, align 8
  %264 = sext i16 %263 to i32
  %265 = add nsw i32 %264, 1
  %266 = trunc i32 %265 to i16
  store i16 %266, ptr @g_250, align 8
  br label %131, !llvm.loop !55

267:                                              ; preds = %131
  store i16 28, ptr @g_1935, align 8
  br label %268

268:                                              ; preds = %276, %267
  %269 = load i16, ptr @g_1935, align 8
  %270 = sext i16 %269 to i32
  %271 = icmp slt i32 %270, -17
  br i1 %271, label %272, label %279

272:                                              ; preds = %268
  store i8 106, ptr %39, align 1
  store i32 0, ptr %40, align 4
  store i32 -5, ptr %41, align 4
  %273 = load i32, ptr %41, align 4
  %274 = add i32 %273, -1
  store i32 %274, ptr %41, align 4
  %275 = load ptr, ptr %13, align 8
  store ptr %275, ptr %6, align 8
  br label %280

276:                                              ; No predecessors!
  %277 = load i16, ptr @g_1935, align 8
  %278 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %277, i16 noundef zeroext 1)
  store i16 %278, ptr @g_1935, align 8
  br label %268, !llvm.loop !56

279:                                              ; preds = %268
  store ptr @g_1704, ptr %6, align 8
  br label %280

280:                                              ; preds = %279, %272, %251
  %281 = load ptr, ptr %6, align 8
  ret ptr %281
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_mod_func_uint32_t_u_u(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  %8 = load i32, ptr %3, align 4
  br label %13

9:                                                ; preds = %2
  %10 = load i32, ptr %3, align 4
  %11 = load i32, ptr %4, align 4
  %12 = urem i32 %10, %11
  br label %13

13:                                               ; preds = %9, %7
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ]
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp uge i32 %5, 32
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = load i64, ptr %3, align 8
  %9 = load i32, ptr %4, align 4
  %10 = zext i32 %9 to i64
  %11 = lshr i64 -1, %10
  %12 = icmp ugt i64 %8, %11
  br i1 %12, label %13, label %15

13:                                               ; preds = %7, %2
  %14 = load i64, ptr %3, align 8
  br label %20

15:                                               ; preds = %7
  %16 = load i64, ptr %3, align 8
  %17 = load i32, ptr %4, align 4
  %18 = zext i32 %17 to i64
  %19 = shl i64 %16, %18
  br label %20

20:                                               ; preds = %15, %13
  %21 = phi i64 [ %14, %13 ], [ %19, %15 ]
  ret i64 %21
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %0, i16 noundef signext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i16, align 2
  store i16 %0, ptr %3, align 2
  store i16 %1, ptr %4, align 2
  %5 = load i16, ptr %3, align 2
  %6 = sext i16 %5 to i32
  %7 = load i16, ptr %4, align 2
  %8 = sext i16 %7 to i32
  %9 = add nsw i32 %6, %8
  %10 = trunc i32 %9 to i16
  ret i16 %10
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @func_37(i32 noundef %0, i16 noundef signext %1, ptr noundef %2, i64 noundef %3, i32 noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca i16, align 2
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca i32, align 4
  store i32 %0, ptr %6, align 4
  store i16 %1, ptr %7, align 2
  store ptr %2, ptr %8, align 8
  store i64 %3, ptr %9, align 8
  store i32 %4, ptr %10, align 4
  %11 = load i32, ptr %6, align 4
  %12 = zext i32 %11 to i64
  ret i64 %12
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @func_44(ptr noundef %0) #0 {
  %2 = alloca i8, align 1
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca [4 x [3 x [7 x ptr]]], align 16
  %15 = alloca [8 x i64], align 16
  %16 = alloca i64, align 8
  %17 = alloca ptr, align 8
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i16, align 2
  %23 = alloca ptr, align 8
  %24 = alloca i16, align 2
  %25 = alloca ptr, align 8
  %26 = alloca ptr, align 8
  %27 = alloca i64, align 8
  %28 = alloca [5 x ptr], align 16
  %29 = alloca ptr, align 8
  %30 = alloca ptr, align 8
  %31 = alloca ptr, align 8
  %32 = alloca ptr, align 8
  %33 = alloca i16, align 2
  %34 = alloca [10 x [3 x [8 x i16]]], align 16
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  %38 = alloca i8, align 1
  %39 = alloca ptr, align 8
  %40 = alloca ptr, align 8
  %41 = alloca ptr, align 8
  %42 = alloca [5 x [7 x [6 x ptr]]], align 16
  %43 = alloca i32, align 4
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca [10 x [9 x [1 x ptr]]], align 16
  %47 = alloca ptr, align 8
  %48 = alloca ptr, align 8
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i64, align 8
  %55 = alloca [6 x ptr], align 16
  %56 = alloca i32, align 4
  %57 = alloca i32, align 4
  %58 = alloca i32, align 4
  %59 = alloca i32, align 4
  %60 = alloca i32, align 4
  %61 = alloca i8, align 1
  %62 = alloca i32, align 4
  %63 = alloca i64, align 8
  %64 = alloca i16, align 2
  %65 = alloca ptr, align 8
  %66 = alloca [1 x [1 x i64]], align 8
  %67 = alloca [4 x [1 x [10 x i32]]], align 16
  %68 = alloca [8 x ptr], align 16
  %69 = alloca ptr, align 8
  %70 = alloca i32, align 4
  %71 = alloca i32, align 4
  %72 = alloca i32, align 4
  %73 = alloca ptr, align 8
  %74 = alloca ptr, align 8
  %75 = alloca ptr, align 8
  %76 = alloca ptr, align 8
  %77 = alloca ptr, align 8
  %78 = alloca [2 x ptr], align 16
  %79 = alloca i32, align 4
  %80 = alloca i16, align 2
  %81 = alloca [1 x [2 x [3 x i32]]], align 16
  %82 = alloca i32, align 4
  %83 = alloca i32, align 4
  %84 = alloca i32, align 4
  %85 = alloca [3 x [7 x i32]], align 16
  %86 = alloca i32, align 4
  %87 = alloca i32, align 4
  %88 = alloca i32, align 4
  %89 = alloca i32, align 4
  %90 = alloca i32, align 4
  %91 = alloca ptr, align 8
  %92 = alloca i16, align 2
  %93 = alloca i32, align 4
  %94 = alloca [3 x [8 x [2 x ptr]]], align 16
  %95 = alloca ptr, align 8
  %96 = alloca [7 x i64], align 16
  %97 = alloca [1 x [4 x i32]], align 16
  %98 = alloca i8, align 1
  %99 = alloca ptr, align 8
  %100 = alloca i64, align 8
  %101 = alloca ptr, align 8
  %102 = alloca i32, align 4
  %103 = alloca i32, align 4
  %104 = alloca i32, align 4
  %105 = alloca i64, align 8
  %106 = alloca i32, align 4
  %107 = alloca i32, align 4
  %108 = alloca i32, align 4
  %109 = alloca i32, align 4
  %110 = alloca i32, align 4
  %111 = alloca [1 x [3 x i32]], align 4
  %112 = alloca i8, align 1
  %113 = alloca i16, align 2
  %114 = alloca ptr, align 8
  %115 = alloca i32, align 4
  %116 = alloca i32, align 4
  %117 = alloca ptr, align 8
  %118 = alloca ptr, align 8
  %119 = alloca ptr, align 8
  %120 = alloca [9 x ptr], align 16
  %121 = alloca i64, align 8
  %122 = alloca i32, align 4
  %123 = alloca ptr, align 8
  %124 = alloca [8 x i32], align 16
  %125 = alloca i32, align 4
  %126 = alloca i32, align 4
  %127 = alloca [9 x [10 x [2 x i32]]], align 16
  %128 = alloca ptr, align 8
  %129 = alloca i64, align 8
  %130 = alloca ptr, align 8
  %131 = alloca ptr, align 8
  %132 = alloca ptr, align 8
  %133 = alloca i64, align 8
  %134 = alloca i32, align 4
  %135 = alloca i32, align 4
  %136 = alloca i32, align 4
  %137 = alloca i64, align 8
  %138 = alloca [1 x i32], align 4
  %139 = alloca i32, align 4
  %140 = alloca ptr, align 8
  %141 = alloca ptr, align 8
  %142 = alloca ptr, align 8
  %143 = alloca ptr, align 8
  %144 = alloca ptr, align 8
  %145 = alloca ptr, align 8
  %146 = alloca i32, align 4
  %147 = alloca ptr, align 8
  %148 = alloca ptr, align 8
  %149 = alloca [8 x [2 x [6 x ptr]]], align 16
  %150 = alloca i32, align 4
  %151 = alloca [9 x [2 x i32]], align 16
  %152 = alloca i8, align 1
  %153 = alloca [9 x i8], align 1
  %154 = alloca ptr, align 8
  %155 = alloca i32, align 4
  %156 = alloca i32, align 4
  %157 = alloca i32, align 4
  %158 = alloca i64, align 8
  %159 = alloca ptr, align 8
  %160 = alloca ptr, align 8
  %161 = alloca ptr, align 8
  %162 = alloca i32, align 4
  %163 = alloca [7 x [1 x [6 x ptr]]], align 16
  %164 = alloca ptr, align 8
  %165 = alloca ptr, align 8
  %166 = alloca i32, align 4
  %167 = alloca i32, align 4
  %168 = alloca i32, align 4
  %169 = alloca ptr, align 8
  %170 = alloca [9 x ptr], align 16
  %171 = alloca ptr, align 8
  %172 = alloca i32, align 4
  %173 = alloca ptr, align 8
  %174 = alloca [3 x [9 x [3 x i32]]], align 16
  %175 = alloca i64, align 8
  %176 = alloca [2 x [4 x ptr]], align 16
  %177 = alloca i32, align 4
  %178 = alloca i32, align 4
  %179 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store ptr @g_3041, ptr %4, align 8
  store ptr @g_2740, ptr %5, align 8
  store i32 -863669303, ptr %6, align 4
  store i32 857007961, ptr %7, align 4
  store i32 -3, ptr %8, align 4
  store i32 -1, ptr %9, align 4
  store i32 3, ptr %10, align 4
  store i32 1171947829, ptr %11, align 4
  store i32 5, ptr %12, align 4
  store i32 -4, ptr %13, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %15, ptr align 16 @__const.func_44.l_3275, i64 64, i1 false)
  store i64 -5, ptr %16, align 8
  store ptr getelementptr inbounds ([3 x i16], ptr @g_434, i64 0, i64 2), ptr %17, align 8
  store i32 0, ptr %18, align 4
  store i32 2076500916, ptr %19, align 4
  store i32 1625135838, ptr %20, align 4
  store i32 -516303099, ptr %21, align 4
  store i16 0, ptr %22, align 2
  store ptr @g_2548, ptr %23, align 8
  store i16 29137, ptr %24, align 2
  store ptr @g_1938, ptr %25, align 8
  store ptr @g_151, ptr %26, align 8
  store i64 0, ptr %27, align 8
  call void @llvm.memset.p0.i64(ptr align 16 %28, i8 0, i64 40, i1 false)
  store ptr null, ptr %29, align 8
  store ptr @g_2300, ptr %30, align 8
  store ptr %30, ptr %31, align 8
  store ptr %31, ptr %32, align 8
  store i16 -1, ptr %33, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %34, ptr align 16 @__const.func_44.l_3639, i64 480, i1 false)
  store i32 0, ptr %35, align 4
  br label %180

180:                                              ; preds = %209, %1
  %181 = load i32, ptr %35, align 4
  %182 = icmp slt i32 %181, 4
  br i1 %182, label %183, label %212

183:                                              ; preds = %180
  store i32 0, ptr %36, align 4
  br label %184

184:                                              ; preds = %205, %183
  %185 = load i32, ptr %36, align 4
  %186 = icmp slt i32 %185, 3
  br i1 %186, label %187, label %208

187:                                              ; preds = %184
  store i32 0, ptr %37, align 4
  br label %188

188:                                              ; preds = %201, %187
  %189 = load i32, ptr %37, align 4
  %190 = icmp slt i32 %189, 7
  br i1 %190, label %191, label %204

191:                                              ; preds = %188
  %192 = load i32, ptr %35, align 4
  %193 = sext i32 %192 to i64
  %194 = getelementptr inbounds [4 x [3 x [7 x ptr]]], ptr %14, i64 0, i64 %193
  %195 = load i32, ptr %36, align 4
  %196 = sext i32 %195 to i64
  %197 = getelementptr inbounds [3 x [7 x ptr]], ptr %194, i64 0, i64 %196
  %198 = load i32, ptr %37, align 4
  %199 = sext i32 %198 to i64
  %200 = getelementptr inbounds [7 x ptr], ptr %197, i64 0, i64 %199
  store ptr null, ptr %200, align 8
  br label %201

201:                                              ; preds = %191
  %202 = load i32, ptr %37, align 4
  %203 = add nsw i32 %202, 1
  store i32 %203, ptr %37, align 4
  br label %188, !llvm.loop !57

204:                                              ; preds = %188
  br label %205

205:                                              ; preds = %204
  %206 = load i32, ptr %36, align 4
  %207 = add nsw i32 %206, 1
  store i32 %207, ptr %36, align 4
  br label %184, !llvm.loop !58

208:                                              ; preds = %184
  br label %209

209:                                              ; preds = %208
  %210 = load i32, ptr %35, align 4
  %211 = add nsw i32 %210, 1
  store i32 %211, ptr %35, align 4
  br label %180, !llvm.loop !59

212:                                              ; preds = %180
  store i32 0, ptr @g_46, align 4
  br label %213

213:                                              ; preds = %907, %212
  %214 = load i32, ptr @g_46, align 4
  %215 = icmp slt i32 %214, 1
  br i1 %215, label %216, label %910

216:                                              ; preds = %213
  store i8 11, ptr %38, align 1
  store ptr null, ptr %39, align 8
  store ptr null, ptr %40, align 8
  store ptr @g_1204, ptr %41, align 8
  %217 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 0
  %218 = getelementptr inbounds [7 x [6 x ptr]], ptr %217, i64 0, i64 0
  %219 = getelementptr inbounds [6 x ptr], ptr %218, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 1), ptr %219, align 8
  %220 = getelementptr inbounds ptr, ptr %219, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %220, align 8
  %221 = getelementptr inbounds ptr, ptr %220, i64 1
  store ptr @g_66, ptr %221, align 8
  %222 = getelementptr inbounds ptr, ptr %221, i64 1
  store ptr @g_66, ptr %222, align 8
  %223 = getelementptr inbounds ptr, ptr %222, i64 1
  store ptr @g_273, ptr %223, align 8
  %224 = getelementptr inbounds ptr, ptr %223, i64 1
  store ptr %6, ptr %224, align 8
  %225 = getelementptr inbounds [6 x ptr], ptr %218, i64 1
  %226 = getelementptr inbounds [6 x ptr], ptr %225, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %225, ptr align 8 @constinit, i64 48, i1 false)
  %227 = getelementptr inbounds [6 x ptr], ptr %225, i64 1
  %228 = getelementptr inbounds [6 x ptr], ptr %227, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %227, ptr align 8 @constinit.94, i64 48, i1 false)
  %229 = getelementptr inbounds [6 x ptr], ptr %227, i64 1
  %230 = getelementptr inbounds [6 x ptr], ptr %229, i64 0, i64 0
  store ptr @g_66, ptr %230, align 8
  %231 = getelementptr inbounds ptr, ptr %230, i64 1
  store ptr @g_211, ptr %231, align 8
  %232 = getelementptr inbounds ptr, ptr %231, i64 1
  store ptr %6, ptr %232, align 8
  %233 = getelementptr inbounds ptr, ptr %232, i64 1
  store ptr @g_211, ptr %233, align 8
  %234 = getelementptr inbounds ptr, ptr %233, i64 1
  store ptr %6, ptr %234, align 8
  %235 = getelementptr inbounds ptr, ptr %234, i64 1
  store ptr %6, ptr %235, align 8
  %236 = getelementptr inbounds [6 x ptr], ptr %229, i64 1
  %237 = getelementptr inbounds [6 x ptr], ptr %236, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %236, ptr align 8 @constinit.95, i64 48, i1 false)
  %238 = getelementptr inbounds [6 x ptr], ptr %236, i64 1
  %239 = getelementptr inbounds [6 x ptr], ptr %238, i64 0, i64 0
  store ptr %6, ptr %239, align 8
  %240 = getelementptr inbounds ptr, ptr %239, i64 1
  store ptr @g_3, ptr %240, align 8
  %241 = getelementptr inbounds ptr, ptr %240, i64 1
  store ptr @g_211, ptr %241, align 8
  %242 = getelementptr inbounds ptr, ptr %241, i64 1
  store ptr @g_348, ptr %242, align 8
  %243 = getelementptr inbounds ptr, ptr %242, i64 1
  store ptr @g_46, ptr %243, align 8
  %244 = getelementptr inbounds ptr, ptr %243, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %244, align 8
  %245 = getelementptr inbounds [6 x ptr], ptr %238, i64 1
  %246 = getelementptr inbounds [6 x ptr], ptr %245, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %245, ptr align 8 @constinit.96, i64 48, i1 false)
  %247 = getelementptr inbounds [7 x [6 x ptr]], ptr %217, i64 1
  %248 = getelementptr inbounds [7 x [6 x ptr]], ptr %247, i64 0, i64 0
  %249 = getelementptr inbounds [6 x ptr], ptr %248, i64 0, i64 0
  store ptr %6, ptr %249, align 8
  %250 = getelementptr inbounds ptr, ptr %249, i64 1
  store ptr null, ptr %250, align 8
  %251 = getelementptr inbounds ptr, ptr %250, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %251, align 8
  %252 = getelementptr inbounds ptr, ptr %251, i64 1
  store ptr @g_211, ptr %252, align 8
  %253 = getelementptr inbounds ptr, ptr %252, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %253, align 8
  %254 = getelementptr inbounds ptr, ptr %253, i64 1
  store ptr @g_348, ptr %254, align 8
  %255 = getelementptr inbounds [6 x ptr], ptr %248, i64 1
  %256 = getelementptr inbounds [6 x ptr], ptr %255, i64 0, i64 0
  store ptr @g_66, ptr %256, align 8
  %257 = getelementptr inbounds ptr, ptr %256, i64 1
  store ptr @g_211, ptr %257, align 8
  %258 = getelementptr inbounds ptr, ptr %257, i64 1
  store ptr %6, ptr %258, align 8
  %259 = getelementptr inbounds ptr, ptr %258, i64 1
  store ptr @g_211, ptr %259, align 8
  %260 = getelementptr inbounds ptr, ptr %259, i64 1
  store ptr @g_273, ptr %260, align 8
  %261 = getelementptr inbounds ptr, ptr %260, i64 1
  store ptr @g_211, ptr %261, align 8
  %262 = getelementptr inbounds [6 x ptr], ptr %255, i64 1
  %263 = getelementptr inbounds [6 x ptr], ptr %262, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %262, ptr align 8 @constinit.97, i64 48, i1 false)
  %264 = getelementptr inbounds [6 x ptr], ptr %262, i64 1
  %265 = getelementptr inbounds [6 x ptr], ptr %264, i64 0, i64 0
  store ptr @g_348, ptr %265, align 8
  %266 = getelementptr inbounds ptr, ptr %265, i64 1
  store ptr @g_348, ptr %266, align 8
  %267 = getelementptr inbounds ptr, ptr %266, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %267, align 8
  %268 = getelementptr inbounds ptr, ptr %267, i64 1
  store ptr @g_348, ptr %268, align 8
  %269 = getelementptr inbounds ptr, ptr %268, i64 1
  store ptr %6, ptr %269, align 8
  %270 = getelementptr inbounds ptr, ptr %269, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 1), ptr %270, align 8
  %271 = getelementptr inbounds [6 x ptr], ptr %264, i64 1
  %272 = getelementptr inbounds [6 x ptr], ptr %271, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 1), ptr %272, align 8
  %273 = getelementptr inbounds ptr, ptr %272, i64 1
  store ptr @g_211, ptr %273, align 8
  %274 = getelementptr inbounds ptr, ptr %273, i64 1
  store ptr %6, ptr %274, align 8
  %275 = getelementptr inbounds ptr, ptr %274, i64 1
  store ptr @g_66, ptr %275, align 8
  %276 = getelementptr inbounds ptr, ptr %275, i64 1
  store ptr @g_211, ptr %276, align 8
  %277 = getelementptr inbounds ptr, ptr %276, i64 1
  store ptr @g_211, ptr %277, align 8
  %278 = getelementptr inbounds [6 x ptr], ptr %271, i64 1
  %279 = getelementptr inbounds [6 x ptr], ptr %278, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 1), ptr %279, align 8
  %280 = getelementptr inbounds ptr, ptr %279, i64 1
  store ptr null, ptr %280, align 8
  %281 = getelementptr inbounds ptr, ptr %280, i64 1
  store ptr %6, ptr %281, align 8
  %282 = getelementptr inbounds ptr, ptr %281, i64 1
  store ptr @g_348, ptr %282, align 8
  %283 = getelementptr inbounds ptr, ptr %282, i64 1
  store ptr @g_211, ptr %283, align 8
  %284 = getelementptr inbounds ptr, ptr %283, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %284, align 8
  %285 = getelementptr inbounds [6 x ptr], ptr %278, i64 1
  %286 = getelementptr inbounds [6 x ptr], ptr %285, i64 0, i64 0
  store ptr @g_348, ptr %286, align 8
  %287 = getelementptr inbounds ptr, ptr %286, i64 1
  store ptr %6, ptr %287, align 8
  %288 = getelementptr inbounds ptr, ptr %287, i64 1
  store ptr @g_66, ptr %288, align 8
  %289 = getelementptr inbounds ptr, ptr %288, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 3), ptr %289, align 8
  %290 = getelementptr inbounds ptr, ptr %289, i64 1
  store ptr null, ptr %290, align 8
  %291 = getelementptr inbounds ptr, ptr %290, i64 1
  store ptr @g_3, ptr %291, align 8
  %292 = getelementptr inbounds [7 x [6 x ptr]], ptr %247, i64 1
  %293 = getelementptr inbounds [7 x [6 x ptr]], ptr %292, i64 0, i64 0
  %294 = getelementptr inbounds [6 x ptr], ptr %293, i64 0, i64 0
  store ptr @g_66, ptr %294, align 8
  %295 = getelementptr inbounds ptr, ptr %294, i64 1
  store ptr @g_3, ptr %295, align 8
  %296 = getelementptr inbounds ptr, ptr %295, i64 1
  store ptr @g_66, ptr %296, align 8
  %297 = getelementptr inbounds ptr, ptr %296, i64 1
  store ptr @g_211, ptr %297, align 8
  %298 = getelementptr inbounds ptr, ptr %297, i64 1
  store ptr @g_3, ptr %298, align 8
  %299 = getelementptr inbounds ptr, ptr %298, i64 1
  store ptr %6, ptr %299, align 8
  %300 = getelementptr inbounds [6 x ptr], ptr %293, i64 1
  %301 = getelementptr inbounds [6 x ptr], ptr %300, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %300, ptr align 8 @constinit.98, i64 48, i1 false)
  %302 = getelementptr inbounds [6 x ptr], ptr %300, i64 1
  %303 = getelementptr inbounds [6 x ptr], ptr %302, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %302, ptr align 8 @constinit.99, i64 48, i1 false)
  %304 = getelementptr inbounds [6 x ptr], ptr %302, i64 1
  %305 = getelementptr inbounds [6 x ptr], ptr %304, i64 0, i64 0
  store ptr %6, ptr %305, align 8
  %306 = getelementptr inbounds ptr, ptr %305, i64 1
  store ptr @g_66, ptr %306, align 8
  %307 = getelementptr inbounds ptr, ptr %306, i64 1
  store ptr @g_348, ptr %307, align 8
  %308 = getelementptr inbounds ptr, ptr %307, i64 1
  store ptr @g_211, ptr %308, align 8
  %309 = getelementptr inbounds ptr, ptr %308, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 1), ptr %309, align 8
  %310 = getelementptr inbounds ptr, ptr %309, i64 1
  store ptr @g_46, ptr %310, align 8
  %311 = getelementptr inbounds [6 x ptr], ptr %304, i64 1
  %312 = getelementptr inbounds [6 x ptr], ptr %311, i64 0, i64 0
  store ptr @g_273, ptr %312, align 8
  %313 = getelementptr inbounds ptr, ptr %312, i64 1
  store ptr @g_211, ptr %313, align 8
  %314 = getelementptr inbounds ptr, ptr %313, i64 1
  store ptr %6, ptr %314, align 8
  %315 = getelementptr inbounds ptr, ptr %314, i64 1
  store ptr @g_46, ptr %315, align 8
  %316 = getelementptr inbounds ptr, ptr %315, i64 1
  store ptr @g_211, ptr %316, align 8
  %317 = getelementptr inbounds ptr, ptr %316, i64 1
  store ptr @g_348, ptr %317, align 8
  %318 = getelementptr inbounds [6 x ptr], ptr %311, i64 1
  %319 = getelementptr inbounds [6 x ptr], ptr %318, i64 0, i64 0
  store ptr @g_3, ptr %319, align 8
  %320 = getelementptr inbounds ptr, ptr %319, i64 1
  store ptr @g_348, ptr %320, align 8
  %321 = getelementptr inbounds ptr, ptr %320, i64 1
  store ptr null, ptr %321, align 8
  %322 = getelementptr inbounds ptr, ptr %321, i64 1
  store ptr %6, ptr %322, align 8
  %323 = getelementptr inbounds ptr, ptr %322, i64 1
  store ptr @g_211, ptr %323, align 8
  %324 = getelementptr inbounds ptr, ptr %323, i64 1
  store ptr %6, ptr %324, align 8
  %325 = getelementptr inbounds [6 x ptr], ptr %318, i64 1
  %326 = getelementptr inbounds [6 x ptr], ptr %325, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %325, ptr align 8 @constinit.100, i64 48, i1 false)
  %327 = getelementptr inbounds [7 x [6 x ptr]], ptr %292, i64 1
  %328 = getelementptr inbounds [7 x [6 x ptr]], ptr %327, i64 0, i64 0
  %329 = getelementptr inbounds [6 x ptr], ptr %328, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %328, ptr align 8 @constinit.101, i64 48, i1 false)
  %330 = getelementptr inbounds [6 x ptr], ptr %328, i64 1
  %331 = getelementptr inbounds [6 x ptr], ptr %330, i64 0, i64 0
  store ptr %6, ptr %331, align 8
  %332 = getelementptr inbounds ptr, ptr %331, i64 1
  store ptr @g_348, ptr %332, align 8
  %333 = getelementptr inbounds ptr, ptr %332, i64 1
  store ptr @g_211, ptr %333, align 8
  %334 = getelementptr inbounds ptr, ptr %333, i64 1
  store ptr @g_66, ptr %334, align 8
  %335 = getelementptr inbounds ptr, ptr %334, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %335, align 8
  %336 = getelementptr inbounds ptr, ptr %335, i64 1
  store ptr null, ptr %336, align 8
  %337 = getelementptr inbounds [6 x ptr], ptr %330, i64 1
  %338 = getelementptr inbounds [6 x ptr], ptr %337, i64 0, i64 0
  store ptr %6, ptr %338, align 8
  %339 = getelementptr inbounds ptr, ptr %338, i64 1
  store ptr null, ptr %339, align 8
  %340 = getelementptr inbounds ptr, ptr %339, i64 1
  store ptr @g_46, ptr %340, align 8
  %341 = getelementptr inbounds ptr, ptr %340, i64 1
  store ptr @g_348, ptr %341, align 8
  %342 = getelementptr inbounds ptr, ptr %341, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 1), ptr %342, align 8
  %343 = getelementptr inbounds ptr, ptr %342, i64 1
  store ptr @g_169, ptr %343, align 8
  %344 = getelementptr inbounds [6 x ptr], ptr %337, i64 1
  %345 = getelementptr inbounds [6 x ptr], ptr %344, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 5), ptr %345, align 8
  %346 = getelementptr inbounds ptr, ptr %345, i64 1
  store ptr @g_66, ptr %346, align 8
  %347 = getelementptr inbounds ptr, ptr %346, i64 1
  store ptr %6, ptr %347, align 8
  %348 = getelementptr inbounds ptr, ptr %347, i64 1
  store ptr @g_273, ptr %348, align 8
  %349 = getelementptr inbounds ptr, ptr %348, i64 1
  store ptr %6, ptr %349, align 8
  %350 = getelementptr inbounds ptr, ptr %349, i64 1
  store ptr @g_66, ptr %350, align 8
  %351 = getelementptr inbounds [6 x ptr], ptr %344, i64 1
  %352 = getelementptr inbounds [6 x ptr], ptr %351, i64 0, i64 0
  store ptr @g_46, ptr %352, align 8
  %353 = getelementptr inbounds ptr, ptr %352, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %353, align 8
  %354 = getelementptr inbounds ptr, ptr %353, i64 1
  store ptr @g_66, ptr %354, align 8
  %355 = getelementptr inbounds ptr, ptr %354, i64 1
  store ptr %6, ptr %355, align 8
  %356 = getelementptr inbounds ptr, ptr %355, i64 1
  store ptr @g_46, ptr %356, align 8
  %357 = getelementptr inbounds ptr, ptr %356, i64 1
  store ptr null, ptr %357, align 8
  %358 = getelementptr inbounds [6 x ptr], ptr %351, i64 1
  %359 = getelementptr inbounds [6 x ptr], ptr %358, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %358, ptr align 8 @constinit.102, i64 48, i1 false)
  %360 = getelementptr inbounds [6 x ptr], ptr %358, i64 1
  %361 = getelementptr inbounds [6 x ptr], ptr %360, i64 0, i64 0
  store ptr @g_273, ptr %361, align 8
  %362 = getelementptr inbounds ptr, ptr %361, i64 1
  store ptr %6, ptr %362, align 8
  %363 = getelementptr inbounds ptr, ptr %362, i64 1
  store ptr @g_46, ptr %363, align 8
  %364 = getelementptr inbounds ptr, ptr %363, i64 1
  store ptr @g_211, ptr %364, align 8
  %365 = getelementptr inbounds ptr, ptr %364, i64 1
  store ptr %6, ptr %365, align 8
  %366 = getelementptr inbounds ptr, ptr %365, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 3), ptr %366, align 8
  %367 = getelementptr inbounds [7 x [6 x ptr]], ptr %327, i64 1
  %368 = getelementptr inbounds [7 x [6 x ptr]], ptr %367, i64 0, i64 0
  %369 = getelementptr inbounds [6 x ptr], ptr %368, i64 0, i64 0
  store ptr %6, ptr %369, align 8
  %370 = getelementptr inbounds ptr, ptr %369, i64 1
  store ptr @g_211, ptr %370, align 8
  %371 = getelementptr inbounds ptr, ptr %370, i64 1
  store ptr @g_273, ptr %371, align 8
  %372 = getelementptr inbounds ptr, ptr %371, i64 1
  store ptr @g_211, ptr %372, align 8
  %373 = getelementptr inbounds ptr, ptr %372, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %373, align 8
  %374 = getelementptr inbounds ptr, ptr %373, i64 1
  store ptr %6, ptr %374, align 8
  %375 = getelementptr inbounds [6 x ptr], ptr %368, i64 1
  %376 = getelementptr inbounds [6 x ptr], ptr %375, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %375, ptr align 8 @constinit.103, i64 48, i1 false)
  %377 = getelementptr inbounds [6 x ptr], ptr %375, i64 1
  %378 = getelementptr inbounds [6 x ptr], ptr %377, i64 0, i64 0
  store ptr @g_3, ptr %378, align 8
  %379 = getelementptr inbounds ptr, ptr %378, i64 1
  store ptr @g_3, ptr %379, align 8
  %380 = getelementptr inbounds ptr, ptr %379, i64 1
  store ptr %6, ptr %380, align 8
  %381 = getelementptr inbounds ptr, ptr %380, i64 1
  store ptr %6, ptr %381, align 8
  %382 = getelementptr inbounds ptr, ptr %381, i64 1
  store ptr @g_66, ptr %382, align 8
  %383 = getelementptr inbounds ptr, ptr %382, i64 1
  store ptr null, ptr %383, align 8
  %384 = getelementptr inbounds [6 x ptr], ptr %377, i64 1
  %385 = getelementptr inbounds [6 x ptr], ptr %384, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %384, ptr align 8 @constinit.104, i64 48, i1 false)
  %386 = getelementptr inbounds [6 x ptr], ptr %384, i64 1
  %387 = getelementptr inbounds [6 x ptr], ptr %386, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %386, ptr align 8 @constinit.105, i64 48, i1 false)
  %388 = getelementptr inbounds [6 x ptr], ptr %386, i64 1
  %389 = getelementptr inbounds [6 x ptr], ptr %388, i64 0, i64 0
  store ptr %6, ptr %389, align 8
  %390 = getelementptr inbounds ptr, ptr %389, i64 1
  store ptr @g_3, ptr %390, align 8
  %391 = getelementptr inbounds ptr, ptr %390, i64 1
  store ptr @g_3, ptr %391, align 8
  %392 = getelementptr inbounds ptr, ptr %391, i64 1
  store ptr @g_66, ptr %392, align 8
  %393 = getelementptr inbounds ptr, ptr %392, i64 1
  store ptr @g_211, ptr %393, align 8
  %394 = getelementptr inbounds ptr, ptr %393, i64 1
  store ptr null, ptr %394, align 8
  %395 = getelementptr inbounds [6 x ptr], ptr %388, i64 1
  %396 = getelementptr inbounds [6 x ptr], ptr %395, i64 0, i64 0
  store ptr %6, ptr %396, align 8
  %397 = getelementptr inbounds ptr, ptr %396, i64 1
  store ptr @g_66, ptr %397, align 8
  %398 = getelementptr inbounds ptr, ptr %397, i64 1
  store ptr @g_66, ptr %398, align 8
  %399 = getelementptr inbounds ptr, ptr %398, i64 1
  store ptr @g_348, ptr %399, align 8
  %400 = getelementptr inbounds ptr, ptr %399, i64 1
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %400, align 8
  %401 = getelementptr inbounds ptr, ptr %400, i64 1
  store ptr @g_46, ptr %401, align 8
  %402 = load i32, ptr @g_46, align 4
  %403 = icmp ne i32 %402, 0
  br i1 %403, label %404, label %405

404:                                              ; preds = %216
  br label %910

405:                                              ; preds = %216
  %406 = load i32, ptr getelementptr inbounds ([10 x i32], ptr @g_23, i64 0, i64 5), align 4
  %407 = call i64 @safe_add_func_int64_t_s_s(i64 noundef -2572869552887780583, i64 noundef 2738252078112444111)
  %408 = load i8, ptr %38, align 1
  %409 = call i32 @func_60(i8 noundef zeroext %408)
  %410 = call ptr @func_58(i32 noundef %409)
  %411 = load ptr, ptr @g_931, align 8
  store ptr %410, ptr %411, align 8
  %412 = load ptr, ptr %39, align 8
  store ptr %412, ptr %4, align 8
  %413 = icmp eq ptr %410, %412
  %414 = zext i1 %413 to i32
  %415 = sext i32 %414 to i64
  %416 = and i64 %407, %415
  %417 = trunc i64 %416 to i32
  %418 = call i64 @func_53(i32 noundef %417)
  %419 = load ptr, ptr %41, align 8
  %420 = load ptr, ptr %5, align 8
  %421 = icmp ne ptr %419, %420
  %422 = zext i1 %421 to i32
  %423 = load i8, ptr %38, align 1
  %424 = zext i8 %423 to i32
  %425 = icmp eq i32 %422, %424
  %426 = zext i1 %425 to i32
  %427 = load i32, ptr %6, align 4
  %428 = and i32 %426, %427
  %429 = sext i32 %428 to i64
  %430 = load ptr, ptr @g_1257, align 8
  %431 = load ptr, ptr %430, align 8
  store i64 %429, ptr %431, align 8
  %432 = icmp ugt i64 %418, %429
  %433 = zext i1 %432 to i32
  %434 = load i32, ptr %6, align 4
  %435 = sext i32 %434 to i64
  %436 = call i32 @func_50(i32 noundef %433, i64 noundef %435)
  %437 = load i8, ptr %38, align 1
  %438 = zext i8 %437 to i32
  %439 = icmp ne i32 %438, 0
  br i1 %439, label %440, label %444

440:                                              ; preds = %405
  %441 = load i8, ptr %38, align 1
  %442 = zext i8 %441 to i32
  %443 = icmp ne i32 %442, 0
  br label %444

444:                                              ; preds = %440, %405
  %445 = phi i1 [ false, %405 ], [ %443, %440 ]
  %446 = zext i1 %445 to i32
  %447 = sext i32 %446 to i64
  %448 = icmp sge i64 %447, 1
  %449 = zext i1 %448 to i32
  %450 = trunc i32 %449 to i16
  %451 = call zeroext i16 @safe_unary_minus_func_uint16_t_u(i16 noundef zeroext %450)
  %452 = load ptr, ptr @g_931, align 8
  %453 = load ptr, ptr %452, align 8
  %454 = icmp ne ptr %453, null
  %455 = zext i1 %454 to i32
  store i32 %455, ptr %7, align 4
  store i16 3, ptr @g_590, align 8
  br label %456

456:                                              ; preds = %901, %444
  %457 = load i16, ptr @g_590, align 8
  %458 = sext i16 %457 to i32
  %459 = icmp sge i32 %458, 0
  br i1 %459, label %460, label %906

460:                                              ; preds = %456
  %461 = getelementptr inbounds [10 x [9 x [1 x ptr]]], ptr %46, i64 0, i64 0
  %462 = getelementptr inbounds [9 x [1 x ptr]], ptr %461, i64 0, i64 0
  %463 = getelementptr inbounds [1 x ptr], ptr %462, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %463, align 8
  %464 = getelementptr inbounds [1 x ptr], ptr %462, i64 1
  %465 = getelementptr inbounds [1 x ptr], ptr %464, i64 0, i64 0
  %466 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %467 = getelementptr inbounds [7 x [6 x ptr]], ptr %466, i64 0, i64 0
  %468 = getelementptr inbounds [6 x ptr], ptr %467, i64 0, i64 0
  store ptr %468, ptr %465, align 8
  %469 = getelementptr inbounds [1 x ptr], ptr %464, i64 1
  %470 = getelementptr inbounds [1 x ptr], ptr %469, i64 0, i64 0
  %471 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %472 = getelementptr inbounds [7 x [6 x ptr]], ptr %471, i64 0, i64 4
  %473 = getelementptr inbounds [6 x ptr], ptr %472, i64 0, i64 3
  store ptr %473, ptr %470, align 8
  %474 = getelementptr inbounds [1 x ptr], ptr %469, i64 1
  %475 = getelementptr inbounds [1 x ptr], ptr %474, i64 0, i64 0
  %476 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %477 = getelementptr inbounds [7 x [6 x ptr]], ptr %476, i64 0, i64 4
  %478 = getelementptr inbounds [6 x ptr], ptr %477, i64 0, i64 1
  store ptr %478, ptr %475, align 8
  %479 = getelementptr inbounds [1 x ptr], ptr %474, i64 1
  %480 = getelementptr inbounds [1 x ptr], ptr %479, i64 0, i64 0
  store ptr null, ptr %480, align 8
  %481 = getelementptr inbounds [1 x ptr], ptr %479, i64 1
  %482 = getelementptr inbounds [1 x ptr], ptr %481, i64 0, i64 0
  %483 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %484 = getelementptr inbounds [7 x [6 x ptr]], ptr %483, i64 0, i64 0
  %485 = getelementptr inbounds [6 x ptr], ptr %484, i64 0, i64 2
  store ptr %485, ptr %482, align 8
  %486 = getelementptr inbounds [1 x ptr], ptr %481, i64 1
  %487 = getelementptr inbounds [1 x ptr], ptr %486, i64 0, i64 0
  store ptr null, ptr %487, align 8
  %488 = getelementptr inbounds [1 x ptr], ptr %486, i64 1
  %489 = getelementptr inbounds [1 x ptr], ptr %488, i64 0, i64 0
  %490 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %491 = getelementptr inbounds [7 x [6 x ptr]], ptr %490, i64 0, i64 4
  %492 = getelementptr inbounds [6 x ptr], ptr %491, i64 0, i64 1
  store ptr %492, ptr %489, align 8
  %493 = getelementptr inbounds [1 x ptr], ptr %488, i64 1
  %494 = getelementptr inbounds [1 x ptr], ptr %493, i64 0, i64 0
  %495 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %496 = getelementptr inbounds [7 x [6 x ptr]], ptr %495, i64 0, i64 4
  %497 = getelementptr inbounds [6 x ptr], ptr %496, i64 0, i64 3
  store ptr %497, ptr %494, align 8
  %498 = getelementptr inbounds [9 x [1 x ptr]], ptr %461, i64 1
  %499 = getelementptr inbounds [9 x [1 x ptr]], ptr %498, i64 0, i64 0
  %500 = getelementptr inbounds [1 x ptr], ptr %499, i64 0, i64 0
  %501 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %502 = getelementptr inbounds [7 x [6 x ptr]], ptr %501, i64 0, i64 0
  %503 = getelementptr inbounds [6 x ptr], ptr %502, i64 0, i64 0
  store ptr %503, ptr %500, align 8
  %504 = getelementptr inbounds [1 x ptr], ptr %499, i64 1
  %505 = getelementptr inbounds [1 x ptr], ptr %504, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %505, align 8
  %506 = getelementptr inbounds [1 x ptr], ptr %504, i64 1
  %507 = getelementptr inbounds [1 x ptr], ptr %506, i64 0, i64 0
  %508 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %509 = getelementptr inbounds [7 x [6 x ptr]], ptr %508, i64 0, i64 4
  %510 = getelementptr inbounds [6 x ptr], ptr %509, i64 0, i64 1
  store ptr %510, ptr %507, align 8
  %511 = getelementptr inbounds [1 x ptr], ptr %506, i64 1
  %512 = getelementptr inbounds [1 x ptr], ptr %511, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %512, align 8
  %513 = getelementptr inbounds [1 x ptr], ptr %511, i64 1
  %514 = getelementptr inbounds [1 x ptr], ptr %513, i64 0, i64 0
  %515 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %516 = getelementptr inbounds [7 x [6 x ptr]], ptr %515, i64 0, i64 0
  %517 = getelementptr inbounds [6 x ptr], ptr %516, i64 0, i64 2
  store ptr %517, ptr %514, align 8
  %518 = getelementptr inbounds [1 x ptr], ptr %513, i64 1
  %519 = getelementptr inbounds [1 x ptr], ptr %518, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %519, align 8
  %520 = getelementptr inbounds [1 x ptr], ptr %518, i64 1
  %521 = getelementptr inbounds [1 x ptr], ptr %520, i64 0, i64 0
  %522 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %523 = getelementptr inbounds [7 x [6 x ptr]], ptr %522, i64 0, i64 4
  %524 = getelementptr inbounds [6 x ptr], ptr %523, i64 0, i64 1
  store ptr %524, ptr %521, align 8
  %525 = getelementptr inbounds [1 x ptr], ptr %520, i64 1
  %526 = getelementptr inbounds [1 x ptr], ptr %525, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %526, align 8
  %527 = getelementptr inbounds [1 x ptr], ptr %525, i64 1
  %528 = getelementptr inbounds [1 x ptr], ptr %527, i64 0, i64 0
  %529 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %530 = getelementptr inbounds [7 x [6 x ptr]], ptr %529, i64 0, i64 0
  %531 = getelementptr inbounds [6 x ptr], ptr %530, i64 0, i64 0
  store ptr %531, ptr %528, align 8
  %532 = getelementptr inbounds [9 x [1 x ptr]], ptr %498, i64 1
  %533 = getelementptr inbounds [9 x [1 x ptr]], ptr %532, i64 0, i64 0
  %534 = getelementptr inbounds [1 x ptr], ptr %533, i64 0, i64 0
  %535 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %536 = getelementptr inbounds [7 x [6 x ptr]], ptr %535, i64 0, i64 4
  %537 = getelementptr inbounds [6 x ptr], ptr %536, i64 0, i64 3
  store ptr %537, ptr %534, align 8
  %538 = getelementptr inbounds [1 x ptr], ptr %533, i64 1
  %539 = getelementptr inbounds [1 x ptr], ptr %538, i64 0, i64 0
  %540 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %541 = getelementptr inbounds [7 x [6 x ptr]], ptr %540, i64 0, i64 4
  %542 = getelementptr inbounds [6 x ptr], ptr %541, i64 0, i64 1
  store ptr %542, ptr %539, align 8
  %543 = getelementptr inbounds [1 x ptr], ptr %538, i64 1
  %544 = getelementptr inbounds [1 x ptr], ptr %543, i64 0, i64 0
  store ptr null, ptr %544, align 8
  %545 = getelementptr inbounds [1 x ptr], ptr %543, i64 1
  %546 = getelementptr inbounds [1 x ptr], ptr %545, i64 0, i64 0
  %547 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %548 = getelementptr inbounds [7 x [6 x ptr]], ptr %547, i64 0, i64 0
  %549 = getelementptr inbounds [6 x ptr], ptr %548, i64 0, i64 2
  store ptr %549, ptr %546, align 8
  %550 = getelementptr inbounds [1 x ptr], ptr %545, i64 1
  %551 = getelementptr inbounds [1 x ptr], ptr %550, i64 0, i64 0
  store ptr null, ptr %551, align 8
  %552 = getelementptr inbounds [1 x ptr], ptr %550, i64 1
  %553 = getelementptr inbounds [1 x ptr], ptr %552, i64 0, i64 0
  %554 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %555 = getelementptr inbounds [7 x [6 x ptr]], ptr %554, i64 0, i64 4
  %556 = getelementptr inbounds [6 x ptr], ptr %555, i64 0, i64 1
  store ptr %556, ptr %553, align 8
  %557 = getelementptr inbounds [1 x ptr], ptr %552, i64 1
  %558 = getelementptr inbounds [1 x ptr], ptr %557, i64 0, i64 0
  %559 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %560 = getelementptr inbounds [7 x [6 x ptr]], ptr %559, i64 0, i64 4
  %561 = getelementptr inbounds [6 x ptr], ptr %560, i64 0, i64 3
  store ptr %561, ptr %558, align 8
  %562 = getelementptr inbounds [1 x ptr], ptr %557, i64 1
  %563 = getelementptr inbounds [1 x ptr], ptr %562, i64 0, i64 0
  %564 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %565 = getelementptr inbounds [7 x [6 x ptr]], ptr %564, i64 0, i64 0
  %566 = getelementptr inbounds [6 x ptr], ptr %565, i64 0, i64 0
  store ptr %566, ptr %563, align 8
  %567 = getelementptr inbounds [1 x ptr], ptr %562, i64 1
  %568 = getelementptr inbounds [1 x ptr], ptr %567, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %568, align 8
  %569 = getelementptr inbounds [9 x [1 x ptr]], ptr %532, i64 1
  %570 = getelementptr inbounds [9 x [1 x ptr]], ptr %569, i64 0, i64 0
  %571 = getelementptr inbounds [1 x ptr], ptr %570, i64 0, i64 0
  %572 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %573 = getelementptr inbounds [7 x [6 x ptr]], ptr %572, i64 0, i64 4
  %574 = getelementptr inbounds [6 x ptr], ptr %573, i64 0, i64 1
  store ptr %574, ptr %571, align 8
  %575 = getelementptr inbounds [1 x ptr], ptr %570, i64 1
  %576 = getelementptr inbounds [1 x ptr], ptr %575, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %576, align 8
  %577 = getelementptr inbounds [1 x ptr], ptr %575, i64 1
  %578 = getelementptr inbounds [1 x ptr], ptr %577, i64 0, i64 0
  %579 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %580 = getelementptr inbounds [7 x [6 x ptr]], ptr %579, i64 0, i64 0
  %581 = getelementptr inbounds [6 x ptr], ptr %580, i64 0, i64 2
  store ptr %581, ptr %578, align 8
  %582 = getelementptr inbounds [1 x ptr], ptr %577, i64 1
  %583 = getelementptr inbounds [1 x ptr], ptr %582, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %583, align 8
  %584 = getelementptr inbounds [1 x ptr], ptr %582, i64 1
  %585 = getelementptr inbounds [1 x ptr], ptr %584, i64 0, i64 0
  %586 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %587 = getelementptr inbounds [7 x [6 x ptr]], ptr %586, i64 0, i64 4
  %588 = getelementptr inbounds [6 x ptr], ptr %587, i64 0, i64 1
  store ptr %588, ptr %585, align 8
  %589 = getelementptr inbounds [1 x ptr], ptr %584, i64 1
  %590 = getelementptr inbounds [1 x ptr], ptr %589, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %590, align 8
  %591 = getelementptr inbounds [1 x ptr], ptr %589, i64 1
  %592 = getelementptr inbounds [1 x ptr], ptr %591, i64 0, i64 0
  %593 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %594 = getelementptr inbounds [7 x [6 x ptr]], ptr %593, i64 0, i64 0
  %595 = getelementptr inbounds [6 x ptr], ptr %594, i64 0, i64 0
  store ptr %595, ptr %592, align 8
  %596 = getelementptr inbounds [1 x ptr], ptr %591, i64 1
  %597 = getelementptr inbounds [1 x ptr], ptr %596, i64 0, i64 0
  %598 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %599 = getelementptr inbounds [7 x [6 x ptr]], ptr %598, i64 0, i64 4
  %600 = getelementptr inbounds [6 x ptr], ptr %599, i64 0, i64 3
  store ptr %600, ptr %597, align 8
  %601 = getelementptr inbounds [1 x ptr], ptr %596, i64 1
  %602 = getelementptr inbounds [1 x ptr], ptr %601, i64 0, i64 0
  %603 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %604 = getelementptr inbounds [7 x [6 x ptr]], ptr %603, i64 0, i64 4
  %605 = getelementptr inbounds [6 x ptr], ptr %604, i64 0, i64 1
  store ptr %605, ptr %602, align 8
  %606 = getelementptr inbounds [9 x [1 x ptr]], ptr %569, i64 1
  %607 = getelementptr inbounds [9 x [1 x ptr]], ptr %606, i64 0, i64 0
  %608 = getelementptr inbounds [1 x ptr], ptr %607, i64 0, i64 0
  store ptr null, ptr %608, align 8
  %609 = getelementptr inbounds [1 x ptr], ptr %607, i64 1
  %610 = getelementptr inbounds [1 x ptr], ptr %609, i64 0, i64 0
  %611 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %612 = getelementptr inbounds [7 x [6 x ptr]], ptr %611, i64 0, i64 0
  %613 = getelementptr inbounds [6 x ptr], ptr %612, i64 0, i64 2
  store ptr %613, ptr %610, align 8
  %614 = getelementptr inbounds [1 x ptr], ptr %609, i64 1
  %615 = getelementptr inbounds [1 x ptr], ptr %614, i64 0, i64 0
  store ptr null, ptr %615, align 8
  %616 = getelementptr inbounds [1 x ptr], ptr %614, i64 1
  %617 = getelementptr inbounds [1 x ptr], ptr %616, i64 0, i64 0
  %618 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %619 = getelementptr inbounds [7 x [6 x ptr]], ptr %618, i64 0, i64 4
  %620 = getelementptr inbounds [6 x ptr], ptr %619, i64 0, i64 1
  store ptr %620, ptr %617, align 8
  %621 = getelementptr inbounds [1 x ptr], ptr %616, i64 1
  %622 = getelementptr inbounds [1 x ptr], ptr %621, i64 0, i64 0
  %623 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %624 = getelementptr inbounds [7 x [6 x ptr]], ptr %623, i64 0, i64 4
  %625 = getelementptr inbounds [6 x ptr], ptr %624, i64 0, i64 3
  store ptr %625, ptr %622, align 8
  %626 = getelementptr inbounds [1 x ptr], ptr %621, i64 1
  %627 = getelementptr inbounds [1 x ptr], ptr %626, i64 0, i64 0
  %628 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %629 = getelementptr inbounds [7 x [6 x ptr]], ptr %628, i64 0, i64 0
  %630 = getelementptr inbounds [6 x ptr], ptr %629, i64 0, i64 0
  store ptr %630, ptr %627, align 8
  %631 = getelementptr inbounds [1 x ptr], ptr %626, i64 1
  %632 = getelementptr inbounds [1 x ptr], ptr %631, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %632, align 8
  %633 = getelementptr inbounds [1 x ptr], ptr %631, i64 1
  %634 = getelementptr inbounds [1 x ptr], ptr %633, i64 0, i64 0
  %635 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %636 = getelementptr inbounds [7 x [6 x ptr]], ptr %635, i64 0, i64 4
  %637 = getelementptr inbounds [6 x ptr], ptr %636, i64 0, i64 1
  store ptr %637, ptr %634, align 8
  %638 = getelementptr inbounds [1 x ptr], ptr %633, i64 1
  %639 = getelementptr inbounds [1 x ptr], ptr %638, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %639, align 8
  %640 = getelementptr inbounds [9 x [1 x ptr]], ptr %606, i64 1
  %641 = getelementptr inbounds [9 x [1 x ptr]], ptr %640, i64 0, i64 0
  %642 = getelementptr inbounds [1 x ptr], ptr %641, i64 0, i64 0
  %643 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %644 = getelementptr inbounds [7 x [6 x ptr]], ptr %643, i64 0, i64 0
  %645 = getelementptr inbounds [6 x ptr], ptr %644, i64 0, i64 2
  store ptr %645, ptr %642, align 8
  %646 = getelementptr inbounds [1 x ptr], ptr %641, i64 1
  %647 = getelementptr inbounds [1 x ptr], ptr %646, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %647, align 8
  %648 = getelementptr inbounds [1 x ptr], ptr %646, i64 1
  %649 = getelementptr inbounds [1 x ptr], ptr %648, i64 0, i64 0
  %650 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %651 = getelementptr inbounds [7 x [6 x ptr]], ptr %650, i64 0, i64 4
  %652 = getelementptr inbounds [6 x ptr], ptr %651, i64 0, i64 1
  store ptr %652, ptr %649, align 8
  %653 = getelementptr inbounds [1 x ptr], ptr %648, i64 1
  %654 = getelementptr inbounds [1 x ptr], ptr %653, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %654, align 8
  %655 = getelementptr inbounds [1 x ptr], ptr %653, i64 1
  %656 = getelementptr inbounds [1 x ptr], ptr %655, i64 0, i64 0
  %657 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %658 = getelementptr inbounds [7 x [6 x ptr]], ptr %657, i64 0, i64 0
  %659 = getelementptr inbounds [6 x ptr], ptr %658, i64 0, i64 0
  store ptr %659, ptr %656, align 8
  %660 = getelementptr inbounds [1 x ptr], ptr %655, i64 1
  %661 = getelementptr inbounds [1 x ptr], ptr %660, i64 0, i64 0
  %662 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %663 = getelementptr inbounds [7 x [6 x ptr]], ptr %662, i64 0, i64 4
  %664 = getelementptr inbounds [6 x ptr], ptr %663, i64 0, i64 3
  store ptr %664, ptr %661, align 8
  %665 = getelementptr inbounds [1 x ptr], ptr %660, i64 1
  %666 = getelementptr inbounds [1 x ptr], ptr %665, i64 0, i64 0
  %667 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %668 = getelementptr inbounds [7 x [6 x ptr]], ptr %667, i64 0, i64 4
  %669 = getelementptr inbounds [6 x ptr], ptr %668, i64 0, i64 1
  store ptr %669, ptr %666, align 8
  %670 = getelementptr inbounds [1 x ptr], ptr %665, i64 1
  %671 = getelementptr inbounds [1 x ptr], ptr %670, i64 0, i64 0
  store ptr null, ptr %671, align 8
  %672 = getelementptr inbounds [1 x ptr], ptr %670, i64 1
  %673 = getelementptr inbounds [1 x ptr], ptr %672, i64 0, i64 0
  %674 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %675 = getelementptr inbounds [7 x [6 x ptr]], ptr %674, i64 0, i64 0
  %676 = getelementptr inbounds [6 x ptr], ptr %675, i64 0, i64 2
  store ptr %676, ptr %673, align 8
  %677 = getelementptr inbounds [9 x [1 x ptr]], ptr %640, i64 1
  %678 = getelementptr inbounds [9 x [1 x ptr]], ptr %677, i64 0, i64 0
  %679 = getelementptr inbounds [1 x ptr], ptr %678, i64 0, i64 0
  store ptr null, ptr %679, align 8
  %680 = getelementptr inbounds [1 x ptr], ptr %678, i64 1
  %681 = getelementptr inbounds [1 x ptr], ptr %680, i64 0, i64 0
  %682 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %683 = getelementptr inbounds [7 x [6 x ptr]], ptr %682, i64 0, i64 4
  %684 = getelementptr inbounds [6 x ptr], ptr %683, i64 0, i64 1
  store ptr %684, ptr %681, align 8
  %685 = getelementptr inbounds [1 x ptr], ptr %680, i64 1
  %686 = getelementptr inbounds [1 x ptr], ptr %685, i64 0, i64 0
  %687 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %688 = getelementptr inbounds [7 x [6 x ptr]], ptr %687, i64 0, i64 4
  %689 = getelementptr inbounds [6 x ptr], ptr %688, i64 0, i64 3
  store ptr %689, ptr %686, align 8
  %690 = getelementptr inbounds [1 x ptr], ptr %685, i64 1
  %691 = getelementptr inbounds [1 x ptr], ptr %690, i64 0, i64 0
  %692 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %693 = getelementptr inbounds [7 x [6 x ptr]], ptr %692, i64 0, i64 0
  %694 = getelementptr inbounds [6 x ptr], ptr %693, i64 0, i64 0
  store ptr %694, ptr %691, align 8
  %695 = getelementptr inbounds [1 x ptr], ptr %690, i64 1
  %696 = getelementptr inbounds [1 x ptr], ptr %695, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %696, align 8
  %697 = getelementptr inbounds [1 x ptr], ptr %695, i64 1
  %698 = getelementptr inbounds [1 x ptr], ptr %697, i64 0, i64 0
  %699 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %700 = getelementptr inbounds [7 x [6 x ptr]], ptr %699, i64 0, i64 4
  %701 = getelementptr inbounds [6 x ptr], ptr %700, i64 0, i64 1
  store ptr %701, ptr %698, align 8
  %702 = getelementptr inbounds [1 x ptr], ptr %697, i64 1
  %703 = getelementptr inbounds [1 x ptr], ptr %702, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %703, align 8
  %704 = getelementptr inbounds [1 x ptr], ptr %702, i64 1
  %705 = getelementptr inbounds [1 x ptr], ptr %704, i64 0, i64 0
  %706 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %707 = getelementptr inbounds [7 x [6 x ptr]], ptr %706, i64 0, i64 0
  %708 = getelementptr inbounds [6 x ptr], ptr %707, i64 0, i64 2
  store ptr %708, ptr %705, align 8
  %709 = getelementptr inbounds [1 x ptr], ptr %704, i64 1
  %710 = getelementptr inbounds [1 x ptr], ptr %709, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %710, align 8
  %711 = getelementptr inbounds [9 x [1 x ptr]], ptr %677, i64 1
  %712 = getelementptr inbounds [9 x [1 x ptr]], ptr %711, i64 0, i64 0
  %713 = getelementptr inbounds [1 x ptr], ptr %712, i64 0, i64 0
  %714 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %715 = getelementptr inbounds [7 x [6 x ptr]], ptr %714, i64 0, i64 4
  %716 = getelementptr inbounds [6 x ptr], ptr %715, i64 0, i64 1
  store ptr %716, ptr %713, align 8
  %717 = getelementptr inbounds [1 x ptr], ptr %712, i64 1
  %718 = getelementptr inbounds [1 x ptr], ptr %717, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %718, align 8
  %719 = getelementptr inbounds [1 x ptr], ptr %717, i64 1
  %720 = getelementptr inbounds [1 x ptr], ptr %719, i64 0, i64 0
  %721 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %722 = getelementptr inbounds [7 x [6 x ptr]], ptr %721, i64 0, i64 0
  %723 = getelementptr inbounds [6 x ptr], ptr %722, i64 0, i64 0
  store ptr %723, ptr %720, align 8
  %724 = getelementptr inbounds [1 x ptr], ptr %719, i64 1
  %725 = getelementptr inbounds [1 x ptr], ptr %724, i64 0, i64 0
  %726 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %727 = getelementptr inbounds [7 x [6 x ptr]], ptr %726, i64 0, i64 4
  %728 = getelementptr inbounds [6 x ptr], ptr %727, i64 0, i64 3
  store ptr %728, ptr %725, align 8
  %729 = getelementptr inbounds [1 x ptr], ptr %724, i64 1
  %730 = getelementptr inbounds [1 x ptr], ptr %729, i64 0, i64 0
  %731 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %732 = getelementptr inbounds [7 x [6 x ptr]], ptr %731, i64 0, i64 4
  %733 = getelementptr inbounds [6 x ptr], ptr %732, i64 0, i64 1
  store ptr %733, ptr %730, align 8
  %734 = getelementptr inbounds [1 x ptr], ptr %729, i64 1
  %735 = getelementptr inbounds [1 x ptr], ptr %734, i64 0, i64 0
  store ptr null, ptr %735, align 8
  %736 = getelementptr inbounds [1 x ptr], ptr %734, i64 1
  %737 = getelementptr inbounds [1 x ptr], ptr %736, i64 0, i64 0
  %738 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %739 = getelementptr inbounds [7 x [6 x ptr]], ptr %738, i64 0, i64 0
  %740 = getelementptr inbounds [6 x ptr], ptr %739, i64 0, i64 2
  store ptr %740, ptr %737, align 8
  %741 = getelementptr inbounds [1 x ptr], ptr %736, i64 1
  %742 = getelementptr inbounds [1 x ptr], ptr %741, i64 0, i64 0
  store ptr null, ptr %742, align 8
  %743 = getelementptr inbounds [1 x ptr], ptr %741, i64 1
  %744 = getelementptr inbounds [1 x ptr], ptr %743, i64 0, i64 0
  %745 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %746 = getelementptr inbounds [7 x [6 x ptr]], ptr %745, i64 0, i64 4
  %747 = getelementptr inbounds [6 x ptr], ptr %746, i64 0, i64 1
  store ptr %747, ptr %744, align 8
  %748 = getelementptr inbounds [9 x [1 x ptr]], ptr %711, i64 1
  %749 = getelementptr inbounds [9 x [1 x ptr]], ptr %748, i64 0, i64 0
  %750 = getelementptr inbounds [1 x ptr], ptr %749, i64 0, i64 0
  %751 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %752 = getelementptr inbounds [7 x [6 x ptr]], ptr %751, i64 0, i64 4
  %753 = getelementptr inbounds [6 x ptr], ptr %752, i64 0, i64 3
  store ptr %753, ptr %750, align 8
  %754 = getelementptr inbounds [1 x ptr], ptr %749, i64 1
  %755 = getelementptr inbounds [1 x ptr], ptr %754, i64 0, i64 0
  %756 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %757 = getelementptr inbounds [7 x [6 x ptr]], ptr %756, i64 0, i64 0
  %758 = getelementptr inbounds [6 x ptr], ptr %757, i64 0, i64 0
  store ptr %758, ptr %755, align 8
  %759 = getelementptr inbounds [1 x ptr], ptr %754, i64 1
  %760 = getelementptr inbounds [1 x ptr], ptr %759, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %760, align 8
  %761 = getelementptr inbounds [1 x ptr], ptr %759, i64 1
  %762 = getelementptr inbounds [1 x ptr], ptr %761, i64 0, i64 0
  %763 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %764 = getelementptr inbounds [7 x [6 x ptr]], ptr %763, i64 0, i64 4
  %765 = getelementptr inbounds [6 x ptr], ptr %764, i64 0, i64 1
  store ptr %765, ptr %762, align 8
  %766 = getelementptr inbounds [1 x ptr], ptr %761, i64 1
  %767 = getelementptr inbounds [1 x ptr], ptr %766, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %767, align 8
  %768 = getelementptr inbounds [1 x ptr], ptr %766, i64 1
  %769 = getelementptr inbounds [1 x ptr], ptr %768, i64 0, i64 0
  %770 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %771 = getelementptr inbounds [7 x [6 x ptr]], ptr %770, i64 0, i64 0
  %772 = getelementptr inbounds [6 x ptr], ptr %771, i64 0, i64 2
  store ptr %772, ptr %769, align 8
  %773 = getelementptr inbounds [1 x ptr], ptr %768, i64 1
  %774 = getelementptr inbounds [1 x ptr], ptr %773, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %774, align 8
  %775 = getelementptr inbounds [1 x ptr], ptr %773, i64 1
  %776 = getelementptr inbounds [1 x ptr], ptr %775, i64 0, i64 0
  %777 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %778 = getelementptr inbounds [7 x [6 x ptr]], ptr %777, i64 0, i64 4
  %779 = getelementptr inbounds [6 x ptr], ptr %778, i64 0, i64 1
  store ptr %779, ptr %776, align 8
  %780 = getelementptr inbounds [1 x ptr], ptr %775, i64 1
  %781 = getelementptr inbounds [1 x ptr], ptr %780, i64 0, i64 0
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %781, align 8
  %782 = getelementptr inbounds [9 x [1 x ptr]], ptr %748, i64 1
  %783 = getelementptr inbounds [9 x [1 x ptr]], ptr %782, i64 0, i64 0
  %784 = getelementptr inbounds [1 x ptr], ptr %783, i64 0, i64 0
  %785 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %786 = getelementptr inbounds [7 x [6 x ptr]], ptr %785, i64 0, i64 0
  %787 = getelementptr inbounds [6 x ptr], ptr %786, i64 0, i64 0
  store ptr %787, ptr %784, align 8
  %788 = getelementptr inbounds [1 x ptr], ptr %783, i64 1
  %789 = getelementptr inbounds [1 x ptr], ptr %788, i64 0, i64 0
  %790 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %791 = getelementptr inbounds [7 x [6 x ptr]], ptr %790, i64 0, i64 4
  %792 = getelementptr inbounds [6 x ptr], ptr %791, i64 0, i64 3
  store ptr %792, ptr %789, align 8
  %793 = getelementptr inbounds [1 x ptr], ptr %788, i64 1
  %794 = getelementptr inbounds [1 x ptr], ptr %793, i64 0, i64 0
  %795 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %796 = getelementptr inbounds [7 x [6 x ptr]], ptr %795, i64 0, i64 4
  %797 = getelementptr inbounds [6 x ptr], ptr %796, i64 0, i64 1
  store ptr %797, ptr %794, align 8
  %798 = getelementptr inbounds [1 x ptr], ptr %793, i64 1
  %799 = getelementptr inbounds [1 x ptr], ptr %798, i64 0, i64 0
  store ptr null, ptr %799, align 8
  %800 = getelementptr inbounds [1 x ptr], ptr %798, i64 1
  %801 = getelementptr inbounds [1 x ptr], ptr %800, i64 0, i64 0
  %802 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 4
  %803 = getelementptr inbounds [7 x [6 x ptr]], ptr %802, i64 0, i64 0
  %804 = getelementptr inbounds [6 x ptr], ptr %803, i64 0, i64 2
  store ptr %804, ptr %801, align 8
  %805 = getelementptr inbounds [1 x ptr], ptr %800, i64 1
  %806 = getelementptr inbounds [1 x ptr], ptr %805, i64 0, i64 0
  store ptr null, ptr %806, align 8
  %807 = getelementptr inbounds [1 x ptr], ptr %805, i64 1
  %808 = getelementptr inbounds [1 x ptr], ptr %807, i64 0, i64 0
  %809 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %810 = getelementptr inbounds [7 x [6 x ptr]], ptr %809, i64 0, i64 4
  %811 = getelementptr inbounds [6 x ptr], ptr %810, i64 0, i64 1
  store ptr %811, ptr %808, align 8
  %812 = getelementptr inbounds [1 x ptr], ptr %807, i64 1
  %813 = getelementptr inbounds [1 x ptr], ptr %812, i64 0, i64 0
  %814 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %815 = getelementptr inbounds [7 x [6 x ptr]], ptr %814, i64 0, i64 4
  %816 = getelementptr inbounds [6 x ptr], ptr %815, i64 0, i64 3
  store ptr %816, ptr %813, align 8
  %817 = getelementptr inbounds [1 x ptr], ptr %812, i64 1
  %818 = getelementptr inbounds [1 x ptr], ptr %817, i64 0, i64 0
  %819 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 3
  %820 = getelementptr inbounds [7 x [6 x ptr]], ptr %819, i64 0, i64 0
  %821 = getelementptr inbounds [6 x ptr], ptr %820, i64 0, i64 0
  store ptr %821, ptr %818, align 8
  %822 = getelementptr inbounds [5 x [7 x [6 x ptr]]], ptr %42, i64 0, i64 2
  %823 = getelementptr inbounds [7 x [6 x ptr]], ptr %822, i64 0, i64 4
  %824 = getelementptr inbounds [6 x ptr], ptr %823, i64 0, i64 3
  store ptr %824, ptr %47, align 8
  store ptr getelementptr inbounds ([6 x %union.U0], ptr @g_3233, i64 0, i64 1), ptr %48, align 8
  %825 = load ptr, ptr %3, align 8
  %826 = load ptr, ptr %47, align 8
  store ptr %825, ptr %826, align 8
  store i64 1, ptr @g_599, align 8
  br label %827

827:                                              ; preds = %890, %460
  %828 = load i64, ptr @g_599, align 8
  %829 = icmp ule i64 %828, 8
  br i1 %829, label %830, label %893

830:                                              ; preds = %827
  store i32 1, ptr %52, align 4
  store i32 -1, ptr %53, align 4
  store i64 -1659417310596376261, ptr %54, align 8
  %831 = load i64, ptr %54, align 8
  %832 = add i64 %831, -1
  store i64 %832, ptr %54, align 8
  store i32 4, ptr %9, align 4
  br label %833

833:                                              ; preds = %876, %830
  %834 = load i32, ptr %9, align 4
  %835 = icmp sge i32 %834, 0
  br i1 %835, label %836, label %879

836:                                              ; preds = %833
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %55, ptr align 16 @__const.func_44.l_3230, i64 48, i1 false)
  %837 = load i16, ptr @g_590, align 8
  %838 = sext i16 %837 to i32
  %839 = add nsw i32 %838, 1
  %840 = sext i32 %839 to i64
  %841 = getelementptr inbounds [5 x i8], ptr @g_102, i64 0, i64 %840
  %842 = load i8, ptr %841, align 1
  %843 = icmp ne i8 %842, 0
  br i1 %843, label %844, label %845

844:                                              ; preds = %836
  br label %879

845:                                              ; preds = %836
  store i16 1, ptr @g_2301, align 8
  br label %846

846:                                              ; preds = %870, %845
  %847 = load i16, ptr @g_2301, align 8
  %848 = sext i16 %847 to i32
  %849 = icmp sle i32 %848, 4
  br i1 %849, label %850, label %875

850:                                              ; preds = %846
  %851 = load ptr, ptr @g_848, align 8
  %852 = load i32, ptr %851, align 4
  %853 = load ptr, ptr @g_847, align 8
  %854 = load ptr, ptr %853, align 8
  %855 = load ptr, ptr @g_847, align 8
  store ptr %854, ptr %855, align 8
  %856 = getelementptr inbounds [4 x [3 x [7 x ptr]]], ptr %14, i64 0, i64 3
  %857 = getelementptr inbounds [3 x [7 x ptr]], ptr %856, i64 0, i64 2
  %858 = getelementptr inbounds [7 x ptr], ptr %857, i64 0, i64 2
  %859 = load ptr, ptr %858, align 8
  store ptr %859, ptr @g_3228, align 8
  %860 = icmp ne ptr %859, null
  %861 = zext i1 %860 to i32
  store i32 %861, ptr %53, align 4
  %862 = getelementptr inbounds [6 x ptr], ptr %55, i64 0, i64 4
  %863 = load ptr, ptr %862, align 16
  %864 = load ptr, ptr @g_2692, align 8
  %865 = load ptr, ptr %864, align 8
  store ptr %863, ptr %865, align 8
  %866 = load ptr, ptr @g_1047, align 8
  %867 = load ptr, ptr %866, align 8
  %868 = load ptr, ptr %867, align 8
  %869 = load ptr, ptr %47, align 8
  store ptr %868, ptr %869, align 8
  br label %870

870:                                              ; preds = %850
  %871 = load i16, ptr @g_2301, align 8
  %872 = sext i16 %871 to i32
  %873 = add nsw i32 %872, 1
  %874 = trunc i32 %873 to i16
  store i16 %874, ptr @g_2301, align 8
  br label %846, !llvm.loop !60

875:                                              ; preds = %846
  br label %876

876:                                              ; preds = %875
  %877 = load i32, ptr %9, align 4
  %878 = sub nsw i32 %877, 1
  store i32 %878, ptr %9, align 4
  br label %833, !llvm.loop !61

879:                                              ; preds = %844, %833
  store i64 0, ptr @g_247, align 8
  br label %880

880:                                              ; preds = %886, %879
  %881 = load i64, ptr @g_247, align 8
  %882 = icmp ule i64 %881, 8
  br i1 %882, label %883, label %889

883:                                              ; preds = %880
  store i32 -1, ptr %60, align 4
  %884 = load i32, ptr %60, align 4
  %885 = load ptr, ptr @g_931, align 8
  store ptr getelementptr (i8, ptr @g_3233, i64 8), ptr %885, align 8
  br label %886

886:                                              ; preds = %883
  %887 = load i64, ptr @g_247, align 8
  %888 = add i64 %887, 1
  store i64 %888, ptr @g_247, align 8
  br label %880, !llvm.loop !62

889:                                              ; preds = %880
  br label %890

890:                                              ; preds = %889
  %891 = load i64, ptr @g_599, align 8
  %892 = add i64 %891, 1
  store i64 %892, ptr @g_599, align 8
  br label %827, !llvm.loop !63

893:                                              ; preds = %827
  %894 = load i32, ptr %10, align 4
  %895 = icmp ne i32 %894, 0
  br i1 %895, label %896, label %897

896:                                              ; preds = %893
  br label %901

897:                                              ; preds = %893
  %898 = load i32, ptr %8, align 4
  %899 = load i32, ptr %13, align 4
  %900 = or i32 %899, %898
  store i32 %900, ptr %13, align 4
  br label %901

901:                                              ; preds = %897, %896
  %902 = load i16, ptr @g_590, align 8
  %903 = sext i16 %902 to i32
  %904 = sub nsw i32 %903, 1
  %905 = trunc i32 %904 to i16
  store i16 %905, ptr @g_590, align 8
  br label %456, !llvm.loop !64

906:                                              ; preds = %456
  br label %907

907:                                              ; preds = %906
  %908 = load i32, ptr @g_46, align 4
  %909 = add nsw i32 %908, 1
  store i32 %909, ptr @g_46, align 4
  br label %213, !llvm.loop !65

910:                                              ; preds = %404, %213
  store i16 0, ptr @g_251, align 8
  br label %911

911:                                              ; preds = %1307, %910
  %912 = load i16, ptr @g_251, align 8
  %913 = sext i16 %912 to i32
  %914 = icmp sle i32 %913, 23
  br i1 %914, label %915, label %1310

915:                                              ; preds = %911
  store i8 -76, ptr %61, align 1
  store i32 -337595012, ptr %62, align 4
  store i64 3, ptr %63, align 8
  store i16 -15547, ptr %64, align 2
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 7, i64 1, i64 1), ptr %65, align 8
  %916 = load i8, ptr %61, align 1
  %917 = sext i8 %916 to i16
  %918 = load i32, ptr %10, align 4
  %919 = trunc i32 %918 to i16
  %920 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %917, i16 noundef zeroext %919)
  %921 = zext i16 %920 to i32
  %922 = load i32, ptr %62, align 4
  %923 = or i32 %922, %921
  store i32 %923, ptr %62, align 4
  %924 = load i64, ptr %63, align 8
  %925 = load i32, ptr %9, align 4
  %926 = icmp ne i32 %925, 0
  br i1 %926, label %930, label %927

927:                                              ; preds = %915
  %928 = load i32, ptr %8, align 4
  %929 = icmp ne i32 %928, 0
  br i1 %929, label %930, label %1012

930:                                              ; preds = %927, %915
  %931 = load i8, ptr %61, align 1
  %932 = sext i8 %931 to i32
  %933 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext -4, i16 noundef signext 1)
  %934 = sext i16 %933 to i64
  %935 = load ptr, ptr @g_797, align 8
  %936 = load ptr, ptr %935, align 8
  %937 = load ptr, ptr %936, align 8
  %938 = load i8, ptr %937, align 1
  %939 = add i8 %938, -1
  store i8 %939, ptr %937, align 1
  %940 = zext i8 %938 to i64
  %941 = load i64, ptr %63, align 8
  %942 = icmp sle i64 %940, %941
  %943 = zext i1 %942 to i32
  %944 = load i32, ptr %62, align 4
  %945 = trunc i32 %944 to i8
  %946 = load i32, ptr %62, align 4
  %947 = trunc i32 %946 to i8
  %948 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %945, i8 noundef signext %947)
  %949 = sext i8 %948 to i32
  %950 = load i64, ptr %63, align 8
  %951 = trunc i64 %950 to i32
  %952 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %949, i32 noundef %951)
  %953 = icmp eq i32 %943, %952
  %954 = zext i1 %953 to i32
  %955 = load i32, ptr %13, align 4
  %956 = and i32 %954, %955
  %957 = icmp ne i32 %956, 0
  br i1 %957, label %961, label %958

958:                                              ; preds = %930
  %959 = load i32, ptr %62, align 4
  %960 = icmp ne i32 %959, 0
  br label %961

961:                                              ; preds = %958, %930
  %962 = phi i1 [ true, %930 ], [ %960, %958 ]
  %963 = zext i1 %962 to i32
  %964 = trunc i32 %963 to i8
  %965 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %964, i8 noundef signext 62)
  %966 = load i32, ptr %9, align 4
  %967 = trunc i32 %966 to i8
  %968 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %965, i8 noundef signext %967)
  %969 = sext i8 %968 to i64
  %970 = or i64 3588461888, %969
  %971 = icmp eq i64 %934, %970
  %972 = zext i1 %971 to i32
  %973 = icmp sle i32 %932, %972
  %974 = zext i1 %973 to i32
  %975 = load i32, ptr %9, align 4
  %976 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %974, i32 noundef %975)
  %977 = trunc i32 %976 to i8
  %978 = load i32, ptr %10, align 4
  %979 = trunc i32 %978 to i8
  %980 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %977, i8 noundef zeroext %979)
  %981 = zext i8 %980 to i16
  %982 = load ptr, ptr @g_1239, align 8
  %983 = load ptr, ptr %982, align 8
  %984 = load ptr, ptr %983, align 8
  %985 = load i16, ptr %984, align 2
  %986 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %981, i16 noundef signext %985)
  %987 = sext i16 %986 to i64
  %988 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %987, i64 noundef -6645684768521474861)
  %989 = trunc i64 %988 to i32
  %990 = load i32, ptr %8, align 4
  %991 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %989, i32 noundef %990)
  %992 = icmp ne i32 %991, 0
  br i1 %992, label %993, label %997

993:                                              ; preds = %961
  %994 = load i8, ptr %61, align 1
  %995 = sext i8 %994 to i32
  %996 = icmp ne i32 %995, 0
  br i1 %996, label %998, label %997

997:                                              ; preds = %993, %961
  br label %998

998:                                              ; preds = %997, %993
  %999 = phi i1 [ true, %993 ], [ true, %997 ]
  %1000 = zext i1 %999 to i32
  %1001 = sext i32 %1000 to i64
  %1002 = icmp eq i64 %1001, 2837207066
  %1003 = zext i1 %1002 to i32
  %1004 = load i32, ptr %12, align 4
  %1005 = xor i32 %1003, %1004
  %1006 = sext i32 %1005 to i64
  %1007 = load ptr, ptr @g_1257, align 8
  %1008 = load ptr, ptr %1007, align 8
  %1009 = load i64, ptr %1008, align 8
  %1010 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %1006, i64 noundef %1009)
  %1011 = icmp ne i64 %1010, 0
  br label %1012

1012:                                             ; preds = %998, %927
  %1013 = phi i1 [ false, %927 ], [ %1011, %998 ]
  %1014 = zext i1 %1013 to i32
  %1015 = load ptr, ptr @g_1749, align 8
  %1016 = load ptr, ptr %1015, align 8
  %1017 = load i32, ptr %1016, align 4
  %1018 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %1014, i32 noundef %1017)
  %1019 = load i32, ptr %62, align 4
  %1020 = load ptr, ptr @g_848, align 8
  %1021 = load i32, ptr %1020, align 4
  %1022 = icmp eq i32 %1019, %1021
  %1023 = zext i1 %1022 to i32
  %1024 = sext i32 %1023 to i64
  %1025 = icmp sgt i64 %924, %1024
  %1026 = zext i1 %1025 to i32
  %1027 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %1026, i32 noundef 1)
  %1028 = zext i32 %1027 to i64
  %1029 = xor i64 %1028, 3755095665250889241
  %1030 = call i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %1029, i32 noundef 42)
  %1031 = icmp ne i64 %1030, 0
  br i1 %1031, label %1032, label %1049

1032:                                             ; preds = %1012
  store i64 0, ptr @g_81, align 8
  br label %1033

1033:                                             ; preds = %1041, %1032
  %1034 = load i64, ptr @g_81, align 8
  %1035 = icmp ult i64 %1034, 45
  br i1 %1035, label %1036, label %1044

1036:                                             ; preds = %1033
  %1037 = load i64, ptr %63, align 8
  %1038 = icmp ne i64 %1037, 0
  br i1 %1038, label %1039, label %1040

1039:                                             ; preds = %1036
  br label %1044

1040:                                             ; preds = %1036
  br label %1041

1041:                                             ; preds = %1040
  %1042 = load i64, ptr @g_81, align 8
  %1043 = add i64 %1042, 1
  store i64 %1043, ptr @g_81, align 8
  br label %1033, !llvm.loop !66

1044:                                             ; preds = %1039, %1033
  %1045 = load i32, ptr %9, align 4
  %1046 = icmp ne i32 %1045, 0
  br i1 %1046, label %1047, label %1048

1047:                                             ; preds = %1044
  br label %1307

1048:                                             ; preds = %1044
  br label %1245

1049:                                             ; preds = %1012
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %67, ptr align 16 @__const.func_44.l_3289, i64 160, i1 false)
  call void @llvm.memset.p0.i64(ptr align 16 %68, i8 0, i64 64, i1 false)
  store ptr getelementptr inbounds ([10 x [6 x [1 x i32]]], ptr @g_1092, i64 0, i64 9, i64 4), ptr %69, align 8
  store i32 0, ptr %70, align 4
  br label %1050

1050:                                             ; preds = %1068, %1049
  %1051 = load i32, ptr %70, align 4
  %1052 = icmp slt i32 %1051, 1
  br i1 %1052, label %1053, label %1071

1053:                                             ; preds = %1050
  store i32 0, ptr %71, align 4
  br label %1054

1054:                                             ; preds = %1064, %1053
  %1055 = load i32, ptr %71, align 4
  %1056 = icmp slt i32 %1055, 1
  br i1 %1056, label %1057, label %1067

1057:                                             ; preds = %1054
  %1058 = load i32, ptr %70, align 4
  %1059 = sext i32 %1058 to i64
  %1060 = getelementptr inbounds [1 x [1 x i64]], ptr %66, i64 0, i64 %1059
  %1061 = load i32, ptr %71, align 4
  %1062 = sext i32 %1061 to i64
  %1063 = getelementptr inbounds [1 x i64], ptr %1060, i64 0, i64 %1062
  store i64 -9132907590275629866, ptr %1063, align 8
  br label %1064

1064:                                             ; preds = %1057
  %1065 = load i32, ptr %71, align 4
  %1066 = add nsw i32 %1065, 1
  store i32 %1066, ptr %71, align 4
  br label %1054, !llvm.loop !67

1067:                                             ; preds = %1054
  br label %1068

1068:                                             ; preds = %1067
  %1069 = load i32, ptr %70, align 4
  %1070 = add nsw i32 %1069, 1
  store i32 %1070, ptr %70, align 4
  br label %1050, !llvm.loop !68

1071:                                             ; preds = %1050
  %1072 = getelementptr inbounds [8 x i64], ptr %15, i64 0, i64 5
  %1073 = load i64, ptr %1072, align 8
  %1074 = trunc i64 %1073 to i8
  %1075 = call signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %1074, i32 noundef 5)
  %1076 = sext i8 %1075 to i32
  %1077 = load ptr, ptr @g_1684, align 8
  %1078 = load ptr, ptr @g_1695, align 8
  %1079 = load i64, ptr %1078, align 8
  %1080 = icmp ne i64 %1079, 0
  %1081 = xor i1 %1080, true
  %1082 = xor i1 %1081, true
  %1083 = zext i1 %1082 to i32
  %1084 = sext i32 %1083 to i64
  %1085 = load ptr, ptr @g_2738, align 8
  %1086 = load ptr, ptr %1085, align 8
  %1087 = load ptr, ptr %1086, align 8
  %1088 = load i64, ptr %1087, align 8
  %1089 = or i64 %1084, %1088
  %1090 = load ptr, ptr @g_1684, align 8
  %1091 = icmp ne ptr %1077, %1090
  %1092 = zext i1 %1091 to i32
  %1093 = icmp ne i32 %1076, %1092
  %1094 = zext i1 %1093 to i32
  %1095 = load i32, ptr %13, align 4
  %1096 = or i32 %1095, %1094
  store i32 %1096, ptr %13, align 4
  %1097 = icmp ne i32 %1096, 0
  br i1 %1097, label %1098, label %1109

1098:                                             ; preds = %1071
  %1099 = load i32, ptr %62, align 4
  %1100 = icmp ne i32 %1099, 0
  br i1 %1100, label %1101, label %1102

1101:                                             ; preds = %1098
  br label %1310

1102:                                             ; preds = %1098
  %1103 = getelementptr inbounds [1 x [1 x i64]], ptr %66, i64 0, i64 0
  %1104 = getelementptr inbounds [1 x i64], ptr %1103, i64 0, i64 0
  %1105 = load i64, ptr %1104, align 8
  %1106 = icmp ne i64 %1105, 0
  br i1 %1106, label %1107, label %1108

1107:                                             ; preds = %1102
  br label %1310

1108:                                             ; preds = %1102
  br label %1202

1109:                                             ; preds = %1071
  store ptr @g_3215, ptr %73, align 8
  %1110 = getelementptr inbounds [8 x i64], ptr %15, i64 0, i64 5
  %1111 = load i64, ptr %1110, align 8
  %1112 = trunc i64 %1111 to i32
  %1113 = load ptr, ptr @g_797, align 8
  %1114 = load ptr, ptr %1113, align 8
  %1115 = load ptr, ptr %1114, align 8
  %1116 = load i8, ptr %1115, align 1
  %1117 = add i8 %1116, 1
  store i8 %1117, ptr %1115, align 1
  %1118 = zext i8 %1116 to i32
  %1119 = icmp ne i32 %1118, 0
  br i1 %1119, label %1123, label %1120

1120:                                             ; preds = %1109
  %1121 = load i64, ptr %63, align 8
  %1122 = icmp ne i64 %1121, 0
  br label %1123

1123:                                             ; preds = %1120, %1109
  %1124 = phi i1 [ true, %1109 ], [ %1122, %1120 ]
  %1125 = zext i1 %1124 to i32
  %1126 = trunc i32 %1125 to i8
  %1127 = getelementptr inbounds [1 x [1 x i64]], ptr %66, i64 0, i64 0
  %1128 = getelementptr inbounds [1 x i64], ptr %1127, i64 0, i64 0
  %1129 = load i64, ptr %1128, align 8
  %1130 = trunc i64 %1129 to i32
  store i32 %1130, ptr %62, align 4
  %1131 = sext i32 %1130 to i64
  %1132 = icmp eq i64 31667, %1131
  %1133 = zext i1 %1132 to i32
  %1134 = load i32, ptr %9, align 4
  %1135 = sext i32 %1134 to i64
  %1136 = xor i64 1, %1135
  %1137 = load i64, ptr %63, align 8
  %1138 = trunc i64 %1137 to i8
  %1139 = call signext i8 @safe_rshift_func_int8_t_s_s(i8 noundef signext %1138, i32 noundef 6)
  %1140 = sext i8 %1139 to i32
  %1141 = load i32, ptr %6, align 4
  %1142 = sext i32 %1141 to i64
  %1143 = load ptr, ptr @g_1257, align 8
  %1144 = load ptr, ptr %1143, align 8
  %1145 = load i64, ptr %1144, align 8
  %1146 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %1142, i64 noundef %1145)
  %1147 = load i32, ptr %13, align 4
  %1148 = sext i32 %1147 to i64
  %1149 = icmp sgt i64 %1146, %1148
  %1150 = zext i1 %1149 to i32
  %1151 = sext i32 %1150 to i64
  %1152 = load i64, ptr %63, align 8
  %1153 = icmp ne i64 %1151, %1152
  %1154 = zext i1 %1153 to i32
  %1155 = load ptr, ptr @g_1749, align 8
  %1156 = load ptr, ptr %1155, align 8
  store i32 %1154, ptr %1156, align 4
  %1157 = icmp ule i32 %1140, %1154
  %1158 = zext i1 %1157 to i32
  %1159 = trunc i32 %1158 to i16
  %1160 = load i64, ptr %63, align 8
  %1161 = trunc i64 %1160 to i16
  %1162 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %1159, i16 noundef zeroext %1161)
  %1163 = zext i16 %1162 to i64
  %1164 = load ptr, ptr @g_2738, align 8
  %1165 = load ptr, ptr %1164, align 8
  %1166 = load ptr, ptr %1165, align 8
  %1167 = load i64, ptr %1166, align 8
  %1168 = icmp eq i64 %1163, %1167
  %1169 = zext i1 %1168 to i32
  %1170 = sext i32 %1169 to i64
  %1171 = or i64 %1136, %1170
  %1172 = trunc i64 %1171 to i8
  %1173 = load ptr, ptr %73, align 8
  store i8 %1172, ptr %1173, align 1
  %1174 = sext i8 %1172 to i64
  %1175 = load i64, ptr %63, align 8
  %1176 = icmp slt i64 %1174, %1175
  %1177 = zext i1 %1176 to i32
  %1178 = trunc i32 %1177 to i8
  %1179 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %1126, i8 noundef zeroext %1178)
  %1180 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %1179, i8 noundef signext -30)
  %1181 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %1180, i8 noundef signext -10)
  %1182 = sext i8 %1181 to i32
  %1183 = load ptr, ptr @g_2746, align 8
  %1184 = load ptr, ptr %1183, align 8
  %1185 = load ptr, ptr %1184, align 8
  %1186 = load ptr, ptr %1185, align 8
  %1187 = load ptr, ptr %1186, align 8
  %1188 = load i32, ptr %1187, align 4
  %1189 = call i32 @safe_rshift_func_int32_t_s_u(i32 noundef %1182, i32 noundef %1188)
  %1190 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %1112, i32 noundef %1189)
  %1191 = sext i32 %1190 to i64
  %1192 = icmp sge i64 %1191, 8651
  %1193 = zext i1 %1192 to i32
  %1194 = load i16, ptr %64, align 2
  %1195 = sext i16 %1194 to i32
  %1196 = or i32 %1195, %1193
  %1197 = trunc i32 %1196 to i16
  store i16 %1197, ptr %64, align 2
  %1198 = load i64, ptr %63, align 8
  %1199 = icmp ne i64 %1198, 0
  br i1 %1199, label %1200, label %1201

1200:                                             ; preds = %1123
  br label %1310

1201:                                             ; preds = %1123
  br label %1202

1202:                                             ; preds = %1201, %1108
  %1203 = load i16, ptr %64, align 2
  %1204 = load i32, ptr %10, align 4
  %1205 = getelementptr inbounds [4 x [1 x [10 x i32]]], ptr %67, i64 0, i64 2
  %1206 = getelementptr inbounds [1 x [10 x i32]], ptr %1205, i64 0, i64 0
  %1207 = getelementptr inbounds [10 x i32], ptr %1206, i64 0, i64 4
  store i32 %1204, ptr %1207, align 16
  %1208 = load i32, ptr %62, align 4
  %1209 = trunc i32 %1208 to i8
  %1210 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext 0, i8 noundef signext %1209)
  %1211 = sext i8 %1210 to i64
  %1212 = icmp ne i64 %1211, -3
  %1213 = zext i1 %1212 to i32
  %1214 = icmp sgt i32 0, %1213
  %1215 = zext i1 %1214 to i32
  %1216 = load i32, ptr %62, align 4
  %1217 = icmp sge i32 %1215, %1216
  %1218 = zext i1 %1217 to i32
  %1219 = sext i32 %1218 to i64
  %1220 = getelementptr inbounds [8 x i64], ptr %15, i64 0, i64 7
  %1221 = load i64, ptr %1220, align 8
  %1222 = or i64 %1219, %1221
  %1223 = load ptr, ptr @g_1695, align 8
  store i64 %1222, ptr %1223, align 8
  %1224 = getelementptr inbounds [4 x [1 x [10 x i32]]], ptr %67, i64 0, i64 2
  %1225 = getelementptr inbounds [1 x [10 x i32]], ptr %1224, i64 0, i64 0
  %1226 = getelementptr inbounds [10 x i32], ptr %1225, i64 0, i64 4
  %1227 = load i32, ptr %1226, align 16
  %1228 = load i8, ptr %61, align 1
  %1229 = sext i8 %1228 to i32
  %1230 = icmp sgt i32 %1227, %1229
  %1231 = zext i1 %1230 to i32
  %1232 = load i32, ptr %62, align 4
  %1233 = trunc i32 %1232 to i8
  %1234 = load ptr, ptr %69, align 8
  %1235 = getelementptr inbounds [1 x [1 x i64]], ptr %66, i64 0, i64 0
  %1236 = getelementptr inbounds [1 x i64], ptr %1235, i64 0, i64 0
  %1237 = load i64, ptr %1236, align 8
  %1238 = load ptr, ptr @g_797, align 8
  %1239 = load ptr, ptr %1238, align 8
  %1240 = load ptr, ptr %1239, align 8
  %1241 = call ptr @func_111(i32 noundef %1231, i8 noundef signext %1233, ptr noundef %1234, i64 noundef %1237, ptr noundef %1240)
  %1242 = load ptr, ptr @g_1047, align 8
  %1243 = load ptr, ptr %1242, align 8
  store ptr %1241, ptr %1243, align 8
  %1244 = load ptr, ptr @g_847, align 8
  store ptr %1241, ptr %1244, align 8
  br label %1245

1245:                                             ; preds = %1202, %1048
  %1246 = load i32, ptr %8, align 4
  store i32 %1246, ptr %8, align 4
  %1247 = trunc i32 %1246 to i16
  %1248 = load ptr, ptr @g_2093, align 8
  %1249 = load ptr, ptr %1248, align 8
  %1250 = load i64, ptr %1249, align 8
  %1251 = add i64 %1250, -1
  store i64 %1251, ptr %1249, align 8
  %1252 = load i32, ptr %13, align 4
  %1253 = getelementptr inbounds [8 x i64], ptr %15, i64 0, i64 5
  %1254 = load i64, ptr %1253, align 8
  %1255 = load i32, ptr %9, align 4
  %1256 = load ptr, ptr %17, align 8
  %1257 = icmp eq ptr null, %1256
  %1258 = zext i1 %1257 to i32
  %1259 = load i32, ptr %6, align 4
  %1260 = trunc i32 %1259 to i8
  %1261 = call zeroext i8 @safe_lshift_func_uint8_t_u_u(i8 noundef zeroext %1260, i32 noundef 0)
  %1262 = zext i8 %1261 to i64
  %1263 = icmp ne i64 %1262, 0
  %1264 = zext i1 %1263 to i32
  %1265 = trunc i32 %1264 to i8
  %1266 = load i32, ptr %12, align 4
  %1267 = trunc i32 %1266 to i8
  %1268 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %1265, i8 noundef signext %1267)
  %1269 = sext i8 %1268 to i64
  %1270 = icmp slt i64 %1269, 33
  %1271 = zext i1 %1270 to i32
  %1272 = icmp ne i32 %1258, %1271
  %1273 = zext i1 %1272 to i32
  %1274 = icmp eq i32 %1255, %1273
  %1275 = zext i1 %1274 to i32
  %1276 = load i32, ptr %12, align 4
  %1277 = icmp sgt i32 %1275, %1276
  %1278 = zext i1 %1277 to i32
  %1279 = load i32, ptr %13, align 4
  %1280 = and i32 %1278, %1279
  %1281 = sext i32 %1280 to i64
  %1282 = icmp sle i64 %1254, %1281
  %1283 = zext i1 %1282 to i32
  %1284 = load ptr, ptr @g_848, align 8
  %1285 = load i32, ptr %1284, align 4
  %1286 = xor i32 %1283, %1285
  %1287 = sext i32 %1286 to i64
  %1288 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef 0, i64 noundef %1287)
  %1289 = load i32, ptr %9, align 4
  %1290 = sext i32 %1289 to i64
  %1291 = icmp ne i64 %1288, %1290
  %1292 = zext i1 %1291 to i32
  %1293 = sext i32 %1292 to i64
  %1294 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %1251, i64 noundef %1293)
  %1295 = trunc i64 %1294 to i16
  %1296 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %1247, i16 noundef zeroext %1295)
  %1297 = trunc i16 %1296 to i8
  %1298 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1297, i8 noundef signext -3)
  %1299 = load i16, ptr @g_3335, align 2
  %1300 = load i16, ptr %64, align 2
  %1301 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %1299, i16 noundef signext %1300)
  %1302 = sext i16 %1301 to i64
  %1303 = icmp ule i64 %1302, 252
  %1304 = zext i1 %1303 to i32
  %1305 = load ptr, ptr %3, align 8
  %1306 = load ptr, ptr %65, align 8
  store ptr %1305, ptr %1306, align 8
  br label %1307

1307:                                             ; preds = %1245, %1047
  %1308 = load i16, ptr @g_251, align 8
  %1309 = add i16 %1308, 1
  store i16 %1309, ptr @g_251, align 8
  br label %911, !llvm.loop !69

1310:                                             ; preds = %1200, %1107, %1101, %911
  store i8 0, ptr @g_3100, align 1
  br label %1311

1311:                                             ; preds = %1331, %1310
  %1312 = load i8, ptr @g_3100, align 1
  %1313 = sext i8 %1312 to i32
  %1314 = icmp slt i32 %1313, -21
  br i1 %1314, label %1315, label %1334

1315:                                             ; preds = %1311
  store ptr @g_169, ptr %74, align 8
  store ptr %10, ptr %75, align 8
  store ptr %10, ptr %76, align 8
  store ptr @g_169, ptr %77, align 8
  store i32 0, ptr %79, align 4
  br label %1316

1316:                                             ; preds = %1323, %1315
  %1317 = load i32, ptr %79, align 4
  %1318 = icmp slt i32 %1317, 2
  br i1 %1318, label %1319, label %1326

1319:                                             ; preds = %1316
  %1320 = load i32, ptr %79, align 4
  %1321 = sext i32 %1320 to i64
  %1322 = getelementptr inbounds [2 x ptr], ptr %78, i64 0, i64 %1321
  store ptr @g_211, ptr %1322, align 8
  br label %1323

1323:                                             ; preds = %1319
  %1324 = load i32, ptr %79, align 4
  %1325 = add nsw i32 %1324, 1
  store i32 %1325, ptr %79, align 4
  br label %1316, !llvm.loop !70

1326:                                             ; preds = %1316
  %1327 = load i16, ptr %22, align 2
  %1328 = add i16 %1327, -1
  store i16 %1328, ptr %22, align 2
  %1329 = load i32, ptr %8, align 4
  %1330 = load ptr, ptr %74, align 8
  store i32 %1329, ptr %1330, align 4
  br label %1331

1331:                                             ; preds = %1326
  %1332 = load i8, ptr @g_3100, align 1
  %1333 = add i8 %1332, -1
  store i8 %1333, ptr @g_3100, align 1
  br label %1311, !llvm.loop !71

1334:                                             ; preds = %1311
  %1335 = load i32, ptr %11, align 4
  %1336 = load ptr, ptr %23, align 8
  %1337 = load ptr, ptr %23, align 8
  %1338 = icmp ne ptr %1336, %1337
  %1339 = zext i1 %1338 to i32
  %1340 = icmp sgt i32 %1335, %1339
  %1341 = zext i1 %1340 to i32
  %1342 = load ptr, ptr @g_1470, align 8
  store i32 %1341, ptr %1342, align 4
  %1343 = load i32, ptr %6, align 4
  %1344 = or i32 %1341, %1343
  %1345 = icmp ne ptr null, %4
  %1346 = zext i1 %1345 to i32
  %1347 = sext i32 %1346 to i64
  %1348 = load ptr, ptr @g_1204, align 8
  %1349 = load i64, ptr %1348, align 8
  %1350 = add i64 %1349, 1
  store i64 %1350, ptr %1348, align 8
  %1351 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %1347, i64 noundef %1349)
  %1352 = icmp ne i64 %1351, 0
  br i1 %1352, label %1353, label %1385

1353:                                             ; preds = %1334
  %1354 = load i32, ptr %11, align 4
  %1355 = load i32, ptr %9, align 4
  %1356 = load i32, ptr %20, align 4
  %1357 = trunc i32 %1356 to i8
  %1358 = call signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %1357, i32 noundef 7)
  %1359 = sext i8 %1358 to i32
  %1360 = load i32, ptr %10, align 4
  %1361 = icmp sle i32 %1359, %1360
  %1362 = zext i1 %1361 to i32
  %1363 = load ptr, ptr @g_847, align 8
  %1364 = load ptr, ptr %1363, align 8
  %1365 = load i32, ptr %1364, align 4
  %1366 = icmp sgt i32 %1362, %1365
  %1367 = zext i1 %1366 to i32
  %1368 = icmp slt i32 %1355, %1367
  br i1 %1368, label %1369, label %1372

1369:                                             ; preds = %1353
  %1370 = load i64, ptr %16, align 8
  %1371 = icmp ne i64 %1370, 0
  br label %1372

1372:                                             ; preds = %1369, %1353
  %1373 = phi i1 [ false, %1353 ], [ %1371, %1369 ]
  %1374 = zext i1 %1373 to i32
  %1375 = icmp slt i32 %1354, %1374
  %1376 = zext i1 %1375 to i32
  %1377 = trunc i32 %1376 to i16
  %1378 = load ptr, ptr @g_150, align 8
  %1379 = load ptr, ptr %1378, align 8
  %1380 = load i16, ptr %1379, align 2
  %1381 = sext i16 %1380 to i32
  %1382 = call signext i16 @safe_rshift_func_int16_t_s_s(i16 noundef signext %1377, i32 noundef %1381)
  %1383 = sext i16 %1382 to i32
  %1384 = icmp ne i32 %1383, 0
  br label %1385

1385:                                             ; preds = %1372, %1334
  %1386 = phi i1 [ false, %1334 ], [ %1384, %1372 ]
  %1387 = zext i1 %1386 to i32
  %1388 = or i32 %1344, %1387
  %1389 = icmp ne i32 %1388, 0
  br i1 %1389, label %1390, label %1436

1390:                                             ; preds = %1385
  store i16 -1, ptr %80, align 2
  store i32 0, ptr %82, align 4
  br label %1391

1391:                                             ; preds = %1420, %1390
  %1392 = load i32, ptr %82, align 4
  %1393 = icmp slt i32 %1392, 1
  br i1 %1393, label %1394, label %1423

1394:                                             ; preds = %1391
  store i32 0, ptr %83, align 4
  br label %1395

1395:                                             ; preds = %1416, %1394
  %1396 = load i32, ptr %83, align 4
  %1397 = icmp slt i32 %1396, 2
  br i1 %1397, label %1398, label %1419

1398:                                             ; preds = %1395
  store i32 0, ptr %84, align 4
  br label %1399

1399:                                             ; preds = %1412, %1398
  %1400 = load i32, ptr %84, align 4
  %1401 = icmp slt i32 %1400, 3
  br i1 %1401, label %1402, label %1415

1402:                                             ; preds = %1399
  %1403 = load i32, ptr %82, align 4
  %1404 = sext i32 %1403 to i64
  %1405 = getelementptr inbounds [1 x [2 x [3 x i32]]], ptr %81, i64 0, i64 %1404
  %1406 = load i32, ptr %83, align 4
  %1407 = sext i32 %1406 to i64
  %1408 = getelementptr inbounds [2 x [3 x i32]], ptr %1405, i64 0, i64 %1407
  %1409 = load i32, ptr %84, align 4
  %1410 = sext i32 %1409 to i64
  %1411 = getelementptr inbounds [3 x i32], ptr %1408, i64 0, i64 %1410
  store i32 -499999073, ptr %1411, align 4
  br label %1412

1412:                                             ; preds = %1402
  %1413 = load i32, ptr %84, align 4
  %1414 = add nsw i32 %1413, 1
  store i32 %1414, ptr %84, align 4
  br label %1399, !llvm.loop !72

1415:                                             ; preds = %1399
  br label %1416

1416:                                             ; preds = %1415
  %1417 = load i32, ptr %83, align 4
  %1418 = add nsw i32 %1417, 1
  store i32 %1418, ptr %83, align 4
  br label %1395, !llvm.loop !73

1419:                                             ; preds = %1395
  br label %1420

1420:                                             ; preds = %1419
  %1421 = load i32, ptr %82, align 4
  %1422 = add nsw i32 %1421, 1
  store i32 %1422, ptr %82, align 4
  br label %1391, !llvm.loop !74

1423:                                             ; preds = %1391
  %1424 = load i16, ptr %80, align 2
  %1425 = zext i16 %1424 to i32
  %1426 = getelementptr inbounds [1 x [2 x [3 x i32]]], ptr %81, i64 0, i64 0
  %1427 = getelementptr inbounds [2 x [3 x i32]], ptr %1426, i64 0, i64 1
  %1428 = getelementptr inbounds [3 x i32], ptr %1427, i64 0, i64 2
  %1429 = load i32, ptr %1428, align 4
  %1430 = or i32 %1429, %1425
  store i32 %1430, ptr %1428, align 4
  %1431 = getelementptr inbounds [1 x [2 x [3 x i32]]], ptr %81, i64 0, i64 0
  %1432 = getelementptr inbounds [2 x [3 x i32]], ptr %1431, i64 0, i64 0
  %1433 = getelementptr inbounds [3 x i32], ptr %1432, i64 0, i64 0
  %1434 = load i32, ptr %1433, align 16
  %1435 = trunc i32 %1434 to i8
  store i8 %1435, ptr %2, align 1
  br label %2430

1436:                                             ; preds = %1385
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %85, ptr align 16 @__const.func_44.l_3376, i64 84, i1 false)
  store i32 1815764275, ptr %86, align 4
  store i32 -6, ptr %87, align 4
  store i32 -34497184, ptr %88, align 4
  store i32 1826109955, ptr %89, align 4
  store i32 -1934340023, ptr %90, align 4
  store ptr getelementptr inbounds ([8 x ptr], ptr @g_1694, i64 0, i64 2), ptr %91, align 8
  store i16 -12971, ptr %92, align 2
  store i32 1522184971, ptr %93, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %94, ptr align 16 @__const.func_44.l_3490, i64 384, i1 false)
  store ptr @g_211, ptr %95, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %96, ptr align 16 @__const.func_44.l_3554, i64 56, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %97, ptr align 16 @__const.func_44.l_3579, i64 16, i1 false)
  store i8 0, ptr %98, align 1
  store ptr @g_2590, ptr %99, align 8
  store i64 9, ptr %100, align 8
  store ptr getelementptr inbounds ([8 x [2 x [3 x ptr]]], ptr @g_215, i64 0, i64 3, i64 1), ptr %101, align 8
  store i64 -1, ptr @g_2331, align 8
  br label %1437

1437:                                             ; preds = %1597, %1436
  %1438 = load i64, ptr @g_2331, align 8
  %1439 = icmp ugt i64 %1438, 52
  br i1 %1439, label %1440, label %1600

1440:                                             ; preds = %1437
  store i64 -1143227232144861977, ptr %105, align 8
  store i32 -3, ptr %106, align 4
  store i32 1, ptr %107, align 4
  store i32 809808086, ptr %108, align 4
  store i32 1, ptr %109, align 4
  store i16 3, ptr @g_251, align 8
  br label %1441

1441:                                             ; preds = %1593, %1440
  %1442 = load i16, ptr @g_251, align 8
  %1443 = sext i16 %1442 to i32
  %1444 = icmp eq i32 %1443, 5
  br i1 %1444, label %1445, label %1596

1445:                                             ; preds = %1441
  store i32 1, ptr %110, align 4
  store i8 5, ptr %112, align 1
  store i16 3, ptr %113, align 2
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 2), ptr %114, align 8
  store i32 0, ptr %115, align 4
  br label %1446

1446:                                             ; preds = %1464, %1445
  %1447 = load i32, ptr %115, align 4
  %1448 = icmp slt i32 %1447, 1
  br i1 %1448, label %1449, label %1467

1449:                                             ; preds = %1446
  store i32 0, ptr %116, align 4
  br label %1450

1450:                                             ; preds = %1460, %1449
  %1451 = load i32, ptr %116, align 4
  %1452 = icmp slt i32 %1451, 3
  br i1 %1452, label %1453, label %1463

1453:                                             ; preds = %1450
  %1454 = load i32, ptr %115, align 4
  %1455 = sext i32 %1454 to i64
  %1456 = getelementptr inbounds [1 x [3 x i32]], ptr %111, i64 0, i64 %1455
  %1457 = load i32, ptr %116, align 4
  %1458 = sext i32 %1457 to i64
  %1459 = getelementptr inbounds [3 x i32], ptr %1456, i64 0, i64 %1458
  store i32 -921257737, ptr %1459, align 4
  br label %1460

1460:                                             ; preds = %1453
  %1461 = load i32, ptr %116, align 4
  %1462 = add nsw i32 %1461, 1
  store i32 %1462, ptr %116, align 4
  br label %1450, !llvm.loop !75

1463:                                             ; preds = %1450
  br label %1464

1464:                                             ; preds = %1463
  %1465 = load i32, ptr %115, align 4
  %1466 = add nsw i32 %1465, 1
  store i32 %1466, ptr %115, align 4
  br label %1446, !llvm.loop !76

1467:                                             ; preds = %1446
  store i64 2, ptr @g_592, align 8
  br label %1468

1468:                                             ; preds = %1489, %1467
  %1469 = load i64, ptr @g_592, align 8
  %1470 = icmp ule i64 %1469, 8
  br i1 %1470, label %1471, label %1492

1471:                                             ; preds = %1468
  store ptr %21, ptr %117, align 8
  store ptr null, ptr %118, align 8
  store ptr null, ptr %119, align 8
  store i64 8, ptr %121, align 8
  store i32 0, ptr %122, align 4
  br label %1472

1472:                                             ; preds = %1479, %1471
  %1473 = load i32, ptr %122, align 4
  %1474 = icmp slt i32 %1473, 9
  br i1 %1474, label %1475, label %1482

1475:                                             ; preds = %1472
  %1476 = load i32, ptr %122, align 4
  %1477 = sext i32 %1476 to i64
  %1478 = getelementptr inbounds [9 x ptr], ptr %120, i64 0, i64 %1477
  store ptr @g_66, ptr %1478, align 8
  br label %1479

1479:                                             ; preds = %1475
  %1480 = load i32, ptr %122, align 4
  %1481 = add nsw i32 %1480, 1
  store i32 %1481, ptr %122, align 4
  br label %1472, !llvm.loop !77

1482:                                             ; preds = %1472
  %1483 = load i32, ptr %110, align 4
  %1484 = add i32 %1483, -1
  store i32 %1484, ptr %110, align 4
  %1485 = load i8, ptr %112, align 1
  %1486 = add i8 %1485, -1
  store i8 %1486, ptr %112, align 1
  %1487 = load i16, ptr %113, align 2
  %1488 = add i16 %1487, 1
  store i16 %1488, ptr %113, align 2
  br label %1489

1489:                                             ; preds = %1482
  %1490 = load i64, ptr @g_592, align 8
  %1491 = add i64 %1490, 1
  store i64 %1491, ptr @g_592, align 8
  br label %1468, !llvm.loop !78

1492:                                             ; preds = %1468
  %1493 = getelementptr inbounds [1 x [3 x i32]], ptr %111, i64 0, i64 0
  %1494 = getelementptr inbounds [3 x i32], ptr %1493, i64 0, i64 0
  %1495 = load i32, ptr %1494, align 4
  %1496 = icmp ne i32 %1495, 0
  br i1 %1496, label %1497, label %1498

1497:                                             ; preds = %1492
  br label %1593

1498:                                             ; preds = %1492
  %1499 = load i32, ptr %107, align 4
  %1500 = trunc i32 %1499 to i8
  %1501 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext -1, i8 noundef signext %1500)
  %1502 = sext i8 %1501 to i32
  %1503 = load i32, ptr %86, align 4
  %1504 = call i32 @safe_lshift_func_int32_t_s_u(i32 noundef %1502, i32 noundef %1503)
  %1505 = sext i32 %1504 to i64
  %1506 = getelementptr inbounds [3 x [7 x i32]], ptr %85, i64 0, i64 1
  %1507 = getelementptr inbounds [7 x i32], ptr %1506, i64 0, i64 1
  %1508 = load i32, ptr %1507, align 4
  %1509 = trunc i32 %1508 to i8
  %1510 = getelementptr inbounds [1 x [3 x i32]], ptr %111, i64 0, i64 0
  %1511 = getelementptr inbounds [3 x i32], ptr %1510, i64 0, i64 1
  %1512 = load i32, ptr %1511, align 4
  %1513 = trunc i32 %1512 to i8
  %1514 = load ptr, ptr %17, align 8
  %1515 = load i16, ptr %1514, align 2
  %1516 = add i16 %1515, -1
  store i16 %1516, ptr %1514, align 2
  %1517 = load i32, ptr %90, align 4
  %1518 = load ptr, ptr @g_1749, align 8
  %1519 = load ptr, ptr %1518, align 8
  store i32 %1517, ptr %1519, align 4
  %1520 = call i32 @safe_unary_minus_func_uint32_t_u(i32 noundef %1517)
  %1521 = call zeroext i16 @safe_rshift_func_uint16_t_u_u(i16 noundef zeroext %1515, i32 noundef %1520)
  %1522 = zext i16 %1521 to i32
  %1523 = load ptr, ptr @g_151, align 8
  %1524 = load i16, ptr %1523, align 2
  %1525 = sext i16 %1524 to i32
  %1526 = load i32, ptr %12, align 4
  %1527 = xor i32 %1526, %1525
  store i32 %1527, ptr %12, align 4
  %1528 = load i32, ptr %9, align 4
  store i32 1, ptr %21, align 4
  %1529 = load i32, ptr %87, align 4
  %1530 = xor i32 1, %1529
  store i32 %1530, ptr %109, align 4
  %1531 = icmp ne i32 %1530, 0
  br i1 %1531, label %1533, label %1532

1532:                                             ; preds = %1498
  br label %1533

1533:                                             ; preds = %1532, %1498
  %1534 = phi i1 [ true, %1498 ], [ true, %1532 ]
  %1535 = zext i1 %1534 to i32
  %1536 = call i32 @safe_div_func_int32_t_s_s(i32 noundef %1528, i32 noundef %1535)
  %1537 = sext i32 %1536 to i64
  %1538 = xor i64 %1537, 604579688602505296
  %1539 = load i32, ptr %86, align 4
  %1540 = sext i32 %1539 to i64
  %1541 = icmp sgt i64 %1538, %1540
  %1542 = zext i1 %1541 to i32
  %1543 = sext i32 %1542 to i64
  %1544 = icmp ule i64 %1543, 1
  %1545 = zext i1 %1544 to i32
  %1546 = sext i32 %1545 to i64
  %1547 = load i64, ptr %105, align 8
  %1548 = or i64 %1546, %1547
  %1549 = load ptr, ptr @g_2810, align 8
  %1550 = load ptr, ptr %1549, align 8
  %1551 = load ptr, ptr %1550, align 8
  %1552 = load ptr, ptr %1551, align 8
  %1553 = load ptr, ptr %1552, align 8
  %1554 = load i16, ptr %1553, align 2
  %1555 = sext i16 %1554 to i64
  %1556 = and i64 %1548, %1555
  %1557 = or i64 %1556, 249
  %1558 = load i32, ptr %108, align 4
  %1559 = sext i32 %1558 to i64
  %1560 = icmp ugt i64 %1557, %1559
  %1561 = zext i1 %1560 to i32
  %1562 = icmp sgt i32 %1522, %1561
  br i1 %1562, label %1566, label %1563

1563:                                             ; preds = %1533
  %1564 = load i32, ptr %90, align 4
  %1565 = icmp ne i32 %1564, 0
  br label %1566

1566:                                             ; preds = %1563, %1533
  %1567 = phi i1 [ true, %1533 ], [ %1565, %1563 ]
  %1568 = zext i1 %1567 to i32
  %1569 = trunc i32 %1568 to i8
  %1570 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1513, i8 noundef signext %1569)
  %1571 = sext i8 %1570 to i64
  %1572 = and i64 %1571, 0
  %1573 = trunc i64 %1572 to i16
  %1574 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %1573, i16 noundef signext -1)
  %1575 = trunc i16 %1574 to i8
  %1576 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %1509, i8 noundef signext %1575)
  %1577 = sext i8 %1576 to i32
  %1578 = getelementptr inbounds [1 x [3 x i32]], ptr %111, i64 0, i64 0
  %1579 = getelementptr inbounds [3 x i32], ptr %1578, i64 0, i64 1
  %1580 = load i32, ptr %1579, align 4
  %1581 = call i32 @safe_lshift_func_int32_t_s_s(i32 noundef %1577, i32 noundef %1580)
  %1582 = load i32, ptr %9, align 4
  %1583 = xor i32 %1581, %1582
  %1584 = sext i32 %1583 to i64
  %1585 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %1505, i64 noundef %1584)
  %1586 = trunc i64 %1585 to i32
  %1587 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %1586, i32 noundef -1923810949)
  %1588 = load i32, ptr %110, align 4
  %1589 = icmp ule i32 %1587, %1588
  %1590 = zext i1 %1589 to i32
  %1591 = load ptr, ptr @g_1047, align 8
  %1592 = load ptr, ptr %1591, align 8
  store ptr null, ptr %1592, align 8
  store ptr null, ptr %114, align 8
  br label %1593

1593:                                             ; preds = %1566, %1497
  %1594 = load i16, ptr @g_251, align 8
  %1595 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %1594, i16 noundef zeroext 2)
  store i16 %1595, ptr @g_251, align 8
  br label %1441, !llvm.loop !79

1596:                                             ; preds = %1441
  br label %1597

1597:                                             ; preds = %1596
  %1598 = load i64, ptr @g_2331, align 8
  %1599 = add i64 %1598, 1
  store i64 %1599, ptr @g_2331, align 8
  br label %1437, !llvm.loop !80

1600:                                             ; preds = %1437
  store i16 14, ptr @g_2331, align 8
  br label %1601

1601:                                             ; preds = %2343, %1600
  %1602 = load i16, ptr @g_2331, align 8
  %1603 = sext i16 %1602 to i32
  %1604 = icmp sgt i32 %1603, 8
  br i1 %1604, label %1605, label %2348

1605:                                             ; preds = %1601
  store ptr getelementptr inbounds ([8 x ptr], ptr @g_1694, i64 0, i64 2), ptr %123, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %124, ptr align 16 @__const.func_44.l_3469, i64 32, i1 false)
  store i32 -961278469, ptr %125, align 4
  store i32 -1865560874, ptr %126, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %127, ptr align 16 @__const.func_44.l_3478, i64 720, i1 false)
  store ptr @g_1256, ptr %128, align 8
  store i64 -2, ptr %129, align 8
  store ptr @g_931, ptr %130, align 8
  store ptr null, ptr %131, align 8
  store ptr @g_3598, ptr %132, align 8
  store i64 -4226346615782637907, ptr %133, align 8
  store i16 -10, ptr @g_2565, align 8
  br label %1606

1606:                                             ; preds = %2216, %1605
  %1607 = load i16, ptr @g_2565, align 8
  %1608 = sext i16 %1607 to i32
  %1609 = icmp slt i32 %1608, -3
  br i1 %1609, label %1610, label %2221

1610:                                             ; preds = %1606
  store i64 3518118725740645643, ptr %137, align 8
  store i32 0, ptr %139, align 4
  store ptr null, ptr %140, align 8
  store ptr %8, ptr %141, align 8
  store ptr getelementptr inbounds ([3 x i64], ptr @g_2124, i64 0, i64 2), ptr %142, align 8
  %1611 = getelementptr inbounds [3 x [8 x [2 x ptr]]], ptr %94, i64 0, i64 2
  %1612 = getelementptr inbounds [8 x [2 x ptr]], ptr %1611, i64 0, i64 7
  %1613 = getelementptr inbounds [2 x ptr], ptr %1612, i64 0, i64 0
  store ptr %1613, ptr %143, align 8
  store ptr @g_322, ptr %144, align 8
  store ptr getelementptr inbounds ([6 x ptr], ptr @g_2693, i64 0, i64 1), ptr %145, align 8
  store i32 0, ptr %146, align 4
  br label %1614

1614:                                             ; preds = %1621, %1610
  %1615 = load i32, ptr %146, align 4
  %1616 = icmp slt i32 %1615, 1
  br i1 %1616, label %1617, label %1624

1617:                                             ; preds = %1614
  %1618 = load i32, ptr %146, align 4
  %1619 = sext i32 %1618 to i64
  %1620 = getelementptr inbounds [1 x i32], ptr %138, i64 0, i64 %1619
  store i32 -1327639623, ptr %1620, align 4
  br label %1621

1621:                                             ; preds = %1617
  %1622 = load i32, ptr %146, align 4
  %1623 = add nsw i32 %1622, 1
  store i32 %1623, ptr %146, align 4
  br label %1614, !llvm.loop !81

1624:                                             ; preds = %1614
  store i16 2, ptr @g_599, align 8
  br label %1625

1625:                                             ; preds = %2081, %1624
  %1626 = load i16, ptr @g_599, align 8
  %1627 = sext i16 %1626 to i32
  %1628 = icmp sge i32 %1627, 0
  br i1 %1628, label %1629, label %2086

1629:                                             ; preds = %1625
  store ptr getelementptr inbounds ([8 x ptr], ptr @g_1694, i64 0, i64 2), ptr %147, align 8
  store ptr %147, ptr %148, align 8
  %1630 = getelementptr inbounds [8 x [2 x [6 x ptr]]], ptr %149, i64 0, i64 0
  %1631 = getelementptr inbounds [2 x [6 x ptr]], ptr %1630, i64 0, i64 0
  %1632 = getelementptr inbounds [6 x ptr], ptr %1631, i64 0, i64 0
  store ptr %25, ptr %1632, align 8
  %1633 = getelementptr inbounds ptr, ptr %1632, i64 1
  store ptr null, ptr %1633, align 8
  %1634 = getelementptr inbounds ptr, ptr %1633, i64 1
  store ptr null, ptr %1634, align 8
  %1635 = getelementptr inbounds ptr, ptr %1634, i64 1
  store ptr %25, ptr %1635, align 8
  %1636 = getelementptr inbounds ptr, ptr %1635, i64 1
  store ptr %25, ptr %1636, align 8
  %1637 = getelementptr inbounds ptr, ptr %1636, i64 1
  store ptr null, ptr %1637, align 8
  %1638 = getelementptr inbounds [6 x ptr], ptr %1631, i64 1
  %1639 = getelementptr inbounds [6 x ptr], ptr %1638, i64 0, i64 0
  store ptr %25, ptr %1639, align 8
  %1640 = getelementptr inbounds ptr, ptr %1639, i64 1
  store ptr %25, ptr %1640, align 8
  %1641 = getelementptr inbounds ptr, ptr %1640, i64 1
  store ptr null, ptr %1641, align 8
  %1642 = getelementptr inbounds ptr, ptr %1641, i64 1
  store ptr null, ptr %1642, align 8
  %1643 = getelementptr inbounds ptr, ptr %1642, i64 1
  store ptr %25, ptr %1643, align 8
  %1644 = getelementptr inbounds ptr, ptr %1643, i64 1
  store ptr null, ptr %1644, align 8
  %1645 = getelementptr inbounds [2 x [6 x ptr]], ptr %1630, i64 1
  %1646 = getelementptr inbounds [2 x [6 x ptr]], ptr %1645, i64 0, i64 0
  %1647 = getelementptr inbounds [6 x ptr], ptr %1646, i64 0, i64 0
  store ptr %25, ptr %1647, align 8
  %1648 = getelementptr inbounds ptr, ptr %1647, i64 1
  store ptr null, ptr %1648, align 8
  %1649 = getelementptr inbounds ptr, ptr %1648, i64 1
  store ptr null, ptr %1649, align 8
  %1650 = getelementptr inbounds ptr, ptr %1649, i64 1
  store ptr %25, ptr %1650, align 8
  %1651 = getelementptr inbounds ptr, ptr %1650, i64 1
  store ptr %25, ptr %1651, align 8
  %1652 = getelementptr inbounds ptr, ptr %1651, i64 1
  store ptr null, ptr %1652, align 8
  %1653 = getelementptr inbounds [6 x ptr], ptr %1646, i64 1
  %1654 = getelementptr inbounds [6 x ptr], ptr %1653, i64 0, i64 0
  store ptr %25, ptr %1654, align 8
  %1655 = getelementptr inbounds ptr, ptr %1654, i64 1
  store ptr %25, ptr %1655, align 8
  %1656 = getelementptr inbounds ptr, ptr %1655, i64 1
  store ptr null, ptr %1656, align 8
  %1657 = getelementptr inbounds ptr, ptr %1656, i64 1
  store ptr null, ptr %1657, align 8
  %1658 = getelementptr inbounds ptr, ptr %1657, i64 1
  store ptr %25, ptr %1658, align 8
  %1659 = getelementptr inbounds ptr, ptr %1658, i64 1
  store ptr null, ptr %1659, align 8
  %1660 = getelementptr inbounds [2 x [6 x ptr]], ptr %1645, i64 1
  %1661 = getelementptr inbounds [2 x [6 x ptr]], ptr %1660, i64 0, i64 0
  %1662 = getelementptr inbounds [6 x ptr], ptr %1661, i64 0, i64 0
  store ptr %25, ptr %1662, align 8
  %1663 = getelementptr inbounds ptr, ptr %1662, i64 1
  store ptr null, ptr %1663, align 8
  %1664 = getelementptr inbounds ptr, ptr %1663, i64 1
  store ptr null, ptr %1664, align 8
  %1665 = getelementptr inbounds ptr, ptr %1664, i64 1
  store ptr %25, ptr %1665, align 8
  %1666 = getelementptr inbounds ptr, ptr %1665, i64 1
  store ptr %25, ptr %1666, align 8
  %1667 = getelementptr inbounds ptr, ptr %1666, i64 1
  store ptr null, ptr %1667, align 8
  %1668 = getelementptr inbounds [6 x ptr], ptr %1661, i64 1
  %1669 = getelementptr inbounds [6 x ptr], ptr %1668, i64 0, i64 0
  store ptr %25, ptr %1669, align 8
  %1670 = getelementptr inbounds ptr, ptr %1669, i64 1
  store ptr %25, ptr %1670, align 8
  %1671 = getelementptr inbounds ptr, ptr %1670, i64 1
  store ptr null, ptr %1671, align 8
  %1672 = getelementptr inbounds ptr, ptr %1671, i64 1
  store ptr null, ptr %1672, align 8
  %1673 = getelementptr inbounds ptr, ptr %1672, i64 1
  store ptr %25, ptr %1673, align 8
  %1674 = getelementptr inbounds ptr, ptr %1673, i64 1
  store ptr null, ptr %1674, align 8
  %1675 = getelementptr inbounds [2 x [6 x ptr]], ptr %1660, i64 1
  call void @llvm.memset.p0.i64(ptr align 16 %1675, i8 0, i64 96, i1 false)
  %1676 = getelementptr inbounds [2 x [6 x ptr]], ptr %1675, i64 0, i64 0
  %1677 = getelementptr inbounds [6 x ptr], ptr %1676, i64 0, i64 0
  store ptr %25, ptr %1677, align 8
  %1678 = getelementptr inbounds ptr, ptr %1677, i64 1
  %1679 = getelementptr inbounds ptr, ptr %1678, i64 1
  %1680 = getelementptr inbounds ptr, ptr %1679, i64 1
  %1681 = getelementptr inbounds ptr, ptr %1680, i64 1
  %1682 = getelementptr inbounds ptr, ptr %1681, i64 1
  %1683 = getelementptr inbounds [6 x ptr], ptr %1676, i64 1
  %1684 = getelementptr inbounds [6 x ptr], ptr %1683, i64 0, i64 0
  %1685 = getelementptr inbounds ptr, ptr %1684, i64 1
  %1686 = getelementptr inbounds ptr, ptr %1685, i64 1
  %1687 = getelementptr inbounds ptr, ptr %1686, i64 1
  store ptr %25, ptr %1687, align 8
  %1688 = getelementptr inbounds ptr, ptr %1687, i64 1
  %1689 = getelementptr inbounds ptr, ptr %1688, i64 1
  store ptr %25, ptr %1689, align 8
  %1690 = getelementptr inbounds [2 x [6 x ptr]], ptr %1675, i64 1
  call void @llvm.memset.p0.i64(ptr align 16 %1690, i8 0, i64 96, i1 false)
  %1691 = getelementptr inbounds [2 x [6 x ptr]], ptr %1690, i64 0, i64 0
  %1692 = getelementptr inbounds [6 x ptr], ptr %1691, i64 0, i64 0
  %1693 = getelementptr inbounds ptr, ptr %1692, i64 1
  store ptr %25, ptr %1693, align 8
  %1694 = getelementptr inbounds ptr, ptr %1693, i64 1
  %1695 = getelementptr inbounds ptr, ptr %1694, i64 1
  %1696 = getelementptr inbounds ptr, ptr %1695, i64 1
  %1697 = getelementptr inbounds ptr, ptr %1696, i64 1
  %1698 = getelementptr inbounds [6 x ptr], ptr %1691, i64 1
  %1699 = getelementptr inbounds [6 x ptr], ptr %1698, i64 0, i64 0
  %1700 = getelementptr inbounds ptr, ptr %1699, i64 1
  %1701 = getelementptr inbounds ptr, ptr %1700, i64 1
  %1702 = getelementptr inbounds ptr, ptr %1701, i64 1
  store ptr %25, ptr %1702, align 8
  %1703 = getelementptr inbounds ptr, ptr %1702, i64 1
  %1704 = getelementptr inbounds ptr, ptr %1703, i64 1
  store ptr %25, ptr %1704, align 8
  %1705 = getelementptr inbounds [2 x [6 x ptr]], ptr %1690, i64 1
  call void @llvm.memset.p0.i64(ptr align 16 %1705, i8 0, i64 96, i1 false)
  %1706 = getelementptr inbounds [2 x [6 x ptr]], ptr %1705, i64 0, i64 0
  %1707 = getelementptr inbounds [6 x ptr], ptr %1706, i64 0, i64 0
  %1708 = getelementptr inbounds ptr, ptr %1707, i64 1
  store ptr %25, ptr %1708, align 8
  %1709 = getelementptr inbounds ptr, ptr %1708, i64 1
  %1710 = getelementptr inbounds ptr, ptr %1709, i64 1
  %1711 = getelementptr inbounds ptr, ptr %1710, i64 1
  %1712 = getelementptr inbounds ptr, ptr %1711, i64 1
  %1713 = getelementptr inbounds [6 x ptr], ptr %1706, i64 1
  %1714 = getelementptr inbounds [6 x ptr], ptr %1713, i64 0, i64 0
  %1715 = getelementptr inbounds ptr, ptr %1714, i64 1
  %1716 = getelementptr inbounds ptr, ptr %1715, i64 1
  %1717 = getelementptr inbounds ptr, ptr %1716, i64 1
  store ptr %25, ptr %1717, align 8
  %1718 = getelementptr inbounds ptr, ptr %1717, i64 1
  %1719 = getelementptr inbounds ptr, ptr %1718, i64 1
  store ptr %25, ptr %1719, align 8
  %1720 = getelementptr inbounds [2 x [6 x ptr]], ptr %1705, i64 1
  call void @llvm.memset.p0.i64(ptr align 16 %1720, i8 0, i64 96, i1 false)
  %1721 = getelementptr inbounds [2 x [6 x ptr]], ptr %1720, i64 0, i64 0
  %1722 = getelementptr inbounds [6 x ptr], ptr %1721, i64 0, i64 0
  %1723 = getelementptr inbounds ptr, ptr %1722, i64 1
  store ptr %25, ptr %1723, align 8
  %1724 = getelementptr inbounds ptr, ptr %1723, i64 1
  %1725 = getelementptr inbounds ptr, ptr %1724, i64 1
  %1726 = getelementptr inbounds ptr, ptr %1725, i64 1
  %1727 = getelementptr inbounds ptr, ptr %1726, i64 1
  %1728 = getelementptr inbounds [6 x ptr], ptr %1721, i64 1
  %1729 = getelementptr inbounds [6 x ptr], ptr %1728, i64 0, i64 0
  %1730 = getelementptr inbounds ptr, ptr %1729, i64 1
  %1731 = getelementptr inbounds ptr, ptr %1730, i64 1
  %1732 = getelementptr inbounds ptr, ptr %1731, i64 1
  store ptr %25, ptr %1732, align 8
  %1733 = getelementptr inbounds ptr, ptr %1732, i64 1
  %1734 = getelementptr inbounds ptr, ptr %1733, i64 1
  store ptr %25, ptr %1734, align 8
  %1735 = getelementptr inbounds [2 x [6 x ptr]], ptr %1720, i64 1
  call void @llvm.memset.p0.i64(ptr align 16 %1735, i8 0, i64 96, i1 false)
  %1736 = getelementptr inbounds [2 x [6 x ptr]], ptr %1735, i64 0, i64 0
  %1737 = getelementptr inbounds [6 x ptr], ptr %1736, i64 0, i64 0
  %1738 = getelementptr inbounds ptr, ptr %1737, i64 1
  store ptr %25, ptr %1738, align 8
  %1739 = getelementptr inbounds ptr, ptr %1738, i64 1
  %1740 = getelementptr inbounds ptr, ptr %1739, i64 1
  %1741 = getelementptr inbounds ptr, ptr %1740, i64 1
  %1742 = getelementptr inbounds ptr, ptr %1741, i64 1
  %1743 = getelementptr inbounds [6 x ptr], ptr %1736, i64 1
  %1744 = getelementptr inbounds [6 x ptr], ptr %1743, i64 0, i64 0
  %1745 = getelementptr inbounds ptr, ptr %1744, i64 1
  %1746 = getelementptr inbounds ptr, ptr %1745, i64 1
  %1747 = getelementptr inbounds ptr, ptr %1746, i64 1
  store ptr %25, ptr %1747, align 8
  %1748 = getelementptr inbounds ptr, ptr %1747, i64 1
  %1749 = getelementptr inbounds ptr, ptr %1748, i64 1
  store ptr %25, ptr %1749, align 8
  store i32 -266856987, ptr %150, align 4
  store i8 -30, ptr %152, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %153, ptr align 1 @__const.func_44.l_3483, i64 9, i1 false)
  store ptr @g_1256, ptr %154, align 8
  store i32 0, ptr %155, align 4
  br label %1750

1750:                                             ; preds = %1768, %1629
  %1751 = load i32, ptr %155, align 4
  %1752 = icmp slt i32 %1751, 9
  br i1 %1752, label %1753, label %1771

1753:                                             ; preds = %1750
  store i32 0, ptr %156, align 4
  br label %1754

1754:                                             ; preds = %1764, %1753
  %1755 = load i32, ptr %156, align 4
  %1756 = icmp slt i32 %1755, 2
  br i1 %1756, label %1757, label %1767

1757:                                             ; preds = %1754
  %1758 = load i32, ptr %155, align 4
  %1759 = sext i32 %1758 to i64
  %1760 = getelementptr inbounds [9 x [2 x i32]], ptr %151, i64 0, i64 %1759
  %1761 = load i32, ptr %156, align 4
  %1762 = sext i32 %1761 to i64
  %1763 = getelementptr inbounds [2 x i32], ptr %1760, i64 0, i64 %1762
  store i32 0, ptr %1763, align 4
  br label %1764

1764:                                             ; preds = %1757
  %1765 = load i32, ptr %156, align 4
  %1766 = add nsw i32 %1765, 1
  store i32 %1766, ptr %156, align 4
  br label %1754, !llvm.loop !82

1767:                                             ; preds = %1754
  br label %1768

1768:                                             ; preds = %1767
  %1769 = load i32, ptr %155, align 4
  %1770 = add nsw i32 %1769, 1
  store i32 %1770, ptr %155, align 4
  br label %1750, !llvm.loop !83

1771:                                             ; preds = %1750
  %1772 = load i16, ptr @g_599, align 8
  %1773 = sext i16 %1772 to i64
  %1774 = getelementptr inbounds [3 x [7 x i32]], ptr %85, i64 0, i64 %1773
  %1775 = load i16, ptr @g_599, align 8
  %1776 = sext i16 %1775 to i32
  %1777 = add nsw i32 %1776, 2
  %1778 = sext i32 %1777 to i64
  %1779 = getelementptr inbounds [7 x i32], ptr %1774, i64 0, i64 %1778
  %1780 = load i32, ptr %1779, align 4
  %1781 = load ptr, ptr %123, align 8
  %1782 = load ptr, ptr %148, align 8
  store ptr null, ptr %1782, align 8
  %1783 = icmp eq ptr %1781, null
  %1784 = zext i1 %1783 to i32
  %1785 = load i16, ptr @g_599, align 8
  %1786 = sext i16 %1785 to i64
  %1787 = getelementptr inbounds [3 x [7 x i32]], ptr %85, i64 0, i64 %1786
  %1788 = load i16, ptr @g_599, align 8
  %1789 = sext i16 %1788 to i32
  %1790 = add nsw i32 %1789, 1
  %1791 = sext i32 %1790 to i64
  %1792 = getelementptr inbounds [7 x i32], ptr %1787, i64 0, i64 %1791
  %1793 = load i32, ptr %1792, align 4
  %1794 = call zeroext i8 @safe_lshift_func_uint8_t_u_s(i8 noundef zeroext -84, i32 noundef 5)
  %1795 = zext i8 %1794 to i32
  %1796 = icmp ne i32 %1795, 0
  br i1 %1796, label %1835, label %1797

1797:                                             ; preds = %1771
  %1798 = load i16, ptr @g_599, align 8
  %1799 = sext i16 %1798 to i64
  %1800 = getelementptr inbounds [4 x [6 x [6 x ptr]]], ptr @g_573, i64 0, i64 %1799
  %1801 = load i16, ptr @g_599, align 8
  %1802 = sext i16 %1801 to i32
  %1803 = add nsw i32 %1802, 3
  %1804 = sext i32 %1803 to i64
  %1805 = getelementptr inbounds [6 x [6 x ptr]], ptr %1800, i64 0, i64 %1804
  %1806 = load i16, ptr @g_599, align 8
  %1807 = sext i16 %1806 to i32
  %1808 = add nsw i32 %1807, 2
  %1809 = sext i32 %1808 to i64
  %1810 = getelementptr inbounds [6 x ptr], ptr %1805, i64 0, i64 %1809
  %1811 = load ptr, ptr %1810, align 8
  %1812 = icmp ne ptr %1811, null
  %1813 = zext i1 %1812 to i32
  %1814 = load ptr, ptr %25, align 8
  store ptr %1814, ptr %25, align 8
  %1815 = load i16, ptr @g_599, align 8
  %1816 = sext i16 %1815 to i64
  %1817 = getelementptr inbounds [3 x [7 x i32]], ptr %85, i64 0, i64 %1816
  %1818 = load i16, ptr @g_599, align 8
  %1819 = sext i16 %1818 to i32
  %1820 = add nsw i32 %1819, 4
  %1821 = sext i32 %1820 to i64
  %1822 = getelementptr inbounds [7 x i32], ptr %1817, i64 0, i64 %1821
  %1823 = load i32, ptr %1822, align 4
  %1824 = icmp ne ptr %1814, null
  %1825 = zext i1 %1824 to i32
  %1826 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef 752649370, i32 noundef 8)
  %1827 = trunc i32 %1826 to i8
  %1828 = load i64, ptr %137, align 8
  %1829 = trunc i64 %1828 to i8
  %1830 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %1827, i8 noundef signext %1829)
  %1831 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1830, i8 noundef signext 0)
  %1832 = sext i8 %1831 to i32
  %1833 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef %1813, i32 noundef %1832)
  %1834 = icmp ne i32 %1833, 0
  br label %1835

1835:                                             ; preds = %1797, %1771
  %1836 = phi i1 [ true, %1771 ], [ %1834, %1797 ]
  %1837 = zext i1 %1836 to i32
  %1838 = icmp eq i32 %1793, %1837
  %1839 = zext i1 %1838 to i32
  %1840 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %1784, i32 noundef %1839)
  %1841 = zext i32 %1840 to i64
  %1842 = load i64, ptr %137, align 8
  %1843 = icmp eq i64 %1841, %1842
  %1844 = zext i1 %1843 to i32
  %1845 = load ptr, ptr @g_1749, align 8
  %1846 = load ptr, ptr %1845, align 8
  store i32 %1844, ptr %1846, align 4
  %1847 = load i16, ptr @g_599, align 8
  %1848 = sext i16 %1847 to i64
  %1849 = getelementptr inbounds [3 x [7 x i32]], ptr %85, i64 0, i64 %1848
  %1850 = load i16, ptr @g_599, align 8
  %1851 = sext i16 %1850 to i32
  %1852 = add nsw i32 %1851, 4
  %1853 = sext i32 %1852 to i64
  %1854 = getelementptr inbounds [7 x i32], ptr %1849, i64 0, i64 %1853
  %1855 = load i32, ptr %1854, align 4
  %1856 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %1844, i32 noundef %1855)
  %1857 = zext i32 %1856 to i64
  %1858 = load ptr, ptr @g_1695, align 8
  store i64 %1857, ptr %1858, align 8
  %1859 = load ptr, ptr @g_3229, align 8
  %1860 = load ptr, ptr %1859, align 8
  %1861 = load ptr, ptr %1860, align 8
  %1862 = load ptr, ptr %1861, align 8
  %1863 = load i64, ptr %1862, align 8
  %1864 = call i64 @safe_sub_func_int64_t_s_s(i64 noundef %1857, i64 noundef %1863)
  %1865 = icmp ne i64 %1864, 0
  br i1 %1865, label %1866, label %1880

1866:                                             ; preds = %1835
  store i64 5954377532527405363, ptr %158, align 8
  store ptr %12, ptr %159, align 8
  store ptr %18, ptr %160, align 8
  %1867 = load ptr, ptr %26, align 8
  %1868 = icmp ne ptr %1867, null
  %1869 = zext i1 %1868 to i32
  %1870 = sext i32 %1869 to i64
  store i64 %1870, ptr %158, align 8
  %1871 = load ptr, ptr %159, align 8
  store i32 zext (i1 icmp ne (ptr getelementptr inbounds ([6 x ptr], ptr @g_2693, i64 0, i64 5), ptr @g_2693) to i32), ptr %1871, align 4
  %1872 = load ptr, ptr %160, align 8
  %1873 = load i32, ptr %1872, align 4
  %1874 = and i32 %1873, zext (i1 icmp ne (ptr getelementptr inbounds ([6 x ptr], ptr @g_2693, i64 0, i64 5), ptr @g_2693) to i32)
  store i32 %1874, ptr %1872, align 4
  %1875 = load ptr, ptr %160, align 8
  %1876 = load i32, ptr %1875, align 4
  %1877 = sext i32 %1876 to i64
  %1878 = or i64 %1877, 1039299907
  %1879 = trunc i64 %1878 to i32
  store i32 %1879, ptr %1875, align 4
  br label %1987

1880:                                             ; preds = %1835
  store ptr %123, ptr %161, align 8
  store i32 -1001925230, ptr %162, align 4
  %1881 = load i64, ptr %137, align 8
  %1882 = icmp ne i64 %1881, 0
  br i1 %1882, label %1883, label %1979

1883:                                             ; preds = %1880
  %1884 = load i32, ptr %90, align 4
  %1885 = sext i32 %1884 to i64
  %1886 = load ptr, ptr %91, align 8
  %1887 = load ptr, ptr %161, align 8
  store ptr %1886, ptr %1887, align 8
  %1888 = load ptr, ptr @g_3459, align 8
  %1889 = icmp ne ptr %1886, %1888
  %1890 = zext i1 %1889 to i32
  %1891 = sext i32 %1890 to i64
  %1892 = load i16, ptr @g_599, align 8
  %1893 = sext i16 %1892 to i64
  %1894 = getelementptr inbounds [3 x [7 x i32]], ptr %85, i64 0, i64 %1893
  %1895 = load i16, ptr @g_599, align 8
  %1896 = sext i16 %1895 to i32
  %1897 = add nsw i32 %1896, 1
  %1898 = sext i32 %1897 to i64
  %1899 = getelementptr inbounds [7 x i32], ptr %1894, i64 0, i64 %1898
  %1900 = load i32, ptr %1899, align 4
  %1901 = sext i32 %1900 to i64
  %1902 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %1901, i64 noundef 0)
  %1903 = and i64 %1891, %1902
  %1904 = icmp slt i64 %1885, %1903
  %1905 = zext i1 %1904 to i32
  %1906 = load i32, ptr %87, align 4
  %1907 = trunc i32 %1906 to i8
  %1908 = call signext i8 @safe_rshift_func_int8_t_s_s(i8 noundef signext %1907, i32 noundef 7)
  %1909 = sext i8 %1908 to i32
  %1910 = load i32, ptr %162, align 4
  %1911 = or i32 %1909, %1910
  %1912 = load i16, ptr @g_599, align 8
  %1913 = sext i16 %1912 to i64
  %1914 = getelementptr inbounds [3 x [7 x i32]], ptr %85, i64 0, i64 %1913
  %1915 = load i16, ptr @g_599, align 8
  %1916 = sext i16 %1915 to i32
  %1917 = add nsw i32 %1916, 2
  %1918 = sext i32 %1917 to i64
  %1919 = getelementptr inbounds [7 x i32], ptr %1914, i64 0, i64 %1918
  %1920 = load i32, ptr %1919, align 4
  %1921 = sext i32 %1920 to i64
  %1922 = icmp uge i64 %1921, 0
  %1923 = zext i1 %1922 to i32
  %1924 = sext i32 %1923 to i64
  %1925 = xor i64 %1924, 65531
  %1926 = load i16, ptr %22, align 2
  %1927 = zext i16 %1926 to i64
  %1928 = icmp ne i64 %1925, %1927
  %1929 = zext i1 %1928 to i32
  %1930 = load i32, ptr %162, align 4
  %1931 = icmp ne ptr %162, null
  %1932 = xor i1 %1931, true
  %1933 = zext i1 %1932 to i32
  %1934 = trunc i32 %1933 to i16
  %1935 = load ptr, ptr @g_151, align 8
  store i16 %1934, ptr %1935, align 2
  %1936 = sext i16 %1934 to i64
  %1937 = xor i64 %1936, 56347
  %1938 = load i32, ptr %86, align 4
  %1939 = trunc i32 %1938 to i16
  store i16 %1939, ptr %92, align 2
  %1940 = zext i16 %1939 to i32
  %1941 = getelementptr inbounds [1 x i32], ptr %138, i64 0, i64 0
  store i32 %1940, ptr %1941, align 4
  %1942 = sext i32 %1940 to i64
  %1943 = xor i64 %1942, 4650
  %1944 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %1943, i32 noundef 60)
  %1945 = getelementptr inbounds [8 x i32], ptr %124, i64 0, i64 6
  %1946 = load i32, ptr %1945, align 8
  %1947 = sext i32 %1946 to i64
  %1948 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %1944, i64 noundef %1947)
  %1949 = load i32, ptr %162, align 4
  %1950 = sext i32 %1949 to i64
  %1951 = call i64 @safe_lshift_func_int64_t_s_u(i64 noundef %1950, i32 noundef 60)
  %1952 = icmp ne i64 %1951, 0
  br i1 %1952, label %1960, label %1953

1953:                                             ; preds = %1883
  %1954 = load ptr, ptr @g_1588, align 8
  %1955 = load ptr, ptr %1954, align 8
  %1956 = load ptr, ptr %1955, align 8
  %1957 = load i8, ptr %1956, align 1
  %1958 = zext i8 %1957 to i32
  %1959 = icmp ne i32 %1958, 0
  br label %1960

1960:                                             ; preds = %1953, %1883
  %1961 = phi i1 [ true, %1883 ], [ %1959, %1953 ]
  %1962 = zext i1 %1961 to i32
  %1963 = sext i32 %1962 to i64
  %1964 = icmp slt i64 %1963, 184
  %1965 = zext i1 %1964 to i32
  %1966 = sext i32 %1965 to i64
  %1967 = icmp slt i64 %1966, 35
  %1968 = zext i1 %1967 to i32
  %1969 = getelementptr inbounds [3 x [7 x i32]], ptr %85, i64 0, i64 1
  %1970 = getelementptr inbounds [7 x i32], ptr %1969, i64 0, i64 1
  %1971 = load i32, ptr %1970, align 4
  %1972 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef %1968, i32 noundef %1971)
  %1973 = trunc i32 %1972 to i8
  %1974 = load ptr, ptr %23, align 8
  store i8 %1973, ptr %1974, align 1
  %1975 = sext i8 %1973 to i64
  %1976 = load i64, ptr %137, align 8
  %1977 = xor i64 %1975, %1976
  %1978 = icmp ne i64 %1977, 0
  br label %1979

1979:                                             ; preds = %1960, %1880
  %1980 = phi i1 [ false, %1880 ], [ %1978, %1960 ]
  %1981 = zext i1 %1980 to i32
  %1982 = sext i32 %1981 to i64
  %1983 = icmp ult i64 %1982, 2
  %1984 = zext i1 %1983 to i32
  %1985 = load i32, ptr %139, align 4
  %1986 = xor i32 %1985, %1984
  store i32 %1986, ptr %139, align 4
  br label %1987

1987:                                             ; preds = %1979, %1866
  store i16 2, ptr @g_2257, align 8
  br label %1988

1988:                                             ; preds = %2075, %1987
  %1989 = load i16, ptr @g_2257, align 8
  %1990 = sext i16 %1989 to i32
  %1991 = icmp sle i32 %1990, 6
  br i1 %1991, label %1992, label %2078

1992:                                             ; preds = %1988
  %1993 = getelementptr inbounds [7 x [1 x [6 x ptr]]], ptr %163, i64 0, i64 0
  %1994 = getelementptr inbounds [1 x [6 x ptr]], ptr %1993, i64 0, i64 0
  %1995 = getelementptr inbounds [6 x ptr], ptr %1994, i64 0, i64 0
  store ptr %19, ptr %1995, align 8
  %1996 = getelementptr inbounds ptr, ptr %1995, i64 1
  store ptr %139, ptr %1996, align 8
  %1997 = getelementptr inbounds ptr, ptr %1996, i64 1
  store ptr null, ptr %1997, align 8
  %1998 = getelementptr inbounds ptr, ptr %1997, i64 1
  store ptr %139, ptr %1998, align 8
  %1999 = getelementptr inbounds ptr, ptr %1998, i64 1
  store ptr %19, ptr %1999, align 8
  %2000 = getelementptr inbounds ptr, ptr %1999, i64 1
  store ptr null, ptr %2000, align 8
  %2001 = getelementptr inbounds [1 x [6 x ptr]], ptr %1993, i64 1
  %2002 = getelementptr inbounds [1 x [6 x ptr]], ptr %2001, i64 0, i64 0
  %2003 = getelementptr inbounds [6 x ptr], ptr %2002, i64 0, i64 0
  store ptr %139, ptr %2003, align 8
  %2004 = getelementptr inbounds ptr, ptr %2003, i64 1
  store ptr %19, ptr %2004, align 8
  %2005 = getelementptr inbounds ptr, ptr %2004, i64 1
  store ptr null, ptr %2005, align 8
  %2006 = getelementptr inbounds ptr, ptr %2005, i64 1
  store ptr @g_348, ptr %2006, align 8
  %2007 = getelementptr inbounds ptr, ptr %2006, i64 1
  store ptr @g_348, ptr %2007, align 8
  %2008 = getelementptr inbounds ptr, ptr %2007, i64 1
  store ptr null, ptr %2008, align 8
  %2009 = getelementptr inbounds [1 x [6 x ptr]], ptr %2001, i64 1
  %2010 = getelementptr inbounds [1 x [6 x ptr]], ptr %2009, i64 0, i64 0
  %2011 = getelementptr inbounds [6 x ptr], ptr %2010, i64 0, i64 0
  store ptr @g_348, ptr %2011, align 8
  %2012 = getelementptr inbounds ptr, ptr %2011, i64 1
  store ptr @g_348, ptr %2012, align 8
  %2013 = getelementptr inbounds ptr, ptr %2012, i64 1
  store ptr null, ptr %2013, align 8
  %2014 = getelementptr inbounds ptr, ptr %2013, i64 1
  store ptr %19, ptr %2014, align 8
  %2015 = getelementptr inbounds ptr, ptr %2014, i64 1
  store ptr %139, ptr %2015, align 8
  %2016 = getelementptr inbounds ptr, ptr %2015, i64 1
  store ptr null, ptr %2016, align 8
  %2017 = getelementptr inbounds [1 x [6 x ptr]], ptr %2009, i64 1
  %2018 = getelementptr inbounds [1 x [6 x ptr]], ptr %2017, i64 0, i64 0
  %2019 = getelementptr inbounds [6 x ptr], ptr %2018, i64 0, i64 0
  store ptr %19, ptr %2019, align 8
  %2020 = getelementptr inbounds ptr, ptr %2019, i64 1
  store ptr %139, ptr %2020, align 8
  %2021 = getelementptr inbounds ptr, ptr %2020, i64 1
  store ptr null, ptr %2021, align 8
  %2022 = getelementptr inbounds ptr, ptr %2021, i64 1
  store ptr %139, ptr %2022, align 8
  %2023 = getelementptr inbounds ptr, ptr %2022, i64 1
  store ptr %19, ptr %2023, align 8
  %2024 = getelementptr inbounds ptr, ptr %2023, i64 1
  store ptr null, ptr %2024, align 8
  %2025 = getelementptr inbounds [1 x [6 x ptr]], ptr %2017, i64 1
  %2026 = getelementptr inbounds [1 x [6 x ptr]], ptr %2025, i64 0, i64 0
  %2027 = getelementptr inbounds [6 x ptr], ptr %2026, i64 0, i64 0
  store ptr %139, ptr %2027, align 8
  %2028 = getelementptr inbounds ptr, ptr %2027, i64 1
  store ptr %19, ptr %2028, align 8
  %2029 = getelementptr inbounds ptr, ptr %2028, i64 1
  store ptr null, ptr %2029, align 8
  %2030 = getelementptr inbounds ptr, ptr %2029, i64 1
  store ptr @g_348, ptr %2030, align 8
  %2031 = getelementptr inbounds ptr, ptr %2030, i64 1
  store ptr @g_348, ptr %2031, align 8
  %2032 = getelementptr inbounds ptr, ptr %2031, i64 1
  store ptr null, ptr %2032, align 8
  %2033 = getelementptr inbounds [1 x [6 x ptr]], ptr %2025, i64 1
  %2034 = getelementptr inbounds [1 x [6 x ptr]], ptr %2033, i64 0, i64 0
  %2035 = getelementptr inbounds [6 x ptr], ptr %2034, i64 0, i64 0
  store ptr @g_348, ptr %2035, align 8
  %2036 = getelementptr inbounds ptr, ptr %2035, i64 1
  store ptr @g_348, ptr %2036, align 8
  %2037 = getelementptr inbounds ptr, ptr %2036, i64 1
  store ptr null, ptr %2037, align 8
  %2038 = getelementptr inbounds ptr, ptr %2037, i64 1
  store ptr %19, ptr %2038, align 8
  %2039 = getelementptr inbounds ptr, ptr %2038, i64 1
  store ptr %139, ptr %2039, align 8
  %2040 = getelementptr inbounds ptr, ptr %2039, i64 1
  store ptr null, ptr %2040, align 8
  %2041 = getelementptr inbounds [1 x [6 x ptr]], ptr %2033, i64 1
  %2042 = getelementptr inbounds [1 x [6 x ptr]], ptr %2041, i64 0, i64 0
  %2043 = getelementptr inbounds [6 x ptr], ptr %2042, i64 0, i64 0
  store ptr %19, ptr %2043, align 8
  %2044 = getelementptr inbounds ptr, ptr %2043, i64 1
  store ptr %139, ptr %2044, align 8
  %2045 = getelementptr inbounds ptr, ptr %2044, i64 1
  store ptr null, ptr %2045, align 8
  %2046 = getelementptr inbounds ptr, ptr %2045, i64 1
  store ptr %139, ptr %2046, align 8
  %2047 = getelementptr inbounds ptr, ptr %2046, i64 1
  store ptr %19, ptr %2047, align 8
  %2048 = getelementptr inbounds ptr, ptr %2047, i64 1
  store ptr null, ptr %2048, align 8
  store ptr @g_1256, ptr %164, align 8
  store ptr @g_1256, ptr %165, align 8
  %2049 = getelementptr inbounds [9 x i8], ptr %153, i64 0, i64 1
  %2050 = load i8, ptr %2049, align 1
  %2051 = add i8 %2050, -1
  store i8 %2051, ptr %2049, align 1
  %2052 = load i32, ptr %150, align 4
  %2053 = icmp ne i32 %2052, 0
  br i1 %2053, label %2054, label %2055

2054:                                             ; preds = %1992
  br label %2075

2055:                                             ; preds = %1992
  %2056 = load ptr, ptr %164, align 8
  store ptr %2056, ptr %154, align 8
  %2057 = getelementptr inbounds [3 x [8 x [2 x ptr]]], ptr %94, i64 0, i64 2
  %2058 = getelementptr inbounds [8 x [2 x ptr]], ptr %2057, i64 0, i64 7
  %2059 = getelementptr inbounds [2 x ptr], ptr %2058, i64 0, i64 0
  store ptr null, ptr %2059, align 16
  store ptr null, ptr %165, align 8
  store ptr null, ptr %128, align 8
  %2060 = icmp eq ptr %2056, null
  %2061 = zext i1 %2060 to i32
  %2062 = trunc i32 %2061 to i8
  %2063 = load ptr, ptr @g_2093, align 8
  %2064 = load ptr, ptr %2063, align 8
  %2065 = load i64, ptr %2064, align 8
  %2066 = call i64 @safe_rshift_func_uint64_t_u_u(i64 noundef %2065, i32 noundef 26)
  %2067 = trunc i64 %2066 to i8
  %2068 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %2062, i8 noundef signext %2067)
  %2069 = sext i8 %2068 to i32
  %2070 = load i32, ptr %11, align 4
  %2071 = xor i32 %2070, %2069
  store i32 %2071, ptr %11, align 4
  %2072 = getelementptr inbounds [8 x i32], ptr %124, i64 0, i64 1
  %2073 = load i32, ptr %2072, align 4
  %2074 = trunc i32 %2073 to i8
  store i8 %2074, ptr %2, align 1
  br label %2430

2075:                                             ; preds = %2054
  %2076 = load i16, ptr @g_2257, align 8
  %2077 = add i16 %2076, 1
  store i16 %2077, ptr @g_2257, align 8
  br label %1988, !llvm.loop !84

2078:                                             ; preds = %1988
  %2079 = load i64, ptr %129, align 8
  %2080 = trunc i64 %2079 to i8
  store i8 %2080, ptr %2, align 1
  br label %2430

2081:                                             ; No predecessors!
  %2082 = load i16, ptr @g_599, align 8
  %2083 = sext i16 %2082 to i32
  %2084 = sub nsw i32 %2083, 1
  %2085 = trunc i32 %2084 to i16
  store i16 %2085, ptr @g_599, align 8
  br label %1625, !llvm.loop !85

2086:                                             ; preds = %1625
  %2087 = load ptr, ptr @g_1257, align 8
  %2088 = load ptr, ptr %2087, align 8
  %2089 = load i64, ptr %2088, align 8
  %2090 = getelementptr inbounds [1 x i32], ptr %138, i64 0, i64 0
  %2091 = load i32, ptr %2090, align 4
  %2092 = getelementptr inbounds [1 x i32], ptr %138, i64 0, i64 0
  %2093 = load i32, ptr %2092, align 4
  %2094 = call zeroext i8 @safe_lshift_func_uint8_t_u_u(i8 noundef zeroext -1, i32 noundef 1)
  %2095 = zext i8 %2094 to i32
  %2096 = load i64, ptr %129, align 8
  %2097 = getelementptr inbounds [1 x i32], ptr %138, i64 0, i64 0
  %2098 = load i32, ptr %2097, align 4
  %2099 = trunc i32 %2098 to i16
  %2100 = load i16, ptr %92, align 2
  %2101 = zext i16 %2100 to i32
  %2102 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef %2101, i32 noundef 29)
  store i32 %2102, ptr %90, align 4
  %2103 = trunc i32 %2102 to i16
  %2104 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %2099, i16 noundef signext %2103)
  %2105 = load i32, ptr %6, align 4
  %2106 = trunc i32 %2105 to i16
  %2107 = getelementptr inbounds [9 x [10 x [2 x i32]]], ptr %127, i64 0, i64 8
  %2108 = getelementptr inbounds [10 x [2 x i32]], ptr %2107, i64 0, i64 9
  %2109 = getelementptr inbounds [2 x i32], ptr %2108, i64 0, i64 0
  %2110 = load i32, ptr %2109, align 8
  %2111 = trunc i32 %2110 to i16
  %2112 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %2106, i16 noundef zeroext %2111)
  %2113 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %2104, i16 noundef signext %2112)
  %2114 = sext i16 %2113 to i32
  %2115 = load i32, ptr %87, align 4
  %2116 = icmp sgt i32 %2114, %2115
  %2117 = zext i1 %2116 to i32
  %2118 = sext i32 %2117 to i64
  %2119 = icmp ule i64 %2118, 2
  %2120 = zext i1 %2119 to i32
  %2121 = sext i32 %2120 to i64
  %2122 = load i64, ptr %129, align 8
  %2123 = icmp sle i64 %2121, %2122
  br i1 %2123, label %2124, label %2125

2124:                                             ; preds = %2086
  br label %2125

2125:                                             ; preds = %2124, %2086
  %2126 = phi i1 [ false, %2086 ], [ false, %2124 ]
  %2127 = zext i1 %2126 to i32
  %2128 = sext i32 %2127 to i64
  %2129 = and i64 4323438927181403878, %2128
  %2130 = trunc i64 %2129 to i8
  %2131 = getelementptr inbounds [3 x [7 x i32]], ptr %85, i64 0, i64 0
  %2132 = getelementptr inbounds [7 x i32], ptr %2131, i64 0, i64 2
  %2133 = load i32, ptr %2132, align 8
  %2134 = trunc i32 %2133 to i8
  %2135 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %2130, i8 noundef zeroext %2134)
  %2136 = zext i8 %2135 to i32
  %2137 = icmp ne i32 %2136, 0
  br i1 %2137, label %2138, label %2142

2138:                                             ; preds = %2125
  %2139 = getelementptr inbounds [1 x i32], ptr %138, i64 0, i64 0
  %2140 = load i32, ptr %2139, align 4
  %2141 = icmp ne i32 %2140, 0
  br label %2142

2142:                                             ; preds = %2138, %2125
  %2143 = phi i1 [ false, %2125 ], [ %2141, %2138 ]
  %2144 = zext i1 %2143 to i32
  %2145 = getelementptr inbounds [1 x i32], ptr %138, i64 0, i64 0
  %2146 = load i32, ptr %2145, align 4
  %2147 = icmp sle i32 %2144, %2146
  %2148 = zext i1 %2147 to i32
  %2149 = sext i32 %2148 to i64
  %2150 = load i64, ptr %137, align 8
  %2151 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %2149, i64 noundef %2150)
  %2152 = trunc i64 %2151 to i8
  %2153 = load i64, ptr %27, align 8
  %2154 = trunc i64 %2153 to i32
  %2155 = call zeroext i8 @safe_lshift_func_uint8_t_u_s(i8 noundef zeroext %2152, i32 noundef %2154)
  %2156 = zext i8 %2155 to i64
  %2157 = icmp eq i64 %2156, 87571768
  %2158 = zext i1 %2157 to i32
  %2159 = sext i32 %2158 to i64
  %2160 = icmp sgt i64 %2096, %2159
  %2161 = zext i1 %2160 to i32
  %2162 = load ptr, ptr @g_1470, align 8
  store i32 0, ptr %2162, align 4
  %2163 = call i32 @safe_rshift_func_uint32_t_u_s(i32 noundef 0, i32 noundef 21)
  %2164 = and i32 %2095, %2163
  %2165 = load i32, ptr %89, align 4
  %2166 = icmp eq i32 %2164, %2165
  %2167 = zext i1 %2166 to i32
  %2168 = load i32, ptr %139, align 4
  %2169 = xor i32 %2168, %2167
  store i32 %2169, ptr %139, align 4
  %2170 = icmp ne i32 %2169, 0
  br i1 %2170, label %2172, label %2171

2171:                                             ; preds = %2142
  br label %2172

2172:                                             ; preds = %2171, %2142
  %2173 = phi i1 [ true, %2142 ], [ true, %2171 ]
  %2174 = zext i1 %2173 to i32
  %2175 = icmp eq i32 %2093, %2174
  %2176 = zext i1 %2175 to i32
  %2177 = trunc i32 %2176 to i16
  %2178 = getelementptr inbounds [1 x i32], ptr %138, i64 0, i64 0
  %2179 = load i32, ptr %2178, align 4
  %2180 = call zeroext i16 @safe_rshift_func_uint16_t_u_u(i16 noundef zeroext %2177, i32 noundef %2179)
  %2181 = zext i16 %2180 to i32
  %2182 = load i16, ptr %22, align 2
  %2183 = zext i16 %2182 to i32
  %2184 = and i32 %2181, %2183
  %2185 = load i32, ptr %18, align 4
  %2186 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef %2184, i32 noundef %2185)
  %2187 = sext i32 %2186 to i64
  %2188 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %2089, i64 noundef %2187)
  %2189 = trunc i64 %2188 to i32
  %2190 = getelementptr inbounds [1 x i32], ptr %138, i64 0, i64 0
  %2191 = load i32, ptr %2190, align 4
  %2192 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %2189, i32 noundef %2191)
  %2193 = load i32, ptr %125, align 4
  %2194 = xor i32 %2192, %2193
  %2195 = load ptr, ptr %141, align 8
  store i32 %2194, ptr %2195, align 4
  store i64 0, ptr @g_1677, align 8
  br label %2196

2196:                                             ; preds = %2212, %2172
  %2197 = load i64, ptr @g_1677, align 8
  %2198 = icmp ule i64 %2197, 7
  br i1 %2198, label %2199, label %2215

2199:                                             ; preds = %2196
  store ptr null, ptr %169, align 8
  %2200 = getelementptr inbounds [9 x ptr], ptr %170, i64 0, i64 6
  store ptr %2200, ptr %171, align 8
  store i32 882312825, ptr %172, align 4
  store ptr @g_371, ptr %173, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %174, ptr align 16 @__const.func_44.l_3570, i64 324, i1 false)
  store i64 0, ptr %175, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %176, ptr align 16 @__const.func_44.l_3596, i64 64, i1 false)
  store i32 0, ptr %177, align 4
  br label %2201

2201:                                             ; preds = %2208, %2199
  %2202 = load i32, ptr %177, align 4
  %2203 = icmp slt i32 %2202, 9
  br i1 %2203, label %2204, label %2211

2204:                                             ; preds = %2201
  %2205 = load i32, ptr %177, align 4
  %2206 = sext i32 %2205 to i64
  %2207 = getelementptr inbounds [9 x ptr], ptr %170, i64 0, i64 %2206
  store ptr @g_931, ptr %2207, align 8
  br label %2208

2208:                                             ; preds = %2204
  %2209 = load i32, ptr %177, align 4
  %2210 = add nsw i32 %2209, 1
  store i32 %2210, ptr %177, align 4
  br label %2201, !llvm.loop !86

2211:                                             ; preds = %2201
  br label %2212

2212:                                             ; preds = %2211
  %2213 = load i64, ptr @g_1677, align 8
  %2214 = add i64 %2213, 1
  store i64 %2214, ptr @g_1677, align 8
  br label %2196, !llvm.loop !87

2215:                                             ; preds = %2196
  br label %2216

2216:                                             ; preds = %2215
  %2217 = load i16, ptr @g_2565, align 8
  %2218 = trunc i16 %2217 to i8
  %2219 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %2218, i8 noundef signext 4)
  %2220 = sext i8 %2219 to i16
  store i16 %2220, ptr @g_2565, align 8
  br label %1606, !llvm.loop !88

2221:                                             ; preds = %1606
  %2222 = load ptr, ptr %5, align 8
  %2223 = load ptr, ptr %2222, align 8
  %2224 = load i64, ptr %2223, align 8
  %2225 = or i64 %2224, -287684139968606208
  store i64 %2225, ptr %2223, align 8
  %2226 = load i32, ptr %10, align 4
  %2227 = sext i32 %2226 to i64
  store ptr @g_2693, ptr %29, align 8
  %2228 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext 1, i16 noundef signext 1)
  %2229 = sext i16 %2228 to i32
  %2230 = load i32, ptr %126, align 4
  %2231 = load ptr, ptr %32, align 8
  %2232 = load ptr, ptr @g_3609, align 8
  %2233 = icmp eq ptr %2231, %2232
  %2234 = zext i1 %2233 to i32
  %2235 = sext i32 %2234 to i64
  %2236 = icmp sle i64 %2235, 23172
  %2237 = zext i1 %2236 to i32
  %2238 = sext i32 %2237 to i64
  %2239 = icmp eq i64 %2238, 2
  %2240 = zext i1 %2239 to i32
  %2241 = icmp eq i32 %2229, %2240
  %2242 = zext i1 %2241 to i32
  %2243 = sext i32 %2242 to i64
  %2244 = and i64 %2243, 0
  %2245 = xor i64 %2227, %2244
  %2246 = trunc i64 %2245 to i32
  %2247 = load i64, ptr %27, align 8
  %2248 = trunc i64 %2247 to i32
  %2249 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %2246, i32 noundef %2248)
  %2250 = trunc i32 %2249 to i8
  %2251 = load ptr, ptr @g_798, align 8
  %2252 = load ptr, ptr %2251, align 8
  store i8 %2250, ptr %2252, align 1
  %2253 = zext i8 %2250 to i64
  %2254 = icmp sge i64 %2253, 0
  %2255 = zext i1 %2254 to i32
  %2256 = load ptr, ptr %95, align 8
  %2257 = load i32, ptr %2256, align 4
  %2258 = or i32 %2257, %2255
  store i32 %2258, ptr %2256, align 4
  %2259 = load i8, ptr %98, align 1
  store ptr null, ptr %29, align 8
  %2260 = load ptr, ptr @g_798, align 8
  %2261 = load ptr, ptr %2260, align 8
  store i8 1, ptr %2261, align 1
  %2262 = call zeroext i8 @safe_unary_minus_func_uint8_t_u(i8 noundef zeroext 1)
  %2263 = zext i8 %2262 to i32
  %2264 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %2259, i32 noundef %2263)
  %2265 = sext i8 %2264 to i32
  %2266 = icmp ne i32 %2265, 0
  br i1 %2266, label %2267, label %2283

2267:                                             ; preds = %2221
  %2268 = load ptr, ptr @g_1749, align 8
  %2269 = load ptr, ptr %2268, align 8
  %2270 = load i32, ptr %2269, align 4
  %2271 = load ptr, ptr %95, align 8
  %2272 = load i32, ptr %2271, align 4
  %2273 = sext i32 %2272 to i64
  %2274 = icmp slt i64 254, %2273
  %2275 = zext i1 %2274 to i32
  %2276 = load i32, ptr %126, align 4
  %2277 = trunc i32 %2276 to i8
  %2278 = load i64, ptr %129, align 8
  %2279 = trunc i64 %2278 to i8
  %2280 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %2277, i8 noundef signext %2279)
  %2281 = sext i8 %2280 to i32
  %2282 = icmp uge i32 %2270, %2281
  br label %2283

2283:                                             ; preds = %2267, %2221
  %2284 = phi i1 [ false, %2221 ], [ %2282, %2267 ]
  %2285 = zext i1 %2284 to i32
  %2286 = load ptr, ptr %95, align 8
  store i32 %2285, ptr %2286, align 4
  %2287 = getelementptr inbounds [8 x i32], ptr %124, i64 0, i64 1
  %2288 = load i32, ptr %2287, align 4
  %2289 = trunc i32 %2288 to i8
  %2290 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %2289, i8 noundef zeroext -59)
  %2291 = zext i8 %2290 to i64
  %2292 = load i64, ptr %133, align 8
  %2293 = icmp slt i64 %2291, %2292
  %2294 = zext i1 %2293 to i32
  %2295 = load ptr, ptr @g_150, align 8
  %2296 = load ptr, ptr %2295, align 8
  %2297 = load i16, ptr %2296, align 2
  %2298 = sext i16 %2297 to i32
  %2299 = icmp sge i32 %2294, %2298
  %2300 = zext i1 %2299 to i32
  %2301 = sext i32 %2300 to i64
  %2302 = load ptr, ptr %128, align 8
  %2303 = load ptr, ptr %2302, align 8
  %2304 = load ptr, ptr %2303, align 8
  %2305 = load ptr, ptr %2304, align 8
  store i64 %2301, ptr %2305, align 8
  %2306 = icmp ne i64 %2301, 0
  br i1 %2306, label %2307, label %2311

2307:                                             ; preds = %2283
  %2308 = load i16, ptr %24, align 2
  %2309 = sext i16 %2308 to i32
  %2310 = icmp ne i32 %2309, 0
  br label %2311

2311:                                             ; preds = %2307, %2283
  %2312 = phi i1 [ false, %2283 ], [ %2310, %2307 ]
  %2313 = zext i1 %2312 to i32
  %2314 = sext i32 %2313 to i64
  %2315 = icmp slt i64 %2314, 1371939946524745083
  %2316 = zext i1 %2315 to i32
  %2317 = getelementptr inbounds [9 x [10 x [2 x i32]]], ptr %127, i64 0, i64 8
  %2318 = getelementptr inbounds [10 x [2 x i32]], ptr %2317, i64 0, i64 9
  %2319 = getelementptr inbounds [2 x i32], ptr %2318, i64 0, i64 0
  %2320 = load i32, ptr %2319, align 8
  %2321 = load ptr, ptr @g_2746, align 8
  %2322 = load ptr, ptr %2321, align 8
  %2323 = load ptr, ptr %2322, align 8
  %2324 = load ptr, ptr %2323, align 8
  %2325 = load ptr, ptr %2324, align 8
  %2326 = load i32, ptr %2325, align 4
  %2327 = or i32 %2320, %2326
  %2328 = getelementptr inbounds [9 x [10 x [2 x i32]]], ptr %127, i64 0, i64 8
  %2329 = getelementptr inbounds [10 x [2 x i32]], ptr %2328, i64 0, i64 9
  %2330 = getelementptr inbounds [2 x i32], ptr %2329, i64 0, i64 0
  %2331 = load i32, ptr %2330, align 8
  %2332 = xor i32 %2327, %2331
  %2333 = or i32 %2285, %2332
  %2334 = load i16, ptr %24, align 2
  %2335 = sext i16 %2334 to i32
  %2336 = icmp ne i32 %2333, %2335
  br i1 %2336, label %2337, label %2338

2337:                                             ; preds = %2311
  br label %2338

2338:                                             ; preds = %2337, %2311
  %2339 = phi i1 [ false, %2311 ], [ true, %2337 ]
  %2340 = zext i1 %2339 to i32
  %2341 = load i32, ptr %12, align 4
  %2342 = xor i32 %2341, %2340
  store i32 %2342, ptr %12, align 4
  br label %2343

2343:                                             ; preds = %2338
  %2344 = load i16, ptr @g_2331, align 8
  %2345 = sext i16 %2344 to i32
  %2346 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef %2345, i32 noundef 8)
  %2347 = trunc i32 %2346 to i16
  store i16 %2347, ptr @g_2331, align 8
  br label %1601, !llvm.loop !89

2348:                                             ; preds = %1601
  %2349 = load ptr, ptr %95, align 8
  %2350 = load i32, ptr %2349, align 4
  %2351 = sext i32 %2350 to i64
  %2352 = load ptr, ptr @g_1695, align 8
  %2353 = load i64, ptr %2352, align 8
  %2354 = or i64 %2353, %2351
  store i64 %2354, ptr %2352, align 8
  %2355 = icmp ne i64 %2354, 0
  br i1 %2355, label %2356, label %2414

2356:                                             ; preds = %2348
  %2357 = load i32, ptr %8, align 4
  %2358 = sext i32 %2357 to i64
  %2359 = and i64 %2358, 0
  %2360 = icmp ne i64 %2359, 0
  br i1 %2360, label %2412, label %2361

2361:                                             ; preds = %2356
  %2362 = load ptr, ptr %95, align 8
  %2363 = load i32, ptr %2362, align 4
  %2364 = trunc i32 %2363 to i16
  %2365 = load i16, ptr %33, align 2
  %2366 = zext i16 %2365 to i32
  %2367 = load ptr, ptr %95, align 8
  %2368 = load i32, ptr %2367, align 4
  %2369 = trunc i32 %2368 to i16
  %2370 = load i32, ptr %7, align 4
  %2371 = load ptr, ptr %99, align 8
  %2372 = load ptr, ptr %99, align 8
  %2373 = icmp ne ptr %2371, %2372
  %2374 = zext i1 %2373 to i32
  %2375 = load i32, ptr %20, align 4
  %2376 = xor i32 %2375, %2374
  store i32 %2376, ptr %20, align 4
  %2377 = sext i32 %2376 to i64
  %2378 = icmp ne i64 81, %2377
  %2379 = zext i1 %2378 to i32
  %2380 = sext i32 %2379 to i64
  %2381 = load i64, ptr %100, align 8
  %2382 = icmp ule i64 %2380, %2381
  br i1 %2382, label %2383, label %2384

2383:                                             ; preds = %2361
  br label %2384

2384:                                             ; preds = %2383, %2361
  %2385 = phi i1 [ false, %2361 ], [ true, %2383 ]
  %2386 = xor i1 %2385, true
  %2387 = zext i1 %2386 to i32
  %2388 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %2370, i32 noundef %2387)
  %2389 = call i32 @safe_lshift_func_int32_t_s_u(i32 noundef -1931340893, i32 noundef 19)
  %2390 = trunc i32 %2389 to i16
  %2391 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %2369, i16 noundef zeroext %2390)
  %2392 = trunc i16 %2391 to i8
  %2393 = load ptr, ptr %95, align 8
  %2394 = load i32, ptr %2393, align 4
  %2395 = trunc i32 %2394 to i8
  %2396 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %2392, i8 noundef signext %2395)
  %2397 = load ptr, ptr %99, align 8
  store i8 %2396, ptr %2397, align 1
  %2398 = sext i8 %2396 to i32
  %2399 = or i32 %2366, %2398
  %2400 = icmp ne i32 %2399, 0
  br i1 %2400, label %2405, label %2401

2401:                                             ; preds = %2384
  %2402 = load ptr, ptr %95, align 8
  %2403 = load i32, ptr %2402, align 4
  %2404 = icmp ne i32 %2403, 0
  br label %2405

2405:                                             ; preds = %2401, %2384
  %2406 = phi i1 [ true, %2384 ], [ %2404, %2401 ]
  %2407 = zext i1 %2406 to i32
  %2408 = trunc i32 %2407 to i16
  %2409 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %2364, i16 noundef zeroext %2408)
  %2410 = zext i16 %2409 to i32
  %2411 = icmp ne i32 %2410, 0
  br label %2412

2412:                                             ; preds = %2405, %2356
  %2413 = phi i1 [ true, %2356 ], [ %2411, %2405 ]
  br label %2414

2414:                                             ; preds = %2412, %2348
  %2415 = phi i1 [ false, %2348 ], [ %2413, %2412 ]
  %2416 = zext i1 %2415 to i32
  %2417 = load ptr, ptr @g_2746, align 8
  %2418 = load ptr, ptr %2417, align 8
  %2419 = load ptr, ptr %2418, align 8
  %2420 = icmp ne ptr %2419, null
  %2421 = zext i1 %2420 to i32
  %2422 = load ptr, ptr %3, align 8
  %2423 = load ptr, ptr %101, align 8
  store ptr %2422, ptr %2423, align 8
  br label %2424

2424:                                             ; preds = %2414
  %2425 = getelementptr inbounds [10 x [3 x [8 x i16]]], ptr %34, i64 0, i64 2
  %2426 = getelementptr inbounds [3 x [8 x i16]], ptr %2425, i64 0, i64 1
  %2427 = getelementptr inbounds [8 x i16], ptr %2426, i64 0, i64 0
  %2428 = load i16, ptr %2427, align 16
  %2429 = trunc i16 %2428 to i8
  store i8 %2429, ptr %2, align 1
  br label %2430

2430:                                             ; preds = %2424, %2078, %2055, %1423
  %2431 = load i8, ptr %2, align 1
  ret i8 %2431
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %0, i16 noundef zeroext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i16, align 2
  store i16 %0, ptr %3, align 2
  store i16 %1, ptr %4, align 2
  %5 = load i16, ptr %3, align 2
  %6 = zext i16 %5 to i32
  %7 = load i16, ptr %4, align 2
  %8 = zext i16 %7 to i32
  %9 = sub nsw i32 %6, %8
  %10 = trunc i32 %9 to i16
  ret i16 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_rshift_func_int32_t_s_s(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp slt i32 %8, 0
  br i1 %9, label %13, label %10

10:                                               ; preds = %7
  %11 = load i32, ptr %4, align 4
  %12 = icmp sge i32 %11, 32
  br i1 %12, label %13, label %15

13:                                               ; preds = %10, %7, %2
  %14 = load i32, ptr %3, align 4
  br label %19

15:                                               ; preds = %10
  %16 = load i32, ptr %3, align 4
  %17 = load i32, ptr %4, align 4
  %18 = ashr i32 %16, %17
  br label %19

19:                                               ; preds = %15, %13
  %20 = phi i32 [ %14, %13 ], [ %18, %15 ]
  ret i32 %20
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_add_func_uint64_t_u_u(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load i64, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = add i64 %5, %6
  ret i64 %7
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @safe_unary_minus_func_uint16_t_u(i16 noundef zeroext %0) #0 {
  %2 = alloca i16, align 2
  store i16 %0, ptr %2, align 2
  %3 = load i16, ptr %2, align 2
  %4 = zext i16 %3 to i32
  %5 = sub nsw i32 0, %4
  %6 = trunc i32 %5 to i16
  ret i16 %6
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @func_50(i32 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i64, align 8
  %5 = alloca [9 x i32], align 16
  %6 = alloca i16, align 2
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca [7 x [8 x [4 x ptr]]], align 16
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca i32, align 4
  %16 = alloca i16, align 2
  %17 = alloca [5 x ptr], align 16
  %18 = alloca [2 x [7 x [3 x ptr]]], align 16
  %19 = alloca i64, align 8
  %20 = alloca i8, align 1
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i64 %1, ptr %4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %5, ptr align 16 @__const.func_50.l_3162, i64 36, i1 false)
  store i16 -1, ptr %6, align 2
  store ptr null, ptr %7, align 8
  store ptr %7, ptr %8, align 8
  store ptr %8, ptr %9, align 8
  store ptr null, ptr %10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %11, ptr align 16 @__const.func_50.l_3199, i64 1792, i1 false)
  store i32 1, ptr %12, align 4
  store ptr @g_231, ptr %13, align 8
  store ptr @g_348, ptr %14, align 8
  store i32 -1, ptr %15, align 4
  store i16 5, ptr %16, align 2
  call void @llvm.memset.p0.i64(ptr align 16 %17, i8 0, i64 40, i1 false)
  %24 = getelementptr inbounds [5 x ptr], ptr %17, i32 0, i32 0
  store ptr getelementptr (i8, ptr @g_1092, i64 232), ptr %24, align 16
  %25 = getelementptr inbounds [5 x ptr], ptr %17, i32 0, i32 1
  store ptr getelementptr (i8, ptr @g_1092, i64 232), ptr %25, align 8
  %26 = getelementptr inbounds [5 x ptr], ptr %17, i32 0, i32 2
  store ptr getelementptr (i8, ptr @g_1092, i64 232), ptr %26, align 16
  %27 = getelementptr inbounds [5 x ptr], ptr %17, i32 0, i32 3
  store ptr getelementptr (i8, ptr @g_1092, i64 232), ptr %27, align 8
  %28 = getelementptr inbounds [5 x ptr], ptr %17, i32 0, i32 4
  store ptr getelementptr (i8, ptr @g_1092, i64 232), ptr %28, align 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %18, ptr align 16 @__const.func_50.l_3206, i64 336, i1 false)
  store i64 938172238042323187, ptr %19, align 8
  store i8 7, ptr %20, align 1
  %29 = getelementptr inbounds [9 x i32], ptr %5, i64 0, i64 2
  %30 = load i32, ptr %29, align 8
  %31 = icmp ne i32 %30, 0
  %32 = xor i1 %31, true
  %33 = zext i1 %32 to i32
  %34 = sext i32 %33 to i64
  %35 = getelementptr inbounds [9 x i32], ptr %5, i64 0, i64 7
  %36 = load i32, ptr %35, align 4
  %37 = sext i32 %36 to i64
  %38 = getelementptr inbounds [9 x i32], ptr %5, i64 0, i64 2
  %39 = load i32, ptr %38, align 8
  %40 = load i64, ptr %4, align 8
  %41 = load ptr, ptr %9, align 8
  %42 = icmp ne ptr null, %41
  %43 = zext i1 %42 to i32
  %44 = sext i32 %43 to i64
  %45 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef -2462046032408454083, i64 noundef %44)
  %46 = trunc i64 %45 to i32
  %47 = call i32 @safe_rshift_func_uint32_t_u_s(i32 noundef %46, i32 noundef 25)
  %48 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef %47, i32 noundef 27)
  %49 = zext i32 %48 to i64
  %50 = icmp sle i64 %49, 6
  %51 = zext i1 %50 to i32
  %52 = load i32, ptr %3, align 4
  %53 = icmp slt i32 %51, %52
  %54 = zext i1 %53 to i32
  %55 = sext i32 %54 to i64
  %56 = load i64, ptr %4, align 8
  %57 = icmp sge i64 %55, %56
  %58 = zext i1 %57 to i32
  store i32 %58, ptr %12, align 4
  %59 = getelementptr inbounds [9 x i32], ptr %5, i64 0, i64 6
  %60 = load i32, ptr %59, align 8
  %61 = icmp ugt i32 %58, %60
  %62 = zext i1 %61 to i32
  %63 = load ptr, ptr @g_1695, align 8
  %64 = load i64, ptr %63, align 8
  %65 = call i64 @safe_unary_minus_func_int64_t_s(i64 noundef %64)
  %66 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %40, i64 noundef %65)
  %67 = trunc i64 %66 to i32
  %68 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %39, i32 noundef %67)
  %69 = load ptr, ptr @g_1749, align 8
  %70 = load ptr, ptr %69, align 8
  %71 = load i32, ptr %70, align 4
  %72 = icmp ult i32 %68, %71
  %73 = zext i1 %72 to i32
  %74 = sext i32 %73 to i64
  %75 = icmp sge i64 176, %74
  %76 = zext i1 %75 to i32
  %77 = load ptr, ptr %13, align 8
  store i32 %76, ptr %77, align 4
  %78 = getelementptr inbounds [9 x i32], ptr %5, i64 0, i64 2
  %79 = load i32, ptr %78, align 8
  %80 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef 65535, i32 noundef %79)
  %81 = zext i32 %80 to i64
  %82 = load ptr, ptr @g_1257, align 8
  %83 = load ptr, ptr %82, align 8
  %84 = load i64, ptr %83, align 8
  %85 = and i64 %84, %81
  store i64 %85, ptr %83, align 8
  %86 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %37, i64 noundef %85)
  %87 = xor i64 %86, 65535
  %88 = trunc i64 %87 to i8
  %89 = call signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %88, i32 noundef 7)
  %90 = sext i8 %89 to i16
  %91 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %90, i16 noundef zeroext 17218)
  %92 = zext i16 %91 to i32
  %93 = load ptr, ptr %14, align 8
  store i32 %92, ptr %93, align 4
  store i32 %92, ptr %15, align 4
  %94 = load i64, ptr %4, align 8
  %95 = trunc i64 %94 to i32
  %96 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %92, i32 noundef %95)
  %97 = load i16, ptr %16, align 2
  %98 = zext i16 %97 to i32
  %99 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %96, i32 noundef %98)
  %100 = sext i32 %99 to i64
  %101 = load i64, ptr %4, align 8
  %102 = icmp eq i64 %100, %101
  %103 = zext i1 %102 to i32
  %104 = sext i32 %103 to i64
  %105 = icmp ne i64 %104, 2859397049353356566
  %106 = zext i1 %105 to i32
  %107 = trunc i32 %106 to i16
  %108 = load i32, ptr %3, align 4
  %109 = trunc i32 %108 to i16
  %110 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %107, i16 noundef zeroext %109)
  %111 = zext i16 %110 to i64
  %112 = load i64, ptr %4, align 8
  %113 = icmp sgt i64 %111, %112
  %114 = zext i1 %113 to i32
  %115 = sext i32 %114 to i64
  %116 = load i32, ptr %3, align 4
  %117 = call i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %115, i32 noundef %116)
  %118 = load i64, ptr %4, align 8
  %119 = trunc i64 %118 to i16
  %120 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext -7, i16 noundef signext %119)
  %121 = sext i16 %120 to i32
  store i32 %121, ptr @g_1704, align 4
  %122 = load i64, ptr %4, align 8
  %123 = icmp ne i64 %122, 0
  br i1 %123, label %127, label %124

124:                                              ; preds = %2
  %125 = load i64, ptr %4, align 8
  %126 = icmp ne i64 %125, 0
  br label %127

127:                                              ; preds = %124, %2
  %128 = phi i1 [ true, %2 ], [ %126, %124 ]
  %129 = zext i1 %128 to i32
  %130 = sext i32 %129 to i64
  %131 = load i64, ptr %4, align 8
  %132 = or i64 %130, %131
  %133 = and i64 %34, %132
  %134 = load i64, ptr %4, align 8
  %135 = icmp ne i64 %133, %134
  %136 = zext i1 %135 to i32
  %137 = sext i32 %136 to i64
  %138 = load i64, ptr %19, align 8
  %139 = and i64 %138, %137
  store i64 %139, ptr %19, align 8
  %140 = load i8, ptr %20, align 1
  %141 = add i8 %140, 1
  store i8 %141, ptr %20, align 1
  %142 = load i64, ptr %4, align 8
  %143 = trunc i64 %142 to i32
  ret i32 %143
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @func_53(i32 noundef %0) #0 {
  %2 = alloca i64, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i16, align 2
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca i32, align 4
  %16 = alloca i16, align 2
  %17 = alloca [4 x ptr], align 16
  %18 = alloca ptr, align 8
  %19 = alloca i32, align 4
  %20 = alloca i64, align 8
  %21 = alloca ptr, align 8
  %22 = alloca i64, align 8
  %23 = alloca [10 x i32], align 16
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i64, align 8
  %27 = alloca ptr, align 8
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca [8 x [9 x i32]], align 16
  %36 = alloca ptr, align 8
  %37 = alloca i16, align 2
  %38 = alloca i32, align 4
  %39 = alloca i8, align 1
  %40 = alloca [1 x ptr], align 8
  %41 = alloca i32, align 4
  %42 = alloca i32, align 4
  %43 = alloca i32, align 4
  %44 = alloca ptr, align 8
  %45 = alloca ptr, align 8
  %46 = alloca ptr, align 8
  %47 = alloca i32, align 4
  %48 = alloca [1 x [8 x i32]], align 16
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca [3 x [8 x [2 x i8]]], align 16
  %55 = alloca i32, align 4
  %56 = alloca i32, align 4
  %57 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store ptr null, ptr %4, align 8
  store i16 -1, ptr %5, align 2
  store i32 0, ptr %6, align 4
  store i32 -961653284, ptr %7, align 4
  store i32 -4, ptr %8, align 4
  store i32 2044889587, ptr %9, align 4
  store i32 -3, ptr %10, align 4
  store i32 1583535516, ptr %11, align 4
  store i32 -691159963, ptr %12, align 4
  store ptr @g_2572, ptr %13, align 8
  store ptr null, ptr %14, align 8
  store i32 850584480, ptr %15, align 4
  store i16 19272, ptr %16, align 2
  store i16 19, ptr @g_478, align 8
  br label %58

58:                                               ; preds = %123, %1
  %59 = load i16, ptr @g_478, align 8
  %60 = sext i16 %59 to i32
  %61 = icmp sle i32 %60, 19
  br i1 %61, label %62, label %126

62:                                               ; preds = %58
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %17, ptr align 16 @__const.func_53.l_3044, i64 32, i1 false)
  store ptr null, ptr %18, align 8
  store i32 2056994931, ptr %19, align 4
  store i64 0, ptr %20, align 8
  store ptr @g_1042, ptr %21, align 8
  store i64 5925977477262260375, ptr %22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %23, ptr align 16 @__const.func_53.l_3113, i64 40, i1 false)
  store i32 760633765, ptr %24, align 4
  %63 = getelementptr inbounds [4 x ptr], ptr %17, i64 0, i64 3
  %64 = load ptr, ptr %63, align 8
  %65 = load ptr, ptr @g_847, align 8
  store ptr %64, ptr %65, align 8
  store i64 0, ptr @g_2257, align 8
  br label %66

66:                                               ; preds = %119, %62
  %67 = load i64, ptr @g_2257, align 8
  %68 = icmp ule i64 %67, 0
  br i1 %68, label %69, label %122

69:                                               ; preds = %66
  store i64 -2, ptr %26, align 8
  store ptr @g_3052, ptr %27, align 8
  store i32 -1433360724, ptr %28, align 4
  store i32 -4, ptr %29, align 4
  store i32 -1, ptr %30, align 4
  store i32 -1, ptr %31, align 4
  store i32 726580028, ptr %32, align 4
  store i32 -4, ptr %33, align 4
  store i32 6, ptr %34, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %35, ptr align 16 @__const.func_53.l_3065, i64 288, i1 false)
  store ptr @g_2572, ptr %36, align 8
  store i16 -23225, ptr %37, align 2
  store i32 -1474848412, ptr %38, align 4
  store i8 82, ptr %39, align 1
  store i32 0, ptr %41, align 4
  br label %70

70:                                               ; preds = %77, %69
  %71 = load i32, ptr %41, align 4
  %72 = icmp slt i32 %71, 1
  br i1 %72, label %73, label %80

73:                                               ; preds = %70
  %74 = load i32, ptr %41, align 4
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds [1 x ptr], ptr %40, i64 0, i64 %75
  store ptr @g_797, ptr %76, align 8
  br label %77

77:                                               ; preds = %73
  %78 = load i32, ptr %41, align 4
  %79 = add nsw i32 %78, 1
  store i32 %79, ptr %41, align 4
  br label %70, !llvm.loop !90

80:                                               ; preds = %70
  %81 = load ptr, ptr %27, align 8
  %82 = load ptr, ptr @g_931, align 8
  store ptr %81, ptr %82, align 8
  %83 = load ptr, ptr @g_848, align 8
  %84 = load i32, ptr %83, align 4
  %85 = load i32, ptr %3, align 4
  %86 = and i32 %85, %84
  store i32 %86, ptr %3, align 4
  %87 = load i64, ptr %20, align 8
  %88 = add i64 %87, 1
  store i64 %88, ptr %20, align 8
  store i32 0, ptr @g_1100, align 4
  br label %89

89:                                               ; preds = %115, %80
  %90 = load i32, ptr @g_1100, align 4
  %91 = icmp ule i32 %90, 1
  br i1 %91, label %92, label %118

92:                                               ; preds = %89
  store i32 -1, ptr %43, align 4
  store ptr null, ptr %44, align 8
  store ptr @g_2571, ptr %45, align 8
  store ptr @g_1042, ptr %46, align 8
  store i32 -1802348714, ptr %47, align 4
  store i32 214466692, ptr %49, align 4
  store i32 -1, ptr %50, align 4
  store i32 0, ptr %51, align 4
  br label %93

93:                                               ; preds = %111, %92
  %94 = load i32, ptr %51, align 4
  %95 = icmp slt i32 %94, 1
  br i1 %95, label %96, label %114

96:                                               ; preds = %93
  store i32 0, ptr %52, align 4
  br label %97

97:                                               ; preds = %107, %96
  %98 = load i32, ptr %52, align 4
  %99 = icmp slt i32 %98, 8
  br i1 %99, label %100, label %110

100:                                              ; preds = %97
  %101 = load i32, ptr %51, align 4
  %102 = sext i32 %101 to i64
  %103 = getelementptr inbounds [1 x [8 x i32]], ptr %48, i64 0, i64 %102
  %104 = load i32, ptr %52, align 4
  %105 = sext i32 %104 to i64
  %106 = getelementptr inbounds [8 x i32], ptr %103, i64 0, i64 %105
  store i32 1542974741, ptr %106, align 4
  br label %107

107:                                              ; preds = %100
  %108 = load i32, ptr %52, align 4
  %109 = add nsw i32 %108, 1
  store i32 %109, ptr %52, align 4
  br label %97, !llvm.loop !91

110:                                              ; preds = %97
  br label %111

111:                                              ; preds = %110
  %112 = load i32, ptr %51, align 4
  %113 = add nsw i32 %112, 1
  store i32 %113, ptr %51, align 4
  br label %93, !llvm.loop !92

114:                                              ; preds = %93
  br label %115

115:                                              ; preds = %114
  %116 = load i32, ptr @g_1100, align 4
  %117 = add i32 %116, 1
  store i32 %117, ptr @g_1100, align 4
  br label %89, !llvm.loop !93

118:                                              ; preds = %89
  br label %119

119:                                              ; preds = %118
  %120 = load i64, ptr @g_2257, align 8
  %121 = add i64 %120, 1
  store i64 %121, ptr @g_2257, align 8
  br label %66, !llvm.loop !94

122:                                              ; preds = %66
  br label %123

123:                                              ; preds = %122
  %124 = load i16, ptr @g_478, align 8
  %125 = add i16 %124, 1
  store i16 %125, ptr @g_478, align 8
  br label %58, !llvm.loop !95

126:                                              ; preds = %58
  store i32 -920703716, ptr %6, align 4
  store i64 0, ptr @g_594, align 8
  br label %127

127:                                              ; preds = %141, %126
  %128 = load i64, ptr @g_594, align 8
  %129 = icmp ule i64 %128, 0
  br i1 %129, label %130, label %144

130:                                              ; preds = %127
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %54, ptr align 16 @__const.func_53.l_3157, i64 48, i1 false)
  %131 = load i32, ptr %3, align 4
  %132 = getelementptr inbounds [3 x [8 x [2 x i8]]], ptr %54, i64 0, i64 1
  %133 = getelementptr inbounds [8 x [2 x i8]], ptr %132, i64 0, i64 4
  %134 = getelementptr inbounds [2 x i8], ptr %133, i64 0, i64 1
  %135 = load i8, ptr %134, align 1
  %136 = zext i8 %135 to i32
  %137 = or i32 %136, %131
  %138 = trunc i32 %137 to i8
  store i8 %138, ptr %134, align 1
  %139 = load ptr, ptr @g_1695, align 8
  %140 = load i64, ptr %139, align 8
  store i64 %140, ptr %2, align 8
  br label %147

141:                                              ; No predecessors!
  %142 = load i64, ptr @g_594, align 8
  %143 = add i64 %142, 1
  store i64 %143, ptr @g_594, align 8
  br label %127, !llvm.loop !96

144:                                              ; preds = %127
  %145 = load i32, ptr %3, align 4
  %146 = sext i32 %145 to i64
  store i64 %146, ptr %2, align 8
  br label %147

147:                                              ; preds = %144, %130
  %148 = load i64, ptr %2, align 8
  ret i64 %148
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_add_func_int64_t_s_s(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load i64, ptr %3, align 8
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %15

7:                                                ; preds = %2
  %8 = load i64, ptr %4, align 8
  %9 = icmp sgt i64 %8, 0
  br i1 %9, label %10, label %15

10:                                               ; preds = %7
  %11 = load i64, ptr %3, align 8
  %12 = load i64, ptr %4, align 8
  %13 = sub nsw i64 9223372036854775807, %12
  %14 = icmp sgt i64 %11, %13
  br i1 %14, label %26, label %15

15:                                               ; preds = %10, %7, %2
  %16 = load i64, ptr %3, align 8
  %17 = icmp slt i64 %16, 0
  br i1 %17, label %18, label %28

18:                                               ; preds = %15
  %19 = load i64, ptr %4, align 8
  %20 = icmp slt i64 %19, 0
  br i1 %20, label %21, label %28

21:                                               ; preds = %18
  %22 = load i64, ptr %3, align 8
  %23 = load i64, ptr %4, align 8
  %24 = sub nsw i64 -9223372036854775808, %23
  %25 = icmp slt i64 %22, %24
  br i1 %25, label %26, label %28

26:                                               ; preds = %21, %10
  %27 = load i64, ptr %3, align 8
  br label %32

28:                                               ; preds = %21, %18, %15
  %29 = load i64, ptr %3, align 8
  %30 = load i64, ptr %4, align 8
  %31 = add nsw i64 %29, %30
  br label %32

32:                                               ; preds = %28, %26
  %33 = phi i64 [ %27, %26 ], [ %31, %28 ]
  ret i64 %33
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @func_58(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 6), ptr %3, align 8
  store ptr @g_848, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  store ptr getelementptr (i8, ptr @g_169, i64 24), ptr %5, align 8
  %6 = load ptr, ptr @g_931, align 8
  %7 = load ptr, ptr %6, align 8
  ret ptr %7
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @func_60(i8 noundef zeroext %0) #0 {
  %2 = alloca i8, align 1
  %3 = alloca [10 x ptr], align 16
  %4 = alloca [5 x i32], align 16
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca [1 x ptr], align 8
  %11 = alloca i32, align 4
  %12 = alloca [6 x [1 x ptr]], align 16
  %13 = alloca ptr, align 8
  %14 = alloca [3 x [1 x ptr]], align 16
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  store i8 %0, ptr %2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %3, ptr align 16 @__const.func_60.l_80, i64 80, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %4, ptr align 16 @__const.func_60.l_2588, i64 20, i1 false)
  store i32 0, ptr %5, align 4
  store ptr @g_66, ptr %6, align 8
  store i8 -22, ptr %2, align 1
  br label %20

20:                                               ; preds = %60, %1
  %21 = load i8, ptr %2, align 1
  %22 = zext i8 %21 to i32
  %23 = icmp sge i32 %22, 48
  br i1 %23, label %24, label %65

24:                                               ; preds = %20
  store ptr @g_66, ptr %8, align 8
  store ptr @g_82, ptr %9, align 8
  store i32 -1581192185, ptr %11, align 4
  call void @llvm.memset.p0.i64(ptr align 16 %12, i8 0, i64 48, i1 false)
  store ptr getelementptr inbounds ([9 x %union.U0], ptr @g_2598, i64 0, i64 5), ptr %13, align 8
  store ptr null, ptr %15, align 8
  store ptr getelementptr inbounds ([8 x i32], ptr @g_169, i64 0, i64 4), ptr %16, align 8
  store i32 0, ptr %17, align 4
  br label %25

25:                                               ; preds = %32, %24
  %26 = load i32, ptr %17, align 4
  %27 = icmp slt i32 %26, 1
  br i1 %27, label %28, label %35

28:                                               ; preds = %25
  %29 = load i32, ptr %17, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds [1 x ptr], ptr %10, i64 0, i64 %30
  store ptr @g_2590, ptr %31, align 8
  br label %32

32:                                               ; preds = %28
  %33 = load i32, ptr %17, align 4
  %34 = add nsw i32 %33, 1
  store i32 %34, ptr %17, align 4
  br label %25, !llvm.loop !97

35:                                               ; preds = %25
  store i32 0, ptr %17, align 4
  br label %36

36:                                               ; preds = %54, %35
  %37 = load i32, ptr %17, align 4
  %38 = icmp slt i32 %37, 3
  br i1 %38, label %39, label %57

39:                                               ; preds = %36
  store i32 0, ptr %18, align 4
  br label %40

40:                                               ; preds = %50, %39
  %41 = load i32, ptr %18, align 4
  %42 = icmp slt i32 %41, 1
  br i1 %42, label %43, label %53

43:                                               ; preds = %40
  %44 = load i32, ptr %17, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds [3 x [1 x ptr]], ptr %14, i64 0, i64 %45
  %47 = load i32, ptr %18, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds [1 x ptr], ptr %46, i64 0, i64 %48
  store ptr @g_2701, ptr %49, align 8
  br label %50

50:                                               ; preds = %43
  %51 = load i32, ptr %18, align 4
  %52 = add nsw i32 %51, 1
  store i32 %52, ptr %18, align 4
  br label %40, !llvm.loop !98

53:                                               ; preds = %40
  br label %54

54:                                               ; preds = %53
  %55 = load i32, ptr %17, align 4
  %56 = add nsw i32 %55, 1
  store i32 %56, ptr %17, align 4
  br label %36, !llvm.loop !99

57:                                               ; preds = %36
  %58 = load i32, ptr @g_3, align 4
  %59 = load ptr, ptr %8, align 8
  store i32 %58, ptr %59, align 4
  br label %60

60:                                               ; preds = %57
  %61 = load i8, ptr %2, align 1
  %62 = zext i8 %61 to i64
  %63 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %62, i64 noundef 9)
  %64 = trunc i64 %63 to i8
  store i8 %64, ptr %2, align 1
  br label %20, !llvm.loop !100

65:                                               ; preds = %20
  store i16 0, ptr @g_251, align 8
  br label %66

66:                                               ; preds = %75, %65
  %67 = load i16, ptr @g_251, align 8
  %68 = sext i16 %67 to i32
  %69 = icmp sle i32 %68, -8
  br i1 %69, label %70, label %78

70:                                               ; preds = %66
  store i32 -8, ptr %19, align 4
  %71 = load i32, ptr %19, align 4
  %72 = icmp ne i32 %71, 0
  br i1 %72, label %73, label %74

73:                                               ; preds = %70
  br label %78

74:                                               ; preds = %70
  br label %75

75:                                               ; preds = %74
  %76 = load i16, ptr @g_251, align 8
  %77 = add i16 %76, -1
  store i16 %77, ptr @g_251, align 8
  br label %66, !llvm.loop !101

78:                                               ; preds = %73, %66
  %79 = load ptr, ptr @g_2747, align 8
  %80 = load ptr, ptr %79, align 8
  %81 = load ptr, ptr %80, align 8
  %82 = load ptr, ptr %81, align 8
  %83 = load i32, ptr %82, align 4
  ret i32 %83
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %0, i16 noundef zeroext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i16, align 2
  store i16 %0, ptr %3, align 2
  store i16 %1, ptr %4, align 2
  %5 = load i16, ptr %4, align 2
  %6 = zext i16 %5 to i32
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %2
  %9 = load i16, ptr %3, align 2
  %10 = zext i16 %9 to i32
  br label %17

11:                                               ; preds = %2
  %12 = load i16, ptr %3, align 2
  %13 = zext i16 %12 to i32
  %14 = load i16, ptr %4, align 2
  %15 = zext i16 %14 to i32
  %16 = srem i32 %13, %15
  br label %17

17:                                               ; preds = %11, %8
  %18 = phi i32 [ %10, %8 ], [ %16, %11 ]
  %19 = trunc i32 %18 to i16
  ret i16 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_sub_func_uint32_t_u_u(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = load i32, ptr %4, align 4
  %7 = sub i32 %5, %6
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_add_func_uint32_t_u_u(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = load i32, ptr %4, align 4
  %7 = add i32 %5, %6
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_sub_func_uint64_t_u_u(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load i64, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = sub i64 %5, %6
  ret i64 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_div_func_uint64_t_u_u(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  %8 = load i64, ptr %3, align 8
  br label %13

9:                                                ; preds = %2
  %10 = load i64, ptr %3, align 8
  %11 = load i64, ptr %4, align 8
  %12 = udiv i64 %10, %11
  br label %13

13:                                               ; preds = %9, %7
  %14 = phi i64 [ %8, %7 ], [ %12, %9 ]
  ret i64 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %0, i16 noundef signext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i16, align 2
  store i16 %0, ptr %3, align 2
  store i16 %1, ptr %4, align 2
  %5 = load i16, ptr %3, align 2
  %6 = sext i16 %5 to i32
  %7 = load i16, ptr %4, align 2
  %8 = sext i16 %7 to i32
  %9 = mul nsw i32 %6, %8
  %10 = trunc i32 %9 to i16
  ret i16 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %0, i8 noundef zeroext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %3, align 1
  %6 = zext i8 %5 to i32
  %7 = load i8, ptr %4, align 1
  %8 = zext i8 %7 to i32
  %9 = add nsw i32 %6, %8
  %10 = trunc i32 %9 to i8
  ret i8 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %15, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp sge i32 %8, 32
  br i1 %9, label %15, label %10

10:                                               ; preds = %7
  %11 = load i32, ptr %3, align 4
  %12 = load i32, ptr %4, align 4
  %13 = lshr i32 -1, %12
  %14 = icmp ugt i32 %11, %13
  br i1 %14, label %15, label %17

15:                                               ; preds = %10, %7, %2
  %16 = load i32, ptr %3, align 4
  br label %21

17:                                               ; preds = %10
  %18 = load i32, ptr %3, align 4
  %19 = load i32, ptr %4, align 4
  %20 = shl i32 %18, %19
  br label %21

21:                                               ; preds = %17, %15
  %22 = phi i32 [ %16, %15 ], [ %20, %17 ]
  ret i32 %22
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %0, i16 noundef signext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i16, align 2
  store i16 %0, ptr %3, align 2
  store i16 %1, ptr %4, align 2
  %5 = load i16, ptr %3, align 2
  %6 = sext i16 %5 to i32
  %7 = load i16, ptr %4, align 2
  %8 = sext i16 %7 to i32
  %9 = sub nsw i32 %6, %8
  %10 = trunc i32 %9 to i16
  ret i16 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %0, i8 noundef signext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %4, align 1
  %6 = sext i8 %5 to i32
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %16, label %8

8:                                                ; preds = %2
  %9 = load i8, ptr %3, align 1
  %10 = sext i8 %9 to i32
  %11 = icmp eq i32 %10, -128
  br i1 %11, label %12, label %19

12:                                               ; preds = %8
  %13 = load i8, ptr %4, align 1
  %14 = sext i8 %13 to i32
  %15 = icmp eq i32 %14, -1
  br i1 %15, label %16, label %19

16:                                               ; preds = %12, %2
  %17 = load i8, ptr %3, align 1
  %18 = sext i8 %17 to i32
  br label %25

19:                                               ; preds = %12, %8
  %20 = load i8, ptr %3, align 1
  %21 = sext i8 %20 to i32
  %22 = load i8, ptr %4, align 1
  %23 = sext i8 %22 to i32
  %24 = srem i32 %21, %23
  br label %25

25:                                               ; preds = %19, %16
  %26 = phi i32 [ %18, %16 ], [ %24, %19 ]
  %27 = trunc i32 %26 to i8
  ret i8 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %0, i8 noundef signext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %3, align 1
  %6 = sext i8 %5 to i32
  %7 = load i8, ptr %4, align 1
  %8 = sext i8 %7 to i32
  %9 = add nsw i32 %6, %8
  %10 = trunc i32 %9 to i8
  ret i8 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %0, i8 noundef signext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %3, align 1
  %6 = sext i8 %5 to i32
  %7 = load i8, ptr %4, align 1
  %8 = sext i8 %7 to i32
  %9 = mul nsw i32 %6, %8
  %10 = trunc i32 %9 to i8
  ret i8 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %0, i32 noundef %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i32, align 4
  store i8 %0, ptr %3, align 1
  store i32 %1, ptr %4, align 4
  %5 = load i8, ptr %3, align 1
  %6 = sext i8 %5 to i32
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %17, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4
  %10 = icmp uge i32 %9, 32
  br i1 %10, label %17, label %11

11:                                               ; preds = %8
  %12 = load i8, ptr %3, align 1
  %13 = sext i8 %12 to i32
  %14 = load i32, ptr %4, align 4
  %15 = ashr i32 127, %14
  %16 = icmp sgt i32 %13, %15
  br i1 %16, label %17, label %20

17:                                               ; preds = %11, %8, %2
  %18 = load i8, ptr %3, align 1
  %19 = sext i8 %18 to i32
  br label %25

20:                                               ; preds = %11
  %21 = load i8, ptr %3, align 1
  %22 = sext i8 %21 to i32
  %23 = load i32, ptr %4, align 4
  %24 = shl i32 %22, %23
  br label %25

25:                                               ; preds = %20, %17
  %26 = phi i32 [ %19, %17 ], [ %24, %20 ]
  %27 = trunc i32 %26 to i8
  ret i8 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_mod_func_int32_t_s_s(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %3, align 4
  %9 = icmp eq i32 %8, -2147483648
  br i1 %9, label %10, label %15

10:                                               ; preds = %7
  %11 = load i32, ptr %4, align 4
  %12 = icmp eq i32 %11, -1
  br i1 %12, label %13, label %15

13:                                               ; preds = %10, %2
  %14 = load i32, ptr %3, align 4
  br label %19

15:                                               ; preds = %10, %7
  %16 = load i32, ptr %3, align 4
  %17 = load i32, ptr %4, align 4
  %18 = srem i32 %16, %17
  br label %19

19:                                               ; preds = %15, %13
  %20 = phi i32 [ %14, %13 ], [ %18, %15 ]
  ret i32 %20
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_rshift_func_int32_t_s_u(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp uge i32 %8, 32
  br i1 %9, label %10, label %12

10:                                               ; preds = %7, %2
  %11 = load i32, ptr %3, align 4
  br label %16

12:                                               ; preds = %7
  %13 = load i32, ptr %3, align 4
  %14 = load i32, ptr %4, align 4
  %15 = ashr i32 %13, %14
  br label %16

16:                                               ; preds = %12, %10
  %17 = phi i32 [ %11, %10 ], [ %15, %12 ]
  ret i32 %17
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %0, i8 noundef zeroext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %3, align 1
  %6 = zext i8 %5 to i32
  %7 = load i8, ptr %4, align 1
  %8 = zext i8 %7 to i32
  %9 = mul i32 %6, %8
  %10 = trunc i32 %9 to i8
  ret i8 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @safe_rshift_func_int8_t_s_s(i8 noundef signext %0, i32 noundef %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i32, align 4
  store i8 %0, ptr %3, align 1
  store i32 %1, ptr %4, align 4
  %5 = load i8, ptr %3, align 1
  %6 = sext i8 %5 to i32
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %14, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4
  %10 = icmp slt i32 %9, 0
  br i1 %10, label %14, label %11

11:                                               ; preds = %8
  %12 = load i32, ptr %4, align 4
  %13 = icmp sge i32 %12, 32
  br i1 %13, label %14, label %17

14:                                               ; preds = %11, %8, %2
  %15 = load i8, ptr %3, align 1
  %16 = sext i8 %15 to i32
  br label %22

17:                                               ; preds = %11
  %18 = load i8, ptr %3, align 1
  %19 = sext i8 %18 to i32
  %20 = load i32, ptr %4, align 4
  %21 = ashr i32 %19, %20
  br label %22

22:                                               ; preds = %17, %14
  %23 = phi i32 [ %16, %14 ], [ %21, %17 ]
  %24 = trunc i32 %23 to i8
  ret i8 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_div_func_int64_t_s_s(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = load i64, ptr %3, align 8
  %9 = icmp eq i64 %8, -9223372036854775808
  br i1 %9, label %10, label %15

10:                                               ; preds = %7
  %11 = load i64, ptr %4, align 8
  %12 = icmp eq i64 %11, -1
  br i1 %12, label %13, label %15

13:                                               ; preds = %10, %2
  %14 = load i64, ptr %3, align 8
  br label %19

15:                                               ; preds = %10, %7
  %16 = load i64, ptr %3, align 8
  %17 = load i64, ptr %4, align 8
  %18 = sdiv i64 %16, %17
  br label %19

19:                                               ; preds = %15, %13
  %20 = phi i64 [ %14, %13 ], [ %18, %15 ]
  ret i64 %20
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @func_111(i32 noundef %0, i8 noundef signext %1, ptr noundef %2, i64 noundef %3, ptr noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca i8, align 1
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  store i32 %0, ptr %6, align 4
  store i8 %1, ptr %7, align 1
  store ptr %2, ptr %8, align 8
  store i64 %3, ptr %9, align 8
  store ptr %4, ptr %10, align 8
  store i32 817927462, ptr %11, align 4
  store i32 -7, ptr %12, align 4
  store ptr @g_273, ptr %13, align 8
  %14 = load ptr, ptr @g_1256, align 8
  %15 = load ptr, ptr %14, align 8
  %16 = load ptr, ptr %15, align 8
  %17 = load i64, ptr %16, align 8
  %18 = load i8, ptr %7, align 1
  %19 = sext i8 %18 to i32
  %20 = call i32 @safe_lshift_func_int32_t_s_u(i32 noundef %19, i32 noundef 10)
  %21 = load i32, ptr %11, align 4
  %22 = trunc i32 %21 to i16
  %23 = load i32, ptr %12, align 4
  %24 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %23, i32 noundef 5)
  %25 = zext i32 %24 to i64
  %26 = call i64 @safe_unary_minus_func_uint64_t_u(i64 noundef %25)
  %27 = trunc i64 %26 to i8
  %28 = load i64, ptr %9, align 8
  %29 = load i32, ptr %6, align 4
  %30 = zext i32 %29 to i64
  %31 = icmp ne i64 %28, %30
  %32 = zext i1 %31 to i32
  %33 = load ptr, ptr @g_1588, align 8
  %34 = load ptr, ptr %33, align 8
  %35 = load ptr, ptr %34, align 8
  %36 = load i8, ptr %35, align 1
  %37 = load ptr, ptr @g_797, align 8
  %38 = load ptr, ptr %37, align 8
  %39 = load ptr, ptr %38, align 8
  store i8 %36, ptr %39, align 1
  %40 = zext i8 %36 to i32
  %41 = load i64, ptr %9, align 8
  %42 = load i32, ptr %12, align 4
  %43 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %42, i32 noundef 17)
  %44 = zext i32 %43 to i64
  %45 = load i64, ptr %9, align 8
  %46 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef %44, i64 noundef %45)
  %47 = trunc i64 %46 to i16
  %48 = load i32, ptr %11, align 4
  %49 = trunc i32 %48 to i16
  %50 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %47, i16 noundef signext %49)
  %51 = sext i16 %50 to i32
  %52 = load i32, ptr %11, align 4
  %53 = icmp ult i32 %51, %52
  %54 = zext i1 %53 to i32
  %55 = trunc i32 %54 to i16
  %56 = load i64, ptr %9, align 8
  %57 = trunc i64 %56 to i16
  %58 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %55, i16 noundef signext %57)
  %59 = trunc i16 %58 to i8
  %60 = call signext i8 @safe_lshift_func_int8_t_s_s(i8 noundef signext %59, i32 noundef 2)
  %61 = sext i8 %60 to i32
  %62 = sext i32 %61 to i64
  %63 = xor i64 %62, 120
  %64 = trunc i64 %63 to i8
  %65 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %64, i8 noundef signext 7)
  %66 = sext i8 %65 to i32
  %67 = or i32 %40, %66
  %68 = load ptr, ptr @g_1470, align 8
  %69 = load i32, ptr %68, align 4
  %70 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %67, i32 noundef %69)
  %71 = trunc i32 %70 to i16
  %72 = load i32, ptr %12, align 4
  %73 = call signext i16 @safe_lshift_func_int16_t_s_u(i16 noundef signext %71, i32 noundef %72)
  %74 = sext i16 %73 to i32
  %75 = xor i32 %32, %74
  %76 = sext i32 %75 to i64
  %77 = and i64 %76, 1
  %78 = call i64 @safe_rshift_func_uint64_t_u_u(i64 noundef %77, i32 noundef 33)
  %79 = trunc i64 %78 to i8
  %80 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %27, i8 noundef signext %79)
  %81 = sext i8 %80 to i32
  %82 = icmp ne i32 %81, 0
  br i1 %82, label %83, label %87

83:                                               ; preds = %5
  %84 = load i8, ptr %7, align 1
  %85 = sext i8 %84 to i32
  %86 = icmp ne i32 %85, 0
  br label %87

87:                                               ; preds = %83, %5
  %88 = phi i1 [ false, %5 ], [ %86, %83 ]
  %89 = zext i1 %88 to i32
  %90 = sext i32 %89 to i64
  %91 = load ptr, ptr @g_1203, align 8
  %92 = load volatile ptr, ptr %91, align 8
  %93 = load i64, ptr %92, align 8
  %94 = or i64 %90, %93
  %95 = xor i64 %94, 54196
  %96 = trunc i64 %95 to i16
  %97 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %22, i16 noundef zeroext %96)
  %98 = zext i16 %97 to i32
  %99 = icmp sgt i32 %20, %98
  br i1 %99, label %100, label %103

100:                                              ; preds = %87
  %101 = load i32, ptr %11, align 4
  %102 = icmp ne i32 %101, 0
  br label %103

103:                                              ; preds = %100, %87
  %104 = phi i1 [ false, %87 ], [ %102, %100 ]
  %105 = zext i1 %104 to i32
  %106 = sext i32 %105 to i64
  %107 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %17, i64 noundef %106)
  %108 = load i8, ptr %7, align 1
  %109 = sext i8 %108 to i64
  %110 = icmp ult i64 %107, %109
  %111 = zext i1 %110 to i32
  %112 = sext i32 %111 to i64
  %113 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %112, i32 noundef 44)
  %114 = load ptr, ptr %13, align 8
  %115 = load i32, ptr %114, align 4
  %116 = sext i32 %115 to i64
  %117 = and i64 %116, %113
  %118 = trunc i64 %117 to i32
  store i32 %118, ptr %114, align 4
  %119 = load ptr, ptr %13, align 8
  ret ptr %119
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %0, i8 noundef signext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %4, align 1
  %6 = sext i8 %5 to i32
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %16, label %8

8:                                                ; preds = %2
  %9 = load i8, ptr %3, align 1
  %10 = sext i8 %9 to i32
  %11 = icmp eq i32 %10, -128
  br i1 %11, label %12, label %19

12:                                               ; preds = %8
  %13 = load i8, ptr %4, align 1
  %14 = sext i8 %13 to i32
  %15 = icmp eq i32 %14, -1
  br i1 %15, label %16, label %19

16:                                               ; preds = %12, %2
  %17 = load i8, ptr %3, align 1
  %18 = sext i8 %17 to i32
  br label %25

19:                                               ; preds = %12, %8
  %20 = load i8, ptr %3, align 1
  %21 = sext i8 %20 to i32
  %22 = load i8, ptr %4, align 1
  %23 = sext i8 %22 to i32
  %24 = sdiv i32 %21, %23
  br label %25

25:                                               ; preds = %19, %16
  %26 = phi i32 [ %18, %16 ], [ %24, %19 ]
  %27 = trunc i32 %26 to i8
  ret i8 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @safe_lshift_func_uint8_t_u_u(i8 noundef zeroext %0, i32 noundef %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i32, align 4
  store i8 %0, ptr %3, align 1
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp uge i32 %5, 32
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = load i8, ptr %3, align 1
  %9 = zext i8 %8 to i32
  %10 = load i32, ptr %4, align 4
  %11 = ashr i32 255, %10
  %12 = icmp sgt i32 %9, %11
  br i1 %12, label %13, label %16

13:                                               ; preds = %7, %2
  %14 = load i8, ptr %3, align 1
  %15 = zext i8 %14 to i32
  br label %21

16:                                               ; preds = %7
  %17 = load i8, ptr %3, align 1
  %18 = zext i8 %17 to i32
  %19 = load i32, ptr %4, align 4
  %20 = shl i32 %18, %19
  br label %21

21:                                               ; preds = %16, %13
  %22 = phi i32 [ %15, %13 ], [ %20, %16 ]
  %23 = trunc i32 %22 to i8
  ret i8 %23
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @safe_rshift_func_int16_t_s_s(i16 noundef signext %0, i32 noundef %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i32, align 4
  store i16 %0, ptr %3, align 2
  store i32 %1, ptr %4, align 4
  %5 = load i16, ptr %3, align 2
  %6 = sext i16 %5 to i32
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %14, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4
  %10 = icmp slt i32 %9, 0
  br i1 %10, label %14, label %11

11:                                               ; preds = %8
  %12 = load i32, ptr %4, align 4
  %13 = icmp sge i32 %12, 32
  br i1 %13, label %14, label %17

14:                                               ; preds = %11, %8, %2
  %15 = load i16, ptr %3, align 2
  %16 = sext i16 %15 to i32
  br label %22

17:                                               ; preds = %11
  %18 = load i16, ptr %3, align 2
  %19 = sext i16 %18 to i32
  %20 = load i32, ptr %4, align 4
  %21 = ashr i32 %19, %20
  br label %22

22:                                               ; preds = %17, %14
  %23 = phi i32 [ %16, %14 ], [ %21, %17 ]
  %24 = trunc i32 %23 to i16
  ret i16 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_lshift_func_int32_t_s_u(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %15, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp uge i32 %8, 32
  br i1 %9, label %15, label %10

10:                                               ; preds = %7
  %11 = load i32, ptr %3, align 4
  %12 = load i32, ptr %4, align 4
  %13 = ashr i32 2147483647, %12
  %14 = icmp sgt i32 %11, %13
  br i1 %14, label %15, label %17

15:                                               ; preds = %10, %7, %2
  %16 = load i32, ptr %3, align 4
  br label %21

17:                                               ; preds = %10
  %18 = load i32, ptr %3, align 4
  %19 = load i32, ptr %4, align 4
  %20 = shl i32 %18, %19
  br label %21

21:                                               ; preds = %17, %15
  %22 = phi i32 [ %16, %15 ], [ %20, %17 ]
  ret i32 %22
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_lshift_func_int32_t_s_s(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %18, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp slt i32 %8, 0
  br i1 %9, label %18, label %10

10:                                               ; preds = %7
  %11 = load i32, ptr %4, align 4
  %12 = icmp sge i32 %11, 32
  br i1 %12, label %18, label %13

13:                                               ; preds = %10
  %14 = load i32, ptr %3, align 4
  %15 = load i32, ptr %4, align 4
  %16 = ashr i32 2147483647, %15
  %17 = icmp sgt i32 %14, %16
  br i1 %17, label %18, label %20

18:                                               ; preds = %13, %10, %7, %2
  %19 = load i32, ptr %3, align 4
  br label %24

20:                                               ; preds = %13
  %21 = load i32, ptr %3, align 4
  %22 = load i32, ptr %4, align 4
  %23 = shl i32 %21, %22
  br label %24

24:                                               ; preds = %20, %18
  %25 = phi i32 [ %19, %18 ], [ %23, %20 ]
  ret i32 %25
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %0, i8 noundef signext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %3, align 1
  %6 = sext i8 %5 to i32
  %7 = load i8, ptr %4, align 1
  %8 = sext i8 %7 to i32
  %9 = sub nsw i32 %6, %8
  %10 = trunc i32 %9 to i8
  ret i8 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @safe_rshift_func_uint16_t_u_u(i16 noundef zeroext %0, i32 noundef %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i32, align 4
  store i16 %0, ptr %3, align 2
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp uge i32 %5, 32
  br i1 %6, label %7, label %10

7:                                                ; preds = %2
  %8 = load i16, ptr %3, align 2
  %9 = zext i16 %8 to i32
  br label %15

10:                                               ; preds = %2
  %11 = load i16, ptr %3, align 2
  %12 = zext i16 %11 to i32
  %13 = load i32, ptr %4, align 4
  %14 = ashr i32 %12, %13
  br label %15

15:                                               ; preds = %10, %7
  %16 = phi i32 [ %9, %7 ], [ %14, %10 ]
  %17 = trunc i32 %16 to i16
  ret i16 %17
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_unary_minus_func_uint32_t_u(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = sub i32 0, %3
  ret i32 %4
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_div_func_int32_t_s_s(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %3, align 4
  %9 = icmp eq i32 %8, -2147483648
  br i1 %9, label %10, label %15

10:                                               ; preds = %7
  %11 = load i32, ptr %4, align 4
  %12 = icmp eq i32 %11, -1
  br i1 %12, label %13, label %15

13:                                               ; preds = %10, %2
  %14 = load i32, ptr %3, align 4
  br label %19

15:                                               ; preds = %10, %7
  %16 = load i32, ptr %3, align 4
  %17 = load i32, ptr %4, align 4
  %18 = sdiv i32 %16, %17
  br label %19

19:                                               ; preds = %15, %13
  %20 = phi i32 [ %14, %13 ], [ %18, %15 ]
  ret i32 %20
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %0, i16 noundef zeroext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i16, align 2
  store i16 %0, ptr %3, align 2
  store i16 %1, ptr %4, align 2
  %5 = load i16, ptr %3, align 2
  %6 = zext i16 %5 to i32
  %7 = load i16, ptr %4, align 2
  %8 = zext i16 %7 to i32
  %9 = add nsw i32 %6, %8
  %10 = trunc i32 %9 to i16
  ret i16 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_sub_func_int64_t_s_s(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load i64, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = xor i64 %5, %6
  %8 = load i64, ptr %3, align 8
  %9 = load i64, ptr %3, align 8
  %10 = load i64, ptr %4, align 8
  %11 = xor i64 %9, %10
  %12 = and i64 %11, -9223372036854775808
  %13 = xor i64 %8, %12
  %14 = load i64, ptr %4, align 8
  %15 = sub nsw i64 %13, %14
  %16 = load i64, ptr %4, align 8
  %17 = xor i64 %15, %16
  %18 = and i64 %7, %17
  %19 = icmp slt i64 %18, 0
  br i1 %19, label %20, label %22

20:                                               ; preds = %2
  %21 = load i64, ptr %3, align 8
  br label %26

22:                                               ; preds = %2
  %23 = load i64, ptr %3, align 8
  %24 = load i64, ptr %4, align 8
  %25 = sub nsw i64 %23, %24
  br label %26

26:                                               ; preds = %22, %20
  %27 = phi i64 [ %21, %20 ], [ %25, %22 ]
  ret i64 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_div_func_uint32_t_u_u(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  %8 = load i32, ptr %3, align 4
  br label %13

9:                                                ; preds = %2
  %10 = load i32, ptr %3, align 4
  %11 = load i32, ptr %4, align 4
  %12 = udiv i32 %10, %11
  br label %13

13:                                               ; preds = %9, %7
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ]
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @safe_lshift_func_uint8_t_u_s(i8 noundef zeroext %0, i32 noundef %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i32, align 4
  store i8 %0, ptr %3, align 1
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %16, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp sge i32 %8, 32
  br i1 %9, label %16, label %10

10:                                               ; preds = %7
  %11 = load i8, ptr %3, align 1
  %12 = zext i8 %11 to i32
  %13 = load i32, ptr %4, align 4
  %14 = ashr i32 255, %13
  %15 = icmp sgt i32 %12, %14
  br i1 %15, label %16, label %19

16:                                               ; preds = %10, %7, %2
  %17 = load i8, ptr %3, align 1
  %18 = zext i8 %17 to i32
  br label %24

19:                                               ; preds = %10
  %20 = load i8, ptr %3, align 1
  %21 = zext i8 %20 to i32
  %22 = load i32, ptr %4, align 4
  %23 = shl i32 %21, %22
  br label %24

24:                                               ; preds = %19, %16
  %25 = phi i32 [ %18, %16 ], [ %23, %19 ]
  %26 = trunc i32 %25 to i8
  ret i8 %26
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_rshift_func_uint32_t_u_u(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp uge i32 %5, 32
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  %8 = load i32, ptr %3, align 4
  br label %13

9:                                                ; preds = %2
  %10 = load i32, ptr %3, align 4
  %11 = load i32, ptr %4, align 4
  %12 = lshr i32 %10, %11
  br label %13

13:                                               ; preds = %9, %7
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ]
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_lshift_func_int64_t_s_u(i64 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i64, ptr %3, align 8
  %6 = icmp slt i64 %5, 0
  br i1 %6, label %16, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp uge i32 %8, 32
  br i1 %9, label %16, label %10

10:                                               ; preds = %7
  %11 = load i64, ptr %3, align 8
  %12 = load i32, ptr %4, align 4
  %13 = zext i32 %12 to i64
  %14 = ashr i64 9223372036854775807, %13
  %15 = icmp sgt i64 %11, %14
  br i1 %15, label %16, label %18

16:                                               ; preds = %10, %7, %2
  %17 = load i64, ptr %3, align 8
  br label %23

18:                                               ; preds = %10
  %19 = load i64, ptr %3, align 8
  %20 = load i32, ptr %4, align 4
  %21 = zext i32 %20 to i64
  %22 = shl i64 %19, %21
  br label %23

23:                                               ; preds = %18, %16
  %24 = phi i64 [ %17, %16 ], [ %22, %18 ]
  ret i64 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_mul_func_int64_t_s_s(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load i64, ptr %3, align 8
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %15

7:                                                ; preds = %2
  %8 = load i64, ptr %4, align 8
  %9 = icmp sgt i64 %8, 0
  br i1 %9, label %10, label %15

10:                                               ; preds = %7
  %11 = load i64, ptr %3, align 8
  %12 = load i64, ptr %4, align 8
  %13 = sdiv i64 9223372036854775807, %12
  %14 = icmp sgt i64 %11, %13
  br i1 %14, label %51, label %15

15:                                               ; preds = %10, %7, %2
  %16 = load i64, ptr %3, align 8
  %17 = icmp sgt i64 %16, 0
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = load i64, ptr %4, align 8
  %20 = icmp sle i64 %19, 0
  br i1 %20, label %21, label %26

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8
  %23 = load i64, ptr %3, align 8
  %24 = sdiv i64 -9223372036854775808, %23
  %25 = icmp slt i64 %22, %24
  br i1 %25, label %51, label %26

26:                                               ; preds = %21, %18, %15
  %27 = load i64, ptr %3, align 8
  %28 = icmp sle i64 %27, 0
  br i1 %28, label %29, label %37

29:                                               ; preds = %26
  %30 = load i64, ptr %4, align 8
  %31 = icmp sgt i64 %30, 0
  br i1 %31, label %32, label %37

32:                                               ; preds = %29
  %33 = load i64, ptr %3, align 8
  %34 = load i64, ptr %4, align 8
  %35 = sdiv i64 -9223372036854775808, %34
  %36 = icmp slt i64 %33, %35
  br i1 %36, label %51, label %37

37:                                               ; preds = %32, %29, %26
  %38 = load i64, ptr %3, align 8
  %39 = icmp sle i64 %38, 0
  br i1 %39, label %40, label %53

40:                                               ; preds = %37
  %41 = load i64, ptr %4, align 8
  %42 = icmp sle i64 %41, 0
  br i1 %42, label %43, label %53

43:                                               ; preds = %40
  %44 = load i64, ptr %3, align 8
  %45 = icmp ne i64 %44, 0
  br i1 %45, label %46, label %53

46:                                               ; preds = %43
  %47 = load i64, ptr %4, align 8
  %48 = load i64, ptr %3, align 8
  %49 = sdiv i64 9223372036854775807, %48
  %50 = icmp slt i64 %47, %49
  br i1 %50, label %51, label %53

51:                                               ; preds = %46, %32, %21, %10
  %52 = load i64, ptr %3, align 8
  br label %57

53:                                               ; preds = %46, %43, %40, %37
  %54 = load i64, ptr %3, align 8
  %55 = load i64, ptr %4, align 8
  %56 = mul nsw i64 %54, %55
  br label %57

57:                                               ; preds = %53, %51
  %58 = phi i64 [ %52, %51 ], [ %56, %53 ]
  ret i64 %58
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_rshift_func_uint64_t_u_u(i64 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp uge i32 %5, 32
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  %8 = load i64, ptr %3, align 8
  br label %14

9:                                                ; preds = %2
  %10 = load i64, ptr %3, align 8
  %11 = load i32, ptr %4, align 4
  %12 = zext i32 %11 to i64
  %13 = lshr i64 %10, %12
  br label %14

14:                                               ; preds = %9, %7
  %15 = phi i64 [ %8, %7 ], [ %13, %9 ]
  ret i64 %15
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_sub_func_int32_t_s_s(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = load i32, ptr %4, align 4
  %7 = xor i32 %5, %6
  %8 = load i32, ptr %3, align 4
  %9 = load i32, ptr %3, align 4
  %10 = load i32, ptr %4, align 4
  %11 = xor i32 %9, %10
  %12 = and i32 %11, -2147483648
  %13 = xor i32 %8, %12
  %14 = load i32, ptr %4, align 4
  %15 = sub nsw i32 %13, %14
  %16 = load i32, ptr %4, align 4
  %17 = xor i32 %15, %16
  %18 = and i32 %7, %17
  %19 = icmp slt i32 %18, 0
  br i1 %19, label %20, label %22

20:                                               ; preds = %2
  %21 = load i32, ptr %3, align 4
  br label %26

22:                                               ; preds = %2
  %23 = load i32, ptr %3, align 4
  %24 = load i32, ptr %4, align 4
  %25 = sub nsw i32 %23, %24
  br label %26

26:                                               ; preds = %22, %20
  %27 = phi i32 [ %21, %20 ], [ %25, %22 ]
  ret i32 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_rshift_func_uint32_t_u_s(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp sge i32 %8, 32
  br i1 %9, label %10, label %12

10:                                               ; preds = %7, %2
  %11 = load i32, ptr %3, align 4
  br label %16

12:                                               ; preds = %7
  %13 = load i32, ptr %3, align 4
  %14 = load i32, ptr %4, align 4
  %15 = lshr i32 %13, %14
  br label %16

16:                                               ; preds = %12, %10
  %17 = phi i32 [ %11, %10 ], [ %15, %12 ]
  ret i32 %17
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %0, i8 noundef zeroext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %3, align 1
  %6 = zext i8 %5 to i32
  %7 = load i8, ptr %4, align 1
  %8 = zext i8 %7 to i32
  %9 = sub nsw i32 %6, %8
  %10 = trunc i32 %9 to i8
  ret i8 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %0, i16 noundef signext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i16, align 2
  store i16 %0, ptr %3, align 2
  store i16 %1, ptr %4, align 2
  %5 = load i16, ptr %4, align 2
  %6 = sext i16 %5 to i32
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %16, label %8

8:                                                ; preds = %2
  %9 = load i16, ptr %3, align 2
  %10 = sext i16 %9 to i32
  %11 = icmp eq i32 %10, -32768
  br i1 %11, label %12, label %19

12:                                               ; preds = %8
  %13 = load i16, ptr %4, align 2
  %14 = sext i16 %13 to i32
  %15 = icmp eq i32 %14, -1
  br i1 %15, label %16, label %19

16:                                               ; preds = %12, %2
  %17 = load i16, ptr %3, align 2
  %18 = sext i16 %17 to i32
  br label %25

19:                                               ; preds = %12, %8
  %20 = load i16, ptr %3, align 2
  %21 = sext i16 %20 to i32
  %22 = load i16, ptr %4, align 2
  %23 = sext i16 %22 to i32
  %24 = sdiv i32 %21, %23
  br label %25

25:                                               ; preds = %19, %16
  %26 = phi i32 [ %18, %16 ], [ %24, %19 ]
  %27 = trunc i32 %26 to i16
  ret i16 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %0, i32 noundef %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i32, align 4
  store i8 %0, ptr %3, align 1
  store i32 %1, ptr %4, align 4
  %5 = load i8, ptr %3, align 1
  %6 = sext i8 %5 to i32
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %11, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4
  %10 = icmp uge i32 %9, 32
  br i1 %10, label %11, label %14

11:                                               ; preds = %8, %2
  %12 = load i8, ptr %3, align 1
  %13 = sext i8 %12 to i32
  br label %19

14:                                               ; preds = %8
  %15 = load i8, ptr %3, align 1
  %16 = sext i8 %15 to i32
  %17 = load i32, ptr %4, align 4
  %18 = ashr i32 %16, %17
  br label %19

19:                                               ; preds = %14, %11
  %20 = phi i32 [ %13, %11 ], [ %18, %14 ]
  %21 = trunc i32 %20 to i8
  ret i8 %21
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @safe_unary_minus_func_uint8_t_u(i8 noundef zeroext %0) #0 {
  %2 = alloca i8, align 1
  store i8 %0, ptr %2, align 1
  %3 = load i8, ptr %2, align 1
  %4 = zext i8 %3 to i32
  %5 = sub nsw i32 0, %4
  %6 = trunc i32 %5 to i8
  ret i8 %6
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_add_func_int32_t_s_s(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %7, label %15

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp sgt i32 %8, 0
  br i1 %9, label %10, label %15

10:                                               ; preds = %7
  %11 = load i32, ptr %3, align 4
  %12 = load i32, ptr %4, align 4
  %13 = sub nsw i32 2147483647, %12
  %14 = icmp sgt i32 %11, %13
  br i1 %14, label %26, label %15

15:                                               ; preds = %10, %7, %2
  %16 = load i32, ptr %3, align 4
  %17 = icmp slt i32 %16, 0
  br i1 %17, label %18, label %28

18:                                               ; preds = %15
  %19 = load i32, ptr %4, align 4
  %20 = icmp slt i32 %19, 0
  br i1 %20, label %21, label %28

21:                                               ; preds = %18
  %22 = load i32, ptr %3, align 4
  %23 = load i32, ptr %4, align 4
  %24 = sub nsw i32 -2147483648, %23
  %25 = icmp slt i32 %22, %24
  br i1 %25, label %26, label %28

26:                                               ; preds = %21, %10
  %27 = load i32, ptr %3, align 4
  br label %32

28:                                               ; preds = %21, %18, %15
  %29 = load i32, ptr %3, align 4
  %30 = load i32, ptr %4, align 4
  %31 = add nsw i32 %29, %30
  br label %32

32:                                               ; preds = %28, %26
  %33 = phi i32 [ %27, %26 ], [ %31, %28 ]
  ret i32 %33
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %0, i16 noundef zeroext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i16, align 2
  store i16 %0, ptr %3, align 2
  store i16 %1, ptr %4, align 2
  %5 = load i16, ptr %3, align 2
  %6 = zext i16 %5 to i32
  %7 = load i16, ptr %4, align 2
  %8 = zext i16 %7 to i32
  %9 = mul i32 %6, %8
  %10 = trunc i32 %9 to i16
  ret i16 %10
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_unary_minus_func_int64_t_s(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  %3 = load i64, ptr %2, align 8
  %4 = icmp eq i64 %3, -9223372036854775808
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = load i64, ptr %2, align 8
  br label %10

7:                                                ; preds = %1
  %8 = load i64, ptr %2, align 8
  %9 = sub nsw i64 0, %8
  br label %10

10:                                               ; preds = %7, %5
  %11 = phi i64 [ %6, %5 ], [ %9, %7 ]
  ret i64 %11
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_lshift_func_uint32_t_u_u(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp uge i32 %5, 32
  br i1 %6, label %12, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %3, align 4
  %9 = load i32, ptr %4, align 4
  %10 = lshr i32 -1, %9
  %11 = icmp ugt i32 %8, %10
  br i1 %11, label %12, label %14

12:                                               ; preds = %7, %2
  %13 = load i32, ptr %3, align 4
  br label %18

14:                                               ; preds = %7
  %15 = load i32, ptr %3, align 4
  %16 = load i32, ptr %4, align 4
  %17 = shl i32 %15, %16
  br label %18

18:                                               ; preds = %14, %12
  %19 = phi i32 [ %13, %12 ], [ %17, %14 ]
  ret i32 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_mul_func_uint64_t_u_u(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load i64, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = mul i64 %5, %6
  ret i64 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_unary_minus_func_uint64_t_u(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  %3 = load i64, ptr %2, align 8
  %4 = sub i64 0, %3
  ret i64 %4
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @safe_lshift_func_int16_t_s_u(i16 noundef signext %0, i32 noundef %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i32, align 4
  store i16 %0, ptr %3, align 2
  store i32 %1, ptr %4, align 4
  %5 = load i16, ptr %3, align 2
  %6 = sext i16 %5 to i32
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %17, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4
  %10 = icmp uge i32 %9, 32
  br i1 %10, label %17, label %11

11:                                               ; preds = %8
  %12 = load i16, ptr %3, align 2
  %13 = sext i16 %12 to i32
  %14 = load i32, ptr %4, align 4
  %15 = ashr i32 32767, %14
  %16 = icmp sgt i32 %13, %15
  br i1 %16, label %17, label %20

17:                                               ; preds = %11, %8, %2
  %18 = load i16, ptr %3, align 2
  %19 = sext i16 %18 to i32
  br label %25

20:                                               ; preds = %11
  %21 = load i16, ptr %3, align 2
  %22 = sext i16 %21 to i32
  %23 = load i32, ptr %4, align 4
  %24 = shl i32 %22, %23
  br label %25

25:                                               ; preds = %20, %17
  %26 = phi i32 [ %19, %17 ], [ %24, %20 ]
  %27 = trunc i32 %26 to i16
  ret i16 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i8 @safe_lshift_func_int8_t_s_s(i8 noundef signext %0, i32 noundef %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i32, align 4
  store i8 %0, ptr %3, align 1
  store i32 %1, ptr %4, align 4
  %5 = load i8, ptr %3, align 1
  %6 = sext i8 %5 to i32
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %20, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4
  %10 = icmp slt i32 %9, 0
  br i1 %10, label %20, label %11

11:                                               ; preds = %8
  %12 = load i32, ptr %4, align 4
  %13 = icmp sge i32 %12, 32
  br i1 %13, label %20, label %14

14:                                               ; preds = %11
  %15 = load i8, ptr %3, align 1
  %16 = sext i8 %15 to i32
  %17 = load i32, ptr %4, align 4
  %18 = ashr i32 127, %17
  %19 = icmp sgt i32 %16, %18
  br i1 %19, label %20, label %23

20:                                               ; preds = %14, %11, %8, %2
  %21 = load i8, ptr %3, align 1
  %22 = sext i8 %21 to i32
  br label %28

23:                                               ; preds = %14
  %24 = load i8, ptr %3, align 1
  %25 = sext i8 %24 to i32
  %26 = load i32, ptr %4, align 4
  %27 = shl i32 %25, %26
  br label %28

28:                                               ; preds = %23, %20
  %29 = phi i32 [ %22, %20 ], [ %27, %23 ]
  %30 = trunc i32 %29 to i8
  ret i8 %30
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @safe_mod_func_int64_t_s_s(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = load i64, ptr %3, align 8
  %9 = icmp eq i64 %8, -9223372036854775808
  br i1 %9, label %10, label %15

10:                                               ; preds = %7
  %11 = load i64, ptr %4, align 8
  %12 = icmp eq i64 %11, -1
  br i1 %12, label %13, label %15

13:                                               ; preds = %10, %2
  %14 = load i64, ptr %3, align 8
  br label %19

15:                                               ; preds = %10, %7
  %16 = load i64, ptr %3, align 8
  %17 = load i64, ptr %4, align 8
  %18 = srem i64 %16, %17
  br label %19

19:                                               ; preds = %15, %13
  %20 = phi i64 [ %14, %13 ], [ %18, %15 ]
  ret i64 %20
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @crc32_8bytes(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  %3 = load i64, ptr %2, align 8
  %4 = lshr i64 %3, 0
  %5 = and i64 %4, 255
  %6 = trunc i64 %5 to i8
  call void @crc32_byte(i8 noundef zeroext %6)
  %7 = load i64, ptr %2, align 8
  %8 = lshr i64 %7, 8
  %9 = and i64 %8, 255
  %10 = trunc i64 %9 to i8
  call void @crc32_byte(i8 noundef zeroext %10)
  %11 = load i64, ptr %2, align 8
  %12 = lshr i64 %11, 16
  %13 = and i64 %12, 255
  %14 = trunc i64 %13 to i8
  call void @crc32_byte(i8 noundef zeroext %14)
  %15 = load i64, ptr %2, align 8
  %16 = lshr i64 %15, 24
  %17 = and i64 %16, 255
  %18 = trunc i64 %17 to i8
  call void @crc32_byte(i8 noundef zeroext %18)
  %19 = load i64, ptr %2, align 8
  %20 = lshr i64 %19, 32
  %21 = and i64 %20, 255
  %22 = trunc i64 %21 to i8
  call void @crc32_byte(i8 noundef zeroext %22)
  %23 = load i64, ptr %2, align 8
  %24 = lshr i64 %23, 40
  %25 = and i64 %24, 255
  %26 = trunc i64 %25 to i8
  call void @crc32_byte(i8 noundef zeroext %26)
  %27 = load i64, ptr %2, align 8
  %28 = lshr i64 %27, 48
  %29 = and i64 %28, 255
  %30 = trunc i64 %29 to i8
  call void @crc32_byte(i8 noundef zeroext %30)
  %31 = load i64, ptr %2, align 8
  %32 = lshr i64 %31, 56
  %33 = and i64 %32, 255
  %34 = trunc i64 %33 to i8
  call void @crc32_byte(i8 noundef zeroext %34)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @crc32_byte(i8 noundef zeroext %0) #0 {
  %2 = alloca i8, align 1
  store i8 %0, ptr %2, align 1
  %3 = load i32, ptr @crc32_context, align 4
  %4 = lshr i32 %3, 8
  %5 = and i32 %4, 16777215
  %6 = load i32, ptr @crc32_context, align 4
  %7 = load i8, ptr %2, align 1
  %8 = zext i8 %7 to i32
  %9 = xor i32 %6, %8
  %10 = and i32 %9, 255
  %11 = zext i32 %10 to i64
  %12 = getelementptr inbounds [256 x i32], ptr @crc32_tab, i64 0, i64 %11
  %13 = load i32, ptr %12, align 4
  %14 = xor i32 %5, %13
  store i32 %14, ptr @crc32_context, align 4
  ret void
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nounwind willreturn memory(read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"clang version 16.0.1"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
!10 = distinct !{!10, !7}
!11 = distinct !{!11, !7}
!12 = distinct !{!12, !7}
!13 = distinct !{!13, !7}
!14 = distinct !{!14, !7}
!15 = distinct !{!15, !7}
!16 = distinct !{!16, !7}
!17 = distinct !{!17, !7}
!18 = distinct !{!18, !7}
!19 = distinct !{!19, !7}
!20 = distinct !{!20, !7}
!21 = distinct !{!21, !7}
!22 = distinct !{!22, !7}
!23 = distinct !{!23, !7}
!24 = distinct !{!24, !7}
!25 = distinct !{!25, !7}
!26 = distinct !{!26, !7}
!27 = distinct !{!27, !7}
!28 = distinct !{!28, !7}
!29 = distinct !{!29, !7}
!30 = distinct !{!30, !7}
!31 = distinct !{!31, !7}
!32 = distinct !{!32, !7}
!33 = distinct !{!33, !7}
!34 = distinct !{!34, !7}
!35 = distinct !{!35, !7}
!36 = distinct !{!36, !7}
!37 = distinct !{!37, !7}
!38 = distinct !{!38, !7}
!39 = distinct !{!39, !7}
!40 = distinct !{!40, !7}
!41 = distinct !{!41, !7}
!42 = distinct !{!42, !7}
!43 = distinct !{!43, !7}
!44 = distinct !{!44, !7}
!45 = distinct !{!45, !7}
!46 = distinct !{!46, !7}
!47 = distinct !{!47, !7}
!48 = distinct !{!48, !7}
!49 = distinct !{!49, !7}
!50 = distinct !{!50, !7}
!51 = distinct !{!51, !7}
!52 = distinct !{!52, !7}
!53 = distinct !{!53, !7}
!54 = distinct !{!54, !7}
!55 = distinct !{!55, !7}
!56 = distinct !{!56, !7}
!57 = distinct !{!57, !7}
!58 = distinct !{!58, !7}
!59 = distinct !{!59, !7}
!60 = distinct !{!60, !7}
!61 = distinct !{!61, !7}
!62 = distinct !{!62, !7}
!63 = distinct !{!63, !7}
!64 = distinct !{!64, !7}
!65 = distinct !{!65, !7}
!66 = distinct !{!66, !7}
!67 = distinct !{!67, !7}
!68 = distinct !{!68, !7}
!69 = distinct !{!69, !7}
!70 = distinct !{!70, !7}
!71 = distinct !{!71, !7}
!72 = distinct !{!72, !7}
!73 = distinct !{!73, !7}
!74 = distinct !{!74, !7}
!75 = distinct !{!75, !7}
!76 = distinct !{!76, !7}
!77 = distinct !{!77, !7}
!78 = distinct !{!78, !7}
!79 = distinct !{!79, !7}
!80 = distinct !{!80, !7}
!81 = distinct !{!81, !7}
!82 = distinct !{!82, !7}
!83 = distinct !{!83, !7}
!84 = distinct !{!84, !7}
!85 = distinct !{!85, !7}
!86 = distinct !{!86, !7}
!87 = distinct !{!87, !7}
!88 = distinct !{!88, !7}
!89 = distinct !{!89, !7}
!90 = distinct !{!90, !7}
!91 = distinct !{!91, !7}
!92 = distinct !{!92, !7}
!93 = distinct !{!93, !7}
!94 = distinct !{!94, !7}
!95 = distinct !{!95, !7}
!96 = distinct !{!96, !7}
!97 = distinct !{!97, !7}
!98 = distinct !{!98, !7}
!99 = distinct !{!99, !7}
!100 = distinct !{!100, !7}
!101 = distinct !{!101, !7}
