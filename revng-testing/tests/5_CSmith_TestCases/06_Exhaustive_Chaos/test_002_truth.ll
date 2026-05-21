; ModuleID = '/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/06_Exhaustive_Chaos/test_002.c'
source_filename = "/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/06_Exhaustive_Chaos/test_002.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%union.U0 = type { i16 }
%union.U1 = type { i32 }

@.str = private unnamed_addr constant [2 x i8] c"1\00", align 1
@g_13 = internal global i32 0, align 4
@.str.1 = private unnamed_addr constant [5 x i8] c"g_13\00", align 1
@g_18 = internal global [10 x [1 x [5 x i32]]] [[1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1799092786, i32 1, i32 1, i32 1799092786]], [1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1799092786, i32 1, i32 1, i32 1799092786]], [1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1799092786, i32 1, i32 1, i32 1799092786]], [1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1799092786, i32 1, i32 1, i32 1799092786]], [1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1799092786, i32 1, i32 1, i32 1799092786]], [1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1799092786, i32 1, i32 1, i32 1799092786]], [1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1799092786, i32 1, i32 1, i32 1799092786]], [1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1799092786, i32 1, i32 1, i32 1799092786]], [1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1799092786, i32 1, i32 1, i32 1799092786]], [1 x [5 x i32]] [[5 x i32] [i32 -1, i32 1, i32 1799092786, i32 1799092786, i32 1]]], align 16
@.str.2 = private unnamed_addr constant [14 x i8] c"g_18[i][j][k]\00", align 1
@.str.3 = private unnamed_addr constant [22 x i8] c"index = [%d][%d][%d]\0A\00", align 1
@g_19 = internal global i32 1394545755, align 4
@.str.4 = private unnamed_addr constant [5 x i8] c"g_19\00", align 1
@g_22 = internal global i32 -8, align 4
@.str.5 = private unnamed_addr constant [5 x i8] c"g_22\00", align 1
@g_23 = internal global i32 -43596632, align 4
@.str.6 = private unnamed_addr constant [5 x i8] c"g_23\00", align 1
@g_24 = internal global i32 -423940332, align 4
@.str.7 = private unnamed_addr constant [5 x i8] c"g_24\00", align 1
@g_25 = internal global i32 -1, align 4
@.str.8 = private unnamed_addr constant [5 x i8] c"g_25\00", align 1
@g_26 = internal global i32 2, align 4
@.str.9 = private unnamed_addr constant [5 x i8] c"g_26\00", align 1
@g_48 = internal global i16 -14574, align 2
@.str.10 = private unnamed_addr constant [5 x i8] c"g_48\00", align 1
@g_65 = internal global i16 4, align 2
@.str.11 = private unnamed_addr constant [5 x i8] c"g_65\00", align 1
@g_78 = internal global [10 x [5 x [5 x i64]]] [[5 x [5 x i64]] [[5 x i64] [i64 -8714342527475281200, i64 -1, i64 -1, i64 -2897135941749115285, i64 -6], [5 x i64] [i64 1, i64 -2317394450732278464, i64 8941099083665927086, i64 1, i64 -1], [5 x i64] [i64 1835649451827646941, i64 6570188168163699966, i64 7149223468650489853, i64 844022731306731921, i64 -1], [5 x i64] [i64 -1, i64 -7244555659441140844, i64 -6643199657909704217, i64 1207420792860979670, i64 5644511174299351638], [5 x i64] [i64 1, i64 0, i64 0, i64 1, i64 -6276337470012574177]], [5 x [5 x i64]] [[5 x i64] [i64 0, i64 -1, i64 -1, i64 -6143078987663789057, i64 -6643199657909704217], [5 x i64] [i64 2146417173019063158, i64 1, i64 -10, i64 -8153158601138268402, i64 5], [5 x i64] [i64 8784890506076495458, i64 -1, i64 4285312597016542041, i64 -6143078987663789057, i64 0], [5 x i64] [i64 -3646232640725300889, i64 4620679786548285569, i64 -765516997400866080, i64 1, i64 -2897135941749115285], [5 x i64] [i64 -1298027836364179911, i64 -8, i64 -2079171969678997301, i64 1207420792860979670, i64 -1]], [5 x [5 x i64]] [[5 x i64] [i64 0, i64 -2760091753307580022, i64 -2897135941749115285, i64 844022731306731921, i64 3995369752472976099], [5 x i64] [i64 -1, i64 -1, i64 -6, i64 1, i64 9], [5 x i64] [i64 0, i64 -4, i64 -5397073661698552372, i64 -2897135941749115285, i64 -420956882818749717], [5 x i64] [i64 1, i64 -3186604211213477079, i64 -7668875800137332395, i64 -7668875800137332395, i64 -3186604211213477079], [5 x i64] [i64 -4, i64 -8714342527475281200, i64 1, i64 0, i64 4620679786548285569]], [5 x [5 x i64]] [[5 x i64] [i64 -7668875800137332395, i64 1, i64 -1, i64 -8107517562460871731, i64 -1298027836364179911], [5 x i64] [i64 -9, i64 -8153158601138268402, i64 -9, i64 -765516997400866080, i64 -1], [5 x i64] [i64 -7668875800137332395, i64 5644511174299351638, i64 2261775771815965272, i64 2606738945155976523, i64 1], [5 x i64] [i64 -4, i64 -9, i64 -9, i64 5, i64 -5964699104205530710], [5 x i64] [i64 1, i64 -1, i64 8784890506076495458, i64 0, i64 2422409247469986648]], [5 x [5 x i64]] [[5 x i64] [i64 0, i64 -5397073661698552372, i64 -1, i64 -1, i64 1], [5 x i64] [i64 -1, i64 2606738945155976523, i64 -7370828197050345573, i64 0, i64 304631438631280176], [5 x i64] [i64 0, i64 2086851548389920724, i64 -1, i64 7, i64 7], [5 x i64] [i64 -1298027836364179911, i64 -8816922381624403426, i64 -1298027836364179911, i64 -6, i64 -7549953639541454349], [5 x i64] [i64 -3646232640725300889, i64 -5964699104205530710, i64 -8153158601138268402, i64 4620679786548285569, i64 -1]], [5 x [5 x i64]] [[5 x i64] [i64 8784890506076495458, i64 -4595311960739977163, i64 304631438631280176, i64 -1, i64 -1], [5 x i64] [i64 2146417173019063158, i64 7899392289189814116, i64 -8153158601138268402, i64 -1, i64 -1], [5 x i64] [i64 0, i64 6, i64 -1298027836364179911, i64 -8, i64 -2079171969678997301], [5 x i64] [i64 1, i64 -2897135941749115285, i64 -1, i64 1613187493718759954, i64 2146417173019063158], [5 x i64] [i64 -1, i64 -1, i64 -7370828197050345573, i64 -5574016903377391501, i64 -2]], [5 x [5 x i64]] [[5 x i64] [i64 1835649451827646941, i64 -1, i64 -1, i64 6945587172837884582, i64 1], [5 x i64] [i64 1, i64 -2, i64 8784890506076495458, i64 -3379108132190693377, i64 2606738945155976523], [5 x i64] [i64 -8714342527475281200, i64 -3646232640725300889, i64 -9, i64 -3646232640725300889, i64 -8714342527475281200], [5 x i64] [i64 2422409247469986648, i64 0, i64 2261775771815965272, i64 1, i64 -3], [5 x i64] [i64 -2760091753307580022, i64 7, i64 -9, i64 -420956882818749717, i64 -3646232640725300889]], [5 x [5 x i64]] [[5 x i64] [i64 -8816922381624403426, i64 -7668875800137332395, i64 -1, i64 0, i64 -3], [5 x i64] [i64 -6276337470012574177, i64 -420956882818749717, i64 1, i64 2146417173019063158, i64 5826050585378484113], [5 x i64] [i64 1, i64 -3186604211213477079, i64 -1, i64 -9164795432532572875, i64 304631438631280176], [5 x i64] [i64 1, i64 -1, i64 -6, i64 1835649451827646941, i64 -765516997400866080], [5 x i64] [i64 -1, i64 -5574016903377391501, i64 -1, i64 2606738945155976523, i64 -7370828197050345573]], [5 x [5 x i64]] [[5 x i64] [i64 -420956882818749717, i64 5, i64 -1, i64 -8153158601138268402, i64 1], [5 x i64] [i64 -8107517562460871731, i64 -2, i64 5644511174299351638, i64 6, i64 5644511174299351638], [5 x i64] [i64 -7, i64 -7, i64 -6276337470012574177, i64 -6, i64 2146417173019063158], [5 x i64] [i64 -1, i64 8784890506076495458, i64 -6643199657909704217, i64 1, i64 1], [5 x i64] [i64 -4, i64 1, i64 5, i64 -765516997400866080, i64 -2760091753307580022]], [5 x [5 x i64]] [[5 x i64] [i64 -7370828197050345573, i64 8784890506076495458, i64 0, i64 -3186604211213477079, i64 0], [5 x i64] [i64 -5397073661698552372, i64 -7, i64 -2897135941749115285, i64 7, i64 6570188168163699966], [5 x i64] [i64 4285312597016542041, i64 -2, i64 -1, i64 2422409247469986648, i64 -8], [5 x i64] [i64 7899392289189814116, i64 5, i64 3995369752472976099, i64 6, i64 5026401745928952510], [5 x i64] [i64 0, i64 -5574016903377391501, i64 9, i64 8784890506076495458, i64 2606738945155976523]]], align 16
@.str.12 = private unnamed_addr constant [14 x i8] c"g_78[i][j][k]\00", align 1
@g_81 = internal global i8 -16, align 1
@.str.13 = private unnamed_addr constant [5 x i8] c"g_81\00", align 1
@g_86 = internal global i32 -1, align 4
@.str.14 = private unnamed_addr constant [5 x i8] c"g_86\00", align 1
@g_138 = internal global i8 0, align 1
@.str.15 = private unnamed_addr constant [6 x i8] c"g_138\00", align 1
@g_140 = internal global i16 11161, align 2
@.str.16 = private unnamed_addr constant [6 x i8] c"g_140\00", align 1
@g_142 = internal global i64 4083969881136950200, align 8
@.str.17 = private unnamed_addr constant [6 x i8] c"g_142\00", align 1
@g_146 = internal global i8 -4, align 1
@.str.18 = private unnamed_addr constant [6 x i8] c"g_146\00", align 1
@g_191 = internal global i64 783758537933145468, align 8
@.str.19 = private unnamed_addr constant [6 x i8] c"g_191\00", align 1
@g_192 = internal global i16 -16236, align 2
@.str.20 = private unnamed_addr constant [6 x i8] c"g_192\00", align 1
@g_256 = internal global i16 1, align 2
@.str.21 = private unnamed_addr constant [6 x i8] c"g_256\00", align 1
@g_274 = internal global [10 x [9 x [2 x i32]]] [[9 x [2 x i32]] [[2 x i32] [i32 -1325411151, i32 4], [2 x i32] [i32 1, i32 -6], [2 x i32] [i32 -7, i32 -8], [2 x i32] [i32 -1478283506, i32 1], [2 x i32] [i32 537282649, i32 1981315242], [2 x i32] [i32 -1, i32 1981315242], [2 x i32] [i32 537282649, i32 1], [2 x i32] [i32 -1478283506, i32 -8], [2 x i32] [i32 -7, i32 -6]], [9 x [2 x i32]] [[2 x i32] [i32 1, i32 4], [2 x i32] [i32 -1325411151, i32 -1], [2 x i32] [i32 -1325411151, i32 4], [2 x i32] [i32 1, i32 -6], [2 x i32] [i32 -7, i32 -8], [2 x i32] [i32 -1478283506, i32 1], [2 x i32] [i32 537282649, i32 1981315242], [2 x i32] [i32 -1, i32 1981315242], [2 x i32] [i32 537282649, i32 1]], [9 x [2 x i32]] [[2 x i32] [i32 -1478283506, i32 -8], [2 x i32] [i32 -7, i32 -6], [2 x i32] [i32 1, i32 4], [2 x i32] [i32 -1325411151, i32 -1], [2 x i32] [i32 -1325411151, i32 4], [2 x i32] [i32 1, i32 -6], [2 x i32] [i32 -7, i32 -8], [2 x i32] [i32 -1478283506, i32 1], [2 x i32] [i32 537282649, i32 1981315242]], [9 x [2 x i32]] [[2 x i32] [i32 -1, i32 1981315242], [2 x i32] [i32 537282649, i32 1], [2 x i32] [i32 -1478283506, i32 -8], [2 x i32] [i32 -7, i32 -6], [2 x i32] [i32 1, i32 4], [2 x i32] [i32 -1325411151, i32 -1], [2 x i32] [i32 -1325411151, i32 4], [2 x i32] [i32 1, i32 -6], [2 x i32] [i32 -7, i32 -8]], [9 x [2 x i32]] [[2 x i32] [i32 -1478283506, i32 1], [2 x i32] [i32 537282649, i32 1981315242], [2 x i32] [i32 -1, i32 1981315242], [2 x i32] [i32 537282649, i32 1], [2 x i32] [i32 -1478283506, i32 -8], [2 x i32] [i32 -7, i32 -6], [2 x i32] [i32 1, i32 4], [2 x i32] [i32 -1325411151, i32 -1], [2 x i32] [i32 -1325411151, i32 4]], [9 x [2 x i32]] [[2 x i32] [i32 1, i32 -6], [2 x i32] [i32 -7, i32 -8], [2 x i32] [i32 -1478283506, i32 1], [2 x i32] [i32 537282649, i32 1981315242], [2 x i32] [i32 -1, i32 1981315242], [2 x i32] [i32 537282649, i32 1], [2 x i32] [i32 -1478283506, i32 -8], [2 x i32] [i32 -7, i32 -6], [2 x i32] [i32 1, i32 4]], [9 x [2 x i32]] [[2 x i32] [i32 -1325411151, i32 -1], [2 x i32] [i32 -1325411151, i32 4], [2 x i32] [i32 1, i32 -6], [2 x i32] [i32 -7, i32 -8], [2 x i32] [i32 -1478283506, i32 1], [2 x i32] [i32 537282649, i32 1981315242], [2 x i32] [i32 -1, i32 1981315242], [2 x i32] [i32 537282649, i32 1], [2 x i32] [i32 -1325411151, i32 -613568077]], [9 x [2 x i32]] [[2 x i32] [i32 1, i32 1981315242], [2 x i32] [i32 -1478283506, i32 -1], [2 x i32] [i32 -1, i32 7], [2 x i32] [i32 -1, i32 -1], [2 x i32] [i32 -1478283506, i32 1981315242], [2 x i32] [i32 1, i32 -613568077], [2 x i32] [i32 -1325411151, i32 -6], [2 x i32] [i32 -1, i32 2], [2 x i32] [i32 0, i32 2]], [9 x [2 x i32]] [[2 x i32] [i32 -1, i32 -6], [2 x i32] [i32 -1325411151, i32 -613568077], [2 x i32] [i32 1, i32 1981315242], [2 x i32] [i32 -1478283506, i32 -1], [2 x i32] [i32 -1, i32 7], [2 x i32] [i32 -1, i32 -1], [2 x i32] [i32 -1478283506, i32 1981315242], [2 x i32] [i32 1, i32 -613568077], [2 x i32] [i32 -1325411151, i32 -6]], [9 x [2 x i32]] [[2 x i32] [i32 -1, i32 2], [2 x i32] [i32 0, i32 2], [2 x i32] [i32 -1, i32 -6], [2 x i32] [i32 -1325411151, i32 -613568077], [2 x i32] [i32 1, i32 1981315242], [2 x i32] [i32 -1478283506, i32 -1], [2 x i32] [i32 -1, i32 7], [2 x i32] [i32 -1, i32 -1], [2 x i32] [i32 -1478283506, i32 1981315242]]], align 16
@.str.22 = private unnamed_addr constant [15 x i8] c"g_274[i][j][k]\00", align 1
@g_279 = internal global i64 1, align 8
@.str.23 = private unnamed_addr constant [6 x i8] c"g_279\00", align 1
@g_295 = internal global %union.U0 zeroinitializer, align 2
@.str.24 = private unnamed_addr constant [9 x i8] c"g_295.f0\00", align 1
@g_311 = internal global i8 0, align 1
@.str.25 = private unnamed_addr constant [6 x i8] c"g_311\00", align 1
@g_338 = internal global i32 -3, align 4
@.str.26 = private unnamed_addr constant [6 x i8] c"g_338\00", align 1
@g_467 = internal global i32 3, align 4
@.str.27 = private unnamed_addr constant [6 x i8] c"g_467\00", align 1
@g_592 = internal global i8 -2, align 1
@.str.28 = private unnamed_addr constant [6 x i8] c"g_592\00", align 1
@g_603 = internal global [9 x i32] [i32 1628891109, i32 1628891109, i32 1628891109, i32 1628891109, i32 1628891109, i32 1628891109, i32 1628891109, i32 1628891109, i32 1628891109], align 16
@.str.29 = private unnamed_addr constant [9 x i8] c"g_603[i]\00", align 1
@.str.30 = private unnamed_addr constant [14 x i8] c"index = [%d]\0A\00", align 1
@g_608 = internal global i8 1, align 1
@.str.31 = private unnamed_addr constant [6 x i8] c"g_608\00", align 1
@g_675 = internal global i64 -10, align 8
@.str.32 = private unnamed_addr constant [6 x i8] c"g_675\00", align 1
@g_740 = internal global i64 -9, align 8
@.str.33 = private unnamed_addr constant [6 x i8] c"g_740\00", align 1
@g_744 = internal global [6 x i64] zeroinitializer, align 16
@.str.34 = private unnamed_addr constant [9 x i8] c"g_744[i]\00", align 1
@g_934 = internal global i32 -1485437050, align 4
@.str.35 = private unnamed_addr constant [6 x i8] c"g_934\00", align 1
@g_948 = internal global %union.U0 { i16 -6155 }, align 2
@.str.36 = private unnamed_addr constant [9 x i8] c"g_948.f0\00", align 1
@g_1177 = internal global %union.U0 { i16 1 }, align 2
@.str.37 = private unnamed_addr constant [10 x i8] c"g_1177.f0\00", align 1
@g_1180 = internal global %union.U0 { i16 -20391 }, align 2
@.str.38 = private unnamed_addr constant [10 x i8] c"g_1180.f0\00", align 1
@g_1230 = internal constant i64 1643076889345534326, align 8
@.str.39 = private unnamed_addr constant [7 x i8] c"g_1230\00", align 1
@g_1270 = internal global [7 x i8] c"\93\93\93\93\93\93\93", align 1
@.str.40 = private unnamed_addr constant [10 x i8] c"g_1270[i]\00", align 1
@g_1306 = internal global %union.U1 { i32 1 }, align 4
@.str.41 = private unnamed_addr constant [10 x i8] c"g_1306.f1\00", align 1
@g_1344 = internal global i32 6, align 4
@.str.42 = private unnamed_addr constant [7 x i8] c"g_1344\00", align 1
@g_1364 = internal global i64 -2946200129559401256, align 8
@.str.43 = private unnamed_addr constant [7 x i8] c"g_1364\00", align 1
@g_1455 = internal global i8 2, align 1
@.str.44 = private unnamed_addr constant [7 x i8] c"g_1455\00", align 1
@g_1650 = internal global i32 1346362405, align 4
@.str.45 = private unnamed_addr constant [7 x i8] c"g_1650\00", align 1
@g_1702 = internal global i32 536964565, align 4
@.str.46 = private unnamed_addr constant [7 x i8] c"g_1702\00", align 1
@crc32_context = internal global i32 -1, align 4
@crc32_tab = internal global [256 x i32] zeroinitializer, align 16
@g_1211 = internal global ptr @g_934, align 8
@g_266 = internal global ptr @g_267, align 8
@g_1107 = internal global ptr getelementptr (i8, ptr @g_1108, i64 32), align 8
@g_1712 = internal global ptr @g_1711, align 8
@g_1489 = internal global ptr @g_1490, align 8
@g_416 = internal global ptr getelementptr (i8, ptr @g_415, i64 48), align 8
@g_69 = internal global ptr @g_19, align 8
@g_1477 = internal global ptr @g_772, align 8
@g_1490 = internal global ptr getelementptr (i8, ptr @g_629, i64 40), align 8
@g_303 = internal global %union.U1 { i32 -1489399082 }, align 4
@g_415 = internal global [10 x ptr] [ptr @g_279, ptr @g_279, ptr @g_279, ptr @g_279, ptr @g_279, ptr @g_279, ptr @g_279, ptr @g_279, ptr @g_279, ptr @g_279], align 16
@g_772 = internal global ptr getelementptr (i8, ptr @g_603, i64 16), align 8
@g_629 = internal global [4 x [1 x [3 x ptr]]] [[1 x [3 x ptr]] [[3 x ptr] [ptr @g_581, ptr @g_581, ptr @g_581]], [1 x [3 x ptr]] [[3 x ptr] [ptr @g_581, ptr @g_581, ptr @g_581]], [1 x [3 x ptr]] [[3 x ptr] [ptr @g_581, ptr @g_581, ptr @g_581]], [1 x [3 x ptr]] [[3 x ptr] [ptr @g_581, ptr @g_581, ptr @g_581]]], align 16
@g_581 = internal global ptr null, align 8
@__const.func_8.l_1143 = private unnamed_addr constant [8 x i32] [i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1], align 16
@g_1108 = internal global [1 x [7 x ptr]] [[7 x ptr] [ptr @g_948, ptr @g_948, ptr @g_948, ptr @g_948, ptr @g_948, ptr @g_948, ptr @g_948]], align 16
@__const.func_8.l_1172 = private unnamed_addr constant [10 x [6 x ptr]] [[6 x ptr] [ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 24), ptr getelementptr (i8, ptr @g_1108, i64 48), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 16), ptr getelementptr (i8, ptr @g_1108, i64 8)], [6 x ptr] [ptr getelementptr (i8, ptr @g_1108, i64 32), ptr null, ptr getelementptr (i8, ptr @g_1108, i64 32), ptr null, ptr getelementptr (i8, ptr @g_1108, i64 16), ptr getelementptr (i8, ptr @g_1108, i64 32)], [6 x ptr] [ptr getelementptr (i8, ptr @g_1108, i64 40), ptr getelementptr (i8, ptr @g_1108, i64 24), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 24), ptr getelementptr (i8, ptr @g_1108, i64 40), ptr null], [6 x ptr] [ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 40), ptr getelementptr (i8, ptr @g_1108, i64 8), ptr getelementptr (i8, ptr @g_1108, i64 16), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 32)], [6 x ptr] [ptr getelementptr (i8, ptr @g_1108, i64 8), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 40), ptr getelementptr (i8, ptr @g_1108, i64 40), ptr getelementptr (i8, ptr @g_1108, i64 48), ptr getelementptr (i8, ptr @g_1108, i64 32)], [6 x ptr] [ptr null, ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 8), ptr getelementptr (i8, ptr @g_1108, i64 8), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr null], [6 x ptr] [ptr getelementptr (i8, ptr @g_1108, i64 48), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 16), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 32)], [6 x ptr] [ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 40), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 48), ptr null, ptr getelementptr (i8, ptr @g_1108, i64 8)], [6 x ptr] [ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 16), ptr getelementptr (i8, ptr @g_1108, i64 48), ptr getelementptr (i8, ptr @g_1108, i64 16), ptr getelementptr (i8, ptr @g_1108, i64 48), ptr getelementptr (i8, ptr @g_1108, i64 16)], [6 x ptr] [ptr getelementptr (i8, ptr @g_1108, i64 48), ptr getelementptr (i8, ptr @g_1108, i64 32), ptr getelementptr (i8, ptr @g_1108, i64 40), ptr getelementptr (i8, ptr @g_1108, i64 8), ptr getelementptr (i8, ptr @g_1108, i64 16), ptr getelementptr (i8, ptr @g_1108, i64 32)]], align 16
@g_271 = internal global ptr @g_272, align 8
@__const.func_8.l_1291 = private unnamed_addr constant [8 x i64] [i64 3, i64 3, i64 6, i64 3, i64 3, i64 6, i64 3, i64 3], align 16
@__const.func_8.l_1363 = private unnamed_addr constant [3 x [8 x [2 x i32]]] [[8 x [2 x i32]] [[2 x i32] [i32 0, i32 1012634975], [2 x i32] [i32 -1808528002, i32 -1], [2 x i32] [i32 1, i32 -2086670774], [2 x i32] [i32 1012634975, i32 -2086670774], [2 x i32] [i32 1, i32 -1], [2 x i32] [i32 -1808528002, i32 1012634975], [2 x i32] [i32 0, i32 -1], [2 x i32] [i32 1799962304, i32 -3]], [8 x [2 x i32]] [[2 x i32] [i32 1, i32 1], [2 x i32] [i32 -292725066, i32 -292725066], [2 x i32] [i32 5, i32 -1808528002], [2 x i32] [i32 2103414018, i32 506706780], [2 x i32] [i32 1, i32 0], [2 x i32] [i32 0, i32 1], [2 x i32] [i32 -1, i32 1], [2 x i32] [i32 -1, i32 1]], [8 x [2 x i32]] [[2 x i32] zeroinitializer, [2 x i32] [i32 1, i32 506706780], [2 x i32] [i32 2103414018, i32 -1808528002], [2 x i32] [i32 5, i32 -292725066], [2 x i32] [i32 -292725066, i32 1], [2 x i32] [i32 1, i32 -3], [2 x i32] [i32 1799962304, i32 -1], [2 x i32] [i32 0, i32 1012634975]]], align 16
@g_163 = internal global ptr @g_146, align 8
@g_470 = internal global ptr null, align 8
@__const.func_8.l_1138 = private unnamed_addr constant %union.U1 { i32 -1306268133 }, align 4
@__const.func_8.l_1179 = private unnamed_addr constant [6 x ptr] [ptr @g_1180, ptr @g_1180, ptr @g_1180, ptr @g_1180, ptr @g_1180, ptr @g_1180], align 16
@__const.func_8.l_1262 = private unnamed_addr constant [6 x ptr] [ptr @g_1211, ptr @g_1211, ptr @g_1211, ptr @g_1211, ptr @g_1211, ptr @g_1211], align 16
@g_924 = internal global [4 x [5 x ptr]] [[5 x ptr] [ptr @g_925, ptr @g_925, ptr @g_925, ptr @g_925, ptr @g_925], [5 x ptr] [ptr @g_925, ptr @g_925, ptr null, ptr null, ptr null], [5 x ptr] [ptr @g_925, ptr @g_925, ptr @g_925, ptr @g_925, ptr @g_925], [5 x ptr] [ptr @g_925, ptr @g_925, ptr null, ptr null, ptr null]], align 16
@g_925 = internal global ptr @g_19, align 8
@__const.func_8.l_1165 = private unnamed_addr constant [5 x [7 x [7 x ptr]]] [[7 x [7 x ptr]] [[7 x ptr] [ptr @g_934, ptr null, ptr @g_934, ptr null, ptr @g_338, ptr @g_934, ptr @g_338], [7 x ptr] [ptr @g_338, ptr null, ptr null, ptr @g_338, ptr @g_338, ptr @g_934, ptr null], [7 x ptr] [ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_934, ptr null, ptr @g_338, ptr @g_338], [7 x ptr] [ptr @g_338, ptr @g_338, ptr @g_338, ptr @g_934, ptr @g_934, ptr @g_338, ptr null], [7 x ptr] [ptr @g_338, ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_338], [7 x ptr] [ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_934], [7 x ptr] [ptr null, ptr @g_934, ptr @g_338, ptr @g_338, ptr @g_934, ptr null, ptr null]], [7 x [7 x ptr]] [[7 x ptr] [ptr @g_934, ptr @g_338, ptr @g_338, ptr @g_934, ptr null, ptr null, ptr null], [7 x ptr] [ptr @g_338, ptr null, ptr @g_338, ptr @g_934, ptr @g_338, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_338, ptr @g_338, ptr @g_934], [7 x ptr] [ptr @g_934, ptr @g_338, ptr @g_934, ptr null, ptr @g_934, ptr null, ptr @g_338], [7 x ptr] [ptr @g_338, ptr @g_338, ptr @g_338, ptr @g_338, ptr @g_934, ptr @g_338, ptr @g_338], [7 x ptr] [ptr @g_934, ptr @g_934, ptr @g_934, ptr @g_338, ptr @g_934, ptr null, ptr @g_934], [7 x ptr] [ptr null, ptr @g_934, ptr null, ptr @g_934, ptr null, ptr @g_338, ptr @g_934]], [7 x [7 x ptr]] [[7 x ptr] [ptr @g_934, ptr @g_338, ptr @g_934, ptr @g_934, ptr @g_338, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_338, ptr @g_934, ptr @g_338, ptr @g_338, ptr null, ptr null, ptr @g_934], [7 x ptr] [ptr @g_338, ptr @g_934, ptr @g_338, ptr @g_338, ptr @g_338, ptr null, ptr null], [7 x ptr] [ptr @g_934, ptr @g_934, ptr @g_934, ptr null, ptr null, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_338, ptr @g_338, ptr @g_934, ptr @g_934, ptr @g_338, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_934, ptr @g_934, ptr @g_338, ptr @g_934, ptr @g_934, ptr @g_338, ptr null], [7 x ptr] [ptr @g_934, ptr @g_934, ptr null, ptr @g_934, ptr @g_934, ptr @g_338, ptr @g_934]], [7 x [7 x ptr]] [[7 x ptr] [ptr @g_934, ptr @g_338, ptr null, ptr @g_934, ptr null, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_934, ptr @g_338, ptr @g_934, ptr null, ptr @g_934, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_338, ptr @g_338, ptr @g_934, ptr @g_338, ptr @g_338, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_338, ptr @g_338, ptr @g_934, ptr null, ptr @g_934, ptr @g_338, ptr @g_934], [7 x ptr] [ptr @g_934, ptr @g_338, ptr @g_338, ptr @g_338, ptr @g_934, ptr @g_338, ptr @g_338], [7 x ptr] [ptr @g_338, ptr null, ptr @g_934, ptr null, ptr @g_934, ptr null, ptr @g_338], [7 x ptr] [ptr @g_338, ptr @g_338, ptr null, ptr @g_338, ptr @g_338, ptr null, ptr @g_338]], [7 x [7 x ptr]] [[7 x ptr] [ptr @g_934, ptr @g_934, ptr @g_338, ptr @g_934, ptr @g_934, ptr @g_338, ptr @g_338], [7 x ptr] [ptr @g_934, ptr @g_934, ptr null, ptr @g_934, ptr @g_338, ptr @g_338, ptr @g_338], [7 x ptr] [ptr @g_338, ptr @g_338, ptr @g_338, ptr @g_934, ptr @g_338, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_934, ptr @g_338, ptr @g_934, ptr @g_338, ptr null, ptr @g_934, ptr null], [7 x ptr] [ptr null, ptr @g_338, ptr @g_338, ptr null, ptr @g_338, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_338, ptr @g_338, ptr @g_338, ptr @g_338, ptr @g_934, ptr @g_934, ptr @g_934], [7 x ptr] [ptr @g_934, ptr @g_934, ptr @g_338, ptr null, ptr @g_934, ptr @g_338, ptr @g_934]]], align 16
@g_73 = internal global ptr @g_69, align 8
@g_414 = internal global ptr getelementptr (i8, ptr @g_415, i64 56), align 8
@g_737 = internal global ptr @g_738, align 8
@g_1241 = internal global ptr @g_303, align 8
@g_905 = internal constant ptr @g_69, align 8
@g_272 = internal global ptr @g_192, align 8
@g_738 = internal global ptr @g_739, align 8
@g_739 = internal constant ptr @g_740, align 8
@g_267 = internal global ptr @g_256, align 8
@g_1711 = internal global ptr getelementptr (i8, ptr @g_603, i64 20), align 8
@.str.47 = private unnamed_addr constant [36 x i8] c"...checksum after hashing %s : %lX\0A\00", align 1
@.str.48 = private unnamed_addr constant [15 x i8] c"checksum = %X\0A\00", align 1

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
  %20 = call signext i16 @func_1()
  %21 = load i32, ptr @g_13, align 4
  %22 = sext i32 %21 to i64
  %23 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %22, ptr noundef @.str.1, i32 noundef %23)
  store i32 0, ptr %6, align 4
  br label %24

