; ModuleID = '/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/02_Arithmetic_And_Bitwise/test_001.c'
source_filename = "/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/02_Arithmetic_And_Bitwise/test_001.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"1\00", align 1
@g_2 = internal global i8 7, align 1
@.str.1 = private unnamed_addr constant [4 x i8] c"g_2\00", align 1
@g_3 = internal global i16 1, align 2
@.str.2 = private unnamed_addr constant [4 x i8] c"g_3\00", align 1
@g_21 = internal global i32 13977918, align 4
@.str.3 = private unnamed_addr constant [5 x i8] c"g_21\00", align 1
@g_22 = internal global i64 701021838691228956, align 8
@.str.4 = private unnamed_addr constant [5 x i8] c"g_22\00", align 1
@g_41 = internal global i16 4, align 2
@.str.5 = private unnamed_addr constant [5 x i8] c"g_41\00", align 1
@g_62 = internal global i64 1, align 8
@.str.6 = private unnamed_addr constant [5 x i8] c"g_62\00", align 1
@g_66 = internal global i32 1199165313, align 4
@.str.7 = private unnamed_addr constant [5 x i8] c"g_66\00", align 1
@g_95 = internal global i64 3301856857172737766, align 8
@.str.8 = private unnamed_addr constant [5 x i8] c"g_95\00", align 1
@g_99 = internal global i64 -9, align 8
@.str.9 = private unnamed_addr constant [5 x i8] c"g_99\00", align 1
@g_103 = internal global i8 0, align 1
@.str.10 = private unnamed_addr constant [6 x i8] c"g_103\00", align 1
@crc32_context = internal global i32 -1, align 4
@crc32_tab = internal global [256 x i32] zeroinitializer, align 16
@.str.11 = private unnamed_addr constant [36 x i8] c"...checksum after hashing %s : %lX\0A\00", align 1
@.str.12 = private unnamed_addr constant [15 x i8] c"checksum = %X\0A\00", align 1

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
  %17 = call signext i8 @func_1()
  %18 = load i8, ptr @g_2, align 1
  %19 = zext i8 %18 to i64
  %20 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %19, ptr noundef @.str.1, i32 noundef %20)
  %21 = load i16, ptr @g_3, align 2
  %22 = zext i16 %21 to i64
  %23 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %22, ptr noundef @.str.2, i32 noundef %23)
  %24 = load i32, ptr @g_21, align 4
  %25 = zext i32 %24 to i64
  %26 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %25, ptr noundef @.str.3, i32 noundef %26)
  %27 = load i64, ptr @g_22, align 8
  %28 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %27, ptr noundef @.str.4, i32 noundef %28)
  %29 = load i16, ptr @g_41, align 2
  %30 = zext i16 %29 to i64
  %31 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %30, ptr noundef @.str.5, i32 noundef %31)
  %32 = load i64, ptr @g_62, align 8
  %33 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %32, ptr noundef @.str.6, i32 noundef %33)
  %34 = load volatile i32, ptr @g_66, align 4
  %35 = zext i32 %34 to i64
  %36 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %35, ptr noundef @.str.7, i32 noundef %36)
  %37 = load i64, ptr @g_95, align 8
  %38 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %37, ptr noundef @.str.8, i32 noundef %38)
  %39 = load i64, ptr @g_99, align 8
  %40 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %39, ptr noundef @.str.9, i32 noundef %40)
  %41 = load volatile i8, ptr @g_103, align 1
  %42 = sext i8 %41 to i64
  %43 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %42, ptr noundef @.str.10, i32 noundef %43)
  %44 = load i32, ptr @crc32_context, align 4
  %45 = zext i32 %44 to i64
  %46 = xor i64 %45, 4294967295
  %47 = trunc i64 %46 to i32
  %48 = load i32, ptr %6, align 4
  call void @platform_main_end(i32 noundef %47, i32 noundef %48)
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
define internal signext i8 @func_1() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  %9 = alloca i32, align 4
  store i32 -1, ptr %1, align 4
  store i32 -502702588, ptr %2, align 4
  store i32 -9, ptr %3, align 4
  store i64 1, ptr %4, align 8
  store i64 -1, ptr %5, align 8
  store i32 0, ptr %6, align 4
  %10 = load i8, ptr @g_2, align 1
  %11 = zext i8 %10 to i32
  %12 = load i16, ptr @g_3, align 2
  %13 = zext i16 %12 to i32
  %14 = xor i32 %13, %11
  %15 = trunc i32 %14 to i16
  store i16 %15, ptr @g_3, align 2
  %16 = zext i16 %15 to i32
  store i32 %16, ptr %1, align 4
  store i16 2, ptr @g_3, align 2
  br label %17

