; ModuleID = '/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/02_Arithmetic_And_Bitwise/test_005.c'
source_filename = "/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/02_Arithmetic_And_Bitwise/test_005.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"1\00", align 1
@g_2 = internal global i32 -362976251, align 4
@.str.1 = private unnamed_addr constant [4 x i8] c"g_2\00", align 1
@g_5 = internal global i32 -304040953, align 4
@.str.2 = private unnamed_addr constant [4 x i8] c"g_5\00", align 1
@g_21 = internal global i8 6, align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"g_21\00", align 1
@g_22 = internal global i16 -8275, align 2
@.str.4 = private unnamed_addr constant [5 x i8] c"g_22\00", align 1
@g_23 = internal global i8 -93, align 1
@.str.5 = private unnamed_addr constant [5 x i8] c"g_23\00", align 1
@g_30 = internal global i16 -1, align 2
@.str.6 = private unnamed_addr constant [5 x i8] c"g_30\00", align 1
@g_32 = internal global i32 -650402130, align 4
@.str.7 = private unnamed_addr constant [5 x i8] c"g_32\00", align 1
@g_69 = internal global i16 0, align 2
@.str.8 = private unnamed_addr constant [5 x i8] c"g_69\00", align 1
@g_70 = internal global i16 -28225, align 2
@.str.9 = private unnamed_addr constant [5 x i8] c"g_70\00", align 1
@g_73 = internal global i8 126, align 1
@.str.10 = private unnamed_addr constant [5 x i8] c"g_73\00", align 1
@g_75 = internal global i32 1, align 4
@.str.11 = private unnamed_addr constant [5 x i8] c"g_75\00", align 1
@g_122 = internal global i64 6097613703010969568, align 8
@.str.12 = private unnamed_addr constant [6 x i8] c"g_122\00", align 1
@g_218 = internal global i64 -8897905942237420177, align 8
@.str.13 = private unnamed_addr constant [6 x i8] c"g_218\00", align 1
@g_232 = internal global i32 -1974419365, align 4
@.str.14 = private unnamed_addr constant [6 x i8] c"g_232\00", align 1
@g_234 = internal global i32 6, align 4
@.str.15 = private unnamed_addr constant [6 x i8] c"g_234\00", align 1
@g_235 = internal global i32 1388651838, align 4
@.str.16 = private unnamed_addr constant [6 x i8] c"g_235\00", align 1
@g_296 = internal global i64 7, align 8
@.str.17 = private unnamed_addr constant [6 x i8] c"g_296\00", align 1
@g_329 = internal global i32 1817930272, align 4
@.str.18 = private unnamed_addr constant [6 x i8] c"g_329\00", align 1
@g_346 = internal global i16 -28085, align 2
@.str.19 = private unnamed_addr constant [6 x i8] c"g_346\00", align 1
@g_402 = internal global i64 5, align 8
@.str.20 = private unnamed_addr constant [6 x i8] c"g_402\00", align 1
@g_418 = internal global i8 -50, align 1
@.str.21 = private unnamed_addr constant [6 x i8] c"g_418\00", align 1
@g_446 = internal global i8 -2, align 1
@.str.22 = private unnamed_addr constant [6 x i8] c"g_446\00", align 1
@g_447 = internal global i64 1273189163759071968, align 8
@.str.23 = private unnamed_addr constant [6 x i8] c"g_447\00", align 1
@g_488 = internal global i16 0, align 2
@.str.24 = private unnamed_addr constant [6 x i8] c"g_488\00", align 1
@g_491 = internal global i16 3, align 2
@.str.25 = private unnamed_addr constant [6 x i8] c"g_491\00", align 1
@g_493 = internal global i8 0, align 1
@.str.26 = private unnamed_addr constant [6 x i8] c"g_493\00", align 1
@crc32_context = internal global i32 -1, align 4
@crc32_tab = internal global [256 x i32] zeroinitializer, align 16
@.str.27 = private unnamed_addr constant [36 x i8] c"...checksum after hashing %s : %lX\0A\00", align 1
@.str.28 = private unnamed_addr constant [15 x i8] c"checksum = %X\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  store i32 0, ptr %6, align 4
  %7 = load i32, ptr %4, align 4
  %8 = icmp eq i32 %7, 2
  br i1 %8, label %9, label %16

9:                                                ; preds = %2
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds ptr, ptr %10, i64 1
  %12 = load ptr, ptr %11, align 8
  %13 = call i32 @strcmp(ptr noundef %12, ptr noundef @.str) #3
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %9
  store i32 1, ptr %6, align 4
  br label %16

16:                                               ; preds = %15, %9, %2
  call void @platform_main_begin()
  call void @crc32_gentab()
  %17 = call i64 @func_1()
  %18 = load i32, ptr @g_2, align 4
  %19 = sext i32 %18 to i64
  %20 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %19, ptr noundef @.str.1, i32 noundef %20)
  %21 = load volatile i32, ptr @g_5, align 4
  %22 = sext i32 %21 to i64
  %23 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %22, ptr noundef @.str.2, i32 noundef %23)
  %24 = load volatile i8, ptr @g_21, align 1
  %25 = sext i8 %24 to i64
  %26 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %25, ptr noundef @.str.3, i32 noundef %26)
  %27 = load i16, ptr @g_22, align 2
  %28 = sext i16 %27 to i64
  %29 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %28, ptr noundef @.str.4, i32 noundef %29)
  %30 = load volatile i8, ptr @g_23, align 1
  %31 = zext i8 %30 to i64
  %32 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %31, ptr noundef @.str.5, i32 noundef %32)
  %33 = load i16, ptr @g_30, align 2
  %34 = sext i16 %33 to i64
  %35 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %34, ptr noundef @.str.6, i32 noundef %35)
  %36 = load volatile i32, ptr @g_32, align 4
  %37 = zext i32 %36 to i64
  %38 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %37, ptr noundef @.str.7, i32 noundef %38)
  %39 = load i16, ptr @g_69, align 2
  %40 = zext i16 %39 to i64
  %41 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %40, ptr noundef @.str.8, i32 noundef %41)
  %42 = load i16, ptr @g_70, align 2
  %43 = zext i16 %42 to i64
  %44 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %43, ptr noundef @.str.9, i32 noundef %44)
  %45 = load i8, ptr @g_73, align 1
  %46 = sext i8 %45 to i64
  %47 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %46, ptr noundef @.str.10, i32 noundef %47)
  %48 = load i32, ptr @g_75, align 4
  %49 = sext i32 %48 to i64
  %50 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %49, ptr noundef @.str.11, i32 noundef %50)
  %51 = load i64, ptr @g_122, align 8
  %52 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %51, ptr noundef @.str.12, i32 noundef %52)
  %53 = load i64, ptr @g_218, align 8
  %54 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %53, ptr noundef @.str.13, i32 noundef %54)
  %55 = load i32, ptr @g_232, align 4
  %56 = zext i32 %55 to i64
  %57 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %56, ptr noundef @.str.14, i32 noundef %57)
  %58 = load i32, ptr @g_234, align 4
  %59 = sext i32 %58 to i64
  %60 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %59, ptr noundef @.str.15, i32 noundef %60)
  %61 = load i32, ptr @g_235, align 4
  %62 = zext i32 %61 to i64
  %63 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %62, ptr noundef @.str.16, i32 noundef %63)
  %64 = load i64, ptr @g_296, align 8
  %65 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %64, ptr noundef @.str.17, i32 noundef %65)
  %66 = load i32, ptr @g_329, align 4
  %67 = zext i32 %66 to i64
  %68 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %67, ptr noundef @.str.18, i32 noundef %68)
  %69 = load i16, ptr @g_346, align 2
  %70 = zext i16 %69 to i64
  %71 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %70, ptr noundef @.str.19, i32 noundef %71)
  %72 = load i64, ptr @g_402, align 8
  %73 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %72, ptr noundef @.str.20, i32 noundef %73)
  %74 = load i8, ptr @g_418, align 1
  %75 = zext i8 %74 to i64
  %76 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %75, ptr noundef @.str.21, i32 noundef %76)
  %77 = load i8, ptr @g_446, align 1
  %78 = zext i8 %77 to i64
  %79 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %78, ptr noundef @.str.22, i32 noundef %79)
  %80 = load i64, ptr @g_447, align 8
  %81 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %80, ptr noundef @.str.23, i32 noundef %81)
  %82 = load i16, ptr @g_488, align 2
  %83 = sext i16 %82 to i64
  %84 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %83, ptr noundef @.str.24, i32 noundef %84)
  %85 = load volatile i16, ptr @g_491, align 2
  %86 = sext i16 %85 to i64
  %87 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %86, ptr noundef @.str.25, i32 noundef %87)
  %88 = load volatile i8, ptr @g_493, align 1
  %89 = zext i8 %88 to i64
  %90 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %89, ptr noundef @.str.26, i32 noundef %90)
  %91 = load i32, ptr @crc32_context, align 4
  %92 = zext i32 %91 to i64
  %93 = xor i64 %92, 4294967295
  %94 = trunc i64 %93 to i32
  %95 = load i32, ptr %6, align 4
  call void @platform_main_end(i32 noundef %94, i32 noundef %95)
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
  br label %10, !llvm.loop !6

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
  br label %5, !llvm.loop !8

36:                                               ; preds = %5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @func_1() #0 {
  %1 = alloca i64, align 8
  %2 = alloca i8, align 1
  %3 = alloca i32, align 4
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i16, align 2
  %7 = alloca i32, align 4
  %8 = alloca i16, align 2
  %9 = alloca i32, align 4
  %10 = alloca i16, align 2
  %11 = alloca i64, align 8
  %12 = alloca i64, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i16, align 2
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  store i8 -11, ptr %2, align 1
  store i32 -6, ptr %3, align 4
  store i64 2683467327718166370, ptr %4, align 8
  store i32 -1, ptr %5, align 4
  store i16 0, ptr %6, align 2
  store i32 -1, ptr %7, align 4
  br label %19

19:                                               ; preds = %319, %0
  store i32 0, ptr @g_2, align 4
  br label %20

20:                                               ; preds = %307, %19
  %21 = load i32, ptr @g_2, align 4
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %23, label %312

23:                                               ; preds = %20
  store i16 -1, ptr %8, align 2
  store i32 -1850053822, ptr %9, align 4
  %24 = load i8, ptr %2, align 1
  %25 = add i8 %24, 1
  store i8 %25, ptr %2, align 1
  store i8 -10, ptr %2, align 1
  br label %26

26:                                               ; preds = %57, %23
  %27 = load i8, ptr %2, align 1
  %28 = zext i8 %27 to i32
  %29 = icmp sle i32 %28, 58
  br i1 %29, label %30, label %60

30:                                               ; preds = %26
  store i16 0, ptr %10, align 2
  store i64 1, ptr %11, align 8
  store i16 32703, ptr %10, align 2
  %31 = load volatile i32, ptr @g_5, align 4
  %32 = icmp ne i32 %31, 0
  br i1 %32, label %33, label %34

33:                                               ; preds = %30
  br label %57

34:                                               ; preds = %30
  store i16 -2, ptr %10, align 2
  br label %35

35:                                               ; preds = %44, %34
  %36 = load i16, ptr %10, align 2
  %37 = sext i16 %36 to i32
  %38 = icmp slt i32 %37, -26
  br i1 %38, label %39, label %47

39:                                               ; preds = %35
  %40 = load i64, ptr %11, align 8
  %41 = icmp ne i64 %40, 0
  br i1 %41, label %42, label %43

42:                                               ; preds = %39
  br label %47

43:                                               ; preds = %39
  br label %44

44:                                               ; preds = %43
  %45 = load i16, ptr %10, align 2
  %46 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %45, i16 noundef signext 3)
  store i16 %46, ptr %10, align 2
  br label %35, !llvm.loop !9

47:                                               ; preds = %42, %35
  %48 = load i32, ptr @g_2, align 4
  %49 = trunc i32 %48 to i16
  %50 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %49, i16 noundef signext -27588)
  %51 = sext i16 %50 to i32
  %52 = load i16, ptr %8, align 2
  %53 = zext i16 %52 to i32
  %54 = and i32 %51, %53
  %55 = load i32, ptr %3, align 4
  %56 = or i32 %55, %54
  store i32 %56, ptr %3, align 4
  br label %57

57:                                               ; preds = %47, %33
  %58 = load i8, ptr %2, align 1
  %59 = add i8 %58, 1
  store i8 %59, ptr %2, align 1
  br label %26, !llvm.loop !10

60:                                               ; preds = %26
  %61 = call zeroext i8 @safe_rshift_func_uint8_t_u_u(i8 noundef zeroext 0, i32 noundef 1)
  %62 = icmp ne i8 %61, 0
  br i1 %62, label %63, label %301

63:                                               ; preds = %60
  store i64 -2687151467189366714, ptr %12, align 8
  store i32 4, ptr %13, align 4
  store i32 2097595083, ptr %14, align 4
  %64 = load volatile i8, ptr @g_23, align 1
  %65 = add i8 %64, -1
  store volatile i8 %65, ptr @g_23, align 1
  store i8 0, ptr %2, align 1
  br label %66

66:                                               ; preds = %297, %63
  %67 = load i8, ptr %2, align 1
  %68 = zext i8 %67 to i32
  %69 = icmp eq i32 %68, 10
  br i1 %69, label %70, label %300

70:                                               ; preds = %66
  store i16 6132, ptr %15, align 2
  store i32 -8, ptr %16, align 4
  %71 = load volatile i32, ptr @g_32, align 4
  %72 = add i32 %71, 1
  store volatile i32 %72, ptr @g_32, align 4
  store i32 0, ptr %3, align 4
  br label %73

73:                                               ; preds = %278, %70
  %74 = load i32, ptr %3, align 4
  %75 = icmp slt i32 %74, -15
  br i1 %75, label %76, label %281

76:                                               ; preds = %73
  store i32 1093849996, ptr %17, align 4
  store i32 9, ptr %18, align 4
  %77 = load i32, ptr %17, align 4
  %78 = load i16, ptr %15, align 2
  %79 = sext i16 %78 to i64
  store i64 %79, ptr %4, align 8
  %80 = load i32, ptr %17, align 4
  %81 = load i64, ptr %4, align 8
  %82 = load i32, ptr %17, align 4
  store i32 %82, ptr %18, align 4
  %83 = load i64, ptr %12, align 8
  %84 = icmp ne i64 %83, 0
  br i1 %84, label %85, label %115

85:                                               ; preds = %76
  %86 = load volatile i8, ptr @g_21, align 1
  %87 = load i16, ptr %15, align 2
  %88 = sext i16 %87 to i64
  %89 = load i16, ptr %15, align 2
  %90 = load i32, ptr %17, align 4
  store i32 %90, ptr %5, align 4
  %91 = sext i32 %90 to i64
  %92 = icmp sgt i64 %91, 196
  %93 = zext i1 %92 to i32
  %94 = load volatile i32, ptr @g_32, align 4
  %95 = icmp ugt i32 %93, %94
  %96 = zext i1 %95 to i32
  %97 = trunc i32 %96 to i16
  store i16 %97, ptr @g_69, align 2
  %98 = zext i16 %97 to i64
  %99 = and i64 %98, 0
  %100 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %88, i64 noundef %99)
  %101 = load i32, ptr @g_2, align 4
  %102 = sext i32 %101 to i64
  %103 = icmp ugt i64 %100, %102
  %104 = zext i1 %103 to i32
  %105 = load i32, ptr %9, align 4
  %106 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %104, i32 noundef %105)
  %107 = xor i32 %106, -1
  %108 = zext i32 %107 to i64
  %109 = load i64, ptr %4, align 8
  %110 = and i64 %108, %109
  %111 = load i16, ptr %15, align 2
  %112 = sext i16 %111 to i64
  %113 = icmp eq i64 %110, %112
  %114 = zext i1 %113 to i32
  store i16 -6595, ptr @g_70, align 2
  br label %115