24:                                               ; preds = %64, %19
  %25 = load i32, ptr %6, align 4
  %26 = icmp slt i32 %25, 10
  br i1 %26, label %27, label %67

27:                                               ; preds = %24
  store i32 0, ptr %7, align 4
  br label %28

28:                                               ; preds = %60, %27
  %29 = load i32, ptr %7, align 4
  %30 = icmp slt i32 %29, 1
  br i1 %30, label %31, label %63

31:                                               ; preds = %28
  store i32 0, ptr %8, align 4
  br label %32

32:                                               ; preds = %56, %31
  %33 = load i32, ptr %8, align 4
  %34 = icmp slt i32 %33, 5
  br i1 %34, label %35, label %59

35:                                               ; preds = %32
  %36 = load i32, ptr %6, align 4
  %37 = sext i32 %36 to i64
  %38 = getelementptr inbounds [10 x [1 x [5 x i32]]], ptr @g_18, i64 0, i64 %37
  %39 = load i32, ptr %7, align 4
  %40 = sext i32 %39 to i64
  %41 = getelementptr inbounds [1 x [5 x i32]], ptr %38, i64 0, i64 %40
  %42 = load i32, ptr %8, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds [5 x i32], ptr %41, i64 0, i64 %43
  %45 = load volatile i32, ptr %44, align 4
  %46 = sext i32 %45 to i64
  %47 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %46, ptr noundef @.str.2, i32 noundef %47)
  %48 = load i32, ptr %9, align 4
  %49 = icmp ne i32 %48, 0
  br i1 %49, label %50, label %55

50:                                               ; preds = %35
  %51 = load i32, ptr %6, align 4
  %52 = load i32, ptr %7, align 4
  %53 = load i32, ptr %8, align 4
  %54 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %51, i32 noundef %52, i32 noundef %53)
  br label %55

55:                                               ; preds = %50, %35
  br label %56

56:                                               ; preds = %55
  %57 = load i32, ptr %8, align 4
  %58 = add nsw i32 %57, 1
  store i32 %58, ptr %8, align 4
  br label %32, !llvm.loop !6

59:                                               ; preds = %32
  br label %60

60:                                               ; preds = %59
  %61 = load i32, ptr %7, align 4
  %62 = add nsw i32 %61, 1
  store i32 %62, ptr %7, align 4
  br label %28, !llvm.loop !8

63:                                               ; preds = %28
  br label %64

64:                                               ; preds = %63
  %65 = load i32, ptr %6, align 4
  %66 = add nsw i32 %65, 1
  store i32 %66, ptr %6, align 4
  br label %24, !llvm.loop !9

67:                                               ; preds = %24
  %68 = load i32, ptr @g_19, align 4
  %69 = sext i32 %68 to i64
  %70 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %69, ptr noundef @.str.4, i32 noundef %70)
  %71 = load volatile i32, ptr @g_22, align 4
  %72 = sext i32 %71 to i64
  %73 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %72, ptr noundef @.str.5, i32 noundef %73)
  %74 = load volatile i32, ptr @g_23, align 4
  %75 = sext i32 %74 to i64
  %76 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %75, ptr noundef @.str.6, i32 noundef %76)
  %77 = load volatile i32, ptr @g_24, align 4
  %78 = sext i32 %77 to i64
  %79 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %78, ptr noundef @.str.7, i32 noundef %79)
  %80 = load volatile i32, ptr @g_25, align 4
  %81 = sext i32 %80 to i64
  %82 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %81, ptr noundef @.str.8, i32 noundef %82)
  %83 = load i32, ptr @g_26, align 4
  %84 = sext i32 %83 to i64
  %85 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %84, ptr noundef @.str.9, i32 noundef %85)
  %86 = load i16, ptr @g_48, align 2
  %87 = zext i16 %86 to i64
  %88 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %87, ptr noundef @.str.10, i32 noundef %88)
  %89 = load i16, ptr @g_65, align 2
  %90 = zext i16 %89 to i64
  %91 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %90, ptr noundef @.str.11, i32 noundef %91)
  store i32 0, ptr %6, align 4
  br label %92

92:                                               ; preds = %131, %67
  %93 = load i32, ptr %6, align 4
  %94 = icmp slt i32 %93, 10
  br i1 %94, label %95, label %134