17:                                               ; preds = %91, %0
  %18 = load i16, ptr @g_3, align 2
  %19 = zext i16 %18 to i32
  %20 = icmp eq i32 %19, 21
  br i1 %20, label %21, label %96

21:                                               ; preds = %17
  store i64 -879096627298629530, ptr %7, align 8
  store i64 0, ptr %8, align 8
  store i32 2, ptr %9, align 4
  %22 = load i16, ptr @g_3, align 2
  %23 = zext i16 %22 to i64
  %24 = xor i64 0, %23
  %25 = load i8, ptr @g_2, align 1
  %26 = zext i8 %25 to i32
  %27 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef 1, i64 noundef -879096627298629530)
  %28 = trunc i64 %27 to i32
  store i32 %28, ptr @g_21, align 4
  %29 = zext i32 %28 to i64
  %30 = load i64, ptr @g_22, align 8
  %31 = xor i64 %30, %29
  store i64 %31, ptr @g_22, align 8
  %32 = icmp ugt i64 %31, 249
  br i1 %32, label %33, label %53

33:                                               ; preds = %21
  %34 = load i32, ptr %1, align 4
  %35 = load i8, ptr @g_2, align 1
  %36 = zext i8 %35 to i64
  %37 = call i64 @safe_add_func_int64_t_s_s(i64 noundef -7360404446289944688, i64 noundef %36)
  %38 = trunc i64 %37 to i8
  %39 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %38, i8 noundef signext 120)
  %40 = load i8, ptr @g_2, align 1
  %41 = zext i8 %40 to i64
  %42 = icmp ugt i64 1, %41
  %43 = zext i1 %42 to i32
  %44 = load i16, ptr @g_3, align 2
  %45 = zext i16 %44 to i64
  %46 = icmp sge i64 %45, -879096627298629530
  %47 = zext i1 %46 to i32
  %48 = load i16, ptr @g_3, align 2
  %49 = zext i16 %48 to i32
  %50 = xor i32 %47, %49
  %51 = icmp ne i32 %50, 0
  %52 = xor i1 %51, true
  br label %53

53:                                               ; preds = %33, %21
  %54 = phi i1 [ false, %21 ], [ %52, %33 ]
  %55 = zext i1 %54 to i32
  %56 = load i16, ptr @g_3, align 2
  %57 = zext i16 %56 to i32
  %58 = icmp ne i32 %55, %57
  br i1 %58, label %63, label %59

59:                                               ; preds = %53
  %60 = load i16, ptr @g_3, align 2
  %61 = zext i16 %60 to i32
  %62 = icmp ne i32 %61, 0
  br label %63

63:                                               ; preds = %59, %53
  %64 = phi i1 [ true, %53 ], [ %62, %59 ]
  %65 = zext i1 %64 to i32
  %66 = load i8, ptr @g_2, align 1
  %67 = zext i8 %66 to i32
  %68 = icmp sgt i32 %65, %67
  %69 = zext i1 %68 to i32
  %70 = or i32 %26, %69
  %71 = load i32, ptr %2, align 4
  %72 = or i32 %71, %70
  store i32 %72, ptr %2, align 4
  %73 = sext i32 %72 to i64
  %74 = icmp eq i64 %73, 4294967295
  br i1 %74, label %75, label %76

75:                                               ; preds = %63
  br label %76

76:                                               ; preds = %75, %63
  %77 = phi i1 [ false, %63 ], [ true, %75 ]
  %78 = zext i1 %77 to i32
  %79 = sext i32 %78 to i64
  %80 = or i64 %79, -879096627298629530
  %81 = trunc i64 %80 to i16
  %82 = load i16, ptr @g_3, align 2
  %83 = load i16, ptr @g_3, align 2
  %84 = zext i16 %83 to i64
  %85 = load i16, ptr @g_3, align 2
  %86 = zext i16 %85 to i32
  %87 = load i16, ptr @g_3, align 2
  %88 = trunc i16 %87 to i8
  %89 = call i64 @func_9(i16 noundef signext %81, i16 noundef signext %82, i64 noundef %84, i32 noundef %86, i8 noundef signext %88)
  %90 = call i32 @func_7(i64 noundef %89)
  store i32 %90, ptr %3, align 4
  br label %96

91:                                               ; No predecessors!
  %92 = load i16, ptr @g_3, align 2
  %93 = zext i16 %92 to i64
  %94 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %93, i64 noundef 5)
  %95 = trunc i64 %94 to i16
  store i16 %95, ptr @g_3, align 2
  br label %17, !llvm.loop !9