115:                                              ; preds = %85, %76
  %116 = phi i1 [ false, %76 ], [ true, %85 ]
  %117 = zext i1 %116 to i32
  %118 = load i32, ptr %13, align 4
  %119 = icmp eq i32 %117, %118
  %120 = zext i1 %119 to i32
  %121 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef 0, i32 noundef 3)
  %122 = trunc i32 %121 to i8
  %123 = load i16, ptr @g_30, align 2
  %124 = trunc i16 %123 to i8
  %125 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %122, i8 noundef zeroext %124)
  %126 = zext i8 %125 to i32
  %127 = load i32, ptr %17, align 4
  %128 = icmp sle i32 %126, %127
  %129 = zext i1 %128 to i32
  %130 = load i16, ptr @g_22, align 2
  %131 = sext i16 %130 to i32
  %132 = or i32 %129, %131
  %133 = load i16, ptr %6, align 2
  %134 = sext i16 %133 to i64
  %135 = icmp ugt i64 5, %134
  %136 = zext i1 %135 to i32
  %137 = icmp sge i32 %82, %136
  %138 = zext i1 %137 to i32
  %139 = sext i32 %138 to i64
  %140 = or i64 %139, 0
  %141 = load i16, ptr @g_22, align 2
  %142 = sext i16 %141 to i64
  %143 = or i64 %140, %142
  %144 = load i32, ptr %17, align 4
  %145 = sext i32 %144 to i64
  %146 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %143, i64 noundef %145)
  %147 = or i64 %81, %146
  %148 = load i32, ptr @g_2, align 4
  %149 = sext i32 %148 to i64
  %150 = and i64 %147, %149
  %151 = call i64 @safe_rshift_func_uint64_t_u_s(i64 noundef %150, i32 noundef 22)
  %152 = trunc i64 %151 to i32
  %153 = load i8, ptr @g_73, align 1
  %154 = sext i8 %153 to i32
  %155 = call i32 @safe_mod_func_uint32_t_u_u(i32 noundef %152, i32 noundef %154)
  %156 = load i32, ptr %9, align 4
  %157 = icmp eq i32 %155, %156
  %158 = zext i1 %157 to i32
  %159 = load i8, ptr @g_73, align 1
  %160 = sext i8 %159 to i16
  %161 = call i64 @func_47(i32 noundef %80, i32 noundef %158, i16 noundef signext %160)
  %162 = load i16, ptr @g_22, align 2
  %163 = sext i16 %162 to i64
  %164 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef %161, i64 noundef %163)
  %165 = trunc i64 %164 to i32
  store i32 %165, ptr @g_75, align 4
  %166 = load i8, ptr @g_73, align 1
  %167 = sext i8 %166 to i32
  %168 = xor i32 %165, %167
  %169 = sext i32 %168 to i64
  %170 = and i64 %169, 8222645984292343118
  %171 = load i16, ptr @g_22, align 2
  %172 = sext i16 %171 to i64
  %173 = icmp ne i64 %170, %172
  %174 = zext i1 %173 to i32
  %175 = load i16, ptr %15, align 2
  %176 = sext i16 %175 to i32
  %177 = icmp sle i32 %174, %176
  %178 = zext i1 %177 to i32
  %179 = load i8, ptr @g_73, align 1
  %180 = sext i8 %179 to i64
  %181 = load i64, ptr %12, align 8
  %182 = trunc i64 %181 to i8
  %183 = load i16, ptr @g_22, align 2
  %184 = trunc i16 %183 to i8
  %185 = call zeroext i16 @func_38(i32 noundef %178, i64 noundef %180, i8 noundef zeroext %182, i8 noundef zeroext %184)
  %186 = zext i16 %185 to i32
  %187 = xor i32 %77, %186
  %188 = load i32, ptr %7, align 4
  %189 = or i32 %188, %187
  store i32 %189, ptr %7, align 4
  %190 = load i32, ptr @g_2, align 4
  %191 = icmp ne i32 %189, %190
  %192 = zext i1 %191 to i32
  %193 = load i32, ptr %14, align 4
  %194 = and i32 %193, %192
  store i32 %194, ptr %14, align 4
  %195 = load i32, ptr %5, align 4
  %196 = load i8, ptr @g_418, align 1
  %197 = load volatile i8, ptr @g_493, align 1
  %198 = load i16, ptr %15, align 2
  %199 = load i32, ptr %18, align 4
  %200 = load i32, ptr @g_232, align 4
  %201 = load i32, ptr %17, align 4
  %202 = icmp eq i32 %201, 0
  %203 = zext i1 %202 to i32
  %204 = load i32, ptr %18, align 4
  %205 = icmp sgt i32 %203, %204
  %206 = zext i1 %205 to i32
  %207 = and i32 %200, %206
  %208 = load i32, ptr @g_75, align 4
  %209 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %207, i32 noundef %208)
  %210 = trunc i32 %209 to i16
  %211 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext -16379, i16 noundef zeroext %210)
  %212 = zext i16 %211 to i32
  %213 = load i16, ptr @g_346, align 2
  %214 = zext i16 %213 to i32
  %215 = or i32 %212, %214
  %216 = icmp sgt i32 %199, %215
  %217 = zext i1 %216 to i32
  %218 = load i32, ptr @g_232, align 4
  %219 = icmp ule i32 %217, %218
  %220 = zext i1 %219 to i32
  %221 = load i32, ptr %18, align 4
  %222 = icmp sge i32 %220, %221
  %223 = zext i1 %222 to i32
  %224 = load i32, ptr %9, align 4
  %225 = and i32 %223, %224
  store i32 %225, ptr %18, align 4
  %226 = icmp ne i32 %225, 0
  br i1 %226, label %227, label %230

227:                                              ; preds = %115
  %228 = load i32, ptr %17, align 4
  %229 = icmp ne i32 %228, 0
  br label %230

230:                                              ; preds = %227, %115
  %231 = phi i1 [ false, %115 ], [ %229, %227 ]
  %232 = zext i1 %231 to i32
  %233 = load i32, ptr %17, align 4
  %234 = icmp slt i32 %232, %233
  br i1 %234, label %239, label %235

235:                                              ; preds = %230
  br i1 true, label %239, label %236

236:                                              ; preds = %235
  %237 = load i32, ptr %18, align 4
  %238 = icmp ne i32 %237, 0
  br label %239

239:                                              ; preds = %236, %235, %230
  %240 = phi i1 [ true, %235 ], [ true, %230 ], [ %238, %236 ]
  %241 = zext i1 %240 to i32
  %242 = sext i32 %241 to i64
  %243 = load i32, ptr @g_329, align 4
  %244 = zext i32 %243 to i64
  %245 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %242, i64 noundef %244)
  %246 = trunc i64 %245 to i16
  %247 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %198, i16 noundef zeroext %246)
  %248 = zext i16 %247 to i32
  %249 = load i32, ptr %14, align 4
  %250 = xor i32 %249, %248
  store i32 %250, ptr %14, align 4
  store i32 %250, ptr %5, align 4
  %251 = load i64, ptr %12, align 8
  %252 = icmp sge i64 0, %251
  %253 = zext i1 %252 to i32
  %254 = call zeroext i8 @safe_rshift_func_uint8_t_u_u(i8 noundef zeroext %197, i32 noundef %253)
  %255 = zext i8 %254 to i64
  %256 = or i64 %255, 1268694275
  %257 = trunc i64 %256 to i32
  %258 = load i32, ptr %17, align 4
  %259 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %257, i32 noundef %258)
  %260 = icmp ne i32 %259, 0
  %261 = xor i1 %260, true
  %262 = zext i1 %261 to i32
  %263 = load i8, ptr @g_73, align 1
  %264 = load i8, ptr @g_446, align 1
  %265 = zext i8 %264 to i32
  %266 = icmp ne i32 %265, 0
  br i1 %266, label %271, label %267

267:                                              ; preds = %239
  %268 = load i16, ptr @g_30, align 2
  %269 = sext i16 %268 to i32
  %270 = icmp ne i32 %269, 0
  br i1 %270, label %271, label %272

271:                                              ; preds = %267, %239
  br label %272

272:                                              ; preds = %271, %267
  %273 = phi i1 [ false, %267 ], [ true, %271 ]
  %274 = zext i1 %273 to i32
  %275 = load i32, ptr %17, align 4
  %276 = icmp eq i32 %274, %275
  %277 = zext i1 %276 to i32
  store i32 %277, ptr %16, align 4
  br label %278

278:                                              ; preds = %272
  %279 = load i32, ptr %3, align 4
  %280 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %279, i32 noundef 1)
  store i32 %280, ptr %3, align 4
  br label %73, !llvm.loop !11

281:                                              ; preds = %73
  %282 = load i32, ptr %14, align 4
  %283 = load volatile i8, ptr @g_493, align 1
  %284 = zext i8 %283 to i32
  %285 = icmp sge i32 %282, %284
  %286 = zext i1 %285 to i32
  %287 = sext i32 %286 to i64
  %288 = load i32, ptr %14, align 4
  store i32 %288, ptr @g_232, align 4
  %289 = zext i32 %288 to i64
  %290 = or i64 3620972151, %289
  %291 = icmp sgt i64 %287, %290
  %292 = zext i1 %291 to i32
  store i32 %292, ptr @g_75, align 4
  store i32 %292, ptr %16, align 4
  %293 = load i8, ptr @g_446, align 1
  %294 = icmp ne i8 %293, 0
  br i1 %294, label %295, label %296

295:                                              ; preds = %281
  br label %300

296:                                              ; preds = %281
  br label %297

297:                                              ; preds = %296
  %298 = load i8, ptr %2, align 1
  %299 = add i8 %298, 1
  store i8 %299, ptr %2, align 1
  br label %66, !llvm.loop !12

300:                                              ; preds = %295, %66
  br label %304

301:                                              ; preds = %60
  %302 = load i16, ptr %6, align 2
  %303 = sext i16 %302 to i64
  store i64 %303, ptr %1, align 8
  br label %323

304:                                              ; preds = %300
  %305 = load i64, ptr @g_218, align 8
  %306 = trunc i64 %305 to i32
  store i32 %306, ptr %9, align 4
  br label %307

307:                                              ; preds = %304
  %308 = load i32, ptr @g_2, align 4
  %309 = trunc i32 %308 to i16
  %310 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %309, i16 noundef zeroext 1)
  %311 = zext i16 %310 to i32
  store i32 %311, ptr @g_2, align 4
  br label %20, !llvm.loop !13

312:                                              ; preds = %20
  %313 = load i16, ptr %6, align 2
  %314 = sext i16 %313 to i32
  %315 = load i32, ptr @g_75, align 4
  %316 = or i32 %315, %314
  store i32 %316, ptr @g_75, align 4
  %317 = load i32, ptr @g_234, align 4
  %318 = icmp ne i32 %317, 0
  br i1 %318, label %319, label %320

319:                                              ; preds = %312
  br label %19

320:                                              ; preds = %312
  %321 = load i16, ptr %6, align 2
  %322 = sext i16 %321 to i64
  store i64 %322, ptr %1, align 8
  br label %323

323:                                              ; preds = %320, %301
  %324 = load i64, ptr %1, align 8
  ret i64 %324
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
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.27, ptr noundef %11, i64 noundef %14)
  br label %16

16:                                               ; preds = %10, %3
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @platform_main_end(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = call i32 (ptr, ...) @printf(ptr noundef @.str.28, i32 noundef %5)
  ret void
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

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @safe_rshift_func_uint8_t_u_u(i8 noundef zeroext %0, i32 noundef %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i32, align 4
  store i8 %0, ptr %3, align 1
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp uge i32 %5, 32
  br i1 %6, label %7, label %10

7:                                                ; preds = %2
  %8 = load i8, ptr %3, align 1
  %9 = zext i8 %8 to i32
  br label %15

10:                                               ; preds = %2
  %11 = load i8, ptr %3, align 1
  %12 = zext i8 %11 to i32
  %13 = load i32, ptr %4, align 4
  %14 = ashr i32 %12, %13
  br label %15

15:                                               ; preds = %10, %7
  %16 = phi i32 [ %9, %7 ], [ %14, %10 ]
  %17 = trunc i32 %16 to i8
  ret i8 %17
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @func_38(i32 noundef %0, i64 noundef %1, i8 noundef zeroext %2, i8 noundef zeroext %3) #0 {
  %5 = alloca i16, align 2
  %6 = alloca i32, align 4
  %7 = alloca i64, align 8
  %8 = alloca i8, align 1
  %9 = alloca i8, align 1
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i64, align 8
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i8, align 1
  %17 = alloca i16, align 2
  %18 = alloca i16, align 2
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i16, align 2
  %22 = alloca i64, align 8
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i8, align 1
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i64, align 8
  %30 = alloca i8, align 1
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i16, align 2
  %34 = alloca i32, align 4
  %35 = alloca i8, align 1
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  %38 = alloca i32, align 4
  %39 = alloca i32, align 4
  %40 = alloca i32, align 4
  %41 = alloca i8, align 1
  %42 = alloca i32, align 4
  %43 = alloca i32, align 4
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca i8, align 1
  %48 = alloca i32, align 4
  %49 = alloca i8, align 1
  %50 = alloca i32, align 4
  %51 = alloca i32, align 4
  %52 = alloca i64, align 8
  %53 = alloca i8, align 1
  %54 = alloca i32, align 4
  %55 = alloca i32, align 4
  %56 = alloca i32, align 4
  %57 = alloca i32, align 4
  %58 = alloca i32, align 4
  %59 = alloca i32, align 4
  %60 = alloca i32, align 4
  %61 = alloca i8, align 1
  %62 = alloca i8, align 1
  store i32 %0, ptr %6, align 4
  store i64 %1, ptr %7, align 8
  store i8 %2, ptr %8, align 1
  store i8 %3, ptr %9, align 1
  store i32 -1095215683, ptr %10, align 4
  store i32 -1764711505, ptr %11, align 4
  store i32 -1113512585, ptr %12, align 4
  store i64 0, ptr %13, align 8
  store i32 -1, ptr %14, align 4
  store i32 -4, ptr %15, align 4
  store i8 -26, ptr %16, align 1
  store i16 -14876, ptr %17, align 2
  store i16 3080, ptr %18, align 2
  store i32 951049020, ptr %19, align 4
  store i32 384628205, ptr %20, align 4
  store i16 5014, ptr %21, align 2
  store i64 1, ptr %22, align 8
  store i32 1, ptr %23, align 4
  store i32 -1530826633, ptr %24, align 4
  store i8 9, ptr %25, align 1
  store i16 9, ptr @g_22, align 2
  br label %63

63:                                               ; preds = %213, %4
  %64 = load i16, ptr @g_22, align 2
  %65 = sext i16 %64 to i32
  %66 = icmp sge i32 %65, -15
  br i1 %66, label %67, label %216

67:                                               ; preds = %63
  store i32 -1, ptr %26, align 4
  store i32 239199991, ptr %27, align 4
  store i32 -1019552940, ptr %28, align 4
  store i64 1, ptr %29, align 8
  %68 = load i32, ptr %10, align 4
  %69 = load i64, ptr %7, align 8
  %70 = load i32, ptr @g_2, align 4
  %71 = load i64, ptr %7, align 8
  %72 = load i32, ptr %6, align 4
  %73 = load i8, ptr %9, align 1
  %74 = zext i8 %73 to i32
  %75 = load i8, ptr %9, align 1
  %76 = zext i8 %75 to i32
  %77 = icmp ne i32 %76, 0
  br i1 %77, label %79, label %78

78:                                               ; preds = %67
  br label %79

79:                                               ; preds = %78, %67
  %80 = phi i1 [ true, %67 ], [ true, %78 ]
  %81 = zext i1 %80 to i32
  %82 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef %74, i32 noundef %81)
  store i32 %82, ptr %26, align 4
  %83 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef %72, i32 noundef %82)
  %84 = load i8, ptr @g_73, align 1
  %85 = sext i8 %84 to i32
  %86 = call i32 @safe_div_func_int32_t_s_s(i32 noundef 1, i32 noundef %85)
  %87 = load i32, ptr %10, align 4
  %88 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef %86, i32 noundef %87)
  %89 = sext i32 %88 to i64
  %90 = icmp ne i64 1, %89
  %91 = zext i1 %90 to i32
  %92 = sext i32 %91 to i64
  %93 = icmp ne i64 %71, %92
  %94 = zext i1 %93 to i32
  %95 = trunc i32 %94 to i16
  %96 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %95, i16 noundef zeroext -1)
  %97 = zext i16 %96 to i32
  %98 = load i8, ptr %9, align 1
  %99 = zext i8 %98 to i32
  %100 = or i32 %97, %99
  store i32 %100, ptr %11, align 4
  %101 = icmp sgt i32 %70, %100
  %102 = zext i1 %101 to i32
  store i32 %102, ptr %12, align 4
  %103 = load i32, ptr %10, align 4
  %104 = and i32 %102, %103
  %105 = zext i32 %104 to i64
  %106 = icmp uge i64 %69, %105
  %107 = zext i1 %106 to i32
  %108 = load i32, ptr %27, align 4
  %109 = and i32 %107, %108
  %110 = icmp ule i32 %68, %109
  %111 = zext i1 %110 to i32
  %112 = load i32, ptr %10, align 4
  %113 = xor i32 %111, %112
  %114 = load i8, ptr %9, align 1
  %115 = zext i8 %114 to i32
  %116 = icmp ult i32 %113, %115
  %117 = zext i1 %116 to i32
  %118 = sext i32 %117 to i64
  %119 = load i32, ptr @g_2, align 4
  %120 = sext i32 %119 to i64
  %121 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %118, i64 noundef %120)
  %122 = load i32, ptr %27, align 4
  %123 = sext i32 %122 to i64
  %124 = icmp ult i64 %121, %123
  %125 = zext i1 %124 to i32
  %126 = sext i32 %125 to i64
  %127 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %126, i64 noundef 2)
  %128 = trunc i64 %127 to i32
  store i32 %128, ptr @g_75, align 4
  %129 = load i32, ptr %27, align 4
  %130 = sext i32 %129 to i64
  %131 = icmp sge i64 6321600646399071385, %130
  %132 = zext i1 %131 to i32
  %133 = load i32, ptr %27, align 4
  %134 = trunc i32 %133 to i8
  %135 = load i16, ptr @g_69, align 2
  %136 = add i16 %135, 1
  store i16 %136, ptr @g_69, align 2
  %137 = zext i16 %136 to i32
  %138 = xor i32 %137, -1
  %139 = load i16, ptr @g_30, align 2
  %140 = sext i16 %139 to i64
  %141 = load i32, ptr @g_2, align 4
  %142 = load i32, ptr %10, align 4
  %143 = zext i32 %142 to i64
  %144 = load i16, ptr @g_70, align 2
  %145 = zext i16 %144 to i32
  %146 = icmp ne i32 %145, 0
  br i1 %146, label %147, label %148