95:                                               ; preds = %92
  store i32 0, ptr %7, align 4
  br label %96

96:                                               ; preds = %127, %95
  %97 = load i32, ptr %7, align 4
  %98 = icmp slt i32 %97, 5
  br i1 %98, label %99, label %130

99:                                               ; preds = %96
  store i32 0, ptr %8, align 4
  br label %100

100:                                              ; preds = %123, %99
  %101 = load i32, ptr %8, align 4
  %102 = icmp slt i32 %101, 5
  br i1 %102, label %103, label %126

103:                                              ; preds = %100
  %104 = load i32, ptr %6, align 4
  %105 = sext i32 %104 to i64
  %106 = getelementptr inbounds [10 x [5 x [5 x i64]]], ptr @g_78, i64 0, i64 %105
  %107 = load i32, ptr %7, align 4
  %108 = sext i32 %107 to i64
  %109 = getelementptr inbounds [5 x [5 x i64]], ptr %106, i64 0, i64 %108
  %110 = load i32, ptr %8, align 4
  %111 = sext i32 %110 to i64
  %112 = getelementptr inbounds [5 x i64], ptr %109, i64 0, i64 %111
  %113 = load i64, ptr %112, align 8
  %114 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %113, ptr noundef @.str.12, i32 noundef %114)
  %115 = load i32, ptr %9, align 4
  %116 = icmp ne i32 %115, 0
  br i1 %116, label %117, label %122

117:                                              ; preds = %103
  %118 = load i32, ptr %6, align 4
  %119 = load i32, ptr %7, align 4
  %120 = load i32, ptr %8, align 4
  %121 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %118, i32 noundef %119, i32 noundef %120)
  br label %122

122:                                              ; preds = %117, %103
  br label %123

123:                                              ; preds = %122
  %124 = load i32, ptr %8, align 4
  %125 = add nsw i32 %124, 1
  store i32 %125, ptr %8, align 4
  br label %100, !llvm.loop !10

126:                                              ; preds = %100
  br label %127

127:                                              ; preds = %126
  %128 = load i32, ptr %7, align 4
  %129 = add nsw i32 %128, 1
  store i32 %129, ptr %7, align 4
  br label %96, !llvm.loop !11

130:                                              ; preds = %96
  br label %131

131:                                              ; preds = %130
  %132 = load i32, ptr %6, align 4
  %133 = add nsw i32 %132, 1
  store i32 %133, ptr %6, align 4
  br label %92, !llvm.loop !12

134:                                              ; preds = %92
  %135 = load i8, ptr @g_81, align 1
  %136 = zext i8 %135 to i64
  %137 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %136, ptr noundef @.str.13, i32 noundef %137)
  %138 = load i32, ptr @g_86, align 4
  %139 = sext i32 %138 to i64
  %140 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %139, ptr noundef @.str.14, i32 noundef %140)
  %141 = load i8, ptr @g_138, align 1
  %142 = zext i8 %141 to i64
  %143 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %142, ptr noundef @.str.15, i32 noundef %143)
  %144 = load i16, ptr @g_140, align 2
  %145 = sext i16 %144 to i64
  %146 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %145, ptr noundef @.str.16, i32 noundef %146)
  %147 = load i64, ptr @g_142, align 8
  %148 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %147, ptr noundef @.str.17, i32 noundef %148)
  %149 = load i8, ptr @g_146, align 1
  %150 = sext i8 %149 to i64
  %151 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %150, ptr noundef @.str.18, i32 noundef %151)
  %152 = load i64, ptr @g_191, align 8
  %153 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %152, ptr noundef @.str.19, i32 noundef %153)
  %154 = load i16, ptr @g_192, align 2
  %155 = zext i16 %154 to i64
  %156 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %155, ptr noundef @.str.20, i32 noundef %156)
  %157 = load i16, ptr @g_256, align 2
  %158 = zext i16 %157 to i64
  %159 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %158, ptr noundef @.str.21, i32 noundef %159)
  store i32 0, ptr %6, align 4
  br label %160

160:                                              ; preds = %200, %134
  %161 = load i32, ptr %6, align 4
  %162 = icmp slt i32 %161, 10
  br i1 %162, label %163, label %203

163:                                              ; preds = %160
  store i32 0, ptr %7, align 4
  br label %164

164:                                              ; preds = %196, %163
  %165 = load i32, ptr %7, align 4
  %166 = icmp slt i32 %165, 9
  br i1 %166, label %167, label %199

167:                                              ; preds = %164
  store i32 0, ptr %8, align 4
  br label %168

168:                                              ; preds = %192, %167
  %169 = load i32, ptr %8, align 4
  %170 = icmp slt i32 %169, 2
  br i1 %170, label %171, label %195

171:                                              ; preds = %168
  %172 = load i32, ptr %6, align 4
  %173 = sext i32 %172 to i64
  %174 = getelementptr inbounds [10 x [9 x [2 x i32]]], ptr @g_274, i64 0, i64 %173
  %175 = load i32, ptr %7, align 4
  %176 = sext i32 %175 to i64
  %177 = getelementptr inbounds [9 x [2 x i32]], ptr %174, i64 0, i64 %176
  %178 = load i32, ptr %8, align 4
  %179 = sext i32 %178 to i64
  %180 = getelementptr inbounds [2 x i32], ptr %177, i64 0, i64 %179
  %181 = load i32, ptr %180, align 4
  %182 = sext i32 %181 to i64
  %183 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %182, ptr noundef @.str.22, i32 noundef %183)
  %184 = load i32, ptr %9, align 4
  %185 = icmp ne i32 %184, 0
  br i1 %185, label %186, label %191

186:                                              ; preds = %171
  %187 = load i32, ptr %6, align 4
  %188 = load i32, ptr %7, align 4
  %189 = load i32, ptr %8, align 4
  %190 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %187, i32 noundef %188, i32 noundef %189)
  br label %191

191:                                              ; preds = %186, %171
  br label %192

192:                                              ; preds = %191
  %193 = load i32, ptr %8, align 4
  %194 = add nsw i32 %193, 1
  store i32 %194, ptr %8, align 4
  br label %168, !llvm.loop !13

195:                                              ; preds = %168
  br label %196

196:                                              ; preds = %195
  %197 = load i32, ptr %7, align 4
  %198 = add nsw i32 %197, 1
  store i32 %198, ptr %7, align 4
  br label %164, !llvm.loop !14

199:                                              ; preds = %164
  br label %200

200:                                              ; preds = %199
  %201 = load i32, ptr %6, align 4
  %202 = add nsw i32 %201, 1
  store i32 %202, ptr %6, align 4
  br label %160, !llvm.loop !15

203:                                              ; preds = %160
  %204 = load i64, ptr @g_279, align 8
  %205 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %204, ptr noundef @.str.23, i32 noundef %205)
  %206 = load volatile i16, ptr @g_295, align 2
  %207 = zext i16 %206 to i64
  %208 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %207, ptr noundef @.str.24, i32 noundef %208)
  %209 = load i8, ptr @g_311, align 1
  %210 = sext i8 %209 to i64
  %211 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %210, ptr noundef @.str.25, i32 noundef %211)
  %212 = load i32, ptr @g_338, align 4
  %213 = zext i32 %212 to i64
  %214 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %213, ptr noundef @.str.26, i32 noundef %214)
  %215 = load i32, ptr @g_467, align 4
  %216 = sext i32 %215 to i64
  %217 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %216, ptr noundef @.str.27, i32 noundef %217)
  %218 = load volatile i8, ptr @g_592, align 1
  %219 = sext i8 %218 to i64
  %220 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %219, ptr noundef @.str.28, i32 noundef %220)
  store i32 0, ptr %6, align 4
  br label %221

221:                                              ; preds = %237, %203
  %222 = load i32, ptr %6, align 4
  %223 = icmp slt i32 %222, 9
  br i1 %223, label %224, label %240

224:                                              ; preds = %221
  %225 = load i32, ptr %6, align 4
  %226 = sext i32 %225 to i64
  %227 = getelementptr inbounds [9 x i32], ptr @g_603, i64 0, i64 %226
  %228 = load i32, ptr %227, align 4
  %229 = sext i32 %228 to i64
  %230 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %229, ptr noundef @.str.29, i32 noundef %230)
  %231 = load i32, ptr %9, align 4
  %232 = icmp ne i32 %231, 0
  br i1 %232, label %233, label %236

233:                                              ; preds = %224
  %234 = load i32, ptr %6, align 4
  %235 = call i32 (ptr, ...) @printf(ptr noundef @.str.30, i32 noundef %234)
  br label %236

236:                                              ; preds = %233, %224
  br label %237

237:                                              ; preds = %236
  %238 = load i32, ptr %6, align 4
  %239 = add nsw i32 %238, 1
  store i32 %239, ptr %6, align 4
  br label %221, !llvm.loop !16

240:                                              ; preds = %221
  %241 = load volatile i8, ptr @g_608, align 1
  %242 = zext i8 %241 to i64
  %243 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %242, ptr noundef @.str.31, i32 noundef %243)
  %244 = load i64, ptr @g_675, align 8
  %245 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %244, ptr noundef @.str.32, i32 noundef %245)
  %246 = load volatile i64, ptr @g_740, align 8
  %247 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %246, ptr noundef @.str.33, i32 noundef %247)
  store i32 0, ptr %6, align 4
  br label %248

248:                                              ; preds = %263, %240
  %249 = load i32, ptr %6, align 4
  %250 = icmp slt i32 %249, 6
  br i1 %250, label %251, label %266

251:                                              ; preds = %248
  %252 = load i32, ptr %6, align 4
  %253 = sext i32 %252 to i64
  %254 = getelementptr inbounds [6 x i64], ptr @g_744, i64 0, i64 %253
  %255 = load i64, ptr %254, align 8
  %256 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %255, ptr noundef @.str.34, i32 noundef %256)
  %257 = load i32, ptr %9, align 4
  %258 = icmp ne i32 %257, 0
  br i1 %258, label %259, label %262

259:                                              ; preds = %251
  %260 = load i32, ptr %6, align 4
  %261 = call i32 (ptr, ...) @printf(ptr noundef @.str.30, i32 noundef %260)
  br label %262

262:                                              ; preds = %259, %251
  br label %263

263:                                              ; preds = %262
  %264 = load i32, ptr %6, align 4
  %265 = add nsw i32 %264, 1
  store i32 %265, ptr %6, align 4
  br label %248, !llvm.loop !17

266:                                              ; preds = %248
  %267 = load i32, ptr @g_934, align 4
  %268 = zext i32 %267 to i64
  %269 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %268, ptr noundef @.str.35, i32 noundef %269)
  %270 = load i16, ptr @g_948, align 2
  %271 = zext i16 %270 to i64
  %272 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %271, ptr noundef @.str.36, i32 noundef %272)
  %273 = load i16, ptr @g_1177, align 2
  %274 = zext i16 %273 to i64
  %275 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %274, ptr noundef @.str.37, i32 noundef %275)
  %276 = load i16, ptr @g_1180, align 2
  %277 = zext i16 %276 to i64
  %278 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %277, ptr noundef @.str.38, i32 noundef %278)
  %279 = load volatile i64, ptr @g_1230, align 8
  %280 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %279, ptr noundef @.str.39, i32 noundef %280)
  store i32 0, ptr %6, align 4
  br label %281

281:                                              ; preds = %297, %266
  %282 = load i32, ptr %6, align 4
  %283 = icmp slt i32 %282, 7
  br i1 %283, label %284, label %300

284:                                              ; preds = %281
  %285 = load i32, ptr %6, align 4
  %286 = sext i32 %285 to i64
  %287 = getelementptr inbounds [7 x i8], ptr @g_1270, i64 0, i64 %286
  %288 = load volatile i8, ptr %287, align 1
  %289 = sext i8 %288 to i64
  %290 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %289, ptr noundef @.str.40, i32 noundef %290)
  %291 = load i32, ptr %9, align 4
  %292 = icmp ne i32 %291, 0
  br i1 %292, label %293, label %296

293:                                              ; preds = %284
  %294 = load i32, ptr %6, align 4
  %295 = call i32 (ptr, ...) @printf(ptr noundef @.str.30, i32 noundef %294)
  br label %296

296:                                              ; preds = %293, %284
  br label %297

297:                                              ; preds = %296
  %298 = load i32, ptr %6, align 4
  %299 = add nsw i32 %298, 1
  store i32 %299, ptr %6, align 4
  br label %281, !llvm.loop !18

300:                                              ; preds = %281
  %301 = load i32, ptr @g_1306, align 4
  %302 = zext i32 %301 to i64
  %303 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %302, ptr noundef @.str.41, i32 noundef %303)
  %304 = load volatile i32, ptr @g_1344, align 4
  %305 = zext i32 %304 to i64
  %306 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %305, ptr noundef @.str.42, i32 noundef %306)
  %307 = load i64, ptr @g_1364, align 8
  %308 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %307, ptr noundef @.str.43, i32 noundef %308)
  %309 = load volatile i8, ptr @g_1455, align 1
  %310 = zext i8 %309 to i64
  %311 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %310, ptr noundef @.str.44, i32 noundef %311)
  %312 = load i32, ptr @g_1650, align 4
  %313 = zext i32 %312 to i64
  %314 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %313, ptr noundef @.str.45, i32 noundef %314)
  %315 = load volatile i32, ptr @g_1702, align 4
  %316 = sext i32 %315 to i64
  %317 = load i32, ptr %9, align 4
  call void @transparent_crc(i64 noundef %316, ptr noundef @.str.46, i32 noundef %317)
  %318 = load i32, ptr @crc32_context, align 4
  %319 = zext i32 %318 to i64
  %320 = xor i64 %319, 4294967295
  %321 = trunc i64 %320 to i32
  %322 = load i32, ptr %9, align 4
  call void @platform_main_end(i32 noundef %321, i32 noundef %322)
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
  br label %10, !llvm.loop !19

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
  br label %5, !llvm.loop !20

36:                                               ; preds = %5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @func_1() #0 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca i8, align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 5, ptr %1, align 4
  store ptr @g_13, ptr %2, align 8
  store i8 -124, ptr %3, align 1
  store ptr @g_140, ptr %4, align 8
  store ptr @g_603, ptr %5, align 8
  %6 = load i32, ptr %1, align 4
  %7 = trunc i32 %6 to i16
  %8 = load ptr, ptr %2, align 8
  %9 = call i32 @func_8(i16 noundef zeroext %7, ptr noundef %8)
  %10 = load ptr, ptr @g_1211, align 8
  %11 = load i32, ptr %10, align 4
  %12 = zext i32 %11 to i64
  %13 = load ptr, ptr @g_266, align 8
  %14 = load ptr, ptr %13, align 8
  %15 = load i16, ptr %14, align 2
  %16 = load volatile ptr, ptr @g_1107, align 8
  %17 = load ptr, ptr %16, align 8
  %18 = load ptr, ptr %2, align 8
  %19 = load i32, ptr %18, align 4
  %20 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef 2069540453, i32 noundef %19)
  %21 = icmp ne i32 %20, 0
  %22 = xor i1 %21, true
  %23 = zext i1 %22 to i32
  %24 = trunc i32 %23 to i16
  %25 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %15, i16 noundef zeroext %24)
  %26 = zext i16 %25 to i32
  %27 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext 1, i16 noundef signext -7919)
  %28 = load ptr, ptr %2, align 8
  %29 = load i32, ptr %28, align 4
  %30 = trunc i32 %29 to i16
  %31 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %30, i16 noundef zeroext -7)
  %32 = zext i16 %31 to i64
  %33 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %32, i64 noundef -2072343995709476781)
  %34 = trunc i64 %33 to i8
  store i8 %34, ptr %3, align 1
  %35 = sext i8 %34 to i32
  %36 = icmp ne i32 %26, %35
  %37 = zext i1 %36 to i32
  %38 = load ptr, ptr %4, align 8
  %39 = load i16, ptr %38, align 2
  %40 = sext i16 %39 to i32
  %41 = xor i32 %40, %37
  %42 = trunc i32 %41 to i16
  store i16 %42, ptr %38, align 2
  %43 = sext i16 %42 to i32
  %44 = load ptr, ptr %2, align 8
  %45 = load i32, ptr %44, align 4
  %46 = and i32 %43, %45
  %47 = xor i64 %12, 1467145368
  %48 = icmp sgt i64 %47, 16376
  %49 = zext i1 %48 to i32
  %50 = load ptr, ptr %2, align 8
  %51 = load i32, ptr %50, align 4
  %52 = sext i32 %51 to i64
  %53 = call ptr @func_43(i32 noundef %49, i64 noundef %52)
  %54 = load ptr, ptr %5, align 8
  %55 = load ptr, ptr %5, align 8
  %56 = load ptr, ptr %5, align 8
  %57 = load i32, ptr @g_1306, align 4
  %58 = call ptr @func_2(ptr noundef %53, ptr noundef %54, ptr noundef %55, i32 %57, ptr noundef %56)
  %59 = load volatile ptr, ptr @g_1712, align 8
  store ptr %58, ptr %59, align 8
  %60 = load ptr, ptr %2, align 8
  %61 = load i32, ptr %60, align 4
  %62 = trunc i32 %61 to i16
  ret i16 %62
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
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.47, ptr noundef %11, i64 noundef %14)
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
  %6 = call i32 (ptr, ...) @printf(ptr noundef @.str.48, i32 noundef %5)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @func_2(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca %union.U1, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca i64, align 8
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca ptr, align 8
  %22 = alloca ptr, align 8
  %23 = alloca ptr, align 8
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca [1 x i32], align 4
  %30 = alloca i32, align 4
  %31 = alloca i64, align 8
  %32 = alloca i32, align 4
  %33 = alloca i8, align 1
  %34 = alloca ptr, align 8
  %35 = alloca ptr, align 8
  %36 = alloca i32, align 4
  %37 = alloca [2 x [1 x i32]], align 4
  %38 = alloca i32, align 4
  %39 = alloca i32, align 4
  %40 = alloca ptr, align 8
  %41 = alloca ptr, align 8
  %42 = alloca ptr, align 8
  %43 = alloca ptr, align 8
  %44 = alloca i32, align 4
  %45 = alloca i16, align 2
  %46 = alloca i8, align 1
  %47 = alloca [9 x i16], align 16
  %48 = alloca i16, align 2
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = getelementptr inbounds %union.U1, ptr %7, i32 0, i32 0
  store i32 %3, ptr %53, align 4
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store ptr %2, ptr %10, align 8
  store ptr %4, ptr %11, align 8
  store ptr @g_140, ptr %12, align 8
  store ptr @g_13, ptr %13, align 8
  store ptr @g_1489, ptr %14, align 8
  store i64 1, ptr %15, align 8
  store i32 -1090845170, ptr %16, align 4
  store i32 0, ptr %17, align 4
  store i32 -5, ptr %18, align 4
  store ptr @g_416, ptr %19, align 8
  store ptr %19, ptr %20, align 8
  store ptr %20, ptr %21, align 8
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 3), ptr %22, align 8
  store ptr null, ptr %23, align 8
  store i32 1, ptr %24, align 4
  store i32 -1243975930, ptr %25, align 4
  store i32 1, ptr %26, align 4
  store i32 643527635, ptr %27, align 4
  store i32 -844988668, ptr %28, align 4
  store i32 -1040397814, ptr %30, align 4
  store i64 -1, ptr %31, align 8
  store i32 0, ptr %32, align 4
  br label %54