96:                                               ; preds = %76, %17
  %97 = load i32, ptr %6, align 4
  %98 = trunc i32 %97 to i8
  ret i8 %98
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
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.11, ptr noundef %11, i64 noundef %14)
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
  %6 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %5)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @func_7(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i64 %0, ptr %2, align 8
  store i64 -9, ptr %3, align 8
  store i32 1, ptr %4, align 4
  store i32 1358618127, ptr %5, align 4
  %6 = load volatile i32, ptr @g_66, align 4
  %7 = add i32 %6, -1
  store volatile i32 %7, ptr @g_66, align 4
  %8 = load i64, ptr @g_22, align 8
  %9 = trunc i64 %8 to i32
  ret i32 %9
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @func_9(i16 noundef signext %0, i16 noundef signext %1, i64 noundef %2, i32 noundef %3, i8 noundef signext %4) #0 {
  %6 = alloca i16, align 2
  %7 = alloca i16, align 2
  %8 = alloca i64, align 8
  %9 = alloca i32, align 4
  %10 = alloca i8, align 1
  %11 = alloca i64, align 8
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  store i16 %0, ptr %6, align 2
  store i16 %1, ptr %7, align 2
  store i64 %2, ptr %8, align 8
  store i32 %3, ptr %9, align 4
  store i8 %4, ptr %10, align 1
  store i64 725136040753784205, ptr %11, align 8
  store i32 958259964, ptr %12, align 4
  store i32 -2, ptr %13, align 4
  store i32 -1, ptr %14, align 4
  store i32 0, ptr %15, align 4
  store i32 -1, ptr %16, align 4
  store i32 1, ptr %17, align 4
  %18 = load i64, ptr %11, align 8
  %19 = load i32, ptr %9, align 4
  %20 = sext i32 %19 to i64
  %21 = or i64 %20, %18
  %22 = trunc i64 %21 to i32
  store i32 %22, ptr %9, align 4
  %23 = load i16, ptr @g_3, align 2
  %24 = zext i16 %23 to i32
  store i32 %24, ptr %9, align 4
  %25 = call signext i8 @safe_rshift_func_int8_t_s_s(i8 noundef signext 0, i32 noundef 3)
  %26 = sext i8 %25 to i64
  %27 = load i32, ptr @g_21, align 4
  %28 = load i64, ptr %11, align 8
  %29 = trunc i64 %28 to i16
  store i16 %29, ptr @g_41, align 2
  %30 = zext i16 %29 to i32
  %31 = load i16, ptr %6, align 2
  %32 = sext i16 %31 to i32
  %33 = load i64, ptr %8, align 8
  %34 = icmp ne i64 %33, 0
  br i1 %34, label %35, label %105

35:                                               ; preds = %5
  %36 = load i16, ptr %6, align 2
  %37 = sext i16 %36 to i32
  %38 = icmp ne i32 %37, 0
  br i1 %38, label %39, label %79

39:                                               ; preds = %35
  %40 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext 0, i16 noundef zeroext -10)
  %41 = zext i16 %40 to i64
  %42 = load i64, ptr %8, align 8
  %43 = or i64 %41, %42
  %44 = load i16, ptr @g_3, align 2
  %45 = zext i16 %44 to i64
  %46 = or i64 %43, %45
  %47 = load i16, ptr %6, align 2
  %48 = load i64, ptr %11, align 8
  %49 = trunc i64 %48 to i32
  %50 = call signext i16 @safe_lshift_func_int16_t_s_u(i16 noundef signext %47, i32 noundef %49)
  %51 = trunc i16 %50 to i8
  %52 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %51, i8 noundef signext 57)
  %53 = sext i8 %52 to i64
  %54 = load i64, ptr @g_22, align 8
  %55 = icmp slt i64 %53, %54
  %56 = zext i1 %55 to i32
  %57 = sext i32 %56 to i64
  %58 = icmp sgt i64 -7, %57
  %59 = zext i1 %58 to i32
  %60 = sext i32 %59 to i64
  %61 = and i64 %60, -1
  %62 = load i32, ptr %12, align 4
  %63 = zext i32 %62 to i64
  %64 = and i64 %61, %63
  %65 = load i8, ptr %10, align 1
  %66 = sext i8 %65 to i32
  store i32 %66, ptr %13, align 4
  %67 = sext i32 %66 to i64
  %68 = icmp sge i64 %67, 782973023
  %69 = zext i1 %68 to i32
  %70 = load i64, ptr %8, align 8
  %71 = load i32, ptr %14, align 4
  store i32 %71, ptr %15, align 4
  %72 = load i32, ptr %14, align 4
  %73 = icmp eq i32 %71, %72
  %74 = zext i1 %73 to i32
  %75 = sext i32 %74 to i64
  %76 = load i64, ptr @g_22, align 8
  %77 = xor i64 %75, %76
  %78 = icmp ne i64 %77, 0
  br label %79