147:                                              ; preds = %79
  br label %148

148:                                              ; preds = %147, %79
  %149 = phi i1 [ false, %79 ], [ true, %147 ]
  %150 = zext i1 %149 to i32
  %151 = load i8, ptr %8, align 1
  %152 = zext i8 %151 to i32
  %153 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef %150, i32 noundef %152)
  %154 = load i8, ptr %9, align 1
  %155 = zext i8 %154 to i32
  %156 = icmp ne i32 %153, %155
  %157 = zext i1 %156 to i32
  %158 = load i32, ptr %28, align 4
  %159 = and i32 %158, %157
  store i32 %159, ptr %28, align 4
  %160 = trunc i32 %159 to i8
  %161 = load i32, ptr %26, align 4
  %162 = trunc i32 %161 to i8
  %163 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext %160, i8 noundef zeroext %162)
  %164 = zext i8 %163 to i32
  %165 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %143, i32 noundef %164)
  %166 = xor i64 %165, 9182787020313478817
  %167 = icmp sge i64 %140, %166
  %168 = zext i1 %167 to i32
  %169 = load i32, ptr %10, align 4
  %170 = icmp ugt i32 %168, %169
  %171 = xor i1 %170, true
  %172 = xor i1 %171, true
  %173 = zext i1 %172 to i32
  %174 = icmp sle i32 %138, %173
  %175 = zext i1 %174 to i32
  %176 = sext i32 %175 to i64
  %177 = load i64, ptr %29, align 8
  %178 = icmp uge i64 %176, %177
  %179 = zext i1 %178 to i32
  %180 = load i32, ptr %11, align 4
  %181 = and i32 %180, %179
  store i32 %181, ptr %11, align 4
  %182 = load i32, ptr %6, align 4
  %183 = xor i32 %181, %182
  %184 = zext i32 %183 to i64
  %185 = icmp slt i64 42262, %184
  %186 = zext i1 %185 to i32
  %187 = trunc i32 %186 to i8
  %188 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %134, i8 noundef zeroext %187)
  %189 = zext i8 %188 to i32
  %190 = load i16, ptr @g_70, align 2
  %191 = zext i16 %190 to i32
  %192 = icmp eq i32 %189, %191
  %193 = zext i1 %192 to i32
  %194 = trunc i32 %193 to i8
  %195 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext 107, i8 noundef signext %194)
  %196 = sext i8 %195 to i32
  %197 = load i64, ptr %13, align 8
  %198 = trunc i64 %197 to i32
  %199 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %196, i32 noundef %198)
  %200 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %132, i32 noundef %199)
  %201 = zext i32 %200 to i64
  %202 = icmp sgt i64 %201, 130
  %203 = zext i1 %202 to i32
  %204 = load i16, ptr @g_70, align 2
  %205 = zext i16 %204 to i32
  %206 = and i32 %203, %205
  %207 = load volatile i32, ptr @g_5, align 4
  %208 = or i32 %207, %206
  store volatile i32 %208, ptr @g_5, align 4
  %209 = load i8, ptr %8, align 1
  %210 = icmp ne i8 %209, 0
  br i1 %210, label %211, label %212

211:                                              ; preds = %148
  br label %217

212:                                              ; preds = %148
  br label %213

213:                                              ; preds = %212
  %214 = load i16, ptr @g_22, align 2
  %215 = add i16 %214, -1
  store i16 %215, ptr @g_22, align 2
  br label %63, !llvm.loop !14

216:                                              ; preds = %63
  br label %217

217:                                              ; preds = %216, %211
  %218 = load i64, ptr @g_122, align 8
  %219 = add i64 %218, -1
  store i64 %219, ptr @g_122, align 8
  store i32 -13, ptr %6, align 4
  br label %220

220:                                              ; preds = %1569, %217
  %221 = load i32, ptr %6, align 4
  %222 = icmp ugt i32 %221, 21
  br i1 %222, label %223, label %1574

223:                                              ; preds = %220
  store i8 0, ptr %30, align 1
  store i32 0, ptr %31, align 4
  store i32 923894969, ptr %32, align 4
  store i16 -3, ptr %33, align 2
  store i32 0, ptr %34, align 4
  store i8 1, ptr %35, align 1
  store i32 1, ptr %36, align 4
  store i32 1918821211, ptr %37, align 4
  store i32 2, ptr %38, align 4
  %224 = load i32, ptr %11, align 4
  %225 = icmp ne i32 %224, 0
  br i1 %225, label %226, label %229

226:                                              ; preds = %223
  %227 = load i8, ptr %8, align 1
  %228 = zext i8 %227 to i16
  store i16 %228, ptr %5, align 2
  br label %1622

229:                                              ; preds = %223
  store i32 -1, ptr %39, align 4
  store i32 -1, ptr %40, align 4
  store i8 -44, ptr %41, align 1
  %230 = load i16, ptr @g_69, align 2
  %231 = add i16 %230, -1
  store i16 %231, ptr @g_69, align 2
  %232 = load i64, ptr %7, align 8
  %233 = add i64 %232, 1
  store i64 %233, ptr %7, align 8
  %234 = load i32, ptr %39, align 4
  %235 = sext i32 %234 to i64
  %236 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %233, i64 noundef %235)
  %237 = icmp ne i64 %236, 0
  br i1 %237, label %238, label %242

238:                                              ; preds = %229
  %239 = load volatile i8, ptr @g_23, align 1
  %240 = zext i8 %239 to i32
  %241 = icmp ne i32 %240, 0
  br label %242

242:                                              ; preds = %238, %229
  %243 = phi i1 [ false, %229 ], [ %241, %238 ]
  %244 = zext i1 %243 to i32
  %245 = trunc i32 %244 to i8
  store i8 %245, ptr %9, align 1
  %246 = load i32, ptr %39, align 4
  %247 = load i8, ptr %8, align 1
  %248 = load i8, ptr %8, align 1
  %249 = zext i8 %248 to i64
  %250 = load i32, ptr @g_75, align 4
  %251 = icmp ne i32 %250, 0
  br i1 %251, label %252, label %256

252:                                              ; preds = %242
  %253 = load i8, ptr %8, align 1
  %254 = zext i8 %253 to i32
  %255 = icmp ne i32 %254, 0
  br label %256

256:                                              ; preds = %252, %242
  %257 = phi i1 [ false, %242 ], [ %255, %252 ]
  %258 = zext i1 %257 to i32
  %259 = load i32, ptr %40, align 4
  %260 = and i32 %259, %258
  store i32 %260, ptr %40, align 4
  %261 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef -1, i32 noundef 7)
  %262 = icmp ne i32 %261, 0
  br i1 %262, label %263, label %267

263:                                              ; preds = %256
  %264 = load i8, ptr %30, align 1
  %265 = sext i8 %264 to i32
  %266 = icmp ne i32 %265, 0
  br label %267

267:                                              ; preds = %263, %256
  %268 = phi i1 [ false, %256 ], [ %266, %263 ]
  %269 = zext i1 %268 to i32
  %270 = sext i32 %269 to i64
  %271 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %249, i64 noundef %270)
  %272 = trunc i64 %271 to i32
  store i32 %272, ptr %31, align 4
  %273 = load i64, ptr @g_122, align 8
  %274 = and i64 0, %273
  %275 = load i32, ptr %6, align 4
  store i32 %275, ptr %12, align 4
  %276 = trunc i32 %275 to i16
  %277 = call zeroext i16 @safe_lshift_func_uint16_t_u_s(i16 noundef zeroext %276, i32 noundef 12)
  %278 = load i32, ptr @g_75, align 4
  %279 = sext i32 %278 to i64
  %280 = icmp slt i64 %279, 8
  %281 = zext i1 %280 to i32
  %282 = sext i32 %281 to i64
  %283 = xor i64 %282, -4
  %284 = and i64 %283, -1
  %285 = icmp ne i64 %284, 0
  br i1 %285, label %286, label %287

286:                                              ; preds = %267
  br label %287

287:                                              ; preds = %286, %267
  %288 = phi i1 [ false, %267 ], [ true, %286 ]
  %289 = zext i1 %288 to i32
  %290 = load i16, ptr @g_70, align 2
  %291 = trunc i16 %290 to i8
  %292 = call zeroext i8 @safe_lshift_func_uint8_t_u_s(i8 noundef zeroext %291, i32 noundef 3)
  %293 = zext i8 %292 to i32
  %294 = icmp sgt i32 %246, %293
  %295 = zext i1 %294 to i32
  %296 = call zeroext i8 @safe_lshift_func_uint8_t_u_s(i8 noundef zeroext %245, i32 noundef %295)
  %297 = zext i8 %296 to i32
  %298 = call zeroext i16 @safe_lshift_func_uint16_t_u_s(i16 noundef zeroext %231, i32 noundef %297)
  %299 = trunc i16 %298 to i8
  %300 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext 109, i8 noundef zeroext %299)
  %301 = load i32, ptr %6, align 4
  %302 = trunc i32 %301 to i8
  %303 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext %300, i8 noundef zeroext %302)
  %304 = zext i8 %303 to i32
  %305 = icmp ne i32 %304, 0
  br i1 %305, label %309, label %306

306:                                              ; preds = %287
  %307 = load i32, ptr @g_2, align 4
  %308 = icmp ne i32 %307, 0
  br label %309

309:                                              ; preds = %306, %287
  %310 = phi i1 [ true, %287 ], [ %308, %306 ]
  %311 = zext i1 %310 to i32
  %312 = trunc i32 %311 to i8
  %313 = load i8, ptr @g_73, align 1
  %314 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %312, i8 noundef signext %313)
  %315 = sext i8 %314 to i32
  %316 = icmp ne i32 %315, 0
  br i1 %316, label %320, label %317

317:                                              ; preds = %309
  %318 = load i32, ptr %31, align 4
  %319 = icmp ne i32 %318, 0
  br label %320

320:                                              ; preds = %317, %309
  %321 = phi i1 [ true, %309 ], [ %319, %317 ]
  %322 = zext i1 %321 to i32
  %323 = load i8, ptr %41, align 1
  %324 = zext i8 %323 to i32
  %325 = or i32 %322, %324
  %326 = trunc i32 %325 to i8
  %327 = call zeroext i8 @safe_rshift_func_uint8_t_u_s(i8 noundef zeroext %326, i32 noundef 5)
  %328 = zext i8 %327 to i64
  %329 = load i64, ptr @g_122, align 8
  %330 = icmp uge i64 %328, %329
  %331 = zext i1 %330 to i32
  %332 = load i8, ptr %8, align 1
  %333 = zext i8 %332 to i32
  %334 = icmp slt i32 %331, %333
  %335 = zext i1 %334 to i32
  %336 = trunc i32 %335 to i16
  %337 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %336, i16 noundef signext 1)
  %338 = sext i16 %337 to i32
  store volatile i32 %338, ptr @g_5, align 4
  br label %339

339:                                              ; preds = %320
  store i32 -21, ptr %14, align 4
  br label %340

340:                                              ; preds = %1257, %339
  %341 = load i32, ptr %14, align 4
  %342 = icmp slt i32 %341, -28
  br i1 %342, label %343, label %1262

343:                                              ; preds = %340
  store i32 -715608226, ptr %42, align 4
  store i32 531684255, ptr %43, align 4
  store i32 0, ptr %44, align 4
  %344 = load i32, ptr @g_75, align 4
  %345 = load i8, ptr %16, align 1
  %346 = sext i8 %345 to i32
  %347 = load volatile i32, ptr @g_32, align 4
  %348 = trunc i32 %347 to i16
  %349 = load i32, ptr %31, align 4
  %350 = icmp ne i32 %349, 0
  br i1 %350, label %351, label %397

351:                                              ; preds = %343
  %352 = load i64, ptr %7, align 8
  %353 = load i32, ptr %42, align 4
  %354 = icmp ne i32 %353, 0
  br i1 %354, label %355, label %372

355:                                              ; preds = %351
  %356 = load i8, ptr @g_73, align 1
  %357 = call signext i8 @safe_rshift_func_int8_t_s_s(i8 noundef signext %356, i32 noundef 1)
  %358 = sext i8 %357 to i64
  %359 = load i8, ptr %30, align 1
  %360 = sext i8 %359 to i32
  store i32 %360, ptr %15, align 4
  %361 = load i32, ptr @g_75, align 4
  %362 = icmp eq i32 %360, %361
  %363 = zext i1 %362 to i32
  %364 = trunc i32 %363 to i8
  %365 = load i64, ptr %7, align 8
  %366 = trunc i64 %365 to i32
  %367 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %364, i32 noundef %366)
  %368 = sext i8 %367 to i64
  %369 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %358, i64 noundef %368)
  %370 = icmp ult i64 %369, 1
  %371 = zext i1 %370 to i32
  store i32 %371, ptr %43, align 4
  br label %372

372:                                              ; preds = %355, %351
  %373 = phi i1 [ false, %351 ], [ %370, %355 ]
  %374 = zext i1 %373 to i32
  %375 = sext i32 %374 to i64
  %376 = load i64, ptr @g_122, align 8
  %377 = or i64 %375, %376
  %378 = trunc i64 %377 to i8
  %379 = load i32, ptr %42, align 4
  %380 = trunc i32 %379 to i8
  %381 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %378, i8 noundef zeroext %380)
  %382 = zext i8 %381 to i32
  %383 = load i32, ptr %42, align 4
  %384 = icmp sgt i32 %382, %383
  br i1 %384, label %385, label %389

385:                                              ; preds = %372
  %386 = load i16, ptr @g_70, align 2
  %387 = zext i16 %386 to i32
  %388 = icmp ne i32 %387, 0
  br label %389

389:                                              ; preds = %385, %372
  %390 = phi i1 [ false, %372 ], [ %388, %385 ]
  %391 = zext i1 %390 to i32
  %392 = sext i32 %391 to i64
  %393 = icmp sgt i64 %392, 102
  %394 = zext i1 %393 to i32
  %395 = sext i32 %394 to i64
  %396 = icmp ne i64 %352, %395
  br label %397