54:                                               ; preds = %61, %5
  %55 = load i32, ptr %32, align 4
  %56 = icmp slt i32 %55, 1
  br i1 %56, label %57, label %64

57:                                               ; preds = %54
  %58 = load i32, ptr %32, align 4
  %59 = sext i32 %58 to i64
  %60 = getelementptr inbounds [1 x i32], ptr %29, i64 0, i64 %59
  store i32 2, ptr %60, align 4
  br label %61

61:                                               ; preds = %57
  %62 = load i32, ptr %32, align 4
  %63 = add nsw i32 %62, 1
  store i32 %63, ptr %32, align 4
  br label %54, !llvm.loop !21

64:                                               ; preds = %54
  %65 = load ptr, ptr %12, align 8
  %66 = load ptr, ptr %12, align 8
  %67 = icmp ne ptr %65, %66
  %68 = zext i1 %67 to i32
  %69 = load ptr, ptr @g_69, align 8
  %70 = load i32, ptr %69, align 4
  %71 = and i32 %70, %68
  store i32 %71, ptr %69, align 4
  %72 = load i32, ptr @g_19, align 4
  %73 = icmp ne i32 %72, 0
  br i1 %73, label %74, label %75

74:                                               ; preds = %64
  br label %76

75:                                               ; preds = %64
  br label %76

76:                                               ; preds = %75, %74
  store i32 2, ptr @g_1306, align 4
  br label %77

77:                                               ; preds = %82, %76
  %78 = load i32, ptr @g_1306, align 4
  %79 = icmp ult i32 %78, 6
  br i1 %79, label %80, label %85

80:                                               ; preds = %77
  %81 = load ptr, ptr %10, align 8
  store ptr %81, ptr %6, align 8
  br label %131

82:                                               ; No predecessors!
  %83 = load i32, ptr @g_1306, align 4
  %84 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %83, i32 noundef 9)
  store i32 %84, ptr @g_1306, align 4
  br label %77, !llvm.loop !22

85:                                               ; preds = %77
  %86 = load ptr, ptr %13, align 8
  %87 = load volatile ptr, ptr @g_1477, align 8
  store ptr %86, ptr %87, align 8
  store i64 -28, ptr @g_675, align 8
  br label %88

88:                                               ; preds = %125, %85
  %89 = load i64, ptr @g_675, align 8
  %90 = icmp ult i64 %89, 34
  br i1 %90, label %91, label %128

91:                                               ; preds = %88
  store i8 -9, ptr %33, align 1
  store ptr @g_1490, ptr %34, align 8
  store ptr %34, ptr %35, align 8
  store i32 -2115586952, ptr %36, align 4
  store i32 -1702599667, ptr %38, align 4
  store i32 -378405453, ptr %39, align 4
  store ptr @g_303, ptr %40, align 8
  store ptr %40, ptr %41, align 8
  store ptr %41, ptr %42, align 8
  store ptr %42, ptr %43, align 8
  store i32 0, ptr %44, align 4
  store i16 -7089, ptr %45, align 2
  store i8 -16, ptr %46, align 1
  store i16 -4545, ptr %48, align 2
  store i32 4, ptr %49, align 4
  store i32 -9, ptr %50, align 4
  store i32 0, ptr %51, align 4
  br label %92

92:                                               ; preds = %110, %91
  %93 = load i32, ptr %51, align 4
  %94 = icmp slt i32 %93, 2
  br i1 %94, label %95, label %113

95:                                               ; preds = %92
  store i32 0, ptr %52, align 4
  br label %96

96:                                               ; preds = %106, %95
  %97 = load i32, ptr %52, align 4
  %98 = icmp slt i32 %97, 1
  br i1 %98, label %99, label %109

99:                                               ; preds = %96
  %100 = load i32, ptr %51, align 4
  %101 = sext i32 %100 to i64
  %102 = getelementptr inbounds [2 x [1 x i32]], ptr %37, i64 0, i64 %101
  %103 = load i32, ptr %52, align 4
  %104 = sext i32 %103 to i64
  %105 = getelementptr inbounds [1 x i32], ptr %102, i64 0, i64 %104
  store i32 -866355954, ptr %105, align 4
  br label %106

106:                                              ; preds = %99
  %107 = load i32, ptr %52, align 4
  %108 = add nsw i32 %107, 1
  store i32 %108, ptr %52, align 4
  br label %96, !llvm.loop !23

109:                                              ; preds = %96
  br label %110

110:                                              ; preds = %109
  %111 = load i32, ptr %51, align 4
  %112 = add nsw i32 %111, 1
  store i32 %112, ptr %51, align 4
  br label %92, !llvm.loop !24

113:                                              ; preds = %92
  store i32 0, ptr %51, align 4
  br label %114

114:                                              ; preds = %121, %113
  %115 = load i32, ptr %51, align 4
  %116 = icmp slt i32 %115, 9
  br i1 %116, label %117, label %124

117:                                              ; preds = %114
  %118 = load i32, ptr %51, align 4
  %119 = sext i32 %118 to i64
  %120 = getelementptr inbounds [9 x i16], ptr %47, i64 0, i64 %119
  store i16 13198, ptr %120, align 2
  br label %121

121:                                              ; preds = %117
  %122 = load i32, ptr %51, align 4
  %123 = add nsw i32 %122, 1
  store i32 %123, ptr %51, align 4
  br label %114, !llvm.loop !25

124:                                              ; preds = %114
  br label %125

125:                                              ; preds = %124
  %126 = load i64, ptr @g_675, align 8
  %127 = add i64 %126, 1
  store i64 %127, ptr @g_675, align 8
  br label %88, !llvm.loop !26

128:                                              ; preds = %88
  %129 = load volatile ptr, ptr @g_1477, align 8
  %130 = load ptr, ptr %129, align 8
  store ptr %130, ptr %6, align 8
  br label %131

131:                                              ; preds = %128, %80
  %132 = load ptr, ptr %6, align 8
  ret ptr %132
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @func_8(i16 noundef zeroext %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i16, align 2
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca [7 x ptr], align 16
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca [8 x i32], align 16
  %13 = alloca i64, align 8
  %14 = alloca [10 x [6 x ptr]], align 16
  %15 = alloca i16, align 2
  %16 = alloca i8, align 1
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca [8 x i64], align 16
  %21 = alloca ptr, align 8
  %22 = alloca [3 x [8 x [2 x i32]]], align 16
  %23 = alloca ptr, align 8
  %24 = alloca ptr, align 8
  %25 = alloca [8 x ptr], align 16
  %26 = alloca i32, align 4
  %27 = alloca ptr, align 8
  %28 = alloca ptr, align 8
  %29 = alloca ptr, align 8
  %30 = alloca ptr, align 8
  %31 = alloca ptr, align 8
  %32 = alloca [6 x [1 x i32]], align 16
  %33 = alloca [7 x ptr], align 16
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i16, align 2
  %38 = alloca %union.U1, align 4
  %39 = alloca ptr, align 8
  %40 = alloca [9 x [10 x ptr]], align 16
  %41 = alloca [6 x ptr], align 16
  %42 = alloca ptr, align 8
  %43 = alloca [6 x ptr], align 16
  %44 = alloca ptr, align 8
  %45 = alloca ptr, align 8
  %46 = alloca i64, align 8
  %47 = alloca [5 x ptr], align 16
  %48 = alloca i32, align 4
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i32, align 4
  %55 = alloca i32, align 4
  %56 = alloca [5 x [10 x i8]], align 16
  %57 = alloca ptr, align 8
  %58 = alloca ptr, align 8
  %59 = alloca ptr, align 8
  %60 = alloca i32, align 4
  %61 = alloca i32, align 4
  %62 = alloca [5 x [7 x [7 x ptr]]], align 16
  %63 = alloca i32, align 4
  %64 = alloca ptr, align 8
  %65 = alloca ptr, align 8
  %66 = alloca ptr, align 8
  %67 = alloca [4 x [2 x [10 x ptr]]], align 16
  %68 = alloca [3 x ptr], align 16
  %69 = alloca [1 x [10 x ptr]], align 16
  %70 = alloca i32, align 4
  %71 = alloca [2 x i8], align 1
  %72 = alloca ptr, align 8
  %73 = alloca ptr, align 8
  %74 = alloca [9 x [5 x [5 x ptr]]], align 16
  %75 = alloca ptr, align 8
  %76 = alloca i32, align 4
  %77 = alloca i32, align 4
  %78 = alloca i32, align 4
  store i16 %0, ptr %4, align 2
  store ptr %1, ptr %5, align 8
  store i8 -84, ptr %6, align 1
  store i32 1824166877, ptr %7, align 4
  store ptr null, ptr %8, align 8
  %79 = getelementptr inbounds [7 x ptr], ptr %9, i64 0, i64 0
  store ptr %8, ptr %79, align 8
  %80 = getelementptr inbounds ptr, ptr %79, i64 1
  store ptr %8, ptr %80, align 8
  %81 = getelementptr inbounds ptr, ptr %80, i64 1
  store ptr null, ptr %81, align 8
  %82 = getelementptr inbounds ptr, ptr %81, i64 1
  store ptr %8, ptr %82, align 8
  %83 = getelementptr inbounds ptr, ptr %82, i64 1
  store ptr %8, ptr %83, align 8
  %84 = getelementptr inbounds ptr, ptr %83, i64 1
  store ptr null, ptr %84, align 8
  %85 = getelementptr inbounds ptr, ptr %84, i64 1
  store ptr %8, ptr %85, align 8
  store i32 242824586, ptr %10, align 4
  store i32 -9, ptr %11, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %12, ptr align 16 @__const.func_8.l_1143, i64 32, i1 false)
  store i64 6, ptr %13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %14, ptr align 16 @__const.func_8.l_1172, i64 480, i1 false)
  store i16 3617, ptr %15, align 2
  store i8 -1, ptr %16, align 1
  store ptr @g_271, ptr %17, align 8
  store ptr %17, ptr %18, align 8
  store ptr %18, ptr %19, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %20, ptr align 16 @__const.func_8.l_1291, i64 64, i1 false)
  store ptr @g_303, ptr %21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %22, ptr align 16 @__const.func_8.l_1363, i64 192, i1 false)
  store ptr @g_163, ptr %23, align 8
  store ptr %23, ptr %24, align 8
  store i32 560817472, ptr %26, align 4
  store ptr null, ptr %27, align 8
  store ptr %27, ptr %28, align 8
  store ptr %28, ptr %29, align 8
  store ptr getelementptr inbounds ([5 x i64], ptr getelementptr inbounds ([10 x [5 x [5 x i64]]], ptr @g_78, i64 0, i64 3), i64 0, i64 4), ptr %30, align 8
  store ptr @g_338, ptr %31, align 8
  call void @llvm.memset.p0.i64(ptr align 16 %33, i8 0, i64 56, i1 false)
  store i32 0, ptr %34, align 4
  br label %86

86:                                               ; preds = %93, %2
  %87 = load i32, ptr %34, align 4
  %88 = icmp slt i32 %87, 8
  br i1 %88, label %89, label %96

89:                                               ; preds = %86
  %90 = load i32, ptr %34, align 4
  %91 = sext i32 %90 to i64
  %92 = getelementptr inbounds [8 x ptr], ptr %25, i64 0, i64 %91
  store ptr @g_470, ptr %92, align 8
  br label %93

93:                                               ; preds = %89
  %94 = load i32, ptr %34, align 4
  %95 = add nsw i32 %94, 1
  store i32 %95, ptr %34, align 4
  br label %86, !llvm.loop !27

96:                                               ; preds = %86
  store i32 0, ptr %34, align 4
  br label %97

97:                                               ; preds = %115, %96
  %98 = load i32, ptr %34, align 4
  %99 = icmp slt i32 %98, 6
  br i1 %99, label %100, label %118

100:                                              ; preds = %97
  store i32 0, ptr %35, align 4
  br label %101

101:                                              ; preds = %111, %100
  %102 = load i32, ptr %35, align 4
  %103 = icmp slt i32 %102, 1
  br i1 %103, label %104, label %114

104:                                              ; preds = %101
  %105 = load i32, ptr %34, align 4
  %106 = sext i32 %105 to i64
  %107 = getelementptr inbounds [6 x [1 x i32]], ptr %32, i64 0, i64 %106
  %108 = load i32, ptr %35, align 4
  %109 = sext i32 %108 to i64
  %110 = getelementptr inbounds [1 x i32], ptr %107, i64 0, i64 %109
  store i32 -856326644, ptr %110, align 4
  br label %111

111:                                              ; preds = %104
  %112 = load i32, ptr %35, align 4
  %113 = add nsw i32 %112, 1
  store i32 %113, ptr %35, align 4
  br label %101, !llvm.loop !28

114:                                              ; preds = %101
  br label %115

115:                                              ; preds = %114
  %116 = load i32, ptr %34, align 4
  %117 = add nsw i32 %116, 1
  store i32 %117, ptr %34, align 4
  br label %97, !llvm.loop !29

118:                                              ; preds = %97
  %119 = load ptr, ptr %5, align 8
  store i32 0, ptr %119, align 4
  br i1 false, label %120, label %124

120:                                              ; preds = %118
  %121 = load ptr, ptr %5, align 8
  %122 = load i32, ptr %121, align 4
  %123 = load ptr, ptr %5, align 8
  store i32 %122, ptr %123, align 4
  br label %845