79:                                               ; preds = %39, %35
  %80 = phi i1 [ false, %35 ], [ %78, %39 ]
  %81 = zext i1 %80 to i32
  %82 = sext i32 %81 to i64
  %83 = icmp sge i64 %82, -6
  br i1 %83, label %84, label %88

84:                                               ; preds = %79
  %85 = load i16, ptr @g_3, align 2
  %86 = zext i16 %85 to i32
  %87 = icmp ne i32 %86, 0
  br label %88

88:                                               ; preds = %84, %79
  %89 = phi i1 [ false, %79 ], [ %87, %84 ]
  %90 = zext i1 %89 to i32
  %91 = load i64, ptr %8, align 8
  %92 = trunc i64 %91 to i32
  %93 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %90, i32 noundef %92)
  %94 = sext i32 %93 to i64
  %95 = icmp eq i64 %94, 1013060078
  %96 = zext i1 %95 to i32
  %97 = trunc i32 %96 to i16
  %98 = load i16, ptr @g_3, align 2
  %99 = zext i16 %98 to i32
  %100 = call zeroext i16 @safe_rshift_func_uint16_t_u_s(i16 noundef zeroext %97, i32 noundef %99)
  %101 = zext i16 %100 to i32
  %102 = load i32, ptr %16, align 4
  %103 = and i32 %101, %102
  %104 = icmp ne i32 %103, 0
  br label %105

105:                                              ; preds = %88, %5
  %106 = phi i1 [ false, %5 ], [ %104, %88 ]
  %107 = zext i1 %106 to i32
  %108 = sext i32 %107 to i64
  %109 = or i64 111, %108
  %110 = trunc i64 %109 to i8
  %111 = load i32, ptr %9, align 4
  %112 = trunc i32 %111 to i8
  %113 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext %110, i8 noundef zeroext %112)
  %114 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %32, i32 noundef -1)
  %115 = or i32 %30, %114
  %116 = zext i32 %115 to i64
  %117 = xor i64 %116, 1
  %118 = load i32, ptr %17, align 4
  %119 = zext i32 %118 to i64
  %120 = icmp sle i64 %117, %119
  %121 = zext i1 %120 to i32
  %122 = load i16, ptr @g_3, align 2
  %123 = zext i16 %122 to i32
  %124 = load i8, ptr %10, align 1
  %125 = sext i8 %124 to i32
  %126 = icmp slt i32 %123, %125
  %127 = zext i1 %126 to i32
  %128 = sext i32 %127 to i64
  %129 = load i64, ptr %11, align 8
  %130 = xor i64 %128, %129
  %131 = load i32, ptr %15, align 4
  %132 = sext i32 %131 to i64
  %133 = load i64, ptr %8, align 8
  %134 = or i64 %132, %133
  %135 = trunc i64 %134 to i8
  %136 = load i64, ptr %8, align 8
  %137 = trunc i64 %136 to i8
  %138 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %135, i8 noundef signext %137)
  %139 = sext i8 %138 to i32
  %140 = xor i32 %139, -1
  %141 = icmp ugt i32 %27, %140
  %142 = zext i1 %141 to i32
  %143 = trunc i32 %142 to i8
  store i8 %143, ptr @g_2, align 1
  %144 = load i32, ptr %16, align 4
  %145 = trunc i32 %144 to i8
  %146 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %143, i8 noundef zeroext %145)
  %147 = zext i8 %146 to i32
  %148 = load i32, ptr %9, align 4
  %149 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %147, i32 noundef %148)
  %150 = zext i32 %149 to i64
  %151 = load i64, ptr @g_62, align 8
  %152 = or i64 %151, %150
  store i64 %152, ptr @g_62, align 8
  %153 = xor i64 %26, %152
  %154 = icmp ugt i64 %153, 196
  %155 = zext i1 %154 to i32
  %156 = trunc i32 %155 to i8
  %157 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %156, i8 noundef signext -5)
  %158 = sext i8 %157 to i32
  store i32 %158, ptr %9, align 4
  %159 = load i16, ptr %7, align 2
  %160 = sext i16 %159 to i64
  ret i64 %160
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