397:                                              ; preds = %389, %343
  %398 = phi i1 [ false, %343 ], [ %396, %389 ]
  %399 = zext i1 %398 to i32
  %400 = trunc i32 %399 to i16
  %401 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %348, i16 noundef zeroext %400)
  %402 = load i32, ptr %6, align 4
  %403 = zext i32 %402 to i64
  %404 = icmp slt i64 %403, 17779
  %405 = zext i1 %404 to i32
  %406 = xor i32 %346, %405
  %407 = icmp ne i32 %406, 0
  br i1 %407, label %408, label %411

408:                                              ; preds = %397
  %409 = load i32, ptr %15, align 4
  %410 = icmp ne i32 %409, 0
  br label %411

411:                                              ; preds = %408, %397
  %412 = phi i1 [ false, %397 ], [ %410, %408 ]
  %413 = zext i1 %412 to i32
  %414 = load i16, ptr @g_70, align 2
  %415 = zext i16 %414 to i32
  %416 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef %413, i32 noundef %415)
  store i32 %416, ptr %31, align 4
  store i32 0, ptr %10, align 4
  br label %417

417:                                              ; preds = %1249, %411
  %418 = load i32, ptr %10, align 4
  %419 = icmp ult i32 %418, 47
  br i1 %419, label %420, label %1254

420:                                              ; preds = %417
  store i32 2054995733, ptr %45, align 4
  store i32 1119877687, ptr %46, align 4
  %421 = load i8, ptr %8, align 1
  %422 = load i64, ptr @g_122, align 8
  %423 = add i64 %422, 1
  store i64 %423, ptr @g_122, align 8
  %424 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef 9, i64 noundef %423)
  %425 = load i16, ptr @g_30, align 2
  %426 = sext i16 %425 to i32
  %427 = load i8, ptr %8, align 1
  %428 = zext i8 %427 to i32
  %429 = load i32, ptr %45, align 4
  %430 = zext i32 %429 to i64
  %431 = icmp ne i64 %430, 38195494
  %432 = zext i1 %431 to i32
  %433 = load i32, ptr %45, align 4
  %434 = trunc i32 %433 to i16
  %435 = load volatile i8, ptr @g_21, align 1
  %436 = sext i8 %435 to i16
  %437 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %434, i16 noundef zeroext %436)
  %438 = zext i16 %437 to i32
  %439 = load i32, ptr %10, align 4
  %440 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %438, i32 noundef %439)
  %441 = icmp ne i32 %440, 0
  br i1 %441, label %445, label %442

442:                                              ; preds = %420
  %443 = load i32, ptr %6, align 4
  %444 = icmp ne i32 %443, 0
  br label %445

445:                                              ; preds = %442, %420
  %446 = phi i1 [ true, %420 ], [ %444, %442 ]
  %447 = zext i1 %446 to i32
  %448 = load i32, ptr %42, align 4
  %449 = icmp ne i32 %447, %448
  %450 = zext i1 %449 to i32
  %451 = sext i32 %450 to i64
  %452 = load i64, ptr %7, align 8
  %453 = icmp eq i64 %451, %452
  %454 = zext i1 %453 to i32
  %455 = and i32 %428, %454
  %456 = load i8, ptr @g_73, align 1
  %457 = sext i8 %456 to i32
  %458 = xor i32 %457, %455
  %459 = trunc i32 %458 to i8
  store i8 %459, ptr @g_73, align 1
  %460 = sext i8 %459 to i32
  %461 = load i32, ptr %46, align 4
  %462 = or i32 %461, %460
  store i32 %462, ptr %46, align 4
  %463 = or i32 %426, %462
  %464 = trunc i32 %463 to i8
  %465 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %421, i8 noundef signext %464)
  %466 = sext i8 %465 to i32
  %467 = load i8, ptr %9, align 1
  %468 = zext i8 %467 to i32
  %469 = xor i32 %466, %468
  %470 = icmp ne i32 %469, 0
  br i1 %470, label %471, label %626

471:                                              ; preds = %445
  store i8 -1, ptr %47, align 1
  store i16 0, ptr @g_30, align 2
  br label %472

472:                                              ; preds = %548, %471
  %473 = load i16, ptr @g_30, align 2
  %474 = sext i16 %473 to i32
  %475 = icmp sgt i32 %474, 14
  br i1 %475, label %476, label %551

476:                                              ; preds = %472
  store i32 -1, ptr %48, align 4
  store i8 -53, ptr %49, align 1
  %477 = load i16, ptr %17, align 2
  %478 = sext i16 %477 to i32
  %479 = load volatile i8, ptr @g_23, align 1
  %480 = zext i8 %479 to i32
  %481 = xor i32 %478, %480
  %482 = sext i32 %481 to i64
  %483 = load i32, ptr @g_75, align 4
  %484 = sext i32 %483 to i64
  %485 = load i8, ptr %9, align 1
  %486 = zext i8 %485 to i32
  %487 = load i16, ptr @g_22, align 2
  %488 = load i64, ptr @g_122, align 8
  %489 = icmp ne i64 %488, 0
  br i1 %489, label %490, label %503

490:                                              ; preds = %476
  %491 = load i16, ptr %17, align 2
  %492 = sext i16 %491 to i64
  %493 = load i64, ptr %7, align 8
  store i64 %493, ptr @g_218, align 8
  %494 = icmp sge i64 %493, 143
  %495 = zext i1 %494 to i32
  %496 = trunc i32 %495 to i16
  %497 = call zeroext i16 @safe_rshift_func_uint16_t_u_s(i16 noundef zeroext %496, i32 noundef 3)
  %498 = zext i16 %497 to i32
  %499 = xor i32 %498, -1
  %500 = sext i32 %499 to i64
  %501 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef %492, i64 noundef %500)
  %502 = icmp ne i64 %501, 0
  br label %503

503:                                              ; preds = %490, %476
  %504 = phi i1 [ false, %476 ], [ %502, %490 ]
  %505 = zext i1 %504 to i32
  %506 = trunc i32 %505 to i8
  %507 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %506, i32 noundef 2)
  %508 = sext i8 %507 to i16
  %509 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %487, i16 noundef signext %508)
  %510 = load i64, ptr @g_122, align 8
  %511 = trunc i64 %510 to i32
  %512 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %486, i32 noundef %511)
  %513 = sext i32 %512 to i64
  %514 = icmp sge i64 %513, -10
  %515 = zext i1 %514 to i32
  %516 = load i16, ptr @g_70, align 2
  %517 = zext i16 %516 to i32
  %518 = icmp slt i32 %515, %517
  %519 = zext i1 %518 to i32
  %520 = load i8, ptr %9, align 1
  %521 = zext i8 %520 to i32
  %522 = or i32 %519, %521
  %523 = sext i32 %522 to i64
  %524 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %484, i64 noundef %523)
  %525 = trunc i64 %524 to i16
  %526 = call zeroext i16 @safe_rshift_func_uint16_t_u_s(i16 noundef zeroext %525, i32 noundef 6)
  %527 = load i32, ptr %42, align 4
  %528 = trunc i32 %527 to i16
  %529 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %526, i16 noundef zeroext %528)
  %530 = zext i16 %529 to i32
  %531 = icmp ne i32 %530, 0
  br i1 %531, label %532, label %533

532:                                              ; preds = %503
  br label %533

533:                                              ; preds = %532, %503
  %534 = phi i1 [ false, %503 ], [ true, %532 ]
  %535 = zext i1 %534 to i32
  %536 = sext i32 %535 to i64
  %537 = and i64 %536, 1292283285
  %538 = and i64 -7, %537
  %539 = icmp sgt i64 %538, 276812216
  %540 = zext i1 %539 to i32
  %541 = load i32, ptr %48, align 4
  %542 = icmp ne i32 %540, %541
  %543 = zext i1 %542 to i32
  %544 = sext i32 %543 to i64
  %545 = call i64 @safe_sub_func_int64_t_s_s(i64 noundef %482, i64 noundef %544)
  %546 = load i8, ptr %49, align 1
  %547 = zext i8 %546 to i32
  store i32 %547, ptr %31, align 4
  br label %548

548:                                              ; preds = %533
  %549 = load i16, ptr @g_30, align 2
  %550 = add i16 %549, 1
  store i16 %550, ptr @g_30, align 2
  br label %472, !llvm.loop !15

551:                                              ; preds = %472
  %552 = load i32, ptr %42, align 4
  store volatile i32 %552, ptr @g_5, align 4
  %553 = load i32, ptr %46, align 4
  %554 = icmp ne i32 %553, 0
  br i1 %554, label %555, label %556

555:                                              ; preds = %551
  br label %1249

556:                                              ; preds = %551
  store i64 -1, ptr %7, align 8
  br i1 true, label %557, label %616

557:                                              ; preds = %556
  %558 = load i32, ptr @g_75, align 4
  %559 = load i32, ptr %31, align 4
  %560 = load i32, ptr %43, align 4
  %561 = sext i32 %560 to i64
  %562 = xor i64 %561, 1
  %563 = trunc i64 %562 to i32
  store i32 %563, ptr %43, align 4
  %564 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %563, i32 noundef 16)
  %565 = load i32, ptr %12, align 4
  %566 = icmp eq i32 %564, %565
  %567 = zext i1 %566 to i32
  %568 = xor i32 %567, -1
  %569 = load i64, ptr @g_218, align 8
  %570 = load volatile i32, ptr @g_32, align 4
  %571 = load i32, ptr @g_232, align 4
  %572 = zext i32 %571 to i64
  %573 = xor i64 %572, 1407050501294028220
  %574 = trunc i64 %573 to i32
  store i32 %574, ptr @g_232, align 4
  %575 = icmp ne i32 %574, 0
  br i1 %575, label %580, label %576

576:                                              ; preds = %557
  %577 = load i16, ptr @g_22, align 2
  %578 = sext i16 %577 to i32
  %579 = icmp ne i32 %578, 0
  br label %580

580:                                              ; preds = %576, %557
  %581 = phi i1 [ true, %557 ], [ %579, %576 ]
  %582 = zext i1 %581 to i32
  %583 = load i16, ptr @g_70, align 2
  %584 = zext i16 %583 to i32
  %585 = or i32 %582, %584
  %586 = icmp uge i32 %570, %585
  %587 = zext i1 %586 to i32
  %588 = load i8, ptr %47, align 1
  %589 = zext i8 %588 to i32
  %590 = icmp eq i32 %587, %589
  %591 = zext i1 %590 to i32
  %592 = sext i32 %591 to i64
  %593 = load i64, ptr %7, align 8
  %594 = and i64 %592, %593
  %595 = icmp ugt i64 %569, %594
  %596 = zext i1 %595 to i32
  %597 = trunc i32 %596 to i16
  %598 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %597, i16 noundef zeroext 12693)
  %599 = load i8, ptr %47, align 1
  %600 = zext i8 %599 to i32
  %601 = load i32, ptr @g_75, align 4
  %602 = icmp sge i32 %600, %601
  %603 = zext i1 %602 to i32
  %604 = load i32, ptr %45, align 4
  %605 = trunc i32 %604 to i16
  %606 = load i32, ptr @g_2, align 4
  %607 = trunc i32 %606 to i16
  %608 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %605, i16 noundef signext %607)
  %609 = sext i16 %608 to i32
  %610 = load i32, ptr %42, align 4
  %611 = icmp slt i32 %609, %610
  %612 = zext i1 %611 to i32
  %613 = load i32, ptr @g_234, align 4
  %614 = xor i32 %613, %612
  store i32 %614, ptr @g_234, align 4
  %615 = icmp ne i32 %614, 0
  br label %616

616:                                              ; preds = %580, %556
  %617 = phi i1 [ false, %556 ], [ %615, %580 ]
  %618 = zext i1 %617 to i32
  %619 = trunc i32 %618 to i16
  %620 = load i32, ptr %6, align 4
  %621 = call zeroext i16 @safe_rshift_func_uint16_t_u_u(i16 noundef zeroext %619, i32 noundef %620)
  %622 = call signext i16 @safe_unary_minus_func_int16_t_s(i16 noundef signext %621)
  %623 = sext i16 %622 to i32
  %624 = load i32, ptr @g_235, align 4
  %625 = and i32 %624, %623
  store i32 %625, ptr @g_235, align 4
  br label %629

626:                                              ; preds = %445
  %627 = load i64, ptr %7, align 8
  %628 = trunc i64 %627 to i16
  store i16 %628, ptr %5, align 2
  br label %1622

629:                                              ; preds = %616
  store i32 25, ptr %11, align 4
  br label %630

630:                                              ; preds = %805, %629
  %631 = load i32, ptr %11, align 4
  %632 = icmp sgt i32 %631, 24
  br i1 %632, label %633, label %808

633:                                              ; preds = %630
  store i32 -1179993981, ptr %50, align 4
  store i32 1, ptr %51, align 4
  %634 = load i32, ptr @g_235, align 4
  store i32 %634, ptr %43, align 4
  %635 = load i8, ptr @g_73, align 1
  %636 = sext i8 %635 to i32
  %637 = load i32, ptr @g_75, align 4
  %638 = load i64, ptr @g_122, align 8
  %639 = trunc i64 %638 to i32
  %640 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %637, i32 noundef %639)
  %641 = call signext i16 @safe_rshift_func_int16_t_s_s(i16 noundef signext -15102, i32 noundef 15)
  %642 = icmp ne i16 %641, 0
  %643 = xor i1 %642, true
  %644 = zext i1 %643 to i32
  %645 = and i32 %640, %644
  %646 = load i32, ptr @g_235, align 4
  %647 = icmp ne i32 %646, 0
  br i1 %647, label %666, label %648

648:                                              ; preds = %633
  %649 = load i32, ptr @g_235, align 4
  %650 = load i8, ptr %9, align 1
  %651 = zext i8 %650 to i64
  %652 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %651, i64 noundef 3847204238842151947)
  %653 = trunc i64 %652 to i32
  %654 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %649, i32 noundef %653)
  %655 = zext i32 %654 to i64
  %656 = load i64, ptr %7, align 8
  %657 = icmp uge i64 %655, %656
  %658 = zext i1 %657 to i32
  %659 = xor i32 %658, -1
  %660 = load i32, ptr @g_234, align 4
  %661 = icmp sgt i32 %659, %660
  %662 = zext i1 %661 to i32
  %663 = trunc i32 %662 to i8
  store i8 %663, ptr %9, align 1
  %664 = load volatile i32, ptr @g_5, align 4
  %665 = icmp ne i32 %664, 0
  br label %666

666:                                              ; preds = %648, %633
  %667 = phi i1 [ true, %633 ], [ %665, %648 ]
  %668 = zext i1 %667 to i32
  %669 = sext i32 %668 to i64
  %670 = load i16, ptr @g_70, align 2
  %671 = zext i16 %670 to i64
  %672 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %669, i64 noundef %671)
  %673 = load i64, ptr %7, align 8
  %674 = icmp ult i64 %672, %673
  %675 = zext i1 %674 to i32
  %676 = sext i32 %675 to i64
  %677 = or i64 %676, 1
  %678 = trunc i64 %677 to i8
  %679 = call zeroext i8 @safe_rshift_func_uint8_t_u_u(i8 noundef zeroext %678, i32 noundef 7)
  %680 = zext i8 %679 to i32
  %681 = icmp ne i32 %680, 0
  br i1 %681, label %685, label %682

682:                                              ; preds = %666
  %683 = load i64, ptr %7, align 8
  %684 = icmp ne i64 %683, 0
  br label %685

685:                                              ; preds = %682, %666
  %686 = phi i1 [ true, %666 ], [ %684, %682 ]
  %687 = xor i1 %686, true
  %688 = zext i1 %687 to i32
  %689 = sext i32 %688 to i64
  %690 = xor i64 %689, -4
  %691 = call i64 @safe_lshift_func_int64_t_s_s(i64 noundef %690, i32 noundef 5)
  %692 = trunc i64 %691 to i32
  %693 = load i16, ptr @g_22, align 2
  %694 = sext i16 %693 to i32
  %695 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %692, i32 noundef %694)
  %696 = load i32, ptr %6, align 4
  %697 = zext i32 %696 to i64
  %698 = icmp ule i64 %697, 9
  %699 = zext i1 %698 to i32
  store i32 %699, ptr %15, align 4
  %700 = load i32, ptr @g_235, align 4
  %701 = icmp uge i32 %699, %700
  %702 = zext i1 %701 to i32
  %703 = icmp uge i32 %645, %702
  %704 = zext i1 %703 to i32
  %705 = load i32, ptr %45, align 4
  %706 = icmp ne i32 %705, 0
  br i1 %706, label %710, label %707