124:                                              ; preds = %118
  store i16 9816, ptr %37, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %38, ptr align 4 @__const.func_8.l_1138, i64 4, i1 false)
  store ptr @g_19, ptr %39, align 8
  %125 = getelementptr inbounds [9 x [10 x ptr]], ptr %40, i64 0, i64 0
  %126 = getelementptr inbounds [10 x ptr], ptr %125, i64 0, i64 0
  store ptr %7, ptr %126, align 8
  %127 = getelementptr inbounds ptr, ptr %126, i64 1
  store ptr %7, ptr %127, align 8
  %128 = getelementptr inbounds ptr, ptr %127, i64 1
  store ptr %7, ptr %128, align 8
  %129 = getelementptr inbounds ptr, ptr %128, i64 1
  store ptr %7, ptr %129, align 8
  %130 = getelementptr inbounds ptr, ptr %129, i64 1
  store ptr @g_19, ptr %130, align 8
  %131 = getelementptr inbounds ptr, ptr %130, i64 1
  store ptr @g_19, ptr %131, align 8
  %132 = getelementptr inbounds ptr, ptr %131, i64 1
  store ptr %7, ptr %132, align 8
  %133 = getelementptr inbounds ptr, ptr %132, i64 1
  store ptr @g_19, ptr %133, align 8
  %134 = getelementptr inbounds ptr, ptr %133, i64 1
  store ptr @g_26, ptr %134, align 8
  %135 = getelementptr inbounds ptr, ptr %134, i64 1
  store ptr @g_19, ptr %135, align 8
  %136 = getelementptr inbounds [10 x ptr], ptr %125, i64 1
  %137 = getelementptr inbounds [10 x ptr], ptr %136, i64 0, i64 0
  store ptr %7, ptr %137, align 8
  %138 = getelementptr inbounds ptr, ptr %137, i64 1
  store ptr @g_86, ptr %138, align 8
  %139 = getelementptr inbounds ptr, ptr %138, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %139, align 8
  %140 = getelementptr inbounds ptr, ptr %139, i64 1
  store ptr %7, ptr %140, align 8
  %141 = getelementptr inbounds ptr, ptr %140, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %141, align 8
  %142 = getelementptr inbounds ptr, ptr %141, i64 1
  store ptr @g_86, ptr %142, align 8
  %143 = getelementptr inbounds ptr, ptr %142, i64 1
  store ptr %7, ptr %143, align 8
  %144 = getelementptr inbounds ptr, ptr %143, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %144, align 8
  %145 = getelementptr inbounds ptr, ptr %144, i64 1
  store ptr %7, ptr %145, align 8
  %146 = getelementptr inbounds ptr, ptr %145, i64 1
  store ptr @g_19, ptr %146, align 8
  %147 = getelementptr inbounds [10 x ptr], ptr %136, i64 1
  %148 = getelementptr inbounds [10 x ptr], ptr %147, i64 0, i64 0
  store ptr @g_86, ptr %148, align 8
  %149 = getelementptr inbounds ptr, ptr %148, i64 1
  store ptr %7, ptr %149, align 8
  %150 = getelementptr inbounds ptr, ptr %149, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %150, align 8
  %151 = getelementptr inbounds ptr, ptr %150, i64 1
  store ptr %7, ptr %151, align 8
  %152 = getelementptr inbounds ptr, ptr %151, i64 1
  store ptr @g_19, ptr %152, align 8
  %153 = getelementptr inbounds ptr, ptr %152, i64 1
  store ptr @g_86, ptr %153, align 8
  %154 = getelementptr inbounds ptr, ptr %153, i64 1
  store ptr @g_86, ptr %154, align 8
  %155 = getelementptr inbounds ptr, ptr %154, i64 1
  store ptr @g_19, ptr %155, align 8
  %156 = getelementptr inbounds ptr, ptr %155, i64 1
  store ptr %7, ptr %156, align 8
  %157 = getelementptr inbounds ptr, ptr %156, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %157, align 8
  %158 = getelementptr inbounds [10 x ptr], ptr %147, i64 1
  %159 = getelementptr inbounds [10 x ptr], ptr %158, i64 0, i64 0
  store ptr %7, ptr %159, align 8
  %160 = getelementptr inbounds ptr, ptr %159, i64 1
  store ptr %7, ptr %160, align 8
  %161 = getelementptr inbounds ptr, ptr %160, i64 1
  store ptr %7, ptr %161, align 8
  %162 = getelementptr inbounds ptr, ptr %161, i64 1
  store ptr %7, ptr %162, align 8
  %163 = getelementptr inbounds ptr, ptr %162, i64 1
  store ptr @g_19, ptr %163, align 8
  %164 = getelementptr inbounds ptr, ptr %163, i64 1
  store ptr @g_19, ptr %164, align 8
  %165 = getelementptr inbounds ptr, ptr %164, i64 1
  store ptr %7, ptr %165, align 8
  %166 = getelementptr inbounds ptr, ptr %165, i64 1
  store ptr @g_19, ptr %166, align 8
  %167 = getelementptr inbounds ptr, ptr %166, i64 1
  store ptr @g_26, ptr %167, align 8
  %168 = getelementptr inbounds ptr, ptr %167, i64 1
  store ptr @g_19, ptr %168, align 8
  %169 = getelementptr inbounds [10 x ptr], ptr %158, i64 1
  %170 = getelementptr inbounds [10 x ptr], ptr %169, i64 0, i64 0
  store ptr %7, ptr %170, align 8
  %171 = getelementptr inbounds ptr, ptr %170, i64 1
  store ptr @g_86, ptr %171, align 8
  %172 = getelementptr inbounds ptr, ptr %171, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %172, align 8
  %173 = getelementptr inbounds ptr, ptr %172, i64 1
  store ptr %7, ptr %173, align 8
  %174 = getelementptr inbounds ptr, ptr %173, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %174, align 8
  %175 = getelementptr inbounds ptr, ptr %174, i64 1
  store ptr @g_86, ptr %175, align 8
  %176 = getelementptr inbounds ptr, ptr %175, i64 1
  store ptr %7, ptr %176, align 8
  %177 = getelementptr inbounds ptr, ptr %176, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %177, align 8
  %178 = getelementptr inbounds ptr, ptr %177, i64 1
  store ptr %7, ptr %178, align 8
  %179 = getelementptr inbounds ptr, ptr %178, i64 1
  store ptr @g_19, ptr %179, align 8
  %180 = getelementptr inbounds [10 x ptr], ptr %169, i64 1
  %181 = getelementptr inbounds [10 x ptr], ptr %180, i64 0, i64 0
  store ptr @g_86, ptr %181, align 8
  %182 = getelementptr inbounds ptr, ptr %181, i64 1
  store ptr %7, ptr %182, align 8
  %183 = getelementptr inbounds ptr, ptr %182, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %183, align 8
  %184 = getelementptr inbounds ptr, ptr %183, i64 1
  store ptr %7, ptr %184, align 8
  %185 = getelementptr inbounds ptr, ptr %184, i64 1
  store ptr @g_19, ptr %185, align 8
  %186 = getelementptr inbounds ptr, ptr %185, i64 1
  store ptr @g_86, ptr %186, align 8
  %187 = getelementptr inbounds ptr, ptr %186, i64 1
  store ptr @g_86, ptr %187, align 8
  %188 = getelementptr inbounds ptr, ptr %187, i64 1
  store ptr @g_19, ptr %188, align 8
  %189 = getelementptr inbounds ptr, ptr %188, i64 1
  store ptr %7, ptr %189, align 8
  %190 = getelementptr inbounds ptr, ptr %189, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %190, align 8
  %191 = getelementptr inbounds [10 x ptr], ptr %180, i64 1
  %192 = getelementptr inbounds [10 x ptr], ptr %191, i64 0, i64 0
  store ptr %7, ptr %192, align 8
  %193 = getelementptr inbounds ptr, ptr %192, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %193, align 8
  %194 = getelementptr inbounds ptr, ptr %193, i64 1
  store ptr @g_19, ptr %194, align 8
  %195 = getelementptr inbounds ptr, ptr %194, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %195, align 8
  %196 = getelementptr inbounds ptr, ptr %195, i64 1
  store ptr @g_13, ptr %196, align 8
  %197 = getelementptr inbounds ptr, ptr %196, i64 1
  store ptr @g_19, ptr %197, align 8
  %198 = getelementptr inbounds ptr, ptr %197, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %198, align 8
  %199 = getelementptr inbounds ptr, ptr %198, i64 1
  store ptr @g_13, ptr %199, align 8
  %200 = getelementptr inbounds ptr, ptr %199, i64 1
  store ptr @g_86, ptr %200, align 8
  %201 = getelementptr inbounds ptr, ptr %200, i64 1
  store ptr @g_13, ptr %201, align 8
  %202 = getelementptr inbounds [10 x ptr], ptr %191, i64 1
  %203 = getelementptr inbounds [10 x ptr], ptr %202, i64 0, i64 0
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %203, align 8
  %204 = getelementptr inbounds ptr, ptr %203, i64 1
  store ptr %7, ptr %204, align 8
  %205 = getelementptr inbounds ptr, ptr %204, i64 1
  store ptr %7, ptr %205, align 8
  %206 = getelementptr inbounds ptr, ptr %205, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %206, align 8
  %207 = getelementptr inbounds ptr, ptr %206, i64 1
  store ptr %7, ptr %207, align 8
  %208 = getelementptr inbounds ptr, ptr %207, i64 1
  store ptr %7, ptr %208, align 8
  %209 = getelementptr inbounds ptr, ptr %208, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %209, align 8
  %210 = getelementptr inbounds ptr, ptr %209, i64 1
  store ptr %7, ptr %210, align 8
  %211 = getelementptr inbounds ptr, ptr %210, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 1), ptr %211, align 8
  %212 = getelementptr inbounds ptr, ptr %211, i64 1
  store ptr @g_13, ptr %212, align 8
  %213 = getelementptr inbounds [10 x ptr], ptr %202, i64 1
  %214 = getelementptr inbounds [10 x ptr], ptr %213, i64 0, i64 0
  store ptr %7, ptr %214, align 8
  %215 = getelementptr inbounds ptr, ptr %214, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 6), ptr %215, align 8
  %216 = getelementptr inbounds ptr, ptr %215, i64 1
  store ptr %7, ptr %216, align 8
  %217 = getelementptr inbounds ptr, ptr %216, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 1), ptr %217, align 8
  %218 = getelementptr inbounds ptr, ptr %217, i64 1
  store ptr @g_13, ptr %218, align 8
  %219 = getelementptr inbounds ptr, ptr %218, i64 1
  store ptr %7, ptr %219, align 8
  %220 = getelementptr inbounds ptr, ptr %219, i64 1
  store ptr %7, ptr %220, align 8
  %221 = getelementptr inbounds ptr, ptr %220, i64 1
  store ptr @g_13, ptr %221, align 8
  %222 = getelementptr inbounds ptr, ptr %221, i64 1
  store ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 1), ptr %222, align 8
  %223 = getelementptr inbounds ptr, ptr %222, i64 1
  store ptr %7, ptr %223, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %41, ptr align 16 @__const.func_8.l_1179, i64 48, i1 false)
  %224 = getelementptr inbounds [6 x ptr], ptr %41, i64 0, i64 2
  store ptr %224, ptr %42, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %43, ptr align 16 @__const.func_8.l_1262, i64 48, i1 false)
  store ptr getelementptr inbounds ([3 x ptr], ptr @g_629, i64 0, i64 2), ptr %44, align 8
  store ptr null, ptr %45, align 8
  store i64 -1, ptr %46, align 8
  store i32 0, ptr %48, align 4
  br label %225

225:                                              ; preds = %232, %124
  %226 = load i32, ptr %48, align 4
  %227 = icmp slt i32 %226, 5
  br i1 %227, label %228, label %235

228:                                              ; preds = %225
  %229 = load i32, ptr %48, align 4
  %230 = sext i32 %229 to i64
  %231 = getelementptr inbounds [5 x ptr], ptr %47, i64 0, i64 %230
  store ptr null, ptr %231, align 8
  br label %232

232:                                              ; preds = %228
  %233 = load i32, ptr %48, align 4
  %234 = add nsw i32 %233, 1
  store i32 %234, ptr %48, align 4
  br label %225, !llvm.loop !30

235:                                              ; preds = %225
  store i16 0, ptr %4, align 2
  br label %236

236:                                              ; preds = %309, %235
  %237 = load i16, ptr %4, align 2
  %238 = zext i16 %237 to i32
  %239 = icmp sle i32 %238, 39
  br i1 %239, label %240, label %314

240:                                              ; preds = %236
  store i32 20, ptr @g_13, align 4
  br label %241

241:                                              ; preds = %305, %240
  %242 = load i32, ptr @g_13, align 4
  %243 = icmp sgt i32 %242, 16
  br i1 %243, label %244, label %308

244:                                              ; preds = %241
  store i32 158041496, ptr %50, align 4
  store i32 -5, ptr %51, align 4
  store i32 -13, ptr @g_19, align 4
  br label %245

245:                                              ; preds = %299, %244
  %246 = load i32, ptr @g_19, align 4
  %247 = icmp ne i32 %246, 17
  br i1 %247, label %248, label %302

248:                                              ; preds = %245
  store i32 -3, ptr %52, align 4
  store i32 0, ptr @g_26, align 4
  br label %249

249:                                              ; preds = %265, %248
  %250 = load i32, ptr @g_26, align 4
  %251 = icmp sle i32 %250, 0
  br i1 %251, label %252, label %268

252:                                              ; preds = %249
  %253 = load i32, ptr @g_26, align 4
  %254 = add nsw i32 %253, 8
  %255 = sext i32 %254 to i64
  %256 = getelementptr inbounds [10 x [1 x [5 x i32]]], ptr @g_18, i64 0, i64 %255
  %257 = load i32, ptr @g_26, align 4
  %258 = sext i32 %257 to i64
  %259 = getelementptr inbounds [1 x [5 x i32]], ptr %256, i64 0, i64 %258
  %260 = load i32, ptr @g_26, align 4
  %261 = add nsw i32 %260, 2
  %262 = sext i32 %261 to i64
  %263 = getelementptr inbounds [5 x i32], ptr %259, i64 0, i64 %262
  %264 = load volatile i32, ptr %263, align 4
  store i32 %264, ptr %3, align 4
  br label %976

265:                                              ; No predecessors!
  %266 = load i32, ptr @g_26, align 4
  %267 = add nsw i32 %266, 1
  store i32 %267, ptr @g_26, align 4
  br label %249, !llvm.loop !31

268:                                              ; preds = %249
  store i32 0, ptr @g_26, align 4
  br label %269

269:                                              ; preds = %295, %268
  %270 = load i32, ptr @g_26, align 4
  %271 = icmp ne i32 %270, -15
  br i1 %271, label %272, label %298

272:                                              ; preds = %269
  store ptr @g_48, ptr %57, align 8
  store ptr null, ptr %58, align 8
  store ptr getelementptr inbounds ([4 x [5 x ptr]], ptr @g_924, i64 0, i64 2, i64 2), ptr %59, align 8
  store i32 0, ptr %60, align 4
  br label %273

273:                                              ; preds = %291, %272
  %274 = load i32, ptr %60, align 4
  %275 = icmp slt i32 %274, 5
  br i1 %275, label %276, label %294

276:                                              ; preds = %273
  store i32 0, ptr %61, align 4
  br label %277

277:                                              ; preds = %287, %276
  %278 = load i32, ptr %61, align 4
  %279 = icmp slt i32 %278, 10
  br i1 %279, label %280, label %290

280:                                              ; preds = %277
  %281 = load i32, ptr %60, align 4
  %282 = sext i32 %281 to i64
  %283 = getelementptr inbounds [5 x [10 x i8]], ptr %56, i64 0, i64 %282
  %284 = load i32, ptr %61, align 4
  %285 = sext i32 %284 to i64
  %286 = getelementptr inbounds [10 x i8], ptr %283, i64 0, i64 %285
  store i8 21, ptr %286, align 1
  br label %287

287:                                              ; preds = %280
  %288 = load i32, ptr %61, align 4
  %289 = add nsw i32 %288, 1
  store i32 %289, ptr %61, align 4
  br label %277, !llvm.loop !32

290:                                              ; preds = %277
  br label %291

291:                                              ; preds = %290
  %292 = load i32, ptr %60, align 4
  %293 = add nsw i32 %292, 1
  store i32 %293, ptr %60, align 4
  br label %273, !llvm.loop !33

294:                                              ; preds = %273
  br label %295

295:                                              ; preds = %294
  %296 = load i32, ptr @g_26, align 4
  %297 = add nsw i32 %296, -1
  store i32 %297, ptr @g_26, align 4
  br label %269, !llvm.loop !34

298:                                              ; preds = %269
  br label %299

299:                                              ; preds = %298
  %300 = load i32, ptr @g_19, align 4
  %301 = add nsw i32 %300, 1
  store i32 %301, ptr @g_19, align 4
  br label %245, !llvm.loop !35

302:                                              ; preds = %245
  %303 = load i32, ptr %50, align 4
  %304 = load ptr, ptr @g_925, align 8
  store i32 %303, ptr %304, align 4
  br label %305

305:                                              ; preds = %302
  %306 = load i32, ptr @g_13, align 4
  %307 = add nsw i32 %306, -1
  store i32 %307, ptr @g_13, align 4
  br label %241, !llvm.loop !36

308:                                              ; preds = %241
  br label %309

309:                                              ; preds = %308
  %310 = load i16, ptr %4, align 2
  %311 = zext i16 %310 to i32
  %312 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %311, i32 noundef 1)
  %313 = trunc i32 %312 to i16
  store i16 %313, ptr %4, align 2
  br label %236, !llvm.loop !37

314:                                              ; preds = %236
  %315 = load i64, ptr %13, align 8
  %316 = add i64 %315, -1
  store i64 %316, ptr %13, align 8
  store i16 -20, ptr @g_303, align 4
  br label %317

317:                                              ; preds = %839, %314
  %318 = load i16, ptr @g_303, align 4
  %319 = sext i16 %318 to i32
  %320 = icmp slt i32 %319, -5
  br i1 %320, label %321, label %844

321:                                              ; preds = %317
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %62, ptr align 16 @__const.func_8.l_1165, i64 1960, i1 false)
  store i32 600977391, ptr %63, align 4
  store ptr getelementptr inbounds ([7 x ptr], ptr @g_1108, i64 0, i64 4), ptr %64, align 8
  %322 = getelementptr inbounds [10 x [6 x ptr]], ptr %14, i64 0, i64 8
  %323 = getelementptr inbounds [6 x ptr], ptr %322, i64 0, i64 2
  store ptr %323, ptr %65, align 8
  store ptr @g_1177, ptr %66, align 8
  %324 = getelementptr inbounds [4 x [2 x [10 x ptr]]], ptr %67, i64 0, i64 0
  %325 = getelementptr inbounds [2 x [10 x ptr]], ptr %324, i64 0, i64 0
  %326 = getelementptr inbounds [10 x ptr], ptr %325, i64 0, i64 0
  store ptr %66, ptr %326, align 8
  %327 = getelementptr inbounds ptr, ptr %326, i64 1
  store ptr %66, ptr %327, align 8
  %328 = getelementptr inbounds ptr, ptr %327, i64 1
  store ptr %66, ptr %328, align 8
  %329 = getelementptr inbounds ptr, ptr %328, i64 1
  store ptr %66, ptr %329, align 8
  %330 = getelementptr inbounds ptr, ptr %329, i64 1
  store ptr %66, ptr %330, align 8
  %331 = getelementptr inbounds ptr, ptr %330, i64 1
  store ptr %66, ptr %331, align 8
  %332 = getelementptr inbounds ptr, ptr %331, i64 1
  store ptr %66, ptr %332, align 8
  %333 = getelementptr inbounds ptr, ptr %332, i64 1
  store ptr %66, ptr %333, align 8
  %334 = getelementptr inbounds ptr, ptr %333, i64 1
  store ptr null, ptr %334, align 8
  %335 = getelementptr inbounds ptr, ptr %334, i64 1
  store ptr %66, ptr %335, align 8
  %336 = getelementptr inbounds [10 x ptr], ptr %325, i64 1
  %337 = getelementptr inbounds [10 x ptr], ptr %336, i64 0, i64 0
  store ptr %66, ptr %337, align 8
  %338 = getelementptr inbounds ptr, ptr %337, i64 1
  store ptr %66, ptr %338, align 8
  %339 = getelementptr inbounds ptr, ptr %338, i64 1
  store ptr null, ptr %339, align 8
  %340 = getelementptr inbounds ptr, ptr %339, i64 1
  store ptr %66, ptr %340, align 8
  %341 = getelementptr inbounds ptr, ptr %340, i64 1
  store ptr %66, ptr %341, align 8
  %342 = getelementptr inbounds ptr, ptr %341, i64 1
  store ptr %66, ptr %342, align 8
  %343 = getelementptr inbounds ptr, ptr %342, i64 1
  store ptr %66, ptr %343, align 8
  %344 = getelementptr inbounds ptr, ptr %343, i64 1
  store ptr %66, ptr %344, align 8
  %345 = getelementptr inbounds ptr, ptr %344, i64 1
  store ptr null, ptr %345, align 8
  %346 = getelementptr inbounds ptr, ptr %345, i64 1
  store ptr %66, ptr %346, align 8
  %347 = getelementptr inbounds [2 x [10 x ptr]], ptr %324, i64 1
  %348 = getelementptr inbounds [2 x [10 x ptr]], ptr %347, i64 0, i64 0
  %349 = getelementptr inbounds [10 x ptr], ptr %348, i64 0, i64 0
  store ptr %66, ptr %349, align 8
  %350 = getelementptr inbounds ptr, ptr %349, i64 1
  store ptr %66, ptr %350, align 8
  %351 = getelementptr inbounds ptr, ptr %350, i64 1
  store ptr %66, ptr %351, align 8
  %352 = getelementptr inbounds ptr, ptr %351, i64 1
  store ptr %66, ptr %352, align 8
  %353 = getelementptr inbounds ptr, ptr %352, i64 1
  store ptr null, ptr %353, align 8
  %354 = getelementptr inbounds ptr, ptr %353, i64 1
  store ptr null, ptr %354, align 8
  %355 = getelementptr inbounds ptr, ptr %354, i64 1
  store ptr %66, ptr %355, align 8
  %356 = getelementptr inbounds ptr, ptr %355, i64 1
  store ptr %66, ptr %356, align 8
  %357 = getelementptr inbounds ptr, ptr %356, i64 1
  store ptr %66, ptr %357, align 8
  %358 = getelementptr inbounds ptr, ptr %357, i64 1
  store ptr %66, ptr %358, align 8
  %359 = getelementptr inbounds [10 x ptr], ptr %348, i64 1
  %360 = getelementptr inbounds [10 x ptr], ptr %359, i64 0, i64 0
  store ptr %66, ptr %360, align 8
  %361 = getelementptr inbounds ptr, ptr %360, i64 1
  store ptr %66, ptr %361, align 8
  %362 = getelementptr inbounds ptr, ptr %361, i64 1
  store ptr %66, ptr %362, align 8
  %363 = getelementptr inbounds ptr, ptr %362, i64 1
  store ptr null, ptr %363, align 8
  %364 = getelementptr inbounds ptr, ptr %363, i64 1
  store ptr %66, ptr %364, align 8
  %365 = getelementptr inbounds ptr, ptr %364, i64 1
  store ptr null, ptr %365, align 8
  %366 = getelementptr inbounds ptr, ptr %365, i64 1
  store ptr %66, ptr %366, align 8
  %367 = getelementptr inbounds ptr, ptr %366, i64 1
  store ptr %66, ptr %367, align 8
  %368 = getelementptr inbounds ptr, ptr %367, i64 1
  store ptr %66, ptr %368, align 8
  %369 = getelementptr inbounds ptr, ptr %368, i64 1
  store ptr %66, ptr %369, align 8
  %370 = getelementptr inbounds [2 x [10 x ptr]], ptr %347, i64 1
  %371 = getelementptr inbounds [2 x [10 x ptr]], ptr %370, i64 0, i64 0
  %372 = getelementptr inbounds [10 x ptr], ptr %371, i64 0, i64 0
  store ptr %66, ptr %372, align 8
  %373 = getelementptr inbounds ptr, ptr %372, i64 1
  store ptr %66, ptr %373, align 8
  %374 = getelementptr inbounds ptr, ptr %373, i64 1
  store ptr %66, ptr %374, align 8
  %375 = getelementptr inbounds ptr, ptr %374, i64 1
  store ptr %66, ptr %375, align 8
  %376 = getelementptr inbounds ptr, ptr %375, i64 1
  store ptr %66, ptr %376, align 8
  %377 = getelementptr inbounds ptr, ptr %376, i64 1
  store ptr %66, ptr %377, align 8
  %378 = getelementptr inbounds ptr, ptr %377, i64 1
  store ptr %66, ptr %378, align 8
  %379 = getelementptr inbounds ptr, ptr %378, i64 1
  store ptr %66, ptr %379, align 8
  %380 = getelementptr inbounds ptr, ptr %379, i64 1
  store ptr null, ptr %380, align 8
  %381 = getelementptr inbounds ptr, ptr %380, i64 1
  store ptr %66, ptr %381, align 8
  %382 = getelementptr inbounds [10 x ptr], ptr %371, i64 1
  %383 = getelementptr inbounds [10 x ptr], ptr %382, i64 0, i64 0
  store ptr %66, ptr %383, align 8
  %384 = getelementptr inbounds ptr, ptr %383, i64 1
  store ptr %66, ptr %384, align 8
  %385 = getelementptr inbounds ptr, ptr %384, i64 1
  store ptr null, ptr %385, align 8
  %386 = getelementptr inbounds ptr, ptr %385, i64 1
  store ptr %66, ptr %386, align 8
  %387 = getelementptr inbounds ptr, ptr %386, i64 1
  store ptr null, ptr %387, align 8
  %388 = getelementptr inbounds ptr, ptr %387, i64 1
  store ptr %66, ptr %388, align 8
  %389 = getelementptr inbounds ptr, ptr %388, i64 1
  store ptr %66, ptr %389, align 8
  %390 = getelementptr inbounds ptr, ptr %389, i64 1
  store ptr %66, ptr %390, align 8
  %391 = getelementptr inbounds ptr, ptr %390, i64 1
  store ptr %66, ptr %391, align 8
  %392 = getelementptr inbounds ptr, ptr %391, i64 1
  store ptr %66, ptr %392, align 8
  %393 = getelementptr inbounds [2 x [10 x ptr]], ptr %370, i64 1
  %394 = getelementptr inbounds [2 x [10 x ptr]], ptr %393, i64 0, i64 0
  %395 = getelementptr inbounds [10 x ptr], ptr %394, i64 0, i64 0
  store ptr %66, ptr %395, align 8
  %396 = getelementptr inbounds ptr, ptr %395, i64 1
  store ptr %66, ptr %396, align 8
  %397 = getelementptr inbounds ptr, ptr %396, i64 1
  store ptr null, ptr %397, align 8
  %398 = getelementptr inbounds ptr, ptr %397, i64 1
  store ptr null, ptr %398, align 8
  %399 = getelementptr inbounds ptr, ptr %398, i64 1
  store ptr %66, ptr %399, align 8
  %400 = getelementptr inbounds ptr, ptr %399, i64 1
  store ptr %66, ptr %400, align 8
  %401 = getelementptr inbounds ptr, ptr %400, i64 1
  store ptr %66, ptr %401, align 8
  %402 = getelementptr inbounds ptr, ptr %401, i64 1
  store ptr %66, ptr %402, align 8
  %403 = getelementptr inbounds ptr, ptr %402, i64 1
  store ptr %66, ptr %403, align 8
  %404 = getelementptr inbounds ptr, ptr %403, i64 1
  store ptr %66, ptr %404, align 8
  %405 = getelementptr inbounds [10 x ptr], ptr %394, i64 1
  %406 = getelementptr inbounds [10 x ptr], ptr %405, i64 0, i64 0
  store ptr %66, ptr %406, align 8
  %407 = getelementptr inbounds ptr, ptr %406, i64 1
  store ptr %66, ptr %407, align 8
  %408 = getelementptr inbounds ptr, ptr %407, i64 1
  store ptr %66, ptr %408, align 8
  %409 = getelementptr inbounds ptr, ptr %408, i64 1
  store ptr %66, ptr %409, align 8
  %410 = getelementptr inbounds ptr, ptr %409, i64 1
  store ptr %66, ptr %410, align 8
  %411 = getelementptr inbounds ptr, ptr %410, i64 1
  store ptr null, ptr %411, align 8
  %412 = getelementptr inbounds ptr, ptr %411, i64 1
  store ptr %66, ptr %412, align 8
  %413 = getelementptr inbounds ptr, ptr %412, i64 1
  store ptr %66, ptr %413, align 8
  %414 = getelementptr inbounds ptr, ptr %413, i64 1
  store ptr null, ptr %414, align 8
  %415 = getelementptr inbounds ptr, ptr %414, i64 1
  store ptr %66, ptr %415, align 8
  %416 = getelementptr inbounds [1 x [10 x ptr]], ptr %69, i64 0, i64 0
  %417 = getelementptr inbounds [10 x ptr], ptr %416, i64 0, i64 0
  store ptr %6, ptr %417, align 8
  %418 = getelementptr inbounds ptr, ptr %417, i64 1
  store ptr %6, ptr %418, align 8
  %419 = getelementptr inbounds ptr, ptr %418, i64 1
  store ptr @g_311, ptr %419, align 8
  %420 = getelementptr inbounds ptr, ptr %419, i64 1
  store ptr %6, ptr %420, align 8
  %421 = getelementptr inbounds ptr, ptr %420, i64 1
  store ptr %6, ptr %421, align 8
  %422 = getelementptr inbounds ptr, ptr %421, i64 1
  store ptr %6, ptr %422, align 8
  %423 = getelementptr inbounds ptr, ptr %422, i64 1
  store ptr %6, ptr %423, align 8
  %424 = getelementptr inbounds ptr, ptr %423, i64 1
  store ptr @g_311, ptr %424, align 8
  %425 = getelementptr inbounds ptr, ptr %424, i64 1
  store ptr %6, ptr %425, align 8
  %426 = getelementptr inbounds ptr, ptr %425, i64 1
  store ptr %6, ptr %426, align 8
  store i32 -1588610415, ptr %70, align 4
  store ptr %38, ptr %72, align 8
  %427 = getelementptr inbounds [1 x [10 x ptr]], ptr %69, i64 0, i64 0
  %428 = getelementptr inbounds [10 x ptr], ptr %427, i64 0, i64 2
  store ptr %428, ptr %73, align 8
  %429 = getelementptr inbounds [9 x [5 x [5 x ptr]]], ptr %74, i64 0, i64 0
  %430 = getelementptr inbounds [5 x [5 x ptr]], ptr %429, i64 0, i64 0
  %431 = getelementptr inbounds [5 x ptr], ptr %430, i64 0, i64 0
  store ptr %73, ptr %431, align 8
  %432 = getelementptr inbounds ptr, ptr %431, i64 1
  store ptr null, ptr %432, align 8
  %433 = getelementptr inbounds ptr, ptr %432, i64 1
  store ptr %73, ptr %433, align 8
  %434 = getelementptr inbounds ptr, ptr %433, i64 1
  store ptr %73, ptr %434, align 8
  %435 = getelementptr inbounds ptr, ptr %434, i64 1
  store ptr null, ptr %435, align 8
  %436 = getelementptr inbounds [5 x ptr], ptr %430, i64 1
  %437 = getelementptr inbounds [5 x ptr], ptr %436, i64 0, i64 0
  store ptr null, ptr %437, align 8
  %438 = getelementptr inbounds ptr, ptr %437, i64 1
  store ptr %73, ptr %438, align 8
  %439 = getelementptr inbounds ptr, ptr %438, i64 1
  store ptr %73, ptr %439, align 8
  %440 = getelementptr inbounds ptr, ptr %439, i64 1
  store ptr %73, ptr %440, align 8
  %441 = getelementptr inbounds ptr, ptr %440, i64 1
  store ptr %73, ptr %441, align 8
  %442 = getelementptr inbounds [5 x ptr], ptr %436, i64 1
  %443 = getelementptr inbounds [5 x ptr], ptr %442, i64 0, i64 0
  store ptr %73, ptr %443, align 8
  %444 = getelementptr inbounds ptr, ptr %443, i64 1
  store ptr %73, ptr %444, align 8
  %445 = getelementptr inbounds ptr, ptr %444, i64 1
  store ptr null, ptr %445, align 8
  %446 = getelementptr inbounds ptr, ptr %445, i64 1
  store ptr null, ptr %446, align 8
  %447 = getelementptr inbounds ptr, ptr %446, i64 1
  store ptr %73, ptr %447, align 8
  %448 = getelementptr inbounds [5 x ptr], ptr %442, i64 1
  %449 = getelementptr inbounds [5 x ptr], ptr %448, i64 0, i64 0
  store ptr null, ptr %449, align 8
  %450 = getelementptr inbounds ptr, ptr %449, i64 1
  store ptr %73, ptr %450, align 8
  %451 = getelementptr inbounds ptr, ptr %450, i64 1
  store ptr %73, ptr %451, align 8
  %452 = getelementptr inbounds ptr, ptr %451, i64 1
  store ptr %73, ptr %452, align 8
  %453 = getelementptr inbounds ptr, ptr %452, i64 1
  store ptr %73, ptr %453, align 8
  %454 = getelementptr inbounds [5 x ptr], ptr %448, i64 1
  %455 = getelementptr inbounds [5 x ptr], ptr %454, i64 0, i64 0
  store ptr %73, ptr %455, align 8
  %456 = getelementptr inbounds ptr, ptr %455, i64 1
  store ptr %73, ptr %456, align 8
  %457 = getelementptr inbounds ptr, ptr %456, i64 1
  store ptr %73, ptr %457, align 8
  %458 = getelementptr inbounds ptr, ptr %457, i64 1
  store ptr %73, ptr %458, align 8
  %459 = getelementptr inbounds ptr, ptr %458, i64 1
  store ptr null, ptr %459, align 8
  %460 = getelementptr inbounds [5 x [5 x ptr]], ptr %429, i64 1
  %461 = getelementptr inbounds [5 x [5 x ptr]], ptr %460, i64 0, i64 0
  %462 = getelementptr inbounds [5 x ptr], ptr %461, i64 0, i64 0
  store ptr %73, ptr %462, align 8
  %463 = getelementptr inbounds ptr, ptr %462, i64 1
  store ptr %73, ptr %463, align 8
  %464 = getelementptr inbounds ptr, ptr %463, i64 1
  store ptr null, ptr %464, align 8
  %465 = getelementptr inbounds ptr, ptr %464, i64 1
  store ptr %73, ptr %465, align 8
  %466 = getelementptr inbounds ptr, ptr %465, i64 1
  store ptr %73, ptr %466, align 8
  %467 = getelementptr inbounds [5 x ptr], ptr %461, i64 1
  %468 = getelementptr inbounds [5 x ptr], ptr %467, i64 0, i64 0
  store ptr %73, ptr %468, align 8
  %469 = getelementptr inbounds ptr, ptr %468, i64 1
  store ptr %73, ptr %469, align 8
  %470 = getelementptr inbounds ptr, ptr %469, i64 1
  store ptr %73, ptr %470, align 8
  %471 = getelementptr inbounds ptr, ptr %470, i64 1
  store ptr null, ptr %471, align 8
  %472 = getelementptr inbounds ptr, ptr %471, i64 1
  store ptr %73, ptr %472, align 8
  %473 = getelementptr inbounds [5 x ptr], ptr %467, i64 1
  %474 = getelementptr inbounds [5 x ptr], ptr %473, i64 0, i64 0
  store ptr %73, ptr %474, align 8
  %475 = getelementptr inbounds ptr, ptr %474, i64 1
  store ptr %73, ptr %475, align 8
  %476 = getelementptr inbounds ptr, ptr %475, i64 1
  store ptr %73, ptr %476, align 8
  %477 = getelementptr inbounds ptr, ptr %476, i64 1
  store ptr %73, ptr %477, align 8
  %478 = getelementptr inbounds ptr, ptr %477, i64 1
  store ptr %73, ptr %478, align 8
  %479 = getelementptr inbounds [5 x ptr], ptr %473, i64 1
  %480 = getelementptr inbounds [5 x ptr], ptr %479, i64 0, i64 0
  store ptr %73, ptr %480, align 8
  %481 = getelementptr inbounds ptr, ptr %480, i64 1
  store ptr null, ptr %481, align 8
  %482 = getelementptr inbounds ptr, ptr %481, i64 1
  store ptr null, ptr %482, align 8
  %483 = getelementptr inbounds ptr, ptr %482, i64 1
  store ptr %73, ptr %483, align 8
  %484 = getelementptr inbounds ptr, ptr %483, i64 1
  store ptr %73, ptr %484, align 8
  %485 = getelementptr inbounds [5 x ptr], ptr %479, i64 1
  %486 = getelementptr inbounds [5 x ptr], ptr %485, i64 0, i64 0
  store ptr null, ptr %486, align 8
  %487 = getelementptr inbounds ptr, ptr %486, i64 1
  store ptr %73, ptr %487, align 8
  %488 = getelementptr inbounds ptr, ptr %487, i64 1
  store ptr null, ptr %488, align 8
  %489 = getelementptr inbounds ptr, ptr %488, i64 1
  store ptr %73, ptr %489, align 8
  %490 = getelementptr inbounds ptr, ptr %489, i64 1
  store ptr %73, ptr %490, align 8
  %491 = getelementptr inbounds [5 x [5 x ptr]], ptr %460, i64 1
  %492 = getelementptr inbounds [5 x [5 x ptr]], ptr %491, i64 0, i64 0
  %493 = getelementptr inbounds [5 x ptr], ptr %492, i64 0, i64 0
  store ptr %73, ptr %493, align 8
  %494 = getelementptr inbounds ptr, ptr %493, i64 1
  store ptr %73, ptr %494, align 8
  %495 = getelementptr inbounds ptr, ptr %494, i64 1
  store ptr null, ptr %495, align 8
  %496 = getelementptr inbounds ptr, ptr %495, i64 1
  store ptr %73, ptr %496, align 8
  %497 = getelementptr inbounds ptr, ptr %496, i64 1
  store ptr null, ptr %497, align 8
  %498 = getelementptr inbounds [5 x ptr], ptr %492, i64 1
  %499 = getelementptr inbounds [5 x ptr], ptr %498, i64 0, i64 0
  store ptr %73, ptr %499, align 8
  %500 = getelementptr inbounds ptr, ptr %499, i64 1
  store ptr %73, ptr %500, align 8
  %501 = getelementptr inbounds ptr, ptr %500, i64 1
  store ptr null, ptr %501, align 8
  %502 = getelementptr inbounds ptr, ptr %501, i64 1
  store ptr %73, ptr %502, align 8
  %503 = getelementptr inbounds ptr, ptr %502, i64 1
  store ptr %73, ptr %503, align 8
  %504 = getelementptr inbounds [5 x ptr], ptr %498, i64 1
  %505 = getelementptr inbounds [5 x ptr], ptr %504, i64 0, i64 0
  store ptr %73, ptr %505, align 8
  %506 = getelementptr inbounds ptr, ptr %505, i64 1
  store ptr %73, ptr %506, align 8
  %507 = getelementptr inbounds ptr, ptr %506, i64 1
  store ptr null, ptr %507, align 8
  %508 = getelementptr inbounds ptr, ptr %507, i64 1
  store ptr null, ptr %508, align 8
  %509 = getelementptr inbounds ptr, ptr %508, i64 1
  store ptr %73, ptr %509, align 8
  %510 = getelementptr inbounds [5 x ptr], ptr %504, i64 1
  %511 = getelementptr inbounds [5 x ptr], ptr %510, i64 0, i64 0
  store ptr %73, ptr %511, align 8
  %512 = getelementptr inbounds ptr, ptr %511, i64 1
  store ptr %73, ptr %512, align 8
  %513 = getelementptr inbounds ptr, ptr %512, i64 1
  store ptr null, ptr %513, align 8
  %514 = getelementptr inbounds ptr, ptr %513, i64 1
  store ptr %73, ptr %514, align 8
  %515 = getelementptr inbounds ptr, ptr %514, i64 1
  store ptr %73, ptr %515, align 8
  %516 = getelementptr inbounds [5 x ptr], ptr %510, i64 1
  %517 = getelementptr inbounds [5 x ptr], ptr %516, i64 0, i64 0
  store ptr null, ptr %517, align 8
  %518 = getelementptr inbounds ptr, ptr %517, i64 1
  store ptr %73, ptr %518, align 8
  %519 = getelementptr inbounds ptr, ptr %518, i64 1
  store ptr null, ptr %519, align 8
  %520 = getelementptr inbounds ptr, ptr %519, i64 1
  store ptr %73, ptr %520, align 8
  %521 = getelementptr inbounds ptr, ptr %520, i64 1
  store ptr null, ptr %521, align 8
  %522 = getelementptr inbounds [5 x [5 x ptr]], ptr %491, i64 1
  %523 = getelementptr inbounds [5 x [5 x ptr]], ptr %522, i64 0, i64 0
  %524 = getelementptr inbounds [5 x ptr], ptr %523, i64 0, i64 0
  store ptr null, ptr %524, align 8
  %525 = getelementptr inbounds ptr, ptr %524, i64 1
  store ptr %73, ptr %525, align 8
  %526 = getelementptr inbounds ptr, ptr %525, i64 1
  store ptr %73, ptr %526, align 8
  %527 = getelementptr inbounds ptr, ptr %526, i64 1
  store ptr %73, ptr %527, align 8
  %528 = getelementptr inbounds ptr, ptr %527, i64 1
  store ptr %73, ptr %528, align 8
  %529 = getelementptr inbounds [5 x ptr], ptr %523, i64 1
  %530 = getelementptr inbounds [5 x ptr], ptr %529, i64 0, i64 0
  store ptr null, ptr %530, align 8
  %531 = getelementptr inbounds ptr, ptr %530, i64 1
  store ptr %73, ptr %531, align 8
  %532 = getelementptr inbounds ptr, ptr %531, i64 1
  store ptr %73, ptr %532, align 8
  %533 = getelementptr inbounds ptr, ptr %532, i64 1
  store ptr null, ptr %533, align 8
  %534 = getelementptr inbounds ptr, ptr %533, i64 1
  store ptr null, ptr %534, align 8
  %535 = getelementptr inbounds [5 x ptr], ptr %529, i64 1
  %536 = getelementptr inbounds [5 x ptr], ptr %535, i64 0, i64 0
  store ptr %73, ptr %536, align 8
  %537 = getelementptr inbounds ptr, ptr %536, i64 1
  store ptr %73, ptr %537, align 8
  %538 = getelementptr inbounds ptr, ptr %537, i64 1
  store ptr null, ptr %538, align 8
  %539 = getelementptr inbounds ptr, ptr %538, i64 1
  store ptr %73, ptr %539, align 8
  %540 = getelementptr inbounds ptr, ptr %539, i64 1
  store ptr %73, ptr %540, align 8
  %541 = getelementptr inbounds [5 x ptr], ptr %535, i64 1
  %542 = getelementptr inbounds [5 x ptr], ptr %541, i64 0, i64 0
  store ptr %73, ptr %542, align 8
  %543 = getelementptr inbounds ptr, ptr %542, i64 1
  store ptr null, ptr %543, align 8
  %544 = getelementptr inbounds ptr, ptr %543, i64 1
  store ptr %73, ptr %544, align 8
  %545 = getelementptr inbounds ptr, ptr %544, i64 1
  store ptr null, ptr %545, align 8
  %546 = getelementptr inbounds ptr, ptr %545, i64 1
  store ptr null, ptr %546, align 8
  %547 = getelementptr inbounds [5 x ptr], ptr %541, i64 1
  %548 = getelementptr inbounds [5 x ptr], ptr %547, i64 0, i64 0
  store ptr %73, ptr %548, align 8
  %549 = getelementptr inbounds ptr, ptr %548, i64 1
  store ptr %73, ptr %549, align 8
  %550 = getelementptr inbounds ptr, ptr %549, i64 1
  store ptr %73, ptr %550, align 8
  %551 = getelementptr inbounds ptr, ptr %550, i64 1
  store ptr %73, ptr %551, align 8
  %552 = getelementptr inbounds ptr, ptr %551, i64 1
  store ptr %73, ptr %552, align 8
  %553 = getelementptr inbounds [5 x [5 x ptr]], ptr %522, i64 1
  %554 = getelementptr inbounds [5 x [5 x ptr]], ptr %553, i64 0, i64 0
  %555 = getelementptr inbounds [5 x ptr], ptr %554, i64 0, i64 0
  store ptr %73, ptr %555, align 8
  %556 = getelementptr inbounds ptr, ptr %555, i64 1
  store ptr %73, ptr %556, align 8
  %557 = getelementptr inbounds ptr, ptr %556, i64 1
  store ptr null, ptr %557, align 8
  %558 = getelementptr inbounds ptr, ptr %557, i64 1
  store ptr null, ptr %558, align 8
  %559 = getelementptr inbounds ptr, ptr %558, i64 1
  store ptr %73, ptr %559, align 8
  %560 = getelementptr inbounds [5 x ptr], ptr %554, i64 1
  %561 = getelementptr inbounds [5 x ptr], ptr %560, i64 0, i64 0
  store ptr null, ptr %561, align 8
  %562 = getelementptr inbounds ptr, ptr %561, i64 1
  store ptr %73, ptr %562, align 8
  %563 = getelementptr inbounds ptr, ptr %562, i64 1
  store ptr %73, ptr %563, align 8
  %564 = getelementptr inbounds ptr, ptr %563, i64 1
  store ptr %73, ptr %564, align 8
  %565 = getelementptr inbounds ptr, ptr %564, i64 1
  store ptr %73, ptr %565, align 8
  %566 = getelementptr inbounds [5 x ptr], ptr %560, i64 1
  %567 = getelementptr inbounds [5 x ptr], ptr %566, i64 0, i64 0
  store ptr %73, ptr %567, align 8
  %568 = getelementptr inbounds ptr, ptr %567, i64 1
  store ptr %73, ptr %568, align 8
  %569 = getelementptr inbounds ptr, ptr %568, i64 1
  store ptr %73, ptr %569, align 8
  %570 = getelementptr inbounds ptr, ptr %569, i64 1
  store ptr %73, ptr %570, align 8
  %571 = getelementptr inbounds ptr, ptr %570, i64 1
  store ptr null, ptr %571, align 8
  %572 = getelementptr inbounds [5 x ptr], ptr %566, i64 1
  %573 = getelementptr inbounds [5 x ptr], ptr %572, i64 0, i64 0
  store ptr %73, ptr %573, align 8
  %574 = getelementptr inbounds ptr, ptr %573, i64 1
  store ptr %73, ptr %574, align 8
  %575 = getelementptr inbounds ptr, ptr %574, i64 1
  store ptr null, ptr %575, align 8
  %576 = getelementptr inbounds ptr, ptr %575, i64 1
  store ptr %73, ptr %576, align 8
  %577 = getelementptr inbounds ptr, ptr %576, i64 1
  store ptr %73, ptr %577, align 8
  %578 = getelementptr inbounds [5 x ptr], ptr %572, i64 1
  %579 = getelementptr inbounds [5 x ptr], ptr %578, i64 0, i64 0
  store ptr %73, ptr %579, align 8
  %580 = getelementptr inbounds ptr, ptr %579, i64 1
  store ptr %73, ptr %580, align 8
  %581 = getelementptr inbounds ptr, ptr %580, i64 1
  store ptr %73, ptr %581, align 8
  %582 = getelementptr inbounds ptr, ptr %581, i64 1
  store ptr null, ptr %582, align 8
  %583 = getelementptr inbounds ptr, ptr %582, i64 1
  store ptr %73, ptr %583, align 8
  %584 = getelementptr inbounds [5 x [5 x ptr]], ptr %553, i64 1
  %585 = getelementptr inbounds [5 x [5 x ptr]], ptr %584, i64 0, i64 0
  %586 = getelementptr inbounds [5 x ptr], ptr %585, i64 0, i64 0
  store ptr %73, ptr %586, align 8
  %587 = getelementptr inbounds ptr, ptr %586, i64 1
  store ptr %73, ptr %587, align 8
  %588 = getelementptr inbounds ptr, ptr %587, i64 1
  store ptr %73, ptr %588, align 8
  %589 = getelementptr inbounds ptr, ptr %588, i64 1
  store ptr %73, ptr %589, align 8
  %590 = getelementptr inbounds ptr, ptr %589, i64 1
  store ptr %73, ptr %590, align 8
  %591 = getelementptr inbounds [5 x ptr], ptr %585, i64 1
  %592 = getelementptr inbounds [5 x ptr], ptr %591, i64 0, i64 0
  store ptr %73, ptr %592, align 8
  %593 = getelementptr inbounds ptr, ptr %592, i64 1
  store ptr null, ptr %593, align 8
  %594 = getelementptr inbounds ptr, ptr %593, i64 1
  store ptr null, ptr %594, align 8
  %595 = getelementptr inbounds ptr, ptr %594, i64 1
  store ptr %73, ptr %595, align 8
  %596 = getelementptr inbounds ptr, ptr %595, i64 1
  store ptr %73, ptr %596, align 8
  %597 = getelementptr inbounds [5 x ptr], ptr %591, i64 1
  %598 = getelementptr inbounds [5 x ptr], ptr %597, i64 0, i64 0
  store ptr null, ptr %598, align 8
  %599 = getelementptr inbounds ptr, ptr %598, i64 1
  store ptr %73, ptr %599, align 8
  %600 = getelementptr inbounds ptr, ptr %599, i64 1
  store ptr null, ptr %600, align 8
  %601 = getelementptr inbounds ptr, ptr %600, i64 1
  store ptr %73, ptr %601, align 8
  %602 = getelementptr inbounds ptr, ptr %601, i64 1
  store ptr %73, ptr %602, align 8
  %603 = getelementptr inbounds [5 x ptr], ptr %597, i64 1
  %604 = getelementptr inbounds [5 x ptr], ptr %603, i64 0, i64 0
  store ptr %73, ptr %604, align 8
  %605 = getelementptr inbounds ptr, ptr %604, i64 1
  store ptr %73, ptr %605, align 8
  %606 = getelementptr inbounds ptr, ptr %605, i64 1
  store ptr null, ptr %606, align 8
  %607 = getelementptr inbounds ptr, ptr %606, i64 1
  store ptr %73, ptr %607, align 8
  %608 = getelementptr inbounds ptr, ptr %607, i64 1
  store ptr null, ptr %608, align 8
  %609 = getelementptr inbounds [5 x ptr], ptr %603, i64 1
  %610 = getelementptr inbounds [5 x ptr], ptr %609, i64 0, i64 0
  store ptr %73, ptr %610, align 8
  %611 = getelementptr inbounds ptr, ptr %610, i64 1
  store ptr %73, ptr %611, align 8
  %612 = getelementptr inbounds ptr, ptr %611, i64 1
  store ptr null, ptr %612, align 8
  %613 = getelementptr inbounds ptr, ptr %612, i64 1
  store ptr %73, ptr %613, align 8
  %614 = getelementptr inbounds ptr, ptr %613, i64 1
  store ptr %73, ptr %614, align 8
  %615 = getelementptr inbounds [5 x [5 x ptr]], ptr %584, i64 1
  %616 = getelementptr inbounds [5 x [5 x ptr]], ptr %615, i64 0, i64 0
  %617 = getelementptr inbounds [5 x ptr], ptr %616, i64 0, i64 0
  store ptr %73, ptr %617, align 8
  %618 = getelementptr inbounds ptr, ptr %617, i64 1
  store ptr %73, ptr %618, align 8
  %619 = getelementptr inbounds ptr, ptr %618, i64 1
  store ptr null, ptr %619, align 8
  %620 = getelementptr inbounds ptr, ptr %619, i64 1
  store ptr null, ptr %620, align 8
  %621 = getelementptr inbounds ptr, ptr %620, i64 1
  store ptr %73, ptr %621, align 8
  %622 = getelementptr inbounds [5 x ptr], ptr %616, i64 1
  %623 = getelementptr inbounds [5 x ptr], ptr %622, i64 0, i64 0
  store ptr %73, ptr %623, align 8
  %624 = getelementptr inbounds ptr, ptr %623, i64 1
  store ptr %73, ptr %624, align 8
  %625 = getelementptr inbounds ptr, ptr %624, i64 1
  store ptr null, ptr %625, align 8
  %626 = getelementptr inbounds ptr, ptr %625, i64 1
  store ptr %73, ptr %626, align 8
  %627 = getelementptr inbounds ptr, ptr %626, i64 1
  store ptr %73, ptr %627, align 8
  %628 = getelementptr inbounds [5 x ptr], ptr %622, i64 1
  %629 = getelementptr inbounds [5 x ptr], ptr %628, i64 0, i64 0
  store ptr null, ptr %629, align 8
  %630 = getelementptr inbounds ptr, ptr %629, i64 1
  store ptr %73, ptr %630, align 8
  %631 = getelementptr inbounds ptr, ptr %630, i64 1
  store ptr null, ptr %631, align 8
  %632 = getelementptr inbounds ptr, ptr %631, i64 1
  store ptr %73, ptr %632, align 8
  %633 = getelementptr inbounds ptr, ptr %632, i64 1
  store ptr null, ptr %633, align 8
  %634 = getelementptr inbounds [5 x ptr], ptr %628, i64 1
  %635 = getelementptr inbounds [5 x ptr], ptr %634, i64 0, i64 0
  store ptr null, ptr %635, align 8
  %636 = getelementptr inbounds ptr, ptr %635, i64 1
  store ptr %73, ptr %636, align 8
  %637 = getelementptr inbounds ptr, ptr %636, i64 1
  store ptr %73, ptr %637, align 8
  %638 = getelementptr inbounds ptr, ptr %637, i64 1
  store ptr %73, ptr %638, align 8
  %639 = getelementptr inbounds ptr, ptr %638, i64 1
  store ptr %73, ptr %639, align 8
  %640 = getelementptr inbounds [5 x ptr], ptr %634, i64 1
  %641 = getelementptr inbounds [5 x ptr], ptr %640, i64 0, i64 0
  store ptr null, ptr %641, align 8
  %642 = getelementptr inbounds ptr, ptr %641, i64 1
  store ptr %73, ptr %642, align 8
  %643 = getelementptr inbounds ptr, ptr %642, i64 1
  store ptr %73, ptr %643, align 8
  %644 = getelementptr inbounds ptr, ptr %643, i64 1
  store ptr null, ptr %644, align 8
  %645 = getelementptr inbounds ptr, ptr %644, i64 1
  store ptr null, ptr %645, align 8
  %646 = getelementptr inbounds [5 x [5 x ptr]], ptr %615, i64 1
  %647 = getelementptr inbounds [5 x [5 x ptr]], ptr %646, i64 0, i64 0
  %648 = getelementptr inbounds [5 x ptr], ptr %647, i64 0, i64 0
  store ptr %73, ptr %648, align 8
  %649 = getelementptr inbounds ptr, ptr %648, i64 1
  store ptr %73, ptr %649, align 8
  %650 = getelementptr inbounds ptr, ptr %649, i64 1
  store ptr null, ptr %650, align 8
  %651 = getelementptr inbounds ptr, ptr %650, i64 1
  store ptr %73, ptr %651, align 8
  %652 = getelementptr inbounds ptr, ptr %651, i64 1
  store ptr %73, ptr %652, align 8
  %653 = getelementptr inbounds [5 x ptr], ptr %647, i64 1
  %654 = getelementptr inbounds [5 x ptr], ptr %653, i64 0, i64 0
  store ptr %73, ptr %654, align 8
  %655 = getelementptr inbounds ptr, ptr %654, i64 1
  store ptr null, ptr %655, align 8
  %656 = getelementptr inbounds ptr, ptr %655, i64 1
  store ptr %73, ptr %656, align 8
  %657 = getelementptr inbounds ptr, ptr %656, i64 1
  store ptr null, ptr %657, align 8
  %658 = getelementptr inbounds ptr, ptr %657, i64 1
  store ptr null, ptr %658, align 8
  %659 = getelementptr inbounds [5 x ptr], ptr %653, i64 1
  %660 = getelementptr inbounds [5 x ptr], ptr %659, i64 0, i64 0
  store ptr %73, ptr %660, align 8
  %661 = getelementptr inbounds ptr, ptr %660, i64 1
  store ptr %73, ptr %661, align 8
  %662 = getelementptr inbounds ptr, ptr %661, i64 1
  store ptr %73, ptr %662, align 8
  %663 = getelementptr inbounds ptr, ptr %662, i64 1
  store ptr %73, ptr %663, align 8
  %664 = getelementptr inbounds ptr, ptr %663, i64 1
  store ptr %73, ptr %664, align 8
  %665 = getelementptr inbounds [5 x ptr], ptr %659, i64 1
  %666 = getelementptr inbounds [5 x ptr], ptr %665, i64 0, i64 0
  store ptr %73, ptr %666, align 8
  %667 = getelementptr inbounds ptr, ptr %666, i64 1
  store ptr %73, ptr %667, align 8
  %668 = getelementptr inbounds ptr, ptr %667, i64 1
  store ptr null, ptr %668, align 8
  %669 = getelementptr inbounds ptr, ptr %668, i64 1
  store ptr null, ptr %669, align 8
  %670 = getelementptr inbounds ptr, ptr %669, i64 1
  store ptr %73, ptr %670, align 8
  %671 = getelementptr inbounds [5 x ptr], ptr %665, i64 1
  %672 = getelementptr inbounds [5 x ptr], ptr %671, i64 0, i64 0
  store ptr null, ptr %672, align 8
  %673 = getelementptr inbounds ptr, ptr %672, i64 1
  store ptr %73, ptr %673, align 8
  %674 = getelementptr inbounds ptr, ptr %673, i64 1
  store ptr %73, ptr %674, align 8
  %675 = getelementptr inbounds ptr, ptr %674, i64 1
  store ptr %73, ptr %675, align 8
  %676 = getelementptr inbounds ptr, ptr %675, i64 1
  store ptr %73, ptr %676, align 8
  %677 = getelementptr inbounds [5 x [5 x ptr]], ptr %646, i64 1
  %678 = getelementptr inbounds [5 x [5 x ptr]], ptr %677, i64 0, i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %678, i8 0, i64 40, i1 false)
  %679 = getelementptr inbounds [5 x ptr], ptr %678, i64 0, i64 0
  %680 = getelementptr inbounds ptr, ptr %679, i64 1
  %681 = getelementptr inbounds ptr, ptr %680, i64 1
  store ptr %73, ptr %681, align 8
  %682 = getelementptr inbounds ptr, ptr %681, i64 1
  %683 = getelementptr inbounds ptr, ptr %682, i64 1
  %684 = getelementptr inbounds [5 x ptr], ptr %678, i64 1
  %685 = getelementptr inbounds [5 x ptr], ptr %684, i64 0, i64 0
  store ptr %73, ptr %685, align 8
  %686 = getelementptr inbounds ptr, ptr %685, i64 1
  store ptr %73, ptr %686, align 8
  %687 = getelementptr inbounds ptr, ptr %686, i64 1
  store ptr %73, ptr %687, align 8
  %688 = getelementptr inbounds ptr, ptr %687, i64 1
  store ptr %73, ptr %688, align 8
  %689 = getelementptr inbounds ptr, ptr %688, i64 1
  store ptr %73, ptr %689, align 8
  %690 = getelementptr inbounds [5 x ptr], ptr %684, i64 1
  %691 = getelementptr inbounds [5 x ptr], ptr %690, i64 0, i64 0
  store ptr %73, ptr %691, align 8
  %692 = getelementptr inbounds ptr, ptr %691, i64 1
  store ptr %73, ptr %692, align 8
  %693 = getelementptr inbounds ptr, ptr %692, i64 1
  store ptr null, ptr %693, align 8
  %694 = getelementptr inbounds ptr, ptr %693, i64 1
  store ptr null, ptr %694, align 8
  %695 = getelementptr inbounds ptr, ptr %694, i64 1
  store ptr %73, ptr %695, align 8
  %696 = getelementptr inbounds [5 x ptr], ptr %690, i64 1
  %697 = getelementptr inbounds [5 x ptr], ptr %696, i64 0, i64 0
  store ptr %73, ptr %697, align 8
  %698 = getelementptr inbounds ptr, ptr %697, i64 1
  store ptr %73, ptr %698, align 8
  %699 = getelementptr inbounds ptr, ptr %698, i64 1
  store ptr null, ptr %699, align 8
  %700 = getelementptr inbounds ptr, ptr %699, i64 1
  store ptr %73, ptr %700, align 8
  %701 = getelementptr inbounds ptr, ptr %700, i64 1
  store ptr %73, ptr %701, align 8
  %702 = getelementptr inbounds [5 x ptr], ptr %696, i64 1
  %703 = getelementptr inbounds [5 x ptr], ptr %702, i64 0, i64 0
  store ptr null, ptr %703, align 8
  %704 = getelementptr inbounds ptr, ptr %703, i64 1
  store ptr %73, ptr %704, align 8
  %705 = getelementptr inbounds ptr, ptr %704, i64 1
  store ptr %73, ptr %705, align 8
  %706 = getelementptr inbounds ptr, ptr %705, i64 1
  store ptr %73, ptr %706, align 8
  %707 = getelementptr inbounds ptr, ptr %706, i64 1
  store ptr %73, ptr %707, align 8
  store ptr %15, ptr %75, align 8
  store i32 0, ptr %76, align 4
  br label %708