707:                                              ; preds = %685
  %708 = load i32, ptr %31, align 4
  %709 = icmp ne i32 %708, 0
  br label %710

710:                                              ; preds = %707, %685
  %711 = phi i1 [ true, %685 ], [ %709, %707 ]
  %712 = zext i1 %711 to i32
  %713 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef -1932294439, i32 noundef %712)
  %714 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %713, i32 noundef -1530310781)
  %715 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %714, i32 noundef 1969342142)
  %716 = load i32, ptr %50, align 4
  %717 = and i32 %716, %715
  store i32 %717, ptr %50, align 4
  %718 = trunc i32 %717 to i16
  %719 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %718, i16 noundef signext -1)
  %720 = sext i16 %719 to i32
  %721 = icmp slt i32 %636, %720
  %722 = zext i1 %721 to i32
  %723 = load i8, ptr %8, align 1
  %724 = zext i8 %723 to i32
  %725 = icmp ne i32 %722, %724
  %726 = zext i1 %725 to i32
  %727 = sext i32 %726 to i64
  %728 = load i32, ptr %6, align 4
  %729 = zext i32 %728 to i64
  %730 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %727, i64 noundef %729)
  %731 = trunc i64 %730 to i16
  %732 = load i8, ptr %8, align 1
  %733 = zext i8 %732 to i16
  %734 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %731, i16 noundef zeroext %733)
  %735 = zext i16 %734 to i32
  %736 = and i32 %634, %735
  %737 = load i32, ptr %46, align 4
  store i32 %737, ptr %51, align 4
  store i16 0, ptr @g_69, align 2
  br label %738

738:                                              ; preds = %795, %710
  %739 = load i16, ptr @g_69, align 2
  %740 = zext i16 %739 to i32
  %741 = icmp sge i32 %740, 29
  br i1 %741, label %742, label %798

742:                                              ; preds = %738
  store i64 -5, ptr %52, align 8
  %743 = load i32, ptr %12, align 4
  %744 = icmp ne i32 %743, 0
  br i1 %744, label %775, label %745

745:                                              ; preds = %742
  %746 = load i16, ptr @g_69, align 2
  %747 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef 487373611, i32 noundef 75309716)
  %748 = trunc i32 %747 to i16
  %749 = load volatile i32, ptr @g_32, align 4
  %750 = trunc i32 %749 to i16
  %751 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %748, i16 noundef signext %750)
  %752 = sext i16 %751 to i32
  %753 = icmp ne i32 %752, 0
  br i1 %753, label %754, label %755

754:                                              ; preds = %745
  br label %755

755:                                              ; preds = %754, %745
  %756 = phi i1 [ false, %745 ], [ true, %754 ]
  %757 = zext i1 %756 to i32
  %758 = load i32, ptr %6, align 4
  %759 = trunc i32 %758 to i8
  %760 = load volatile i32, ptr @g_32, align 4
  %761 = zext i32 %760 to i64
  %762 = call i64 @safe_rshift_func_int64_t_s_u(i64 noundef %761, i32 noundef 62)
  %763 = load i32, ptr %14, align 4
  %764 = sext i32 %763 to i64
  %765 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %762, i64 noundef %764)
  %766 = trunc i64 %765 to i8
  store i8 %766, ptr %9, align 1
  %767 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %759, i8 noundef signext %766)
  %768 = sext i8 %767 to i64
  %769 = icmp eq i64 %768, 255
  %770 = zext i1 %769 to i32
  %771 = load i8, ptr %8, align 1
  %772 = zext i8 %771 to i32
  %773 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %770, i32 noundef %772)
  %774 = icmp ne i32 %773, 0
  br label %775

775:                                              ; preds = %755, %742
  %776 = phi i1 [ true, %742 ], [ %774, %755 ]
  %777 = zext i1 %776 to i32
  %778 = sext i32 %777 to i64
  %779 = load i32, ptr %43, align 4
  %780 = sext i32 %779 to i64
  %781 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %778, i64 noundef %780)
  %782 = trunc i64 %781 to i8
  %783 = load i8, ptr %8, align 1
  %784 = zext i8 %783 to i32
  %785 = call signext i8 @safe_rshift_func_int8_t_s_s(i8 noundef signext %782, i32 noundef %784)
  %786 = sext i8 %785 to i64
  %787 = load i32, ptr %6, align 4
  %788 = zext i32 %787 to i64
  %789 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %786, i64 noundef %788)
  %790 = load i64, ptr %7, align 8
  %791 = icmp eq i64 %789, %790
  %792 = zext i1 %791 to i32
  store i32 %792, ptr %43, align 4
  %793 = load i64, ptr %52, align 8
  %794 = trunc i64 %793 to i16
  store i16 %794, ptr %5, align 2
  br label %1622

795:                                              ; No predecessors!
  %796 = load i16, ptr @g_69, align 2
  %797 = add i16 %796, 1
  store i16 %797, ptr @g_69, align 2
  br label %738, !llvm.loop !16

798:                                              ; preds = %738
  %799 = load i16, ptr @g_30, align 2
  %800 = icmp ne i16 %799, 0
  br i1 %800, label %801, label %802

801:                                              ; preds = %798
  br label %805

802:                                              ; preds = %798
  %803 = load i64, ptr @g_296, align 8
  %804 = add i64 %803, -1
  store i64 %804, ptr @g_296, align 8
  br label %805

805:                                              ; preds = %802, %801
  %806 = load i32, ptr %11, align 4
  %807 = add nsw i32 %806, -1
  store i32 %807, ptr %11, align 4
  br label %630, !llvm.loop !17

808:                                              ; preds = %630
  %809 = load i64, ptr @g_122, align 8
  %810 = load i32, ptr @g_235, align 4
  %811 = load i64, ptr @g_218, align 8
  %812 = load volatile i32, ptr @g_5, align 4
  %813 = load volatile i8, ptr @g_23, align 1
  %814 = zext i8 %813 to i32
  %815 = load i8, ptr %9, align 1
  %816 = zext i8 %815 to i32
  %817 = icmp eq i32 %814, %816
  %818 = zext i1 %817 to i32
  %819 = load i64, ptr %7, align 8
  %820 = load i64, ptr %7, align 8
  %821 = icmp ult i64 %819, %820
  %822 = zext i1 %821 to i32
  %823 = sext i32 %822 to i64
  %824 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %823, i64 noundef -882813676045634147)
  %825 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %824, i64 noundef -1)
  %826 = trunc i64 %825 to i16
  %827 = load i32, ptr %42, align 4
  %828 = trunc i32 %827 to i16
  %829 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %826, i16 noundef zeroext %828)
  %830 = zext i16 %829 to i64
  %831 = icmp ne i64 %830, 3
  br i1 %831, label %832, label %833

832:                                              ; preds = %808
  br label %833

833:                                              ; preds = %832, %808
  %834 = phi i1 [ false, %808 ], [ true, %832 ]
  %835 = zext i1 %834 to i32
  %836 = trunc i32 %835 to i8
  %837 = load i32, ptr %31, align 4
  %838 = trunc i32 %837 to i8
  %839 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %836, i8 noundef zeroext %838)
  %840 = zext i8 %839 to i32
  %841 = icmp ne i32 1, %840
  %842 = zext i1 %841 to i32
  %843 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef %842, i32 noundef 28)
  %844 = trunc i32 %843 to i16
  store i16 %844, ptr %18, align 2
  %845 = zext i16 %844 to i64
  %846 = load i64, ptr @g_218, align 8
  %847 = icmp ne i64 %845, %846
  %848 = zext i1 %847 to i32
  %849 = trunc i32 %848 to i16
  %850 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %849, i16 noundef signext 22710)
  %851 = sext i16 %850 to i64
  %852 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef 5, i64 noundef %851)
  %853 = trunc i64 %852 to i32
  store i32 %853, ptr %46, align 4
  %854 = load i64, ptr %13, align 8
  %855 = call i64 @safe_add_func_int64_t_s_s(i64 noundef -9070317298730262712, i64 noundef %854)
  %856 = trunc i64 %855 to i32
  store i32 %856, ptr %31, align 4
  %857 = sext i32 %856 to i64
  %858 = icmp sgt i64 %811, %857
  %859 = zext i1 %858 to i32
  %860 = sext i32 %859 to i64
  %861 = icmp sle i64 %860, 132
  %862 = zext i1 %861 to i32
  %863 = trunc i32 %862 to i8
  %864 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %863, i8 noundef zeroext 72)
  %865 = load volatile i8, ptr @g_21, align 1
  %866 = load i32, ptr @g_232, align 4
  %867 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef %866, i32 noundef 8)
  %868 = load i32, ptr %6, align 4
  %869 = icmp ult i32 %867, %868
  %870 = zext i1 %869 to i32
  %871 = trunc i32 %870 to i16
  %872 = load i32, ptr %43, align 4
  %873 = call signext i16 @safe_rshift_func_int16_t_s_u(i16 noundef signext %871, i32 noundef %872)
  %874 = sext i16 %873 to i64
  %875 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %874, i64 noundef 1)
  %876 = icmp uge i64 %809, 1
  %877 = zext i1 %876 to i32
  %878 = sext i32 %877 to i64
  %879 = icmp eq i64 %878, 38284
  %880 = zext i1 %879 to i32
  %881 = xor i32 %880, -1
  %882 = icmp ne i32 %881, 0
  br i1 %882, label %883, label %899

883:                                              ; preds = %833
  %884 = load i32, ptr %19, align 4
  %885 = icmp ne i32 %884, 0
  br i1 %885, label %886, label %893

886:                                              ; preds = %883
  %887 = load i32, ptr %12, align 4
  %888 = icmp ne i32 %887, 0
  br i1 %888, label %889, label %890

889:                                              ; preds = %886
  br label %1254

890:                                              ; preds = %886
  %891 = load i32, ptr @g_329, align 4
  %892 = add i32 %891, 1
  store i32 %892, ptr @g_329, align 4
  br label %898

893:                                              ; preds = %883
  %894 = load i32, ptr %31, align 4
  %895 = icmp ne i32 %894, 0
  br i1 %895, label %896, label %897

896:                                              ; preds = %893
  br label %1254

897:                                              ; preds = %893
  br label %898

898:                                              ; preds = %897, %890
  br label %972

899:                                              ; preds = %833
  store i8 -38, ptr %53, align 1
  store i32 -82662393, ptr %54, align 4
  %900 = load i8, ptr %9, align 1
  %901 = zext i8 %900 to i32
  store i32 %901, ptr %31, align 4
  %902 = load i32, ptr %46, align 4
  %903 = load i32, ptr @g_235, align 4
  %904 = icmp ne i32 %903, 0
  br i1 %904, label %905, label %939

905:                                              ; preds = %899
  %906 = call i64 @safe_div_func_int64_t_s_s(i64 noundef 5, i64 noundef 7)
  %907 = load i32, ptr %6, align 4
  %908 = zext i32 %907 to i64
  %909 = load i64, ptr @g_122, align 8
  %910 = and i64 %909, %908
  store i64 %910, ptr @g_122, align 8
  %911 = or i64 479236523235063999, %910
  %912 = icmp ne i64 %906, %911
  %913 = zext i1 %912 to i32
  %914 = load i32, ptr %6, align 4
  %915 = zext i32 %914 to i64
  %916 = icmp ne i64 2143736052510089427, %915
  %917 = zext i1 %916 to i32
  %918 = sext i32 %917 to i64
  %919 = icmp sgt i64 %918, 37679
  %920 = zext i1 %919 to i32
  %921 = xor i32 -38, %920
  %922 = load i32, ptr %54, align 4
  %923 = xor i32 %922, %921
  store i32 %923, ptr %54, align 4
  %924 = load i32, ptr %43, align 4
  %925 = or i32 %924, %923
  store i32 %925, ptr %43, align 4
  %926 = icmp ne i32 %925, 0
  br i1 %926, label %927, label %931

927:                                              ; preds = %905
  %928 = load i8, ptr %9, align 1
  %929 = zext i8 %928 to i32
  %930 = icmp ne i32 %929, 0
  br label %931

931:                                              ; preds = %927, %905
  %932 = phi i1 [ false, %905 ], [ %930, %927 ]
  br i1 %932, label %933, label %936

933:                                              ; preds = %931
  %934 = load i32, ptr %54, align 4
  %935 = icmp ne i32 %934, 0
  br i1 %935, label %937, label %936

936:                                              ; preds = %933, %931
  br label %937

937:                                              ; preds = %936, %933
  %938 = phi i1 [ true, %933 ], [ true, %936 ]
  br label %939

939:                                              ; preds = %937, %899
  %940 = phi i1 [ false, %899 ], [ %938, %937 ]
  %941 = zext i1 %940 to i32
  %942 = trunc i32 %941 to i8
  %943 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext 1, i8 noundef signext %942)
  %944 = sext i8 %943 to i64
  %945 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %944, i64 noundef 4604748919664816743)
  %946 = load i32, ptr %44, align 4
  %947 = sext i32 %946 to i64
  %948 = xor i64 %947, %945
  %949 = trunc i64 %948 to i32
  store i32 %949, ptr %44, align 4
  store i32 0, ptr @g_75, align 4
  br label %950

950:                                              ; preds = %966, %939
  %951 = load i32, ptr @g_75, align 4
  %952 = icmp sgt i32 %951, 27
  br i1 %952, label %953, label %971

953:                                              ; preds = %950
  %954 = load i32, ptr %32, align 4
  %955 = add i32 %954, 1
  store i32 %955, ptr %32, align 4
  %956 = load i8, ptr %9, align 1
  %957 = zext i8 %956 to i32
  %958 = load volatile i32, ptr @g_5, align 4
  %959 = or i32 %958, %957
  store volatile i32 %959, ptr @g_5, align 4
  %960 = load i16, ptr @g_346, align 2
  %961 = add i16 %960, 1
  store i16 %961, ptr @g_346, align 2
  %962 = load i8, ptr %8, align 1
  %963 = icmp ne i8 %962, 0
  br i1 %963, label %964, label %965

964:                                              ; preds = %953
  br label %966

965:                                              ; preds = %953
  br label %966

966:                                              ; preds = %965, %964
  %967 = load i32, ptr @g_75, align 4
  %968 = trunc i32 %967 to i8
  %969 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %968, i8 noundef zeroext 6)
  %970 = zext i8 %969 to i32
  store i32 %970, ptr @g_75, align 4
  br label %950, !llvm.loop !18

971:                                              ; preds = %950
  br label %972

972:                                              ; preds = %971, %898
  %973 = load i32, ptr %6, align 4
  %974 = load i32, ptr %42, align 4
  %975 = trunc i32 %974 to i16
  %976 = load volatile i32, ptr @g_5, align 4
  %977 = trunc i32 %976 to i16
  %978 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %975, i16 noundef zeroext %977)
  %979 = zext i16 %978 to i32
  %980 = icmp ne i32 %979, 0
  br i1 %980, label %981, label %985

981:                                              ; preds = %972
  %982 = load i16, ptr @g_346, align 2
  %983 = zext i16 %982 to i32
  %984 = icmp ne i32 %983, 0
  br label %985

985:                                              ; preds = %981, %972
  %986 = phi i1 [ false, %972 ], [ %984, %981 ]
  %987 = zext i1 %986 to i32
  %988 = trunc i32 %987 to i16
  %989 = load i32, ptr @g_232, align 4
  %990 = zext i32 %989 to i64
  %991 = icmp ne i64 %990, -5388641760415119057
  %992 = zext i1 %991 to i32
  %993 = trunc i32 %992 to i16
  %994 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %988, i16 noundef signext %993)
  %995 = sext i16 %994 to i32
  store i32 %995, ptr %43, align 4
  %996 = sext i32 %995 to i64
  %997 = load i32, ptr @g_235, align 4
  %998 = zext i32 %997 to i64
  %999 = xor i64 0, %998
  %1000 = load i16, ptr %33, align 2
  %1001 = sext i16 %1000 to i64
  %1002 = icmp ne i64 %999, %1001
  %1003 = zext i1 %1002 to i32
  %1004 = trunc i32 %1003 to i8
  %1005 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %1004, i8 noundef signext 9)
  %1006 = sext i8 %1005 to i64
  %1007 = load i32, ptr %20, align 4
  %1008 = call i64 @safe_lshift_func_uint64_t_u_s(i64 noundef %1006, i32 noundef %1007)
  %1009 = icmp ne i64 %1008, 0
  br i1 %1009, label %1013, label %1010