708:                                              ; preds = %718, %321
  %709 = load i32, ptr %76, align 4
  %710 = icmp slt i32 %709, 3
  br i1 %710, label %711, label %721

711:                                              ; preds = %708
  %712 = getelementptr inbounds [4 x [2 x [10 x ptr]]], ptr %67, i64 0, i64 2
  %713 = getelementptr inbounds [2 x [10 x ptr]], ptr %712, i64 0, i64 1
  %714 = getelementptr inbounds [10 x ptr], ptr %713, i64 0, i64 0
  %715 = load i32, ptr %76, align 4
  %716 = sext i32 %715 to i64
  %717 = getelementptr inbounds [3 x ptr], ptr %68, i64 0, i64 %716
  store ptr %714, ptr %717, align 8
  br label %718

718:                                              ; preds = %711
  %719 = load i32, ptr %76, align 4
  %720 = add nsw i32 %719, 1
  store i32 %720, ptr %76, align 4
  br label %708, !llvm.loop !38

721:                                              ; preds = %708
  store i32 0, ptr %76, align 4
  br label %722

722:                                              ; preds = %729, %721
  %723 = load i32, ptr %76, align 4
  %724 = icmp slt i32 %723, 2
  br i1 %724, label %725, label %732

725:                                              ; preds = %722
  %726 = load i32, ptr %76, align 4
  %727 = sext i32 %726 to i64
  %728 = getelementptr inbounds [2 x i8], ptr %71, i64 0, i64 %727
  store i8 1, ptr %728, align 1
  br label %729