1010:                                             ; preds = %985
  %1011 = load i32, ptr %46, align 4
  %1012 = icmp ne i32 %1011, 0
  br label %1013

1013:                                             ; preds = %1010, %985
  %1014 = phi i1 [ true, %985 ], [ %1012, %1010 ]
  %1015 = zext i1 %1014 to i32
  %1016 = sext i32 %1015 to i64
  %1017 = icmp eq i64 %1016, -9
  %1018 = zext i1 %1017 to i32
  %1019 = load i32, ptr %6, align 4
  %1020 = zext i32 %1019 to i64
  %1021 = load i64, ptr %7, align 8
  %1022 = icmp ugt i64 %1020, %1021
  %1023 = zext i1 %1022 to i32
  %1024 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %996, i32 noundef %1023)
  %1025 = icmp ne i64 %1024, 0
  br i1 %1025, label %1026, label %1027

1026:                                             ; preds = %1013
  br label %1027

1027:                                             ; preds = %1026, %1013
  %1028 = phi i1 [ false, %1013 ], [ true, %1026 ]
  %1029 = zext i1 %1028 to i32
  %1030 = trunc i32 %1029 to i8
  %1031 = load i32, ptr %44, align 4
  %1032 = call zeroext i8 @safe_lshift_func_uint8_t_u_s(i8 noundef zeroext %1030, i32 noundef %1031)
  %1033 = zext i8 %1032 to i32
  %1034 = icmp ne i32 %1033, 0
  br i1 %1034, label %1035, label %1036

1035:                                             ; preds = %1027
  br label %1036

1036:                                             ; preds = %1035, %1027
  %1037 = phi i1 [ false, %1027 ], [ true, %1035 ]
  %1038 = zext i1 %1037 to i32
  store i32 %1038, ptr %15, align 4
  %1039 = sext i32 %1038 to i64
  %1040 = icmp sgt i64 51350, %1039
  %1041 = zext i1 %1040 to i32
  %1042 = icmp ugt i32 %973, %1041
  %1043 = zext i1 %1042 to i32
  br i1 true, label %1044, label %1101

1044:                                             ; preds = %1036
  store i32 -107775081, ptr %55, align 4
  %1045 = load i32, ptr %31, align 4
  %1046 = call i64 @safe_lshift_func_int64_t_s_s(i64 noundef -1, i32 noundef 46)
  %1047 = load i16, ptr %17, align 2
  %1048 = load i16, ptr @g_346, align 2
  %1049 = zext i16 %1048 to i32
  %1050 = icmp ne i32 %1049, 0
  br i1 %1050, label %1055, label %1051

1051:                                             ; preds = %1044
  %1052 = load i32, ptr %55, align 4
  %1053 = sext i32 %1052 to i64
  store i64 %1053, ptr @g_296, align 8
  %1054 = icmp ne i64 %1053, 0
  br label %1055

1055:                                             ; preds = %1051, %1044
  %1056 = phi i1 [ true, %1044 ], [ %1054, %1051 ]
  %1057 = zext i1 %1056 to i32
  %1058 = sext i32 %1057 to i64
  %1059 = load i8, ptr %9, align 1
  %1060 = zext i8 %1059 to i64
  %1061 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %1058, i64 noundef %1060)
  %1062 = load i64, ptr %7, align 8
  %1063 = load i32, ptr %42, align 4
  %1064 = sext i32 %1063 to i64
  %1065 = or i64 %1062, %1064
  %1066 = load i16, ptr %21, align 2
  %1067 = zext i16 %1066 to i64
  %1068 = icmp ule i64 %1065, %1067
  %1069 = zext i1 %1068 to i32
  %1070 = load i32, ptr %45, align 4
  %1071 = icmp ne i32 %1069, %1070
  %1072 = zext i1 %1071 to i32
  %1073 = sext i32 %1072 to i64
  %1074 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %1073, i64 noundef -4097134883938395453)
  %1075 = load i16, ptr @g_70, align 2
  %1076 = zext i16 %1075 to i64
  %1077 = icmp ne i64 %1074, %1076
  %1078 = zext i1 %1077 to i32
  %1079 = load i32, ptr %46, align 4
  %1080 = or i32 %1078, %1079
  %1081 = load i8, ptr %30, align 1
  %1082 = sext i8 %1081 to i32
  %1083 = icmp sgt i32 %1080, %1082
  %1084 = zext i1 %1083 to i32
  %1085 = sext i32 %1084 to i64
  %1086 = xor i64 %1061, %1085
  %1087 = load i8, ptr %9, align 1
  %1088 = zext i8 %1087 to i64
  %1089 = icmp sgt i64 %1086, %1088
  %1090 = zext i1 %1089 to i32
  %1091 = call zeroext i16 @safe_rshift_func_uint16_t_u_s(i16 noundef zeroext %1047, i32 noundef %1090)
  %1092 = zext i16 %1091 to i64
  %1093 = icmp sgt i64 %1092, 17314
  %1094 = zext i1 %1093 to i32
  %1095 = call i32 @safe_rshift_func_int32_t_s_u(i32 noundef -549725148, i32 noundef %1094)
  %1096 = load i64, ptr @g_122, align 8
  %1097 = icmp ugt i64 %1046, %1096
  %1098 = zext i1 %1097 to i32
  %1099 = load i32, ptr %46, align 4
  %1100 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %1045, i32 noundef %1099)
  store i32 %1100, ptr %19, align 4
  br label %1248

1101:                                             ; preds = %1036
  store i32 -2, ptr %56, align 4
  store i32 -314050631, ptr %57, align 4
  %1102 = load i64, ptr %7, align 8
  %1103 = icmp ne i64 %1102, 0
  br i1 %1103, label %1104, label %1105

1104:                                             ; preds = %1101
  br label %1254

1105:                                             ; preds = %1101
  %1106 = load i8, ptr %16, align 1
  %1107 = sext i8 %1106 to i32
  store i32 %1107, ptr %15, align 4
  %1108 = load volatile i32, ptr @g_5, align 4
  %1109 = call i32 @safe_unary_minus_func_int32_t_s(i32 noundef %1108)
  %1110 = sext i32 %1109 to i64
  %1111 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef 6, i64 noundef %1110)
  %1112 = trunc i64 %1111 to i32
  store i32 %1112, ptr %56, align 4
  %1113 = icmp ne i32 %1112, 0
  br i1 %1113, label %1114, label %1174

1114:                                             ; preds = %1105
  %1115 = load i8, ptr %9, align 1
  %1116 = zext i8 %1115 to i32
  %1117 = load i8, ptr %8, align 1
  %1118 = zext i8 %1117 to i32
  %1119 = icmp slt i32 %1116, %1118
  br i1 %1119, label %1123, label %1120

1120:                                             ; preds = %1114
  %1121 = load i32, ptr %6, align 4
  %1122 = icmp ne i32 %1121, 0
  br label %1123

1123:                                             ; preds = %1120, %1114
  %1124 = phi i1 [ true, %1114 ], [ %1122, %1120 ]
  %1125 = zext i1 %1124 to i32
  %1126 = sext i32 %1125 to i64
  %1127 = load i32, ptr %46, align 4
  %1128 = load i32, ptr %42, align 4
  %1129 = load i32, ptr %31, align 4
  %1130 = or i32 %1129, %1128
  store i32 %1130, ptr %31, align 4
  %1131 = load i32, ptr %6, align 4
  %1132 = load i32, ptr %56, align 4
  %1133 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef %1131, i32 noundef %1132)
  %1134 = trunc i32 %1133 to i16
  %1135 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %1134, i16 noundef signext 1)
  %1136 = sext i16 %1135 to i32
  %1137 = load i32, ptr @g_235, align 4
  %1138 = icmp uge i32 %1136, %1137
  %1139 = zext i1 %1138 to i32
  %1140 = sext i32 %1139 to i64
  %1141 = icmp ne i64 %1140, 1
  %1142 = zext i1 %1141 to i32
  %1143 = load i32, ptr %44, align 4
  %1144 = icmp sgt i32 %1142, %1143
  %1145 = zext i1 %1144 to i32
  %1146 = sext i32 %1145 to i64
  %1147 = load i64, ptr @g_218, align 8
  %1148 = or i64 %1146, %1147
  %1149 = icmp eq i64 %1148, 1
  %1150 = zext i1 %1149 to i32
  %1151 = sext i32 %1150 to i64
  %1152 = load i64, ptr %7, align 8
  %1153 = icmp ult i64 %1151, %1152
  %1154 = zext i1 %1153 to i32
  %1155 = sext i32 %1154 to i64
  %1156 = icmp slt i64 %1155, 0
  %1157 = zext i1 %1156 to i32
  %1158 = or i32 %1130, %1157
  %1159 = icmp ne i32 %1158, 0
  br i1 %1159, label %1160, label %1163

1160:                                             ; preds = %1123
  %1161 = load i32, ptr %56, align 4
  %1162 = icmp ne i32 %1161, 0
  br label %1163

1163:                                             ; preds = %1160, %1123
  %1164 = phi i1 [ false, %1123 ], [ %1162, %1160 ]
  %1165 = zext i1 %1164 to i32
  %1166 = icmp sge i32 %1127, %1165
  %1167 = zext i1 %1166 to i32
  %1168 = load i32, ptr @g_234, align 4
  %1169 = icmp slt i32 %1167, %1168
  %1170 = zext i1 %1169 to i32
  %1171 = sext i32 %1170 to i64
  %1172 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %1126, i64 noundef %1171)
  %1173 = icmp ne i64 %1172, 0
  br label %1174

1174:                                             ; preds = %1163, %1105
  %1175 = phi i1 [ false, %1105 ], [ %1173, %1163 ]
  %1176 = zext i1 %1175 to i32
  %1177 = sext i32 %1176 to i64
  %1178 = icmp sgt i64 -6, %1177
  %1179 = zext i1 %1178 to i32
  %1180 = sext i32 %1179 to i64
  %1181 = and i64 %1180, 6841061959385184446
  %1182 = load i16, ptr %21, align 2
  %1183 = zext i16 %1182 to i32
  store i32 %1183, ptr %34, align 4
  %1184 = load i64, ptr %7, align 8
  %1185 = load volatile i32, ptr @g_32, align 4
  %1186 = load i32, ptr @g_232, align 4
  %1187 = zext i32 %1186 to i64
  %1188 = call i64 @safe_lshift_func_int64_t_s_u(i64 noundef %1187, i32 noundef 58)
  %1189 = icmp ne i64 %1188, 0
  br i1 %1189, label %1191, label %1190

1190:                                             ; preds = %1174
  br label %1191

1191:                                             ; preds = %1190, %1174
  %1192 = phi i1 [ true, %1174 ], [ true, %1190 ]
  %1193 = zext i1 %1192 to i32
  store i32 %1193, ptr @g_75, align 4
  %1194 = sext i32 %1193 to i64
  %1195 = load i32, ptr @g_234, align 4
  %1196 = load i32, ptr %56, align 4
  %1197 = load i64, ptr %7, align 8
  %1198 = load i32, ptr %45, align 4
  %1199 = load i16, ptr @g_346, align 2
  %1200 = zext i16 %1199 to i32
  %1201 = icmp ult i32 %1198, %1200
  %1202 = zext i1 %1201 to i32
  %1203 = sext i32 %1202 to i64
  %1204 = icmp ugt i64 %1203, -3232259124511249497
  %1205 = zext i1 %1204 to i32
  %1206 = sext i32 %1205 to i64
  store i64 %1206, ptr @g_218, align 8
  %1207 = load i64, ptr %7, align 8
  %1208 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef %1206, i64 noundef %1207)
  store i64 %1208, ptr @g_402, align 8
  %1209 = trunc i64 %1208 to i32
  %1210 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %1196, i32 noundef %1209)
  %1211 = load i32, ptr @g_232, align 4
  %1212 = icmp ult i32 %1210, %1211
  %1213 = zext i1 %1212 to i32
  %1214 = sext i32 %1213 to i64
  store i64 %1214, ptr @g_296, align 8
  %1215 = load i8, ptr %35, align 1
  %1216 = sext i8 %1215 to i32
  store i32 %1216, ptr %31, align 4
  %1217 = icmp ne i32 %1216, 0
  br i1 %1217, label %1218, label %1219

1218:                                             ; preds = %1191
  br label %1219

1219:                                             ; preds = %1218, %1191
  %1220 = phi i1 [ false, %1191 ], [ false, %1218 ]
  %1221 = zext i1 %1220 to i32
  %1222 = and i32 %1195, %1221
  %1223 = icmp sge i64 %1194, 4181448522
  %1224 = zext i1 %1223 to i32
  %1225 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %1224, i32 noundef -672244020)
  %1226 = icmp ult i32 %1185, %1225
  %1227 = zext i1 %1226 to i32
  %1228 = load i32, ptr @g_232, align 4
  %1229 = zext i32 %1228 to i64
  %1230 = call i64 @safe_unary_minus_func_int64_t_s(i64 noundef %1229)
  %1231 = icmp ne i64 %1230, 0
  br i1 %1231, label %1232, label %1236

1232:                                             ; preds = %1219
  %1233 = load volatile i8, ptr @g_21, align 1
  %1234 = sext i8 %1233 to i32
  %1235 = icmp ne i32 %1234, 0
  br label %1236

1236:                                             ; preds = %1232, %1219
  %1237 = phi i1 [ false, %1219 ], [ %1235, %1232 ]
  %1238 = zext i1 %1237 to i32
  %1239 = sext i32 %1238 to i64
  %1240 = icmp ule i64 %1184, %1239
  %1241 = zext i1 %1240 to i32
  %1242 = sext i32 %1241 to i64
  %1243 = xor i64 -1, %1242
  %1244 = load i32, ptr %57, align 4
  %1245 = sext i32 %1244 to i64
  %1246 = or i64 %1245, %1243
  %1247 = trunc i64 %1246 to i32
  store i32 %1247, ptr %57, align 4
  br label %1248

1248:                                             ; preds = %1236, %1055
  br label %1249

1249:                                             ; preds = %1248, %555
  %1250 = load i32, ptr %10, align 4
  %1251 = trunc i32 %1250 to i16
  %1252 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %1251, i16 noundef signext 1)
  %1253 = sext i16 %1252 to i32
  store i32 %1253, ptr %10, align 4
  br label %417, !llvm.loop !19

1254:                                             ; preds = %1104, %896, %889, %417
  %1255 = load i32, ptr %42, align 4
  %1256 = trunc i32 %1255 to i16
  store i16 %1256, ptr %5, align 2
  br label %1622

1257:                                             ; No predecessors!
  %1258 = load i32, ptr %14, align 4
  %1259 = trunc i32 %1258 to i16
  %1260 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %1259, i16 noundef signext 4)
  %1261 = sext i16 %1260 to i32
  store i32 %1261, ptr %14, align 4
  br label %340, !llvm.loop !20