729:                                              ; preds = %725
  %730 = load i32, ptr %76, align 4
  %731 = add nsw i32 %730, 1
  store i32 %731, ptr %76, align 4
  br label %722, !llvm.loop !39

732:                                              ; preds = %722
  %733 = load ptr, ptr %39, align 8
  %734 = load i32, ptr %733, align 4
  %735 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %734, i32 noundef 30)
  store i32 1895219545, ptr %63, align 4
  %736 = load ptr, ptr %64, align 8
  %737 = getelementptr inbounds [10 x [6 x ptr]], ptr %14, i64 0, i64 7
  %738 = getelementptr inbounds [6 x ptr], ptr %737, i64 0, i64 5
  %739 = load ptr, ptr %738, align 8
  %740 = load ptr, ptr %65, align 8
  store ptr %739, ptr %740, align 8
  store ptr %739, ptr %42, align 8
  %741 = icmp eq ptr %736, %739
  %742 = zext i1 %741 to i32
  %743 = sext i32 %742 to i64
  %744 = or i64 -1, %743
  %745 = load ptr, ptr %5, align 8
  %746 = load i32, ptr %745, align 4
  %747 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %746, i32 noundef 1746186364)
  %748 = trunc i32 %747 to i8
  %749 = load ptr, ptr @g_163, align 8
  store i8 %748, ptr %749, align 1
  %750 = sext i8 %748 to i32
  store i32 %750, ptr %7, align 4
  %751 = icmp ne i32 %750, 0
  br i1 %751, label %752, label %753

752:                                              ; preds = %732
  br label %753

753:                                              ; preds = %752, %732
  %754 = phi i1 [ false, %732 ], [ true, %752 ]
  %755 = zext i1 %754 to i32
  %756 = sext i32 %755 to i64
  %757 = icmp ult i64 %756, 247
  %758 = zext i1 %757 to i32
  %759 = load volatile ptr, ptr @g_73, align 8
  %760 = load ptr, ptr %759, align 8
  %761 = load i32, ptr %760, align 4
  %762 = icmp sgt i32 %758, %761
  %763 = zext i1 %762 to i32
  %764 = sext i32 %763 to i64
  %765 = icmp ult i64 -7564562726668812811, %764
  %766 = zext i1 %765 to i32
  %767 = trunc i32 %766 to i16
  %768 = load i16, ptr %4, align 2
  %769 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %767, i16 noundef zeroext %768)
  %770 = zext i16 %769 to i32
  %771 = load ptr, ptr @g_772, align 8
  %772 = load i32, ptr %771, align 4
  %773 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %770, i32 noundef %772)
  %774 = or i32 1895219545, %773
  %775 = load i16, ptr %15, align 2
  %776 = sext i16 %775 to i32
  %777 = xor i32 %774, %776
  %778 = trunc i32 %777 to i8
  %779 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %778, i8 noundef zeroext 0)
  %780 = zext i8 %779 to i32
  %781 = getelementptr inbounds [8 x i32], ptr %12, i64 0, i64 5
  store i32 %780, ptr %781, align 4
  %782 = sext i32 %780 to i64
  %783 = icmp eq i64 %782, 186
  %784 = zext i1 %783 to i32
  %785 = sext i32 %784 to i64
  %786 = or i64 41340, %785
  %787 = load ptr, ptr @g_414, align 8
  %788 = load ptr, ptr %787, align 8
  %789 = load i64, ptr %788, align 8
  %790 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %786, i64 noundef %789)
  %791 = load i16, ptr @g_65, align 2
  %792 = zext i16 %791 to i64
  %793 = icmp ult i64 %790, %792
  %794 = zext i1 %793 to i32
  %795 = sext i32 %794 to i64
  %796 = icmp sge i64 %795, 36366
  %797 = zext i1 %796 to i32
  %798 = sext i32 %797 to i64
  %799 = call i64 @safe_rshift_func_uint64_t_u_u(i64 noundef %798, i32 noundef 59)
  %800 = trunc i64 %799 to i8
  %801 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %800, i8 noundef signext -1)
  %802 = sext i8 %801 to i32
  %803 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %802, i32 noundef 2123534742)
  %804 = sext i32 %803 to i64
  %805 = icmp sgt i64 %804, 207
  %806 = zext i1 %805 to i32
  %807 = trunc i32 %806 to i8
  %808 = load i32, ptr @g_26, align 4
  %809 = trunc i32 %808 to i8
  %810 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %807, i8 noundef signext %809)
  %811 = sext i8 %810 to i64
  %812 = icmp uge i64 %811, 255
  %813 = zext i1 %812 to i32
  %814 = trunc i32 %813 to i16
  %815 = load i16, ptr %4, align 2
  %816 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %814, i16 noundef zeroext %815)
  %817 = zext i16 %816 to i32
  %818 = icmp ult i32 %735, %817
  %819 = zext i1 %818 to i32
  %820 = load i32, ptr %70, align 4
  %821 = icmp sle i32 %819, %820
  %822 = zext i1 %821 to i32
  %823 = load ptr, ptr @g_266, align 8
  %824 = load ptr, ptr %823, align 8
  %825 = load i16, ptr %824, align 2
  %826 = zext i16 %825 to i32
  %827 = xor i32 %826, %822
  %828 = trunc i32 %827 to i16
  store i16 %828, ptr %824, align 2
  store i16 %828, ptr @g_65, align 2
  %829 = zext i16 %828 to i32
  %830 = load i16, ptr %4, align 2
  %831 = zext i16 %830 to i32
  %832 = xor i32 %829, %831
  %833 = load ptr, ptr %39, align 8
  %834 = load i32, ptr %833, align 4
  %835 = icmp sge i32 %832, %834
  %836 = zext i1 %835 to i32
  %837 = load i32, ptr %11, align 4
  %838 = and i32 %837, %836
  store i32 %838, ptr %11, align 4
  br label %839

839:                                              ; preds = %753
  %840 = load i16, ptr @g_303, align 4
  %841 = trunc i16 %840 to i8
  %842 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %841, i8 noundef zeroext 3)
  %843 = zext i8 %842 to i16
  store i16 %843, ptr @g_303, align 4
  br label %317, !llvm.loop !40

844:                                              ; preds = %317
  br label %845

845:                                              ; preds = %844, %120
  %846 = load ptr, ptr %29, align 8
  %847 = icmp eq ptr %846, %28
  %848 = zext i1 %847 to i32
  %849 = load ptr, ptr @g_737, align 8
  %850 = load ptr, ptr %849, align 8
  %851 = load ptr, ptr %850, align 8
  %852 = load volatile i64, ptr %851, align 8
  %853 = icmp ne i64 %852, 0
  %854 = xor i1 %853, true
  %855 = zext i1 %854 to i32
  %856 = load ptr, ptr @g_1241, align 8
  %857 = load i16, ptr %4, align 2
  %858 = zext i16 %857 to i32
  %859 = load i16, ptr %4, align 2
  %860 = trunc i16 %859 to i8
  %861 = load i16, ptr %4, align 2
  %862 = trunc i16 %861 to i8
  %863 = load i16, ptr %4, align 2
  %864 = zext i16 %863 to i32
  %865 = load ptr, ptr @g_1211, align 8
  store i32 %864, ptr %865, align 4
  %866 = zext i32 %864 to i64
  %867 = icmp slt i64 %866, 4147824565
  br i1 %867, label %868, label %872

868:                                              ; preds = %845
  %869 = load i16, ptr %4, align 2
  %870 = zext i16 %869 to i32
  %871 = icmp ne i32 %870, 0
  br label %872

872:                                              ; preds = %868, %845
  %873 = phi i1 [ false, %845 ], [ %871, %868 ]
  %874 = zext i1 %873 to i32
  %875 = load ptr, ptr @g_163, align 8
  %876 = load i8, ptr %875, align 1
  %877 = sext i8 %876 to i32
  %878 = icmp sge i32 %874, %877
  %879 = zext i1 %878 to i32
  %880 = trunc i32 %879 to i8
  %881 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %862, i8 noundef signext %880)
  %882 = sext i8 %881 to i64
  %883 = load ptr, ptr %30, align 8
  store i64 %882, ptr %883, align 8
  %884 = load i64, ptr @g_744, align 16
  %885 = icmp ule i64 %882, %884
  %886 = zext i1 %885 to i32
  %887 = trunc i32 %886 to i8
  %888 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %860, i8 noundef signext %887)
  %889 = sext i8 %888 to i64
  %890 = or i64 %889, -1
  %891 = load ptr, ptr %31, align 8
  %892 = load i32, ptr %891, align 4
  %893 = zext i32 %892 to i64
  %894 = and i64 %893, %890
  %895 = trunc i64 %894 to i32
  store i32 %895, ptr %891, align 4
  %896 = load i32, ptr getelementptr inbounds ([9 x i32], ptr @g_603, i64 0, i64 7), align 4
  %897 = icmp sle i32 %858, %896
  %898 = zext i1 %897 to i32
  %899 = getelementptr inbounds [6 x [1 x i32]], ptr %32, i64 0, i64 3
  %900 = getelementptr inbounds [1 x i32], ptr %899, i64 0, i64 0
  %901 = load i32, ptr %900, align 4
  %902 = icmp eq i32 %898, %901
  %903 = zext i1 %902 to i32
  %904 = load ptr, ptr @g_69, align 8
  %905 = load i32, ptr %904, align 4
  %906 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %903, i32 noundef %905)
  %907 = trunc i32 %906 to i8
  %908 = load ptr, ptr @g_163, align 8
  %909 = load i8, ptr %908, align 1
  %910 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %907, i8 noundef signext %909)
  %911 = sext i8 %910 to i64
  %912 = icmp ne i64 76, %911
  %913 = zext i1 %912 to i32
  %914 = sext i32 %913 to i64
  %915 = load ptr, ptr @g_414, align 8
  %916 = load ptr, ptr %915, align 8
  %917 = load i64, ptr %916, align 8
  %918 = xor i64 %914, %917
  %919 = icmp ne i64 %918, 110
  %920 = zext i1 %919 to i32
  %921 = trunc i32 %920 to i16
  %922 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %921, i16 noundef zeroext 9)
  %923 = trunc i16 %922 to i8
  %924 = call signext i8 @safe_lshift_func_int8_t_s_s(i8 noundef signext %923, i32 noundef 5)
  %925 = sext i8 %924 to i32
  %926 = load i16, ptr %4, align 2
  %927 = zext i16 %926 to i32
  %928 = or i32 %925, %927
  %929 = sext i32 %928 to i64
  %930 = icmp ult i64 %929, 1
  %931 = zext i1 %930 to i32
  %932 = load i16, ptr %4, align 2
  %933 = zext i16 %932 to i32
  %934 = icmp sge i32 %855, %933
  %935 = zext i1 %934 to i32
  %936 = trunc i32 %935 to i16
  %937 = load i16, ptr %4, align 2
  %938 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %936, i16 noundef zeroext %937)
  br i1 true, label %939, label %940

939:                                              ; preds = %872
  br label %940

940:                                              ; preds = %939, %872
  %941 = phi i1 [ false, %872 ], [ true, %939 ]
  %942 = zext i1 %941 to i32
  %943 = load i16, ptr %4, align 2
  %944 = zext i16 %943 to i32
  %945 = icmp slt i32 %942, %944
  %946 = zext i1 %945 to i32
  %947 = load i16, ptr %4, align 2
  %948 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %947, i16 noundef signext 23100)
  %949 = sext i16 %948 to i32
  %950 = load ptr, ptr %5, align 8
  %951 = load i32, ptr %950, align 4
  %952 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %949, i32 noundef %951)
  %953 = load ptr, ptr %5, align 8
  %954 = load i32, ptr %953, align 4
  %955 = icmp sgt i32 %952, %954
  %956 = zext i1 %955 to i32
  %957 = and i32 %848, %956
  %958 = icmp ne i32 %957, 0
  br i1 %958, label %959, label %963

959:                                              ; preds = %940
  %960 = load i16, ptr %4, align 2
  %961 = zext i16 %960 to i32
  %962 = icmp ne i32 %961, 0
  br label %963

963:                                              ; preds = %959, %940
  %964 = phi i1 [ false, %940 ], [ %962, %959 ]
  %965 = zext i1 %964 to i32
  %966 = load i32, ptr %11, align 4
  %967 = or i32 %966, %965
  store i32 %967, ptr %11, align 4
  %968 = icmp ne ptr null, %24
  %969 = zext i1 %968 to i32
  %970 = load volatile ptr, ptr @g_905, align 8
  %971 = load ptr, ptr %970, align 8
  store i32 %969, ptr %971, align 4
  %972 = load volatile i8, ptr @g_1455, align 1
  %973 = add i8 %972, -1
  store volatile i8 %973, ptr @g_1455, align 1
  %974 = load i64, ptr getelementptr inbounds ([6 x i64], ptr @g_744, i64 0, i64 2), align 16
  %975 = trunc i64 %974 to i32
  store i32 %975, ptr %3, align 4
  br label %976

976:                                              ; preds = %963, %252
  %977 = load i32, ptr %3, align 4
  ret i32 %977
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @func_43(i32 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  store i32 %0, ptr %3, align 4
  store i64 %1, ptr %4, align 8
  store ptr @g_19, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  ret ptr %6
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

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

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
define internal signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %0, i16 noundef signext %1) #0 {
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
  %24 = srem i32 %21, %23
  br label %25

25:                                               ; preds = %19, %16
  %26 = phi i32 [ %18, %16 ], [ %24, %19 ]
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