1262:                                             ; preds = %340
  %1263 = load i8, ptr %9, align 1
  %1264 = zext i8 %1263 to i32
  %1265 = load i32, ptr %15, align 4
  %1266 = sext i32 %1265 to i64
  %1267 = icmp eq i64 0, %1266
  %1268 = zext i1 %1267 to i32
  %1269 = trunc i32 %1268 to i16
  %1270 = load i16, ptr @g_22, align 2
  %1271 = sext i16 %1270 to i32
  %1272 = load i16, ptr @g_22, align 2
  %1273 = sext i16 %1272 to i32
  %1274 = load i16, ptr @g_22, align 2
  %1275 = sext i16 %1274 to i32
  %1276 = load i32, ptr @g_75, align 4
  %1277 = sext i32 %1276 to i64
  %1278 = icmp ne i64 %1277, 1
  %1279 = zext i1 %1278 to i32
  %1280 = icmp slt i32 %1275, %1279
  %1281 = zext i1 %1280 to i32
  %1282 = trunc i32 %1281 to i16
  %1283 = load i8, ptr %30, align 1
  %1284 = sext i8 %1283 to i16
  %1285 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %1282, i16 noundef signext %1284)
  %1286 = load volatile i8, ptr @g_23, align 1
  %1287 = zext i8 %1286 to i32
  %1288 = load i16, ptr %33, align 2
  %1289 = sext i16 %1288 to i32
  %1290 = icmp slt i32 %1287, %1289
  %1291 = zext i1 %1290 to i32
  %1292 = icmp sge i32 %1273, %1291
  %1293 = zext i1 %1292 to i32
  %1294 = load i64, ptr %22, align 8
  %1295 = load i32, ptr @g_75, align 4
  %1296 = sext i32 %1295 to i64
  %1297 = icmp ule i64 %1294, %1296
  %1298 = zext i1 %1297 to i32
  %1299 = icmp sgt i32 %1271, %1298
  %1300 = zext i1 %1299 to i32
  %1301 = sext i32 %1300 to i64
  %1302 = and i64 222, %1301
  %1303 = load i64, ptr %7, align 8
  %1304 = and i64 %1302, %1303
  %1305 = trunc i64 %1304 to i32
  %1306 = call i32 @safe_div_func_int32_t_s_s(i32 noundef -5, i32 noundef %1305)
  %1307 = sext i32 %1306 to i64
  %1308 = load i16, ptr @g_69, align 2
  %1309 = zext i16 %1308 to i64
  %1310 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %1307, i64 noundef %1309)
  %1311 = load i32, ptr %6, align 4
  %1312 = zext i32 %1311 to i64
  %1313 = icmp ult i64 %1310, %1312
  %1314 = zext i1 %1313 to i32
  %1315 = trunc i32 %1314 to i16
  %1316 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %1269, i16 noundef zeroext %1315)
  %1317 = trunc i16 %1316 to i8
  store i8 %1317, ptr @g_418, align 1
  %1318 = zext i8 %1317 to i32
  %1319 = icmp ne i32 %1318, 0
  br i1 %1319, label %1321, label %1320

1320:                                             ; preds = %1262
  br label %1321

1321:                                             ; preds = %1320, %1262
  %1322 = phi i1 [ true, %1262 ], [ true, %1320 ]
  %1323 = zext i1 %1322 to i32
  %1324 = sext i32 %1323 to i64
  %1325 = load i64, ptr %7, align 8
  %1326 = icmp ne i64 %1324, %1325
  %1327 = zext i1 %1326 to i32
  %1328 = icmp sle i32 %1264, %1327
  %1329 = zext i1 %1328 to i32
  %1330 = load i64, ptr @g_402, align 8
  %1331 = trunc i64 %1330 to i16
  %1332 = load i8, ptr %9, align 1
  %1333 = zext i8 %1332 to i32
  %1334 = call signext i16 @safe_lshift_func_int16_t_s_u(i16 noundef signext %1331, i32 noundef %1333)
  %1335 = sext i16 %1334 to i32
  %1336 = load i8, ptr %16, align 1
  %1337 = sext i8 %1336 to i32
  %1338 = xor i32 %1335, %1337
  store volatile i32 %1338, ptr @g_5, align 4
  %1339 = load i16, ptr %17, align 2
  %1340 = icmp ne i16 %1339, 0
  br i1 %1340, label %1341, label %1344

1341:                                             ; preds = %1321
  %1342 = load i8, ptr %9, align 1
  %1343 = zext i8 %1342 to i32
  store i32 %1343, ptr %31, align 4
  br label %1568

1344:                                             ; preds = %1321
  store i32 -763829294, ptr %58, align 4
  store i32 0, ptr %59, align 4
  store i32 0, ptr %60, align 4
  store i8 9, ptr %61, align 1
  store i8 -35, ptr %62, align 1
  %1345 = load i32, ptr %32, align 4
  %1346 = zext i32 %1345 to i64
  %1347 = load i32, ptr @g_232, align 4
  %1348 = add i32 %1347, -1
  store i32 %1348, ptr @g_232, align 4
  %1349 = load i8, ptr %9, align 1
  %1350 = load i64, ptr %7, align 8
  %1351 = trunc i64 %1350 to i32
  %1352 = load i64, ptr @g_218, align 8
  %1353 = trunc i64 %1352 to i32
  %1354 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %1351, i32 noundef %1353)
  %1355 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %1348, i32 noundef %1354)
  %1356 = icmp ne i32 %1355, 0
  br i1 %1356, label %1361, label %1357

1357:                                             ; preds = %1344
  %1358 = load i16, ptr @g_69, align 2
  %1359 = zext i16 %1358 to i32
  %1360 = icmp ne i32 %1359, 0
  br label %1361

1361:                                             ; preds = %1357, %1344
  %1362 = phi i1 [ true, %1344 ], [ %1360, %1357 ]
  %1363 = zext i1 %1362 to i32
  store i32 %1363, ptr %59, align 4
  br i1 %1362, label %1365, label %1364

1364:                                             ; preds = %1361
  br label %1365

1365:                                             ; preds = %1364, %1361
  %1366 = phi i1 [ true, %1361 ], [ false, %1364 ]
  %1367 = zext i1 %1366 to i32
  %1368 = sext i32 %1367 to i64
  %1369 = load i64, ptr %7, align 8
  %1370 = icmp eq i64 %1368, %1369
  %1371 = zext i1 %1370 to i32
  %1372 = trunc i32 %1371 to i8
  store i8 %1372, ptr %9, align 1
  %1373 = zext i8 %1372 to i32
  %1374 = load i8, ptr %8, align 1
  %1375 = zext i8 %1374 to i32
  %1376 = icmp ne i32 1, %1375
  %1377 = zext i1 %1376 to i32
  %1378 = sext i32 %1377 to i64
  %1379 = icmp ne i64 %1378, -7
  %1380 = zext i1 %1379 to i32
  %1381 = sext i32 %1380 to i64
  %1382 = icmp sgt i64 %1381, 2932805888
  %1383 = zext i1 %1382 to i32
  %1384 = load i8, ptr @g_446, align 1
  %1385 = zext i8 %1384 to i32
  %1386 = or i32 %1385, %1383
  %1387 = trunc i32 %1386 to i8
  store i8 %1387, ptr @g_446, align 1
  %1388 = zext i8 %1387 to i64
  %1389 = load i64, ptr @g_447, align 8
  %1390 = and i64 %1389, %1388
  store i64 %1390, ptr @g_447, align 8
  %1391 = trunc i64 %1390 to i32
  store i32 %1391, ptr %60, align 4
  %1392 = sext i32 %1391 to i64
  %1393 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef %1392, i64 noundef -1749214554279732289)
  %1394 = trunc i64 %1393 to i8
  %1395 = load i8, ptr %8, align 1
  %1396 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext %1394, i8 noundef zeroext %1395)
  %1397 = load i32, ptr %31, align 4
  %1398 = xor i32 %1373, %1397
  %1399 = sext i32 %1398 to i64
  %1400 = xor i64 %1399, 1
  %1401 = icmp ne i64 %1400, 0
  br i1 %1401, label %1402, label %1405

1402:                                             ; preds = %1365
  %1403 = load i64, ptr @g_402, align 8
  %1404 = icmp ne i64 %1403, 0
  br label %1405

1405:                                             ; preds = %1402, %1365
  %1406 = phi i1 [ false, %1365 ], [ %1404, %1402 ]
  %1407 = zext i1 %1406 to i32
  %1408 = trunc i32 %1407 to i8
  %1409 = load volatile i8, ptr @g_21, align 1
  %1410 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %1408, i8 noundef zeroext %1409)
  %1411 = zext i8 %1410 to i64
  %1412 = load i64, ptr %7, align 8
  %1413 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %1411, i64 noundef %1412)
  %1414 = icmp ule i64 %1346, %1413
  %1415 = zext i1 %1414 to i32
  %1416 = trunc i32 %1415 to i8
  %1417 = load i32, ptr %36, align 4
  %1418 = trunc i32 %1417 to i8
  %1419 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %1416, i8 noundef signext %1418)
  %1420 = sext i8 %1419 to i32
  %1421 = load i32, ptr @g_329, align 4
  %1422 = and i32 %1420, %1421
  %1423 = zext i32 %1422 to i64
  %1424 = xor i64 %1423, 2835779543
  %1425 = icmp sgt i64 %1424, 60
  %1426 = zext i1 %1425 to i32
  %1427 = call i32 @safe_unary_minus_func_int32_t_s(i32 noundef %1426)
  %1428 = load i32, ptr %6, align 4
  %1429 = zext i32 %1428 to i64
  %1430 = load i32, ptr @g_2, align 4
  %1431 = sext i32 %1430 to i64
  %1432 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %1429, i64 noundef %1431)
  %1433 = load i32, ptr @g_75, align 4
  %1434 = sext i32 %1433 to i64
  %1435 = icmp ne i64 %1432, %1434
  %1436 = zext i1 %1435 to i32
  %1437 = load i32, ptr %15, align 4
  %1438 = and i32 %1437, %1436
  store i32 %1438, ptr %15, align 4
  %1439 = load i64, ptr %7, align 8
  %1440 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef 0, i64 noundef %1439)
  %1441 = trunc i64 %1440 to i8
  %1442 = load i64, ptr %7, align 8
  %1443 = trunc i64 %1442 to i8
  %1444 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %1441, i8 noundef zeroext %1443)
  %1445 = zext i8 %1444 to i64
  %1446 = xor i64 %1445, 1
  %1447 = load i64, ptr %7, align 8
  %1448 = trunc i64 %1447 to i32
  %1449 = call i64 @safe_rshift_func_uint64_t_u_s(i64 noundef %1446, i32 noundef %1448)
  %1450 = trunc i64 %1449 to i32
  store i32 %1450, ptr @g_75, align 4
  %1451 = load i8, ptr %8, align 1
  %1452 = zext i8 %1451 to i16
  store i16 %1452, ptr @g_69, align 2
  %1453 = zext i16 %1452 to i32
  %1454 = load i32, ptr %58, align 4
  %1455 = trunc i32 %1454 to i8
  %1456 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %1455, i8 noundef signext -85)
  %1457 = sext i8 %1456 to i32
  %1458 = icmp sgt i32 %1453, %1457
  %1459 = zext i1 %1458 to i32
  %1460 = load i32, ptr %59, align 4
  %1461 = or i32 %1460, %1459
  store i32 %1461, ptr %59, align 4
  %1462 = load i64, ptr %7, align 8
  %1463 = add i64 %1462, 1
  store i64 %1463, ptr %7, align 8
  %1464 = load i16, ptr %33, align 2
  %1465 = sext i16 %1464 to i64
  %1466 = load i8, ptr %9, align 1
  %1467 = zext i8 %1466 to i32
  %1468 = load i16, ptr @g_30, align 2
  %1469 = load volatile i32, ptr @g_32, align 4
  %1470 = zext i32 %1469 to i64
  %1471 = call i64 @safe_lshift_func_int64_t_s_u(i64 noundef %1470, i32 noundef 20)
  %1472 = load i8, ptr %35, align 1
  %1473 = sext i8 %1472 to i32
  %1474 = icmp ne i32 %1473, 0
  br i1 %1474, label %1475, label %1482

1475:                                             ; preds = %1405
  store i32 249643831, ptr @g_232, align 4
  %1476 = load i32, ptr %59, align 4
  %1477 = icmp ule i32 249643831, %1476
  %1478 = zext i1 %1477 to i32
  %1479 = sext i32 %1478 to i64
  %1480 = load i64, ptr @g_296, align 8
  %1481 = icmp ne i64 %1479, %1480
  br label %1482

1482:                                             ; preds = %1475, %1405
  %1483 = phi i1 [ false, %1405 ], [ %1481, %1475 ]
  %1484 = zext i1 %1483 to i32
  %1485 = sext i32 %1484 to i64
  %1486 = icmp ne i64 %1471, %1485
  %1487 = zext i1 %1486 to i32
  %1488 = sext i32 %1487 to i64
  %1489 = xor i64 16410, %1488
  %1490 = trunc i64 %1489 to i32
  %1491 = call zeroext i16 @safe_lshift_func_uint16_t_u_u(i16 noundef zeroext %1468, i32 noundef %1490)
  store i16 %1491, ptr @g_30, align 2
  %1492 = sext i16 %1491 to i32
  store i32 %1492, ptr %60, align 4
  %1493 = icmp ne i32 %1492, 0
  br i1 %1493, label %1498, label %1494

1494:                                             ; preds = %1482
  %1495 = load i8, ptr @g_446, align 1
  %1496 = zext i8 %1495 to i32
  %1497 = icmp ne i32 %1496, 0
  br label %1498

1498:                                             ; preds = %1494, %1482
  %1499 = phi i1 [ true, %1482 ], [ %1497, %1494 ]
  %1500 = zext i1 %1499 to i32
  %1501 = load i8, ptr %61, align 1
  %1502 = zext i8 %1501 to i32
  %1503 = icmp sge i32 %1467, %1502
  %1504 = zext i1 %1503 to i32
  %1505 = load i32, ptr @g_329, align 4
  %1506 = or i32 %1504, %1505
  %1507 = zext i32 %1506 to i64
  %1508 = load i64, ptr %7, align 8
  %1509 = icmp eq i64 %1507, %1508
  %1510 = zext i1 %1509 to i32
  %1511 = sext i32 %1510 to i64
  %1512 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %1511, i64 noundef -4)
  %1513 = load i32, ptr %11, align 4
  %1514 = sext i32 %1513 to i64
  %1515 = xor i64 %1512, %1514
  %1516 = load i64, ptr %7, align 8
  %1517 = trunc i64 %1516 to i8
  %1518 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext 41, i8 noundef signext %1517)
  %1519 = load i8, ptr %61, align 1
  %1520 = load i8, ptr %35, align 1
  %1521 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %1519, i8 noundef signext %1520)
  store i8 %1521, ptr @g_73, align 1
  %1522 = load i64, ptr %7, align 8
  %1523 = trunc i64 %1522 to i8
  %1524 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %1521, i8 noundef signext %1523)
  %1525 = load i32, ptr @g_329, align 4
  %1526 = trunc i32 %1525 to i8
  %1527 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %1524, i8 noundef signext %1526)
  %1528 = sext i8 %1527 to i64
  %1529 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %1528, i64 noundef 4419720676838675266)
  %1530 = icmp ule i64 %1465, %1529
  %1531 = zext i1 %1530 to i32
  %1532 = trunc i32 %1531 to i16
  %1533 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %1532, i16 noundef signext -1)
  %1534 = sext i16 %1533 to i64
  %1535 = or i64 %1534, 0
  %1536 = load i32, ptr %12, align 4
  %1537 = sext i32 %1536 to i64
  %1538 = icmp ugt i64 %1535, %1537
  %1539 = zext i1 %1538 to i32
  %1540 = load i8, ptr %8, align 1
  %1541 = zext i8 %1540 to i32
  %1542 = or i32 %1539, %1541
  %1543 = sext i32 %1542 to i64
  %1544 = load i32, ptr %6, align 4
  %1545 = zext i32 %1544 to i64
  %1546 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %1543, i64 noundef %1545)
  %1547 = trunc i64 %1546 to i16
  %1548 = load i32, ptr %6, align 4
  %1549 = trunc i32 %1548 to i16
  %1550 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %1547, i16 noundef zeroext %1549)
  %1551 = load i8, ptr %8, align 1
  %1552 = zext i8 %1551 to i16
  %1553 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %1552, i16 noundef signext -5)
  %1554 = sext i16 %1553 to i32
  %1555 = load i32, ptr @g_75, align 4
  %1556 = icmp slt i32 %1554, %1555
  %1557 = zext i1 %1556 to i32
  %1558 = sext i32 %1557 to i64
  %1559 = icmp eq i64 %1558, 51968
  %1560 = zext i1 %1559 to i32
  %1561 = call zeroext i8 @safe_lshift_func_uint8_t_u_u(i8 noundef zeroext 118, i32 noundef %1560)
  %1562 = zext i8 %1561 to i32
  %1563 = load i32, ptr %59, align 4
  %1564 = call i32 @safe_lshift_func_int32_t_s_s(i32 noundef %1562, i32 noundef %1563)
  %1565 = trunc i32 %1564 to i8
  store i8 %1565, ptr %62, align 1
  %1566 = load volatile i8, ptr @g_493, align 1
  %1567 = add i8 %1566, 1
  store volatile i8 %1567, ptr @g_493, align 1
  br label %1568

1568:                                             ; preds = %1498, %1341
  br label %1569

1569:                                             ; preds = %1568
  %1570 = load i32, ptr %6, align 4
  %1571 = zext i32 %1570 to i64
  %1572 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %1571, i64 noundef 1)
  %1573 = trunc i64 %1572 to i32
  store i32 %1573, ptr %6, align 4
  br label %220, !llvm.loop !21

1574:                                             ; preds = %220
  %1575 = load i16, ptr @g_488, align 2
  %1576 = call signext i16 @safe_rshift_func_int16_t_s_u(i16 noundef signext %1575, i32 noundef 0)
  %1577 = sext i16 %1576 to i32
  %1578 = load i64, ptr @g_402, align 8
  %1579 = trunc i64 %1578 to i32
  %1580 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %1577, i32 noundef %1579)
  store i8 -25, ptr @g_73, align 1
  %1581 = load i32, ptr %10, align 4
  %1582 = trunc i32 %1581 to i8
  %1583 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext -25, i8 noundef signext %1582)
  %1584 = load i64, ptr %7, align 8
  %1585 = trunc i64 %1584 to i8
  %1586 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %1583, i8 noundef signext %1585)
  %1587 = load i16, ptr @g_69, align 2
  %1588 = zext i16 %1587 to i64
  %1589 = icmp slt i64 %1588, -2
  %1590 = zext i1 %1589 to i32
  %1591 = sext i32 %1590 to i64
  %1592 = icmp ne i64 -1, %1591
  %1593 = zext i1 %1592 to i32
  %1594 = icmp ne i32 %1580, %1593
  %1595 = zext i1 %1594 to i32
  store i32 %1595, ptr %23, align 4
  %1596 = load i64, ptr %7, align 8
  %1597 = icmp ne i64 %1596, 0
  br i1 %1597, label %1598, label %1599

1598:                                             ; preds = %1574
  br label %1599

1599:                                             ; preds = %1598, %1574
  %1600 = phi i1 [ false, %1574 ], [ true, %1598 ]
  %1601 = zext i1 %1600 to i32
  %1602 = call i32 @safe_lshift_func_int32_t_s_u(i32 noundef %1601, i32 noundef 29)
  %1603 = sext i32 %1602 to i64
  %1604 = call i64 @safe_unary_minus_func_uint64_t_u(i64 noundef %1603)
  %1605 = trunc i64 %1604 to i32
  %1606 = load i32, ptr %10, align 4
  %1607 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %1605, i32 noundef %1606)
  %1608 = load i32, ptr %6, align 4
  %1609 = load i64, ptr @g_122, align 8
  %1610 = trunc i64 %1609 to i32
  %1611 = load i32, ptr @g_75, align 4
  %1612 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %1610, i32 noundef %1611)
  %1613 = load i8, ptr %25, align 1
  %1614 = zext i8 %1613 to i32
  %1615 = and i32 %1612, %1614
  %1616 = sext i32 %1615 to i64
  %1617 = icmp ule i64 %1616, 0
  %1618 = zext i1 %1617 to i32
  %1619 = and i32 %1595, %1618
  store i32 %1619, ptr %15, align 4
  %1620 = load i32, ptr @g_235, align 4
  %1621 = trunc i32 %1620 to i16
  store i16 %1621, ptr %5, align 2
  br label %1622

1622:                                             ; preds = %1599, %1254, %775, %626, %226
  %1623 = load i16, ptr %5, align 2
  ret i16 %1623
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
define internal i64 @func_47(i32 noundef %0, i32 noundef %1, i16 noundef signext %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i16, align 2
  %7 = alloca i32, align 4
  store i32 %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store i16 %2, ptr %6, align 2
  store i32 5, ptr %7, align 4
  %8 = load i32, ptr %7, align 4
  %9 = sext i32 %8 to i64
  ret i64 %9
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
define internal i64 @safe_rshift_func_uint64_t_u_s(i64 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp sge i32 %8, 32
  br i1 %9, label %10, label %12

10:                                               ; preds = %7, %2
  %11 = load i64, ptr %3, align 8
  br label %17

12:                                               ; preds = %7
  %13 = load i64, ptr %3, align 8
  %14 = load i32, ptr %4, align 4
  %15 = zext i32 %14 to i64
  %16 = lshr i64 %13, %15
  br label %17

17:                                               ; preds = %12, %10
  %18 = phi i64 [ %11, %10 ], [ %16, %12 ]
  ret i64 %18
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
define internal i32 @safe_mul_func_uint32_t_u_u(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = load i32, ptr %4, align 4
  %7 = mul i32 %5, %6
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
define internal zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext %0, i8 noundef zeroext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %4, align 1
  %6 = zext i8 %5 to i32
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %2
  %9 = load i8, ptr %3, align 1
  %10 = zext i8 %9 to i32
  br label %17

11:                                               ; preds = %2
  %12 = load i8, ptr %3, align 1
  %13 = zext i8 %12 to i32
  %14 = load i8, ptr %4, align 1
  %15 = zext i8 %14 to i32
  %16 = sdiv i32 %13, %15
  br label %17

17:                                               ; preds = %11, %8
  %18 = phi i32 [ %10, %8 ], [ %16, %11 ]
  %19 = trunc i32 %18 to i8
  ret i8 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @safe_rshift_func_uint8_t_u_s(i8 noundef zeroext %0, i32 noundef %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i32, align 4
  store i8 %0, ptr %3, align 1
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp sge i32 %8, 32
  br i1 %9, label %10, label %13

10:                                               ; preds = %7, %2
  %11 = load i8, ptr %3, align 1
  %12 = zext i8 %11 to i32
  br label %18

13:                                               ; preds = %7
  %14 = load i8, ptr %3, align 1
  %15 = zext i8 %14 to i32
  %16 = load i32, ptr %4, align 4
  %17 = ashr i32 %15, %16
  br label %18

18:                                               ; preds = %13, %10
  %19 = phi i32 [ %12, %10 ], [ %17, %13 ]
  %20 = trunc i32 %19 to i8
  ret i8 %20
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
define internal zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext %0, i8 noundef zeroext %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca i8, align 1
  store i8 %0, ptr %3, align 1
  store i8 %1, ptr %4, align 1
  %5 = load i8, ptr %4, align 1
  %6 = zext i8 %5 to i32
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %2
  %9 = load i8, ptr %3, align 1
  %10 = zext i8 %9 to i32
  br label %17

11:                                               ; preds = %2
  %12 = load i8, ptr %3, align 1
  %13 = zext i8 %12 to i32
  %14 = load i8, ptr %4, align 1
  %15 = zext i8 %14 to i32
  %16 = srem i32 %13, %15
  br label %17

17:                                               ; preds = %11, %8
  %18 = phi i32 [ %10, %8 ], [ %16, %11 ]
  %19 = trunc i32 %18 to i8
  ret i8 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @safe_lshift_func_uint16_t_u_s(i16 noundef zeroext %0, i32 noundef %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i32, align 4
  store i16 %0, ptr %3, align 2
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %16, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp sge i32 %8, 32
  br i1 %9, label %16, label %10

10:                                               ; preds = %7
  %11 = load i16, ptr %3, align 2
  %12 = zext i16 %11 to i32
  %13 = load i32, ptr %4, align 4
  %14 = ashr i32 65535, %13
  %15 = icmp sgt i32 %12, %14
  br i1 %15, label %16, label %19

16:                                               ; preds = %10, %7, %2
  %17 = load i16, ptr %3, align 2
  %18 = zext i16 %17 to i32
  br label %24

19:                                               ; preds = %10
  %20 = load i16, ptr %3, align 2
  %21 = zext i16 %20 to i32
  %22 = load i32, ptr %4, align 4
  %23 = shl i32 %21, %22
  br label %24

24:                                               ; preds = %19, %16
  %25 = phi i32 [ %18, %16 ], [ %23, %19 ]
  %26 = trunc i32 %25 to i16
  ret i16 %26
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
define internal i32 @safe_mul_func_int32_t_s_s(i32 noundef %0, i32 noundef %1) #0 {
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
  %13 = sdiv i32 2147483647, %12
  %14 = icmp sgt i32 %11, %13
  br i1 %14, label %51, label %15

15:                                               ; preds = %10, %7, %2
  %16 = load i32, ptr %3, align 4
  %17 = icmp sgt i32 %16, 0
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = load i32, ptr %4, align 4
  %20 = icmp sle i32 %19, 0
  br i1 %20, label %21, label %26

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4
  %23 = load i32, ptr %3, align 4
  %24 = sdiv i32 -2147483648, %23
  %25 = icmp slt i32 %22, %24
  br i1 %25, label %51, label %26

26:                                               ; preds = %21, %18, %15
  %27 = load i32, ptr %3, align 4
  %28 = icmp sle i32 %27, 0
  br i1 %28, label %29, label %37

29:                                               ; preds = %26
  %30 = load i32, ptr %4, align 4
  %31 = icmp sgt i32 %30, 0
  br i1 %31, label %32, label %37

32:                                               ; preds = %29
  %33 = load i32, ptr %3, align 4
  %34 = load i32, ptr %4, align 4
  %35 = sdiv i32 -2147483648, %34
  %36 = icmp slt i32 %33, %35
  br i1 %36, label %51, label %37

37:                                               ; preds = %32, %29, %26
  %38 = load i32, ptr %3, align 4
  %39 = icmp sle i32 %38, 0
  br i1 %39, label %40, label %53

40:                                               ; preds = %37
  %41 = load i32, ptr %4, align 4
  %42 = icmp sle i32 %41, 0
  br i1 %42, label %43, label %53

43:                                               ; preds = %40
  %44 = load i32, ptr %3, align 4
  %45 = icmp ne i32 %44, 0
  br i1 %45, label %46, label %53

46:                                               ; preds = %43
  %47 = load i32, ptr %4, align 4
  %48 = load i32, ptr %3, align 4
  %49 = sdiv i32 2147483647, %48
  %50 = icmp slt i32 %47, %49
  br i1 %50, label %51, label %53

51:                                               ; preds = %46, %32, %21, %10
  %52 = load i32, ptr %3, align 4
  br label %57

53:                                               ; preds = %46, %43, %40, %37
  %54 = load i32, ptr %3, align 4
  %55 = load i32, ptr %4, align 4
  %56 = mul nsw i32 %54, %55
  br label %57

57:                                               ; preds = %53, %51
  %58 = phi i32 [ %52, %51 ], [ %56, %53 ]
  ret i32 %58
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
define internal zeroext i16 @safe_rshift_func_uint16_t_u_s(i16 noundef zeroext %0, i32 noundef %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i32, align 4
  store i16 %0, ptr %3, align 2
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp sge i32 %8, 32
  br i1 %9, label %10, label %13

10:                                               ; preds = %7, %2
  %11 = load i16, ptr %3, align 2
  %12 = zext i16 %11 to i32
  br label %18

13:                                               ; preds = %7
  %14 = load i16, ptr %3, align 2
  %15 = zext i16 %14 to i32
  %16 = load i32, ptr %4, align 4
  %17 = ashr i32 %15, %16
  br label %18

18:                                               ; preds = %13, %10
  %19 = phi i32 [ %12, %10 ], [ %17, %13 ]
  %20 = trunc i32 %19 to i16
  ret i16 %20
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
define internal signext i16 @safe_unary_minus_func_int16_t_s(i16 noundef signext %0) #0 {
  %2 = alloca i16, align 2
  store i16 %0, ptr %2, align 2
  %3 = load i16, ptr %2, align 2
  %4 = sext i16 %3 to i32
  %5 = sub nsw i32 0, %4
  %6 = trunc i32 %5 to i16
  ret i16 %6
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
define internal i64 @safe_lshift_func_int64_t_s_s(i64 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i64, ptr %3, align 8
  %6 = icmp slt i64 %5, 0
  br i1 %6, label %19, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp slt i32 %8, 0
  br i1 %9, label %19, label %10

10:                                               ; preds = %7
  %11 = load i32, ptr %4, align 4
  %12 = icmp sge i32 %11, 32
  br i1 %12, label %19, label %13

13:                                               ; preds = %10
  %14 = load i64, ptr %3, align 8
  %15 = load i32, ptr %4, align 4
  %16 = zext i32 %15 to i64
  %17 = ashr i64 9223372036854775807, %16
  %18 = icmp sgt i64 %14, %17
  br i1 %18, label %19, label %21

19:                                               ; preds = %13, %10, %7, %2
  %20 = load i64, ptr %3, align 8
  br label %26

21:                                               ; preds = %13
  %22 = load i64, ptr %3, align 8
  %23 = load i32, ptr %4, align 4
  %24 = zext i32 %23 to i64
  %25 = shl i64 %22, %24
  br label %26

26:                                               ; preds = %21, %19
  %27 = phi i64 [ %20, %19 ], [ %25, %21 ]
  ret i64 %27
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
define internal i64 @safe_rshift_func_int64_t_s_u(i64 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i64, ptr %3, align 8
  %6 = icmp slt i64 %5, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %2
  %8 = load i32, ptr %4, align 4
  %9 = icmp uge i32 %8, 32
  br i1 %9, label %10, label %12

10:                                               ; preds = %7, %2
  %11 = load i64, ptr %3, align 8
  br label %17

12:                                               ; preds = %7
  %13 = load i64, ptr %3, align 8
  %14 = load i32, ptr %4, align 4
  %15 = zext i32 %14 to i64
  %16 = ashr i64 %13, %15
  br label %17

17:                                               ; preds = %12, %10
  %18 = phi i64 [ %11, %10 ], [ %16, %12 ]
  ret i64 %18
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @safe_rshift_func_int16_t_s_u(i16 noundef signext %0, i32 noundef %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i32, align 4
  store i16 %0, ptr %3, align 2
  store i32 %1, ptr %4, align 4
  %5 = load i16, ptr %3, align 2
  %6 = sext i16 %5 to i32
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %11, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 4
  %10 = icmp uge i32 %9, 32
  br i1 %10, label %11, label %14

11:                                               ; preds = %8, %2
  %12 = load i16, ptr %3, align 2
  %13 = sext i16 %12 to i32
  br label %19

14:                                               ; preds = %8
  %15 = load i16, ptr %3, align 2
  %16 = sext i16 %15 to i32
  %17 = load i32, ptr %4, align 4
  %18 = ashr i32 %16, %17
  br label %19

19:                                               ; preds = %14, %11
  %20 = phi i32 [ %13, %11 ], [ %18, %14 ]
  %21 = trunc i32 %20 to i16
  ret i16 %21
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
define internal i64 @safe_mod_func_uint64_t_u_u(i64 noundef %0, i64 noundef %1) #0 {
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
  %12 = urem i64 %10, %11
  br label %13

13:                                               ; preds = %9, %7
  %14 = phi i64 [ %8, %7 ], [ %12, %9 ]
  ret i64 %14
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @safe_unary_minus_func_int32_t_s(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = icmp eq i32 %3, -2147483648
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = load i32, ptr %2, align 4
  br label %10

7:                                                ; preds = %1
  %8 = load i32, ptr %2, align 4
  %9 = sub nsw i32 0, %8
  br label %10

10:                                               ; preds = %7, %5
  %11 = phi i32 [ %6, %5 ], [ %9, %7 ]
  ret i32 %11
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
define internal zeroext i16 @safe_lshift_func_uint16_t_u_u(i16 noundef zeroext %0, i32 noundef %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i32, align 4
  store i16 %0, ptr %3, align 2
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp uge i32 %5, 32
  br i1 %6, label %13, label %7

7:                                                ; preds = %2
  %8 = load i16, ptr %3, align 2
  %9 = zext i16 %8 to i32
  %10 = load i32, ptr %4, align 4
  %11 = ashr i32 65535, %10
  %12 = icmp sgt i32 %9, %11
  br i1 %12, label %13, label %16

13:                                               ; preds = %7, %2
  %14 = load i16, ptr %3, align 2
  %15 = zext i16 %14 to i32
  br label %21

16:                                               ; preds = %7
  %17 = load i16, ptr %3, align 2
  %18 = zext i16 %17 to i32
  %19 = load i32, ptr %4, align 4
  %20 = shl i32 %18, %19
  br label %21

21:                                               ; preds = %16, %13
  %22 = phi i32 [ %15, %13 ], [ %20, %16 ]
  %23 = trunc i32 %22 to i16
  ret i16 %23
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

declare i32 @printf(ptr noundef, ...) #2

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
attributes #3 = { nounwind willreturn memory(read) }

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
