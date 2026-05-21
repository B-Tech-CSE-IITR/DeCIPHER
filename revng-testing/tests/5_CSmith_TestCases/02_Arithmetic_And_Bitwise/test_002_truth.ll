; ModuleID = '/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/02_Arithmetic_And_Bitwise/test_002.c'
source_filename = "/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/02_Arithmetic_And_Bitwise/test_002.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"1\00", align 1
@g_21 = internal global i64 -2823954492750084610, align 8
@.str.1 = private unnamed_addr constant [5 x i8] c"g_21\00", align 1
@g_33 = internal global i32 1065145317, align 4
@.str.2 = private unnamed_addr constant [5 x i8] c"g_33\00", align 1
@g_76 = internal global i16 14151, align 2
@.str.3 = private unnamed_addr constant [5 x i8] c"g_76\00", align 1
@g_84 = internal global i64 -8695629090029079740, align 8
@.str.4 = private unnamed_addr constant [5 x i8] c"g_84\00", align 1
@.str.5 = private unnamed_addr constant [5 x i8] c"g_89\00", align 1
@g_112 = internal global i32 1830096568, align 4
@.str.6 = private unnamed_addr constant [6 x i8] c"g_112\00", align 1
@g_116 = internal global i32 -1798760087, align 4
@.str.7 = private unnamed_addr constant [6 x i8] c"g_116\00", align 1
@g_125 = internal global i32 1716353296, align 4
@.str.8 = private unnamed_addr constant [6 x i8] c"g_125\00", align 1
@g_181 = internal global i8 -6, align 1
@.str.9 = private unnamed_addr constant [6 x i8] c"g_181\00", align 1
@g_252 = internal global i32 -1, align 4
@.str.10 = private unnamed_addr constant [6 x i8] c"g_252\00", align 1
@g_276 = internal global i32 -4, align 4
@.str.11 = private unnamed_addr constant [6 x i8] c"g_276\00", align 1
@g_362 = internal global i8 -42, align 1
@.str.12 = private unnamed_addr constant [6 x i8] c"g_362\00", align 1
@g_408 = internal global i32 -1727273532, align 4
@.str.13 = private unnamed_addr constant [6 x i8] c"g_408\00", align 1
@g_409 = internal global i16 -4, align 2
@.str.14 = private unnamed_addr constant [6 x i8] c"g_409\00", align 1
@g_426 = internal global i16 -9617, align 2
@.str.15 = private unnamed_addr constant [6 x i8] c"g_426\00", align 1
@g_439 = internal global i8 1, align 1
@.str.16 = private unnamed_addr constant [6 x i8] c"g_439\00", align 1
@g_465 = internal global i64 0, align 8
@.str.17 = private unnamed_addr constant [6 x i8] c"g_465\00", align 1
@g_488 = internal global i8 10, align 1
@.str.18 = private unnamed_addr constant [6 x i8] c"g_488\00", align 1
@g_494 = internal global i16 1, align 2
@.str.19 = private unnamed_addr constant [6 x i8] c"g_494\00", align 1
@crc32_context = internal global i32 -1, align 4
@crc32_tab = internal global [256 x i32] zeroinitializer, align 16
@.str.20 = private unnamed_addr constant [36 x i8] c"...checksum after hashing %s : %lX\0A\00", align 1
@.str.21 = private unnamed_addr constant [15 x i8] c"checksum = %X\0A\00", align 1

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
  %17 = call signext i16 @func_1()
  %18 = load i64, ptr @g_21, align 8
  %19 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %18, ptr noundef @.str.1, i32 noundef %19)
  %20 = load i32, ptr @g_33, align 4
  %21 = sext i32 %20 to i64
  %22 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %21, ptr noundef @.str.2, i32 noundef %22)
  %23 = load i16, ptr @g_76, align 2
  %24 = sext i16 %23 to i64
  %25 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %24, ptr noundef @.str.3, i32 noundef %25)
  %26 = load i64, ptr @g_84, align 8
  %27 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %26, ptr noundef @.str.4, i32 noundef %27)
  %28 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef 5, ptr noundef @.str.5, i32 noundef %28)
  %29 = load i32, ptr @g_112, align 4
  %30 = zext i32 %29 to i64
  %31 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %30, ptr noundef @.str.6, i32 noundef %31)
  %32 = load volatile i32, ptr @g_116, align 4
  %33 = zext i32 %32 to i64
  %34 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %33, ptr noundef @.str.7, i32 noundef %34)
  %35 = load i32, ptr @g_125, align 4
  %36 = sext i32 %35 to i64
  %37 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %36, ptr noundef @.str.8, i32 noundef %37)
  %38 = load i8, ptr @g_181, align 1
  %39 = zext i8 %38 to i64
  %40 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %39, ptr noundef @.str.9, i32 noundef %40)
  %41 = load i32, ptr @g_252, align 4
  %42 = zext i32 %41 to i64
  %43 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %42, ptr noundef @.str.10, i32 noundef %43)
  %44 = load i32, ptr @g_276, align 4
  %45 = sext i32 %44 to i64
  %46 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %45, ptr noundef @.str.11, i32 noundef %46)
  %47 = load i8, ptr @g_362, align 1
  %48 = sext i8 %47 to i64
  %49 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %48, ptr noundef @.str.12, i32 noundef %49)
  %50 = load i32, ptr @g_408, align 4
  %51 = sext i32 %50 to i64
  %52 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %51, ptr noundef @.str.13, i32 noundef %52)
  %53 = load i16, ptr @g_409, align 2
  %54 = zext i16 %53 to i64
  %55 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %54, ptr noundef @.str.14, i32 noundef %55)
  %56 = load i16, ptr @g_426, align 2
  %57 = sext i16 %56 to i64
  %58 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %57, ptr noundef @.str.15, i32 noundef %58)
  %59 = load i8, ptr @g_439, align 1
  %60 = sext i8 %59 to i64
  %61 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %60, ptr noundef @.str.16, i32 noundef %61)
  %62 = load i64, ptr @g_465, align 8
  %63 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %62, ptr noundef @.str.17, i32 noundef %63)
  %64 = load volatile i8, ptr @g_488, align 1
  %65 = zext i8 %64 to i64
  %66 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %65, ptr noundef @.str.18, i32 noundef %66)
  %67 = load i16, ptr @g_494, align 2
  %68 = sext i16 %67 to i64
  %69 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %68, ptr noundef @.str.19, i32 noundef %69)
  %70 = load i32, ptr @crc32_context, align 4
  %71 = zext i32 %70 to i64
  %72 = xor i64 %71, 4294967295
  %73 = trunc i64 %72 to i32
  %74 = load i32, ptr %6, align 4
  call void @platform_main_end(i32 noundef %73, i32 noundef %74)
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
define internal signext i16 @func_1() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  store i32 3, ptr %1, align 4
  store i32 1920388210, ptr %2, align 4
  store i32 3, ptr %3, align 4
  store i32 1626530011, ptr %4, align 4
  store i32 1, ptr %5, align 4
  store i8 64, ptr %6, align 1
  %7 = load i32, ptr %1, align 4
  %8 = zext i32 %7 to i64
  %9 = load i64, ptr @g_21, align 8
  %10 = trunc i64 %9 to i16
  %11 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext -1, i16 noundef signext %10)
  %12 = sext i16 %11 to i32
  %13 = call i64 @safe_lshift_func_uint64_t_u_s(i64 noundef %8, i32 noundef %12)
  %14 = icmp ne i64 %13, 0
  br i1 %14, label %115, label %15

15:                                               ; preds = %0
  %16 = load i64, ptr @g_21, align 8
  %17 = load i32, ptr %1, align 4
  %18 = zext i32 %17 to i64
  %19 = load i64, ptr @g_21, align 8
  %20 = icmp ne i64 %18, %19
  %21 = zext i1 %20 to i32
  %22 = sext i32 %21 to i64
  %23 = load i64, ptr @g_21, align 8
  %24 = load i32, ptr %1, align 4
  %25 = icmp ne i32 %24, 0
  br i1 %25, label %26, label %29

26:                                               ; preds = %15
  %27 = load i64, ptr @g_21, align 8
  %28 = icmp ne i64 %27, 0
  br label %29

29:                                               ; preds = %26, %15
  %30 = phi i1 [ false, %15 ], [ %28, %26 ]
  %31 = zext i1 %30 to i32
  %32 = sext i32 %31 to i64
  %33 = icmp eq i64 %32, 28347
  %34 = zext i1 %33 to i32
  %35 = load i32, ptr %2, align 4
  %36 = and i32 %35, %34
  store i32 %36, ptr %2, align 4
  %37 = trunc i32 %36 to i16
  %38 = load i64, ptr @g_21, align 8
  %39 = trunc i64 %38 to i32
  %40 = call signext i16 @safe_rshift_func_int16_t_s_s(i16 noundef signext %37, i32 noundef %39)
  %41 = sext i16 %40 to i64
  %42 = icmp sgt i64 %41, 3178831774
  %43 = zext i1 %42 to i32
  %44 = trunc i32 %43 to i8
  %45 = load i32, ptr %1, align 4
  %46 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %44, i32 noundef %45)
  %47 = sext i8 %46 to i64
  %48 = icmp sge i64 %47, 1102623385636063783
  %49 = zext i1 %48 to i32
  %50 = sext i32 %49 to i64
  %51 = and i64 %50, 292423503
  %52 = icmp ne i64 %51, 0
  br i1 %52, label %54, label %53

53:                                               ; preds = %29
  br label %54

54:                                               ; preds = %53, %29
  %55 = phi i1 [ true, %29 ], [ true, %53 ]
  %56 = zext i1 %55 to i32
  %57 = trunc i32 %56 to i16
  %58 = load i32, ptr %1, align 4
  %59 = trunc i32 %58 to i16
  %60 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %57, i16 noundef zeroext %59)
  %61 = call zeroext i16 @safe_rshift_func_uint16_t_u_u(i16 noundef zeroext %60, i32 noundef 9)
  %62 = zext i16 %61 to i32
  %63 = icmp ne i32 %62, 0
  br i1 %63, label %67, label %64

64:                                               ; preds = %54
  %65 = load i32, ptr %2, align 4
  %66 = icmp ne i32 %65, 0
  br label %67

67:                                               ; preds = %64, %54
  %68 = phi i1 [ true, %54 ], [ %66, %64 ]
  %69 = zext i1 %68 to i32
  %70 = sext i32 %69 to i64
  %71 = load i64, ptr @g_21, align 8
  %72 = icmp sle i64 %70, %71
  %73 = zext i1 %72 to i32
  %74 = load i32, ptr %1, align 4
  %75 = icmp ult i32 %73, %74
  %76 = zext i1 %75 to i32
  %77 = load i32, ptr @g_33, align 4
  %78 = and i32 %77, %76
  store i32 %78, ptr @g_33, align 4
  %79 = sext i32 %78 to i64
  %80 = icmp sle i64 %23, %79
  br i1 %80, label %81, label %84

81:                                               ; preds = %67
  %82 = load i64, ptr @g_21, align 8
  %83 = icmp ne i64 %82, 0
  br label %84

84:                                               ; preds = %81, %67
  %85 = phi i1 [ false, %67 ], [ %83, %81 ]
  %86 = zext i1 %85 to i32
  %87 = sext i32 %86 to i64
  %88 = load i64, ptr @g_21, align 8
  %89 = or i64 %87, %88
  %90 = load i32, ptr %1, align 4
  %91 = zext i32 %90 to i64
  %92 = icmp sle i64 %89, %91
  %93 = zext i1 %92 to i32
  %94 = sext i32 %93 to i64
  %95 = load i64, ptr @g_21, align 8
  %96 = icmp sle i64 %94, %95
  %97 = zext i1 %96 to i32
  %98 = sext i32 %97 to i64
  %99 = icmp ne i64 %98, -1
  %100 = zext i1 %99 to i32
  %101 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef 813381199, i32 noundef 31)
  %102 = zext i32 %101 to i64
  %103 = icmp sle i64 %102, 2585596538
  %104 = zext i1 %103 to i32
  %105 = load i32, ptr %2, align 4
  %106 = load i32, ptr %1, align 4
  %107 = icmp eq i32 %105, %106
  %108 = zext i1 %107 to i32
  store i32 %108, ptr %3, align 4
  %109 = sext i32 %108 to i64
  %110 = load i64, ptr @g_21, align 8
  %111 = or i64 %109, %110
  %112 = or i64 %111, 32
  %113 = xor i64 %22, %112
  %114 = icmp slt i64 %16, %113
  br label %115

115:                                              ; preds = %84, %0
  %116 = phi i1 [ true, %0 ], [ %114, %84 ]
  %117 = zext i1 %116 to i32
  %118 = sext i32 %117 to i64
  %119 = load i64, ptr @g_21, align 8
  %120 = xor i64 %118, %119
  %121 = trunc i64 %120 to i16
  %122 = load i64, ptr @g_21, align 8
  %123 = trunc i64 %122 to i16
  %124 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %121, i16 noundef signext %123)
  %125 = sext i16 %124 to i64
  %126 = load i64, ptr @g_21, align 8
  %127 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %125, i64 noundef %126)
  %128 = icmp ne i64 %127, 0
  %129 = xor i1 %128, true
  %130 = zext i1 %129 to i32
  %131 = trunc i32 %130 to i8
  %132 = load i64, ptr @g_21, align 8
  %133 = trunc i64 %132 to i32
  %134 = load i32, ptr %1, align 4
  %135 = load i32, ptr %1, align 4
  %136 = trunc i32 %135 to i8
  %137 = load i64, ptr @g_21, align 8
  %138 = trunc i64 %137 to i16
  %139 = call i64 @func_5(i8 noundef signext %131, i32 noundef %133, i32 noundef %134, i8 noundef signext %136, i16 noundef zeroext %138)
  %140 = call i32 @func_2(i64 noundef 1954069053844657815, i32 noundef 5)
  %141 = load i32, ptr %4, align 4
  %142 = xor i32 %141, %140
  store i32 %142, ptr %4, align 4
  %143 = load i16, ptr @g_494, align 2
  %144 = sext i16 %143 to i32
  %145 = or i32 %144, %142
  %146 = trunc i32 %145 to i16
  store i16 %146, ptr @g_494, align 2
  %147 = load i8, ptr @g_181, align 1
  %148 = call signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %147, i32 noundef 3)
  %149 = sext i8 %148 to i32
  %150 = load i32, ptr %2, align 4
  %151 = sext i32 %150 to i64
  %152 = icmp uge i64 -8725946486535566313, %151
  %153 = zext i1 %152 to i32
  %154 = call i32 @safe_rshift_func_int32_t_s_u(i32 noundef %153, i32 noundef 31)
  %155 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef -893016048, i32 noundef %154)
  %156 = load volatile i32, ptr @g_116, align 4
  %157 = load i32, ptr %4, align 4
  %158 = sext i32 %157 to i64
  %159 = load i32, ptr %1, align 4
  %160 = zext i32 %159 to i64
  store i64 %160, ptr @g_84, align 8
  %161 = load i32, ptr @g_33, align 4
  %162 = load i32, ptr @g_408, align 4
  %163 = trunc i32 %162 to i8
  %164 = load i64, ptr @g_465, align 8
  %165 = trunc i64 %164 to i32
  %166 = call signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %163, i32 noundef %165)
  %167 = sext i8 %166 to i64
  %168 = and i64 %167, 3449136717
  %169 = trunc i64 %168 to i32
  %170 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef %169, i32 noundef 2)
  %171 = load i8, ptr @g_181, align 1
  %172 = zext i8 %171 to i32
  %173 = icmp ne i32 %170, %172
  %174 = zext i1 %173 to i32
  %175 = load i32, ptr %5, align 4
  %176 = and i32 %174, %175
  %177 = xor i32 %161, %176
  %178 = sext i32 %177 to i64
  %179 = load i32, ptr @g_408, align 4
  %180 = call i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %178, i32 noundef %179)
  %181 = xor i64 %180, -1
  %182 = load i32, ptr %5, align 4
  %183 = sext i32 %182 to i64
  %184 = icmp ult i64 %181, %183
  %185 = zext i1 %184 to i32
  %186 = sext i32 %185 to i64
  %187 = call i64 @safe_sub_func_int64_t_s_s(i64 noundef %186, i64 noundef 6107790693497296593)
  br i1 true, label %191, label %188

188:                                              ; preds = %115
  %189 = load i32, ptr %4, align 4
  %190 = icmp ne i32 %189, 0
  br label %191

191:                                              ; preds = %188, %115
  %192 = phi i1 [ true, %115 ], [ %190, %188 ]
  %193 = zext i1 %192 to i32
  %194 = load i32, ptr %5, align 4
  %195 = icmp eq i32 %193, %194
  %196 = zext i1 %195 to i32
  %197 = load i32, ptr %2, align 4
  %198 = sext i32 %197 to i64
  %199 = or i64 %198, 0
  %200 = or i64 %158, %199
  %201 = load i32, ptr %4, align 4
  %202 = trunc i32 %201 to i8
  %203 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext 88, i8 noundef zeroext %202)
  %204 = zext i8 %203 to i32
  %205 = load i8, ptr @g_362, align 1
  %206 = sext i8 %205 to i32
  %207 = icmp eq i32 %204, %206
  %208 = xor i1 %207, true
  %209 = zext i1 %208 to i32
  %210 = icmp ugt i32 %155, %209
  %211 = zext i1 %210 to i32
  %212 = xor i32 %149, %211
  %213 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef %212, i32 noundef -8)
  store i8 1, ptr %6, align 1
  %214 = load i32, ptr %1, align 4
  %215 = trunc i32 %214 to i16
  ret i16 %215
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
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.20, ptr noundef %11, i64 noundef %14)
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
  %6 = call i32 (ptr, ...) @printf(ptr noundef @.str.21, i32 noundef %5)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @func_2(i64 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  %5 = alloca i8, align 1
  %6 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  store i8 1, ptr %5, align 1
  store i32 0, ptr %6, align 4
  %7 = load i32, ptr @g_33, align 4
  %8 = trunc i32 %7 to i8
  store i8 %8, ptr %5, align 1
  store i32 1068313193, ptr @g_276, align 4
  store i32 1068313193, ptr %6, align 4
  ret i32 5
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @func_5(i8 noundef signext %0, i32 noundef %1, i32 noundef %2, i8 noundef signext %3, i16 noundef zeroext %4) #0 {
  %6 = alloca i64, align 8
  %7 = alloca i8, align 1
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i8, align 1
  %11 = alloca i16, align 2
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i8, align 1
  %16 = alloca i32, align 4
  %17 = alloca i8, align 1
  %18 = alloca i64, align 8
  %19 = alloca i64, align 8
  %20 = alloca i8, align 1
  %21 = alloca i64, align 8
  %22 = alloca i32, align 4
  %23 = alloca i64, align 8
  %24 = alloca i16, align 2
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i16, align 2
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i16, align 2
  %37 = alloca i32, align 4
  %38 = alloca i32, align 4
  %39 = alloca i16, align 2
  %40 = alloca i16, align 2
  %41 = alloca i32, align 4
  %42 = alloca i64, align 8
  %43 = alloca i16, align 2
  %44 = alloca i16, align 2
  %45 = alloca i8, align 1
  %46 = alloca i32, align 4
  %47 = alloca i32, align 4
  %48 = alloca i32, align 4
  %49 = alloca i32, align 4
  %50 = alloca i16, align 2
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i32, align 4
  %55 = alloca i16, align 2
  %56 = alloca i32, align 4
  %57 = alloca i32, align 4
  %58 = alloca i8, align 1
  %59 = alloca i16, align 2
  %60 = alloca i8, align 1
  %61 = alloca i32, align 4
  %62 = alloca i32, align 4
  %63 = alloca i8, align 1
  %64 = alloca i32, align 4
  %65 = alloca i32, align 4
  %66 = alloca i8, align 1
  %67 = alloca i32, align 4
  %68 = alloca i8, align 1
  %69 = alloca i32, align 4
  %70 = alloca i32, align 4
  %71 = alloca i8, align 1
  %72 = alloca i8, align 1
  %73 = alloca i32, align 4
  store i8 %0, ptr %7, align 1
  store i32 %1, ptr %8, align 4
  store i32 %2, ptr %9, align 4
  store i8 %3, ptr %10, align 1
  store i16 %4, ptr %11, align 2
  store i32 389317226, ptr %12, align 4
  store i32 945794577, ptr %13, align 4
  store i32 0, ptr %14, align 4
  store i8 -2, ptr %15, align 1
  store i32 0, ptr %16, align 4
  store i8 0, ptr %17, align 1
  store i64 8, ptr %18, align 8
  store i64 -3160753179748524208, ptr %19, align 8
  store i8 9, ptr %20, align 1
  store i64 -1, ptr %21, align 8
  store i32 1822057824, ptr %22, align 4
  store i64 -3605486611967449857, ptr %23, align 8
  store i16 -7, ptr %24, align 2
  store i32 -1, ptr %25, align 4
  store i32 358598160, ptr %26, align 4
  %74 = load i32, ptr %9, align 4
  %75 = trunc i32 %74 to i8
  %76 = load i32, ptr %12, align 4
  %77 = load i16, ptr %11, align 2
  %78 = zext i16 %77 to i32
  %79 = icmp uge i32 %76, %78
  %80 = zext i1 %79 to i32
  %81 = load i64, ptr @g_21, align 8
  %82 = load i32, ptr %8, align 4
  %83 = zext i32 %82 to i64
  %84 = icmp uge i64 7, %83
  %85 = zext i1 %84 to i32
  %86 = sext i32 %85 to i64
  %87 = load i64, ptr @g_21, align 8
  %88 = or i64 -5, %87
  %89 = or i64 %86, %88
  %90 = icmp ugt i64 %89, 65526
  %91 = zext i1 %90 to i32
  %92 = trunc i32 %91 to i8
  store i8 %92, ptr %7, align 1
  %93 = sext i8 %92 to i64
  %94 = icmp eq i64 %93, 1
  %95 = zext i1 %94 to i32
  %96 = load i32, ptr @g_33, align 4
  %97 = xor i32 %95, %96
  %98 = icmp sge i32 %80, %97
  %99 = zext i1 %98 to i32
  %100 = trunc i32 %99 to i8
  %101 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %75, i8 noundef zeroext %100)
  %102 = zext i8 %101 to i32
  %103 = call signext i8 @safe_lshift_func_int8_t_s_s(i8 noundef signext 5, i32 noundef %102)
  %104 = sext i8 %103 to i32
  %105 = load i32, ptr @g_33, align 4
  %106 = icmp eq i32 %104, %105
  %107 = zext i1 %106 to i32
  %108 = sext i32 %107 to i64
  %109 = load i32, ptr @g_33, align 4
  %110 = call i64 @safe_rshift_func_uint64_t_u_s(i64 noundef %108, i32 noundef %109)
  %111 = icmp ne i64 %110, 0
  br i1 %111, label %112, label %567

112:                                              ; preds = %5
  store i32 1, ptr %27, align 4
  store i32 -959540764, ptr %28, align 4
  store i32 -6, ptr %29, align 4
  store i32 -483741778, ptr %30, align 4
  store i32 1, ptr %31, align 4
  store i64 -6, ptr @g_21, align 8
  br label %113

113:                                              ; preds = %482, %112
  %114 = load i64, ptr @g_21, align 8
  %115 = icmp eq i64 %114, -8
  br i1 %115, label %116, label %487

116:                                              ; preds = %113
  store i32 -541446003, ptr %32, align 4
  store i16 -8, ptr %33, align 2
  store i32 -1086136011, ptr %34, align 4
  store i32 4, ptr %35, align 4
  %117 = load i32, ptr %12, align 4
  %118 = trunc i32 %117 to i8
  %119 = load i16, ptr %11, align 2
  %120 = zext i16 %119 to i32
  store i32 %120, ptr %27, align 4
  %121 = icmp ne i32 %120, 0
  br i1 %121, label %122, label %123

122:                                              ; preds = %116
  br label %123

123:                                              ; preds = %122, %116
  %124 = phi i1 [ false, %116 ], [ true, %122 ]
  %125 = zext i1 %124 to i32
  %126 = load i64, ptr @g_21, align 8
  %127 = load i16, ptr %11, align 2
  %128 = zext i16 %127 to i64
  %129 = load i16, ptr %11, align 2
  %130 = zext i16 %129 to i64
  %131 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %128, i64 noundef %130)
  %132 = load i64, ptr @g_21, align 8
  %133 = trunc i64 %132 to i32
  store i32 %133, ptr %13, align 4
  store i32 %133, ptr %14, align 4
  %134 = sext i32 %133 to i64
  %135 = load i64, ptr @g_21, align 8
  %136 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %134, i64 noundef %135)
  %137 = trunc i64 %136 to i8
  %138 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %137, i8 noundef signext 1)
  %139 = sext i8 %138 to i32
  %140 = icmp ne i32 %139, 0
  br i1 %140, label %142, label %141

141:                                              ; preds = %123
  br label %142

142:                                              ; preds = %141, %123
  %143 = phi i1 [ true, %123 ], [ true, %141 ]
  %144 = zext i1 %143 to i32
  %145 = load i32, ptr @g_33, align 4
  %146 = icmp sle i32 %144, %145
  %147 = zext i1 %146 to i32
  %148 = sext i32 %147 to i64
  %149 = load i64, ptr @g_21, align 8
  %150 = icmp slt i64 %148, %149
  %151 = zext i1 %150 to i32
  %152 = or i64 %131, 1
  %153 = load i32, ptr @g_33, align 4
  %154 = sext i32 %153 to i64
  %155 = xor i64 %152, %154
  %156 = icmp ne i64 %126, %155
  %157 = zext i1 %156 to i32
  %158 = icmp sle i32 %125, %157
  %159 = zext i1 %158 to i32
  %160 = sext i32 %159 to i64
  %161 = icmp eq i64 %160, 9499
  %162 = zext i1 %161 to i32
  %163 = load i32, ptr %28, align 4
  %164 = icmp sgt i32 %162, %163
  %165 = zext i1 %164 to i32
  %166 = trunc i32 %165 to i8
  %167 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %118, i8 noundef signext %166)
  %168 = sext i8 %167 to i32
  %169 = icmp ne i32 %168, 0
  br i1 %169, label %170, label %173

170:                                              ; preds = %142
  %171 = load i64, ptr @g_21, align 8
  %172 = icmp ne i64 %171, 0
  br label %173

173:                                              ; preds = %170, %142
  %174 = phi i1 [ false, %142 ], [ %172, %170 ]
  %175 = zext i1 %174 to i32
  %176 = sext i32 %175 to i64
  %177 = load i32, ptr %12, align 4
  %178 = zext i32 %177 to i64
  %179 = call i64 @safe_sub_func_int64_t_s_s(i64 noundef %176, i64 noundef %178)
  %180 = icmp ne i64 %179, 0
  br i1 %180, label %204, label %181

181:                                              ; preds = %173
  %182 = load i64, ptr @g_21, align 8
  %183 = load i32, ptr %12, align 4
  %184 = trunc i32 %183 to i8
  %185 = load i8, ptr %7, align 1
  %186 = sext i8 %185 to i64
  %187 = load i32, ptr %8, align 4
  %188 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef -1, i32 noundef %187)
  %189 = zext i32 %188 to i64
  %190 = call i64 @safe_rshift_func_uint64_t_u_u(i64 noundef %189, i32 noundef 16)
  %191 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %186, i64 noundef %190)
  %192 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %191, i32 noundef 212)
  %193 = trunc i64 %192 to i8
  %194 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %184, i8 noundef zeroext %193)
  %195 = zext i8 %194 to i16
  %196 = load i16, ptr %11, align 2
  %197 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %195, i16 noundef signext %196)
  %198 = load i16, ptr %11, align 2
  %199 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %197, i16 noundef signext %198)
  store i16 %199, ptr @g_76, align 2
  %200 = load i8, ptr %15, align 1
  %201 = sext i8 %200 to i64
  %202 = icmp sgt i64 %182, %201
  %203 = zext i1 %202 to i32
  store i32 %203, ptr @g_33, align 4
  br label %268

204:                                              ; preds = %173
  store i16 0, ptr %36, align 2
  %205 = call i64 @safe_unary_minus_func_uint64_t_u(i64 noundef -2)
  %206 = icmp ne i64 %205, 0
  %207 = xor i1 %206, true
  %208 = zext i1 %207 to i32
  %209 = load i64, ptr @g_21, align 8
  %210 = icmp ne i64 %209, 0
  br i1 %210, label %226, label %211

211:                                              ; preds = %204
  %212 = load i8, ptr %7, align 1
  %213 = sext i8 %212 to i32
  %214 = icmp ne i32 %213, 0
  br i1 %214, label %220, label %215

215:                                              ; preds = %211
  %216 = load i32, ptr %9, align 4
  %217 = load i32, ptr %14, align 4
  %218 = or i32 %216, %217
  %219 = icmp ne i32 %218, 0
  br label %220

220:                                              ; preds = %215, %211
  %221 = phi i1 [ true, %211 ], [ %219, %215 ]
  %222 = zext i1 %221 to i32
  %223 = trunc i32 %222 to i16
  store i16 %223, ptr %11, align 2
  %224 = zext i16 %223 to i32
  %225 = icmp ne i32 %224, 0
  br label %226

226:                                              ; preds = %220, %204
  %227 = phi i1 [ true, %204 ], [ %225, %220 ]
  %228 = zext i1 %227 to i32
  %229 = load i16, ptr @g_76, align 2
  %230 = sext i16 %229 to i32
  %231 = or i32 %230, %228
  %232 = trunc i32 %231 to i16
  store i16 %232, ptr @g_76, align 2
  %233 = sext i16 %232 to i32
  %234 = icmp slt i32 %208, %233
  %235 = zext i1 %234 to i32
  %236 = sext i32 %235 to i64
  %237 = load i32, ptr %12, align 4
  %238 = zext i32 %237 to i64
  %239 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %238, i64 noundef 7650348280189093139)
  %240 = icmp sge i64 %239, 7083763068032669317
  %241 = zext i1 %240 to i32
  %242 = load i8, ptr %15, align 1
  %243 = sext i8 %242 to i32
  %244 = or i32 -541446003, %243
  %245 = load i64, ptr @g_84, align 8
  %246 = xor i64 %245, 65529
  store i64 %246, ptr @g_84, align 8
  %247 = or i64 %236, %246
  %248 = load i16, ptr %33, align 2
  %249 = sext i16 %248 to i64
  %250 = icmp ugt i64 %247, %249
  %251 = zext i1 %250 to i32
  %252 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef %251, i32 noundef 8)
  %253 = zext i32 %252 to i64
  %254 = xor i64 %253, 0
  %255 = trunc i64 %254 to i16
  store i16 %255, ptr %36, align 2
  %256 = load i32, ptr @g_33, align 4
  %257 = icmp ne i32 %256, 0
  br i1 %257, label %258, label %265

258:                                              ; preds = %226
  %259 = load i16, ptr %36, align 2
  %260 = trunc i16 %259 to i8
  %261 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %260, i32 noundef 4)
  %262 = sext i8 %261 to i32
  %263 = xor i32 %262, 5
  %264 = icmp ne i32 %263, 0
  br label %265

265:                                              ; preds = %258, %226
  %266 = phi i1 [ false, %226 ], [ %264, %258 ]
  %267 = zext i1 %266 to i32
  store i32 %267, ptr %13, align 4
  store i32 -1600405645, ptr @g_33, align 4
  br label %268

268:                                              ; preds = %265, %181
  store i16 18, ptr @g_76, align 2
  br label %269

269:                                              ; preds = %478, %268
  %270 = load i16, ptr @g_76, align 2
  %271 = sext i16 %270 to i32
  %272 = icmp ne i32 %271, -11
  br i1 %272, label %273, label %481

273:                                              ; preds = %269
  store i32 -119272792, ptr %37, align 4
  store i32 9, ptr %38, align 4
  store i32 11, ptr %9, align 4
  br label %274

274:                                              ; preds = %472, %273
  %275 = load i32, ptr %9, align 4
  %276 = icmp ne i32 %275, 16
  br i1 %276, label %277, label %477

277:                                              ; preds = %274
  store i16 -16665, ptr %39, align 2
  store i16 10012, ptr %40, align 2
  store i32 1, ptr %41, align 4
  %278 = load i32, ptr @g_33, align 4
  %279 = trunc i32 %278 to i8
  %280 = load i64, ptr @g_84, align 8
  %281 = load i32, ptr @g_33, align 4
  %282 = load i16, ptr %39, align 2
  %283 = sext i16 %282 to i32
  %284 = and i32 %283, %281
  %285 = trunc i32 %284 to i16
  store i16 %285, ptr %39, align 2
  %286 = sext i16 %285 to i64
  %287 = icmp eq i64 %280, %286
  %288 = zext i1 %287 to i32
  %289 = trunc i32 %288 to i8
  %290 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %279, i8 noundef signext %289)
  %291 = sext i8 %290 to i64
  %292 = load i64, ptr @g_84, align 8
  %293 = icmp uge i64 %291, %292
  %294 = zext i1 %293 to i32
  %295 = load i32, ptr %27, align 4
  %296 = icmp ne i32 %295, 0
  br i1 %296, label %297, label %334

297:                                              ; preds = %277
  %298 = load i32, ptr %9, align 4
  %299 = icmp ne i32 %298, 0
  br i1 %299, label %300, label %303

300:                                              ; preds = %297
  %301 = load i32, ptr @g_33, align 4
  %302 = icmp ne i32 %301, 0
  br label %303

303:                                              ; preds = %300, %297
  %304 = phi i1 [ false, %297 ], [ %302, %300 ]
  %305 = zext i1 %304 to i32
  %306 = load i32, ptr %37, align 4
  %307 = and i32 %305, %306
  %308 = load i8, ptr %15, align 1
  %309 = sext i8 %308 to i32
  %310 = and i32 %307, %309
  %311 = load i16, ptr @g_76, align 2
  %312 = sext i16 %311 to i32
  %313 = and i32 %310, %312
  %314 = trunc i32 %313 to i8
  %315 = call zeroext i8 @safe_rshift_func_uint8_t_u_u(i8 noundef zeroext %314, i32 noundef 2)
  %316 = zext i8 %315 to i32
  store i32 %316, ptr %34, align 4
  %317 = sext i32 %316 to i64
  %318 = call i64 @safe_unary_minus_func_int64_t_s(i64 noundef %317)
  %319 = load i32, ptr %8, align 4
  %320 = load i16, ptr %33, align 2
  %321 = sext i16 %320 to i32
  %322 = and i32 %319, %321
  %323 = zext i32 %322 to i64
  %324 = icmp sge i64 %323, 21741
  %325 = zext i1 %324 to i32
  %326 = trunc i32 %325 to i8
  %327 = load i32, ptr %37, align 4
  %328 = trunc i32 %327 to i8
  %329 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext %326, i8 noundef zeroext %328)
  %330 = zext i8 %329 to i32
  %331 = load i32, ptr %37, align 4
  %332 = xor i32 %330, %331
  %333 = icmp ne i32 %332, 0
  br label %334

334:                                              ; preds = %303, %277
  %335 = phi i1 [ false, %277 ], [ %333, %303 ]
  %336 = zext i1 %335 to i32
  %337 = load i32, ptr %28, align 4
  %338 = xor i32 %336, %337
  %339 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %338, i32 noundef -3)
  %340 = load i32, ptr @g_33, align 4
  %341 = sext i32 %340 to i64
  %342 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef 3402921468481320558, i64 noundef %341)
  %343 = icmp eq i64 85, %342
  %344 = zext i1 %343 to i32
  store i32 6, ptr @g_112, align 4
  %345 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext 6, i8 noundef zeroext 5)
  %346 = zext i8 %345 to i32
  %347 = icmp sge i32 %294, %346
  %348 = zext i1 %347 to i32
  %349 = sext i32 %348 to i64
  %350 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %349, i64 noundef 1)
  %351 = icmp ugt i64 5, %350
  %352 = zext i1 %351 to i32
  %353 = load i32, ptr %9, align 4
  %354 = icmp ult i32 %352, %353
  %355 = zext i1 %354 to i32
  %356 = load i32, ptr %27, align 4
  %357 = icmp uge i32 %355, %356
  %358 = zext i1 %357 to i32
  %359 = load i16, ptr @g_76, align 2
  %360 = sext i16 %359 to i32
  %361 = icmp slt i32 %358, %360
  br i1 %361, label %366, label %362

362:                                              ; preds = %334
  %363 = load i16, ptr %40, align 2
  %364 = sext i16 %363 to i32
  %365 = icmp ne i32 %364, 0
  br i1 %365, label %366, label %369

366:                                              ; preds = %362, %334
  store i32 1, ptr %35, align 4
  %367 = load i8, ptr %10, align 1
  %368 = sext i8 %367 to i64
  store i64 %368, ptr %6, align 8
  br label %1803

369:                                              ; preds = %362
  %370 = load i16, ptr %33, align 2
  %371 = icmp ne i16 %370, 0
  br i1 %371, label %372, label %373

372:                                              ; preds = %369
  br label %477

373:                                              ; preds = %369
  %374 = load volatile i32, ptr @g_116, align 4
  %375 = add i32 %374, -1
  store volatile i32 %375, ptr @g_116, align 4
  br label %376

376:                                              ; preds = %373
  %377 = load i32, ptr @g_112, align 4
  %378 = load i32, ptr @g_33, align 4
  %379 = or i32 %378, %377
  store i32 %379, ptr @g_33, align 4
  %380 = sext i32 %379 to i64
  %381 = xor i64 %380, 5
  %382 = load i32, ptr %8, align 4
  %383 = load i32, ptr @g_125, align 4
  %384 = or i32 %383, %382
  store i32 %384, ptr @g_125, align 4
  %385 = icmp ne i32 %384, 0
  br i1 %385, label %386, label %389

386:                                              ; preds = %376
  %387 = load i32, ptr %29, align 4
  %388 = icmp ne i32 %387, 0
  br label %389

389:                                              ; preds = %386, %376
  %390 = phi i1 [ false, %376 ], [ %388, %386 ]
  %391 = zext i1 %390 to i32
  %392 = call i64 @safe_lshift_func_int64_t_s_s(i64 noundef %381, i32 noundef %391)
  %393 = trunc i64 %392 to i32
  %394 = load i32, ptr @g_112, align 4
  %395 = icmp ne i32 %394, 0
  br i1 %395, label %396, label %426

396:                                              ; preds = %389
  %397 = load i64, ptr @g_84, align 8
  %398 = trunc i64 %397 to i8
  %399 = load i32, ptr %28, align 4
  %400 = load i32, ptr @g_112, align 4
  %401 = or i32 %399, %400
  %402 = load i16, ptr %40, align 2
  %403 = sext i16 %402 to i64
  %404 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef 0, i64 noundef %403)
  %405 = icmp eq i64 %404, 1
  %406 = zext i1 %405 to i32
  %407 = sext i32 %406 to i64
  %408 = and i64 %407, -1
  %409 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %408, i64 noundef 5)
  %410 = icmp ult i64 %409, 0
  %411 = zext i1 %410 to i32
  %412 = load i8, ptr %10, align 1
  %413 = sext i8 %412 to i32
  %414 = and i32 %411, %413
  %415 = load i16, ptr @g_76, align 2
  %416 = sext i16 %415 to i32
  %417 = icmp sle i32 %414, %416
  %418 = zext i1 %417 to i32
  %419 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext %398, i8 noundef zeroext -1)
  %420 = load i8, ptr %10, align 1
  %421 = sext i8 %420 to i32
  %422 = call signext i8 @safe_rshift_func_int8_t_s_s(i8 noundef signext %419, i32 noundef %421)
  %423 = load i16, ptr %11, align 2
  %424 = zext i16 %423 to i32
  %425 = icmp ne i32 %424, 0
  br label %426

426:                                              ; preds = %396, %389
  %427 = phi i1 [ false, %389 ], [ %425, %396 ]
  %428 = zext i1 %427 to i32
  %429 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %393, i32 noundef %428)
  %430 = load i32, ptr %37, align 4
  %431 = load i32, ptr %37, align 4
  %432 = load i32, ptr %8, align 4
  %433 = icmp ugt i32 %431, %432
  %434 = zext i1 %433 to i32
  %435 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef -1, i32 noundef %434)
  store i32 %435, ptr %38, align 4
  %436 = load i32, ptr %37, align 4
  %437 = icmp ne i32 %436, 0
  br i1 %437, label %438, label %464

438:                                              ; preds = %426
  store i64 -1047671995042968362, ptr %42, align 8
  store i16 -1, ptr %43, align 2
  %439 = load i32, ptr %9, align 4
  store i32 %439, ptr %34, align 4
  %440 = icmp ne i32 %439, 0
  br i1 %440, label %448, label %441

441:                                              ; preds = %438
  %442 = load i16, ptr %11, align 2
  %443 = zext i16 %442 to i64
  store i64 %443, ptr %42, align 8
  %444 = load i16, ptr %43, align 2
  %445 = add i16 %444, -1
  store i16 %445, ptr %43, align 2
  %446 = zext i16 %444 to i32
  %447 = icmp ne i32 %446, 0
  br label %448

448:                                              ; preds = %441, %438
  %449 = phi i1 [ true, %438 ], [ %447, %441 ]
  %450 = zext i1 %449 to i32
  store i32 %450, ptr @g_33, align 4
  %451 = load i32, ptr %8, align 4
  %452 = icmp ne i32 %451, 0
  br i1 %452, label %453, label %454

453:                                              ; preds = %448
  br label %477

454:                                              ; preds = %448
  %455 = load i64, ptr @g_84, align 8
  %456 = load i32, ptr %34, align 4
  %457 = sext i32 %456 to i64
  %458 = xor i64 %457, %455
  %459 = trunc i64 %458 to i32
  store i32 %459, ptr %34, align 4
  %460 = load i32, ptr %37, align 4
  %461 = icmp ne i32 %460, 0
  br i1 %461, label %462, label %463

462:                                              ; preds = %454
  br label %477

463:                                              ; preds = %454
  br label %471

464:                                              ; preds = %426
  store i32 5, ptr %13, align 4
  %465 = load i8, ptr %7, align 1
  %466 = sext i8 %465 to i16
  %467 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %466, i16 noundef signext -1995)
  %468 = sext i16 %467 to i64
  %469 = icmp ne i64 -1, %468
  %470 = zext i1 %469 to i32
  store i32 %470, ptr @g_33, align 4
  br label %471

471:                                              ; preds = %464, %463
  br label %472

472:                                              ; preds = %471
  %473 = load i32, ptr %9, align 4
  %474 = trunc i32 %473 to i16
  %475 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %474, i16 noundef zeroext 5)
  %476 = zext i16 %475 to i32
  store i32 %476, ptr %9, align 4
  br label %274, !llvm.loop !9

477:                                              ; preds = %462, %453, %372, %274
  br label %478

478:                                              ; preds = %477
  %479 = load i16, ptr @g_76, align 2
  %480 = add i16 %479, -1
  store i16 %480, ptr @g_76, align 2
  br label %269, !llvm.loop !10

481:                                              ; preds = %269
  br label %482

482:                                              ; preds = %481
  %483 = load i64, ptr @g_21, align 8
  %484 = trunc i64 %483 to i16
  %485 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %484, i16 noundef zeroext 7)
  %486 = zext i16 %485 to i64
  store i64 %486, ptr @g_21, align 8
  br label %113, !llvm.loop !11

487:                                              ; preds = %113
  %488 = load i32, ptr %29, align 4
  %489 = load i32, ptr %30, align 4
  %490 = and i32 %489, %488
  store i32 %490, ptr %30, align 4
  %491 = load i32, ptr %13, align 4
  %492 = load i32, ptr @g_33, align 4
  %493 = load i8, ptr %10, align 1
  %494 = sext i8 %493 to i64
  %495 = load i8, ptr %7, align 1
  %496 = sext i8 %495 to i64
  %497 = load i32, ptr %8, align 4
  %498 = zext i32 %497 to i64
  %499 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %498, i64 noundef -1)
  %500 = icmp ule i64 %496, %499
  %501 = zext i1 %500 to i32
  store i32 %501, ptr %16, align 4
  %502 = sext i32 %501 to i64
  %503 = icmp sle i64 8625, %502
  %504 = zext i1 %503 to i32
  %505 = sext i32 %504 to i64
  %506 = icmp ne i64 %505, -4175951051607195873
  %507 = zext i1 %506 to i32
  %508 = sext i32 %507 to i64
  %509 = xor i64 %508, 3651206485
  %510 = load i32, ptr @g_33, align 4
  %511 = sext i32 %510 to i64
  %512 = or i64 %509, %511
  %513 = icmp ne i64 %494, %512
  %514 = zext i1 %513 to i32
  %515 = icmp slt i32 %492, %514
  %516 = zext i1 %515 to i32
  store i32 %516, ptr %31, align 4
  %517 = trunc i32 %516 to i8
  %518 = load i32, ptr %8, align 4
  %519 = trunc i32 %518 to i8
  %520 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %517, i8 noundef signext %519)
  %521 = sext i8 %520 to i32
  %522 = load i32, ptr %28, align 4
  %523 = icmp sle i32 %521, %522
  br i1 %523, label %524, label %525

524:                                              ; preds = %487
  br label %525

525:                                              ; preds = %524, %487
  %526 = phi i1 [ false, %487 ], [ true, %524 ]
  %527 = zext i1 %526 to i32
  %528 = sext i32 %527 to i64
  %529 = icmp ule i64 %528, 4294967287
  %530 = zext i1 %529 to i32
  %531 = icmp ne i32 %491, %530
  %532 = zext i1 %531 to i32
  %533 = sext i32 %532 to i64
  %534 = xor i64 3, %533
  %535 = icmp ule i64 40, %534
  %536 = zext i1 %535 to i32
  %537 = load i32, ptr %8, align 4
  %538 = call i32 @safe_mod_func_uint32_t_u_u(i32 noundef %536, i32 noundef %537)
  %539 = call i32 @safe_unary_minus_func_int32_t_s(i32 noundef %538)
  %540 = load i32, ptr %8, align 4
  %541 = xor i32 %539, %540
  %542 = icmp ult i32 %490, %541
  br i1 %542, label %546, label %543

543:                                              ; preds = %525
  %544 = load i32, ptr %28, align 4
  %545 = icmp ne i32 %544, 0
  br label %546

546:                                              ; preds = %543, %525
  %547 = phi i1 [ true, %525 ], [ %545, %543 ]
  %548 = zext i1 %547 to i32
  %549 = trunc i32 %548 to i8
  %550 = load i32, ptr %28, align 4
  %551 = call signext i8 @safe_lshift_func_int8_t_s_s(i8 noundef signext %549, i32 noundef %550)
  %552 = call zeroext i8 @safe_lshift_func_uint8_t_u_s(i8 noundef zeroext %551, i32 noundef 6)
  %553 = zext i8 %552 to i32
  %554 = icmp ne i32 %553, 0
  br i1 %554, label %555, label %556

555:                                              ; preds = %546
  br label %556

556:                                              ; preds = %555, %546
  %557 = phi i1 [ false, %546 ], [ true, %555 ]
  %558 = zext i1 %557 to i32
  %559 = load i32, ptr @g_125, align 4
  %560 = sext i32 %559 to i64
  %561 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %560, i64 noundef 0)
  %562 = load i8, ptr %15, align 1
  %563 = sext i8 %562 to i32
  %564 = load i16, ptr %11, align 2
  %565 = zext i16 %564 to i32
  %566 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %563, i32 noundef %565)
  store i32 %566, ptr %13, align 4
  br label %1713

567:                                              ; preds = %5
  store i16 2, ptr %44, align 2
  store i8 1, ptr %45, align 1
  store i32 -1683541043, ptr %46, align 4
  store i32 8, ptr %47, align 4
  store i32 1146500013, ptr %48, align 4
  store i32 -1462395003, ptr %49, align 4
  %568 = load i8, ptr %7, align 1
  %569 = sext i8 %568 to i32
  %570 = load i32, ptr @g_33, align 4
  store i8 1, ptr @g_181, align 1
  %571 = call i32 @safe_rshift_func_int32_t_s_u(i32 noundef 1, i32 noundef 18)
  %572 = load i16, ptr %44, align 2
  %573 = load i64, ptr @g_84, align 8
  %574 = add i64 %573, 1
  store i64 %574, ptr @g_84, align 8
  %575 = load i32, ptr @g_112, align 4
  %576 = zext i32 %575 to i64
  %577 = xor i64 %573, %576
  %578 = trunc i64 %577 to i16
  %579 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %572, i16 noundef signext %578)
  %580 = sext i16 %579 to i32
  %581 = icmp ne i32 %571, %580
  %582 = zext i1 %581 to i32
  %583 = sext i32 %582 to i64
  %584 = load i16, ptr %44, align 2
  %585 = trunc i16 %584 to i8
  %586 = load i8, ptr %15, align 1
  %587 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %585, i8 noundef signext %586)
  %588 = sext i8 %587 to i32
  %589 = load i8, ptr %15, align 1
  %590 = sext i8 %589 to i32
  %591 = icmp slt i32 %588, %590
  %592 = zext i1 %591 to i32
  %593 = sext i32 %592 to i64
  %594 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %593, i64 noundef 1)
  %595 = icmp sle i64 %583, %594
  %596 = zext i1 %595 to i32
  %597 = load i8, ptr %45, align 1
  %598 = sext i8 %597 to i32
  %599 = icmp sle i32 %596, %598
  %600 = zext i1 %599 to i32
  %601 = trunc i32 %600 to i16
  %602 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %601, i16 noundef signext 27546)
  %603 = load i16, ptr %11, align 2
  %604 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %602, i16 noundef zeroext %603)
  %605 = zext i16 %604 to i64
  %606 = load i32, ptr %14, align 4
  %607 = call i64 @safe_rshift_func_int64_t_s_u(i64 noundef %605, i32 noundef %606)
  %608 = trunc i64 %607 to i32
  %609 = load i16, ptr %11, align 2
  %610 = zext i16 %609 to i32
  %611 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %608, i32 noundef %610)
  %612 = load i64, ptr @g_84, align 8
  %613 = trunc i64 %612 to i8
  %614 = load i32, ptr %9, align 4
  %615 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %613, i32 noundef %614)
  %616 = sext i8 %615 to i64
  %617 = load i32, ptr @g_33, align 4
  %618 = sext i32 %617 to i64
  %619 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %616, i64 noundef %618)
  %620 = load i16, ptr @g_76, align 2
  %621 = sext i16 %620 to i64
  %622 = icmp slt i64 %619, %621
  %623 = zext i1 %622 to i32
  %624 = load i32, ptr %13, align 4
  %625 = and i32 %624, %623
  store i32 %625, ptr %13, align 4
  %626 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %625, i32 noundef 989067061)
  %627 = zext i32 %626 to i64
  %628 = load i8, ptr %7, align 1
  %629 = sext i8 %628 to i32
  %630 = call i64 @safe_rshift_func_int64_t_s_u(i64 noundef %627, i32 noundef %629)
  %631 = load i16, ptr %11, align 2
  %632 = zext i16 %631 to i64
  %633 = icmp slt i64 %630, %632
  %634 = zext i1 %633 to i32
  %635 = load i8, ptr %15, align 1
  %636 = sext i8 %635 to i32
  %637 = load i32, ptr @g_112, align 4
  %638 = or i32 %636, %637
  %639 = icmp ugt i32 %570, %638
  %640 = zext i1 %639 to i32
  %641 = icmp eq i32 0, %640
  %642 = zext i1 %641 to i32
  %643 = icmp sgt i32 %569, %642
  %644 = zext i1 %643 to i32
  store i32 %644, ptr %46, align 4
  %645 = load i16, ptr %44, align 2
  %646 = call signext i16 @safe_rshift_func_int16_t_s_u(i16 noundef signext %645, i32 noundef 4)
  %647 = sext i16 %646 to i32
  %648 = load i8, ptr @g_181, align 1
  %649 = load i32, ptr @g_112, align 4
  %650 = icmp ne i32 %649, 0
  br i1 %650, label %651, label %662

651:                                              ; preds = %567
  %652 = load i16, ptr %11, align 2
  %653 = add i16 %652, 1
  store i16 %653, ptr %11, align 2
  %654 = zext i16 %652 to i64
  %655 = and i64 %654, 1
  %656 = load i8, ptr %45, align 1
  %657 = sext i8 %656 to i64
  store i64 -1, ptr @g_84, align 8
  %658 = icmp ne i64 %657, -1
  %659 = zext i1 %658 to i32
  %660 = sext i32 %659 to i64
  %661 = icmp sgt i64 %655, %660
  br i1 %661, label %691, label %662

662:                                              ; preds = %651, %567
  %663 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext 0, i16 noundef zeroext -31030)
  %664 = zext i16 %663 to i64
  %665 = and i64 %664, 68
  %666 = trunc i64 %665 to i32
  %667 = load i32, ptr %14, align 4
  %668 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %666, i32 noundef %667)
  %669 = trunc i32 %668 to i8
  %670 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %669, i8 noundef signext 42)
  %671 = sext i8 %670 to i32
  %672 = call signext i16 @safe_lshift_func_int16_t_s_u(i16 noundef signext 17544, i32 noundef %671)
  %673 = sext i16 %672 to i32
  %674 = load i32, ptr %8, align 4
  %675 = icmp uge i32 %673, %674
  %676 = zext i1 %675 to i32
  %677 = sext i32 %676 to i64
  %678 = load i8, ptr @g_181, align 1
  %679 = zext i8 %678 to i32
  %680 = call i64 @safe_rshift_func_uint64_t_u_u(i64 noundef %677, i32 noundef %679)
  %681 = icmp ne i64 %680, 0
  br i1 %681, label %685, label %682

682:                                              ; preds = %662
  %683 = load i32, ptr %9, align 4
  %684 = icmp ne i32 %683, 0
  br label %685

685:                                              ; preds = %682, %662
  %686 = phi i1 [ true, %662 ], [ %684, %682 ]
  %687 = zext i1 %686 to i32
  %688 = load i8, ptr %10, align 1
  %689 = sext i8 %688 to i32
  %690 = icmp slt i32 %687, %689
  br label %691

691:                                              ; preds = %685, %651
  %692 = phi i1 [ true, %651 ], [ %690, %685 ]
  %693 = zext i1 %692 to i32
  store i32 %693, ptr %46, align 4
  %694 = sext i32 %693 to i64
  %695 = xor i64 %694, 8
  %696 = load i32, ptr %8, align 4
  %697 = or i32 %696, 0
  %698 = load i32, ptr %9, align 4
  %699 = or i32 %697, %698
  %700 = icmp ult i32 %647, %699
  br i1 %700, label %701, label %806

701:                                              ; preds = %691
  store i16 7301, ptr %50, align 2
  store i32 1, ptr %51, align 4
  %702 = load i16, ptr %44, align 2
  %703 = load i8, ptr %10, align 1
  %704 = load i32, ptr @g_112, align 4
  %705 = icmp ne i32 %704, 0
  br i1 %705, label %711, label %706

706:                                              ; preds = %701
  %707 = load i64, ptr %18, align 8
  %708 = load i8, ptr %10, align 1
  %709 = sext i8 %708 to i64
  %710 = icmp ule i64 %707, %709
  br label %711

711:                                              ; preds = %706, %701
  %712 = phi i1 [ true, %701 ], [ %710, %706 ]
  %713 = zext i1 %712 to i32
  %714 = load i16, ptr %50, align 2
  %715 = zext i16 %714 to i32
  %716 = icmp sgt i32 %713, %715
  %717 = zext i1 %716 to i32
  %718 = load i32, ptr %9, align 4
  %719 = or i32 %717, %718
  %720 = load i32, ptr %9, align 4
  %721 = load i32, ptr %51, align 4
  store i32 %721, ptr %47, align 4
  %722 = sext i32 %721 to i64
  %723 = and i64 %722, 3770352590
  %724 = load i64, ptr @g_84, align 8
  %725 = trunc i64 %724 to i32
  %726 = load i64, ptr @g_84, align 8
  %727 = trunc i64 %726 to i32
  %728 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %725, i32 noundef %727)
  %729 = load i16, ptr %50, align 2
  %730 = zext i16 %729 to i32
  %731 = icmp sgt i32 %728, %730
  %732 = zext i1 %731 to i32
  %733 = load i16, ptr %11, align 2
  %734 = zext i16 %733 to i32
  %735 = or i32 %732, %734
  %736 = load i16, ptr %11, align 2
  %737 = zext i16 %736 to i32
  %738 = icmp sge i32 %735, %737
  %739 = zext i1 %738 to i32
  %740 = xor i32 %739, -1
  %741 = trunc i32 %740 to i16
  %742 = load i8, ptr %10, align 1
  %743 = sext i8 %742 to i16
  %744 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %741, i16 noundef signext %743)
  %745 = load i32, ptr @g_33, align 4
  %746 = trunc i32 %745 to i8
  %747 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %746, i8 noundef zeroext 3)
  %748 = zext i8 %747 to i32
  %749 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %748, i32 noundef -4)
  store i32 %749, ptr %13, align 4
  %750 = sext i32 %749 to i64
  %751 = icmp sgt i64 %750, 5
  %752 = zext i1 %751 to i32
  %753 = load i16, ptr %44, align 2
  %754 = sext i16 %753 to i32
  %755 = icmp sle i32 %752, %754
  br i1 %755, label %760, label %756

756:                                              ; preds = %711
  %757 = load i8, ptr @g_181, align 1
  %758 = zext i8 %757 to i32
  %759 = icmp ne i32 %758, 0
  br label %760

760:                                              ; preds = %756, %711
  %761 = phi i1 [ true, %711 ], [ %759, %756 ]
  %762 = zext i1 %761 to i32
  %763 = load i8, ptr %7, align 1
  %764 = sext i8 %763 to i32
  %765 = icmp sge i32 %762, %764
  %766 = zext i1 %765 to i32
  %767 = sext i32 %766 to i64
  %768 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %767, i64 noundef 5490260436568912041)
  %769 = load i64, ptr %19, align 8
  %770 = icmp ugt i64 %768, %769
  %771 = zext i1 %770 to i32
  %772 = trunc i32 %771 to i8
  %773 = load i64, ptr @g_21, align 8
  %774 = trunc i64 %773 to i8
  %775 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %772, i8 noundef signext %774)
  %776 = sext i8 %775 to i32
  %777 = load i32, ptr @g_112, align 4
  %778 = icmp ugt i32 %776, %777
  br i1 %778, label %779, label %780

779:                                              ; preds = %760
  br label %780

780:                                              ; preds = %779, %760
  %781 = phi i1 [ false, %760 ], [ true, %779 ]
  %782 = zext i1 %781 to i32
  %783 = load volatile i32, ptr @g_116, align 4
  %784 = trunc i32 %783 to i8
  %785 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext -1, i8 noundef signext %784)
  %786 = sext i8 %785 to i64
  %787 = or i64 %786, -3225661645833362736
  %788 = load i32, ptr %9, align 4
  %789 = zext i32 %788 to i64
  %790 = icmp slt i64 -1, %789
  %791 = zext i1 %790 to i32
  %792 = load i32, ptr %46, align 4
  %793 = or i32 %792, %791
  store i32 %793, ptr %46, align 4
  %794 = sext i32 %793 to i64
  %795 = icmp slt i64 %794, 206
  %796 = zext i1 %795 to i32
  %797 = load i32, ptr %51, align 4
  %798 = trunc i32 %797 to i8
  %799 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext 125, i8 noundef signext %798)
  %800 = load i32, ptr @g_112, align 4
  %801 = trunc i32 %800 to i8
  %802 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %799, i8 noundef zeroext %801)
  %803 = zext i8 %802 to i32
  store i32 %803, ptr @g_125, align 4
  %804 = load i32, ptr %9, align 4
  %805 = zext i32 %804 to i64
  store i64 %805, ptr %6, align 8
  br label %1803

806:                                              ; preds = %691
  store i32 -177911195, ptr %52, align 4
  store i32 -3, ptr %53, align 4
  store i32 -4, ptr %54, align 4
  store i16 27121, ptr %55, align 2
  store i32 0, ptr %56, align 4
  store i32 117486506, ptr %57, align 4
  store i8 -1, ptr %58, align 1
  %807 = load i8, ptr %20, align 1
  %808 = sext i8 %807 to i32
  %809 = icmp eq i32 %808, 5
  %810 = zext i1 %809 to i32
  store i32 %810, ptr %52, align 4
  %811 = load i32, ptr %46, align 4
  store i32 %811, ptr %46, align 4
  %812 = trunc i32 %811 to i16
  %813 = load i8, ptr %45, align 1
  %814 = sext i8 %813 to i64
  %815 = icmp ne i64 75, %814
  %816 = zext i1 %815 to i32
  %817 = load i64, ptr %21, align 8
  %818 = load i32, ptr %14, align 4
  %819 = sext i32 %818 to i64
  %820 = icmp ugt i64 %817, %819
  %821 = zext i1 %820 to i32
  %822 = load i32, ptr %52, align 4
  %823 = zext i32 %822 to i64
  %824 = icmp sgt i64 4972650921672586773, %823
  br i1 %824, label %825, label %842

825:                                              ; preds = %806
  %826 = load i32, ptr %8, align 4
  %827 = load i8, ptr %45, align 1
  %828 = sext i8 %827 to i64
  %829 = icmp sle i64 -5, %828
  %830 = zext i1 %829 to i32
  %831 = icmp ne i32 %826, %830
  %832 = zext i1 %831 to i32
  %833 = sext i32 %832 to i64
  %834 = icmp sle i64 %833, 27855
  %835 = zext i1 %834 to i32
  %836 = trunc i32 %835 to i8
  %837 = call signext i8 @safe_lshift_func_int8_t_s_s(i8 noundef signext %836, i32 noundef 0)
  %838 = sext i8 %837 to i32
  store i32 %838, ptr @g_125, align 4
  %839 = load i32, ptr %8, align 4
  %840 = xor i32 %838, %839
  store i32 %840, ptr %53, align 4
  %841 = icmp ne i32 %840, 0
  br label %842

842:                                              ; preds = %825, %806
  %843 = phi i1 [ false, %806 ], [ %841, %825 ]
  %844 = zext i1 %843 to i32
  %845 = load volatile i32, ptr @g_116, align 4
  %846 = icmp eq i32 %844, %845
  %847 = zext i1 %846 to i32
  %848 = sext i32 %847 to i64
  %849 = icmp sgt i64 %848, 0
  %850 = zext i1 %849 to i32
  store i32 %850, ptr %54, align 4
  %851 = trunc i32 %850 to i16
  store i16 %851, ptr @g_76, align 2
  %852 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %812, i16 noundef zeroext %851)
  %853 = zext i16 %852 to i32
  %854 = load i16, ptr %11, align 2
  %855 = zext i16 %854 to i32
  %856 = xor i32 %853, %855
  %857 = trunc i32 %856 to i8
  %858 = load i8, ptr %45, align 1
  %859 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %857, i8 noundef signext %858)
  %860 = icmp ne i8 %859, 0
  %861 = xor i1 %860, true
  %862 = zext i1 %861 to i32
  %863 = trunc i32 %862 to i16
  %864 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %863, i16 noundef zeroext -9067)
  %865 = zext i16 %864 to i32
  %866 = load i8, ptr %15, align 1
  %867 = sext i8 %866 to i32
  %868 = icmp slt i32 %865, %867
  %869 = zext i1 %868 to i32
  %870 = load i32, ptr %52, align 4
  %871 = and i32 %869, %870
  %872 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %871, i32 noundef 0)
  %873 = load i8, ptr %10, align 1
  %874 = sext i8 %873 to i64
  %875 = and i64 1, %874
  %876 = icmp sgt i64 %875, -2
  %877 = zext i1 %876 to i32
  %878 = load i32, ptr %16, align 4
  %879 = or i32 %877, %878
  %880 = sext i32 %879 to i64
  %881 = call i64 @safe_rshift_func_int64_t_s_u(i64 noundef %880, i32 noundef 49)
  %882 = trunc i64 %881 to i8
  %883 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %882, i8 noundef signext 58)
  %884 = sext i8 %883 to i32
  %885 = load i32, ptr @g_252, align 4
  %886 = or i32 %885, %884
  store i32 %886, ptr @g_252, align 4
  %887 = load i32, ptr %47, align 4
  %888 = icmp uge i32 %886, %887
  br i1 %888, label %889, label %1503

889:                                              ; preds = %842
  store i16 -13031, ptr %59, align 2
  store i8 41, ptr %60, align 1
  store i32 1594839945, ptr %61, align 4
  store i32 -1092422947, ptr %62, align 4
  %890 = load i32, ptr @g_125, align 4
  %891 = sext i32 %890 to i64
  %892 = icmp sle i64 %891, 0
  %893 = zext i1 %892 to i32
  %894 = load i32, ptr %9, align 4
  %895 = add i32 %894, -1
  store i32 %895, ptr %9, align 4
  %896 = call i32 @safe_mod_func_uint32_t_u_u(i32 noundef %893, i32 noundef %895)
  %897 = trunc i32 %896 to i8
  %898 = load i16, ptr %59, align 2
  %899 = trunc i16 %898 to i8
  %900 = load i8, ptr %20, align 1
  %901 = sext i8 %900 to i32
  %902 = load i8, ptr %7, align 1
  %903 = sext i8 %902 to i32
  %904 = load i32, ptr %8, align 4
  %905 = icmp ne i32 %904, 0
  br i1 %905, label %921, label %906

906:                                              ; preds = %889
  %907 = load i32, ptr @g_112, align 4
  %908 = zext i32 %907 to i64
  %909 = load i16, ptr @g_76, align 2
  %910 = sext i16 %909 to i64
  %911 = icmp eq i64 3912052044, %910
  %912 = zext i1 %911 to i32
  %913 = sext i32 %912 to i64
  %914 = load i64, ptr %18, align 8
  %915 = icmp uge i64 %913, %914
  %916 = zext i1 %915 to i32
  %917 = sext i32 %916 to i64
  %918 = or i64 %917, 1291022007644398624
  %919 = or i64 %908, %918
  %920 = icmp ne i64 %919, 0
  br label %921

921:                                              ; preds = %906, %889
  %922 = phi i1 [ true, %889 ], [ %920, %906 ]
  %923 = zext i1 %922 to i32
  %924 = icmp sle i32 %903, %923
  %925 = zext i1 %924 to i32
  %926 = icmp eq i32 0, %925
  %927 = zext i1 %926 to i32
  %928 = load i8, ptr %7, align 1
  %929 = sext i8 %928 to i32
  %930 = or i32 %927, %929
  %931 = trunc i32 %930 to i16
  %932 = load i8, ptr %7, align 1
  %933 = sext i8 %932 to i16
  %934 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %931, i16 noundef signext %933)
  %935 = sext i16 %934 to i32
  %936 = or i32 %901, %935
  %937 = icmp ne i32 %936, 0
  br i1 %937, label %941, label %938

938:                                              ; preds = %921
  %939 = load i32, ptr @g_252, align 4
  %940 = icmp ne i32 %939, 0
  br label %941

941:                                              ; preds = %938, %921
  %942 = phi i1 [ true, %921 ], [ %940, %938 ]
  %943 = zext i1 %942 to i32
  %944 = trunc i32 %943 to i16
  %945 = load i64, ptr %19, align 8
  %946 = trunc i64 %945 to i16
  %947 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %944, i16 noundef zeroext %946)
  %948 = zext i16 %947 to i32
  store i32 %948, ptr @g_276, align 4
  %949 = trunc i32 %948 to i8
  %950 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %899, i8 noundef signext %949)
  %951 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %897, i8 noundef signext %950)
  %952 = sext i8 %951 to i32
  %953 = load i32, ptr %52, align 4
  %954 = zext i32 %953 to i64
  %955 = icmp slt i64 62888, %954
  %956 = zext i1 %955 to i32
  %957 = load i32, ptr @g_112, align 4
  %958 = icmp ugt i32 %956, %957
  %959 = zext i1 %958 to i32
  %960 = load i8, ptr %10, align 1
  %961 = sext i8 %960 to i32
  %962 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %959, i32 noundef %961)
  %963 = xor i32 %962, -1
  %964 = load i32, ptr @g_112, align 4
  %965 = icmp eq i32 %963, %964
  %966 = zext i1 %965 to i32
  %967 = load i8, ptr %7, align 1
  %968 = sext i8 %967 to i32
  %969 = icmp sge i32 %966, %968
  %970 = zext i1 %969 to i32
  %971 = load i32, ptr @g_33, align 4
  %972 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef %970, i32 noundef %971)
  %973 = load i8, ptr %7, align 1
  %974 = sext i8 %973 to i32
  %975 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %972, i32 noundef %974)
  %976 = icmp ne i32 %975, 0
  br i1 %976, label %977, label %1085

977:                                              ; preds = %941
  store i8 109, ptr %63, align 1
  store i32 -1435862184, ptr %64, align 4
  store i32 1, ptr %65, align 4
  store i32 0, ptr @g_276, align 4
  br label %978

978:                                              ; preds = %1081, %977
  %979 = load i32, ptr @g_276, align 4
  %980 = icmp eq i32 %979, 27
  br i1 %980, label %981, label %1084

981:                                              ; preds = %978
  store i8 40, ptr %66, align 1
  store i32 1463544404, ptr %67, align 4
  %982 = load volatile i32, ptr @g_116, align 4
  %983 = call i32 @safe_lshift_func_int32_t_s_s(i32 noundef -9, i32 noundef 30)
  %984 = sext i32 %983 to i64
  %985 = and i64 5, %984
  %986 = load i32, ptr @g_33, align 4
  %987 = sext i32 %986 to i64
  %988 = icmp eq i64 %985, %987
  %989 = zext i1 %988 to i32
  %990 = load i32, ptr %53, align 4
  %991 = trunc i32 %990 to i16
  %992 = load i32, ptr %14, align 4
  %993 = sext i32 %992 to i64
  %994 = load i64, ptr @g_84, align 8
  %995 = trunc i64 %994 to i8
  %996 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %995, i8 noundef signext 0)
  %997 = sext i8 %996 to i64
  %998 = load i16, ptr %44, align 2
  %999 = sext i16 %998 to i64
  %1000 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %997, i64 noundef %999)
  %1001 = load i64, ptr @g_21, align 8
  %1002 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %1000, i64 noundef %1001)
  %1003 = call zeroext i16 @safe_rshift_func_uint16_t_u_s(i16 noundef zeroext -18733, i32 noundef 15)
  %1004 = trunc i16 %1003 to i8
  store i8 %1004, ptr %63, align 1
  %1005 = sext i8 %1004 to i32
  %1006 = sext i32 %1005 to i64
  %1007 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %993, i64 noundef %1006)
  %1008 = load i8, ptr @g_181, align 1
  %1009 = zext i8 %1008 to i32
  %1010 = call i64 @safe_lshift_func_uint64_t_u_s(i64 noundef %1007, i32 noundef %1009)
  %1011 = load i32, ptr %64, align 4
  %1012 = icmp ule i32 0, %1011
  %1013 = zext i1 %1012 to i32
  %1014 = load i32, ptr %54, align 4
  %1015 = or i32 %1014, %1013
  store i32 %1015, ptr %54, align 4
  %1016 = sext i32 %1015 to i64
  %1017 = load i64, ptr @g_84, align 8
  %1018 = trunc i64 %1017 to i32
  %1019 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %1016, i32 noundef %1018)
  %1020 = load i32, ptr %65, align 4
  %1021 = sext i32 %1020 to i64
  %1022 = xor i64 %1021, %1019
  %1023 = trunc i64 %1022 to i32
  store i32 %1023, ptr %65, align 4
  %1024 = load i32, ptr %64, align 4
  %1025 = icmp eq i32 %1023, %1024
  %1026 = zext i1 %1025 to i32
  %1027 = trunc i32 %1026 to i8
  store i8 %1027, ptr %66, align 1
  %1028 = zext i8 %1027 to i32
  %1029 = icmp ne i32 %1028, 0
  br i1 %1029, label %1030, label %1033

1030:                                             ; preds = %981
  %1031 = load i32, ptr %8, align 4
  %1032 = icmp ne i32 %1031, 0
  br label %1033

1033:                                             ; preds = %1030, %981
  %1034 = phi i1 [ false, %981 ], [ %1032, %1030 ]
  %1035 = zext i1 %1034 to i32
  %1036 = call signext i16 @safe_lshift_func_int16_t_s_s(i16 noundef signext %991, i32 noundef %1035)
  %1037 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %1036, i16 noundef signext 29487)
  %1038 = sext i16 %1037 to i64
  %1039 = icmp ne i64 %1038, 10265
  %1040 = zext i1 %1039 to i32
  %1041 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef %989, i32 noundef %1040)
  %1042 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef %1041, i32 noundef 8)
  %1043 = load i8, ptr %7, align 1
  %1044 = sext i8 %1043 to i32
  %1045 = icmp ne i32 %1042, %1044
  %1046 = zext i1 %1045 to i32
  store i32 %1046, ptr %53, align 4
  %1047 = sext i32 %1046 to i64
  %1048 = icmp ult i64 %1047, 1
  %1049 = zext i1 %1048 to i32
  %1050 = sext i32 %1049 to i64
  %1051 = load i8, ptr %7, align 1
  %1052 = sext i8 %1051 to i64
  %1053 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %1050, i64 noundef %1052)
  %1054 = and i64 0, %1053
  %1055 = icmp ugt i64 %1054, -6
  %1056 = zext i1 %1055 to i32
  %1057 = load i32, ptr %67, align 4
  %1058 = xor i32 %1056, %1057
  %1059 = load i8, ptr %10, align 1
  %1060 = sext i8 %1059 to i64
  %1061 = load i16, ptr %59, align 2
  %1062 = sext i16 %1061 to i64
  %1063 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %1060, i64 noundef %1062)
  %1064 = trunc i64 %1063 to i32
  %1065 = load i32, ptr %47, align 4
  %1066 = call i32 @safe_div_func_int32_t_s_s(i32 noundef %1064, i32 noundef %1065)
  %1067 = load i32, ptr %47, align 4
  %1068 = icmp ne i32 %1066, %1067
  %1069 = zext i1 %1068 to i32
  %1070 = sext i32 %1069 to i64
  %1071 = icmp sle i64 %1070, 59372
  %1072 = zext i1 %1071 to i32
  %1073 = load i32, ptr %46, align 4
  %1074 = or i32 %1073, %1072
  store i32 %1074, ptr %46, align 4
  %1075 = load i16, ptr %11, align 2
  %1076 = zext i16 %1075 to i32
  %1077 = icmp sle i32 %1074, %1076
  %1078 = zext i1 %1077 to i32
  %1079 = icmp ult i32 %982, %1078
  %1080 = zext i1 %1079 to i32
  store i32 %1080, ptr %48, align 4
  br label %1081

1081:                                             ; preds = %1033
  %1082 = load i32, ptr @g_276, align 4
  %1083 = add nsw i32 %1082, 1
  store i32 %1083, ptr @g_276, align 4
  br label %978, !llvm.loop !12

1084:                                             ; preds = %978
  br label %1469

1085:                                             ; preds = %941
  store i8 8, ptr %68, align 1
  store i32 3, ptr %69, align 4
  store i32 -1, ptr %70, align 4
  store i8 32, ptr %71, align 1
  %1086 = load i8, ptr %68, align 1
  %1087 = zext i8 %1086 to i32
  store i32 %1087, ptr @g_33, align 4
  %1088 = load i32, ptr %69, align 4
  %1089 = load i32, ptr @g_252, align 4
  %1090 = trunc i32 %1089 to i16
  %1091 = load i32, ptr %9, align 4
  %1092 = trunc i32 %1091 to i16
  %1093 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %1090, i16 noundef zeroext %1092)
  %1094 = zext i16 %1093 to i32
  %1095 = icmp ne i32 %1094, 0
  br i1 %1095, label %1166, label %1096

1096:                                             ; preds = %1085
  %1097 = load i32, ptr %69, align 4
  %1098 = load i16, ptr %11, align 2
  %1099 = zext i16 %1098 to i64
  %1100 = icmp ugt i64 %1099, -4058684403992735413
  %1101 = zext i1 %1100 to i32
  %1102 = load i32, ptr %54, align 4
  %1103 = load i16, ptr %11, align 2
  %1104 = zext i16 %1103 to i32
  %1105 = load i8, ptr %68, align 1
  %1106 = zext i8 %1105 to i32
  %1107 = xor i32 %1104, %1106
  %1108 = trunc i32 %1107 to i8
  %1109 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1108, i8 noundef signext -97)
  %1110 = sext i8 %1109 to i16
  %1111 = load i32, ptr %8, align 4
  %1112 = call signext i16 @safe_rshift_func_int16_t_s_s(i16 noundef signext %1110, i32 noundef %1111)
  %1113 = sext i16 %1112 to i32
  %1114 = load i32, ptr %8, align 4
  %1115 = icmp eq i32 %1113, %1114
  %1116 = zext i1 %1115 to i32
  %1117 = sext i32 %1116 to i64
  %1118 = xor i64 %1117, 9
  %1119 = load i8, ptr %7, align 1
  %1120 = sext i8 %1119 to i64
  %1121 = icmp sle i64 %1118, %1120
  %1122 = zext i1 %1121 to i32
  %1123 = load i32, ptr @g_276, align 4
  %1124 = icmp ne i32 %1122, %1123
  %1125 = zext i1 %1124 to i32
  %1126 = icmp eq i32 %1102, %1125
  %1127 = zext i1 %1126 to i32
  %1128 = trunc i32 %1127 to i8
  %1129 = call signext i8 @safe_lshift_func_int8_t_s_s(i8 noundef signext %1128, i32 noundef 6)
  %1130 = sext i8 %1129 to i64
  %1131 = load i32, ptr %48, align 4
  %1132 = sext i32 %1131 to i64
  %1133 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %1130, i64 noundef %1132)
  %1134 = load i8, ptr %60, align 1
  %1135 = zext i8 %1134 to i32
  %1136 = load i8, ptr %7, align 1
  %1137 = sext i8 %1136 to i32
  %1138 = and i32 %1135, %1137
  %1139 = load i8, ptr %10, align 1
  %1140 = sext i8 %1139 to i32
  %1141 = xor i32 %1138, %1140
  store i32 %1141, ptr %61, align 4
  %1142 = load i32, ptr @g_33, align 4
  store i32 %1142, ptr @g_112, align 4
  %1143 = icmp uge i32 %1142, 0
  %1144 = zext i1 %1143 to i32
  %1145 = icmp ne i32 %1097, %1144
  %1146 = zext i1 %1145 to i32
  %1147 = load i32, ptr %9, align 4
  %1148 = icmp ult i32 %1146, %1147
  %1149 = zext i1 %1148 to i32
  %1150 = load i8, ptr %60, align 1
  %1151 = zext i8 %1150 to i32
  %1152 = xor i32 %1149, %1151
  %1153 = trunc i32 %1152 to i16
  %1154 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %1153, i16 noundef zeroext 13440)
  %1155 = trunc i16 %1154 to i8
  %1156 = load i32, ptr %47, align 4
  %1157 = call zeroext i8 @safe_rshift_func_uint8_t_u_s(i8 noundef zeroext %1155, i32 noundef %1156)
  %1158 = zext i8 %1157 to i64
  %1159 = load i8, ptr @g_181, align 1
  %1160 = zext i8 %1159 to i64
  %1161 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %1158, i64 noundef %1160)
  %1162 = load i32, ptr %46, align 4
  %1163 = sext i32 %1162 to i64
  %1164 = xor i64 %1161, %1163
  %1165 = icmp ne i64 %1164, 0
  br label %1166

1166:                                             ; preds = %1096, %1085
  %1167 = phi i1 [ true, %1085 ], [ %1165, %1096 ]
  %1168 = zext i1 %1167 to i32
  %1169 = icmp uge i32 %1088, %1168
  %1170 = zext i1 %1169 to i32
  store i32 %1170, ptr %53, align 4
  %1171 = sext i32 %1170 to i64
  %1172 = icmp sle i64 %1171, 0
  %1173 = zext i1 %1172 to i32
  %1174 = icmp sle i32 %1173, 27121
  %1175 = zext i1 %1174 to i32
  %1176 = sext i32 %1175 to i64
  %1177 = or i64 %1176, 5551927815135481373
  %1178 = trunc i64 %1177 to i32
  store i32 %1178, ptr @g_276, align 4
  %1179 = load i64, ptr @g_84, align 8
  %1180 = load i8, ptr %7, align 1
  %1181 = sext i8 %1180 to i32
  %1182 = load i32, ptr %61, align 4
  %1183 = load i32, ptr %8, align 4
  %1184 = load i32, ptr %9, align 4
  %1185 = or i32 %1184, %1183
  store i32 %1185, ptr %9, align 4
  %1186 = zext i32 %1185 to i64
  %1187 = icmp ult i64 0, %1186
  %1188 = zext i1 %1187 to i32
  %1189 = trunc i32 %1188 to i16
  %1190 = load i16, ptr @g_76, align 2
  %1191 = sext i16 %1190 to i32
  store i32 %1191, ptr %46, align 4
  %1192 = trunc i32 %1191 to i8
  %1193 = load i32, ptr %69, align 4
  %1194 = trunc i32 %1193 to i8
  %1195 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1192, i8 noundef signext %1194)
  %1196 = sext i8 %1195 to i32
  %1197 = icmp ne i32 %1196, 0
  br i1 %1197, label %1198, label %1201

1198:                                             ; preds = %1166
  %1199 = load i32, ptr @g_276, align 4
  %1200 = icmp ne i32 %1199, 0
  br label %1201

1201:                                             ; preds = %1198, %1166
  %1202 = phi i1 [ false, %1166 ], [ %1200, %1198 ]
  %1203 = zext i1 %1202 to i32
  %1204 = trunc i32 %1203 to i8
  %1205 = load i8, ptr %7, align 1
  %1206 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %1204, i8 noundef signext %1205)
  %1207 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext -4, i8 noundef signext %1206)
  %1208 = load i32, ptr %69, align 4
  %1209 = trunc i32 %1208 to i8
  %1210 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %1207, i8 noundef signext %1209)
  %1211 = sext i8 %1210 to i16
  %1212 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %1189, i16 noundef signext %1211)
  %1213 = sext i16 %1212 to i32
  %1214 = icmp slt i32 %1213, 0
  %1215 = zext i1 %1214 to i32
  %1216 = load i32, ptr %48, align 4
  %1217 = or i32 %1215, %1216
  %1218 = sext i32 %1217 to i64
  %1219 = or i64 %1218, -4
  %1220 = load i8, ptr %60, align 1
  %1221 = zext i8 %1220 to i64
  %1222 = xor i64 %1219, %1221
  %1223 = load i64, ptr @g_21, align 8
  %1224 = load i8, ptr %10, align 1
  %1225 = sext i8 %1224 to i64
  %1226 = xor i64 %1223, %1225
  %1227 = icmp ne i64 %1226, 0
  %1228 = xor i1 %1227, true
  %1229 = zext i1 %1228 to i32
  %1230 = load i32, ptr %49, align 4
  %1231 = xor i32 %1230, %1229
  store i32 %1231, ptr %49, align 4
  %1232 = load i32, ptr @g_33, align 4
  %1233 = icmp sge i32 %1231, %1232
  %1234 = zext i1 %1233 to i32
  %1235 = load i32, ptr %52, align 4
  %1236 = call i32 @safe_rshift_func_uint32_t_u_s(i32 noundef %1234, i32 noundef %1235)
  %1237 = icmp ne i32 %1236, 0
  %1238 = xor i1 %1237, true
  %1239 = zext i1 %1238 to i32
  %1240 = load i8, ptr %7, align 1
  %1241 = sext i8 %1240 to i32
  %1242 = icmp sgt i32 %1239, %1241
  %1243 = zext i1 %1242 to i32
  %1244 = load i32, ptr %54, align 4
  %1245 = icmp slt i32 %1243, %1244
  %1246 = zext i1 %1245 to i32
  %1247 = load i32, ptr %69, align 4
  %1248 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %1246, i32 noundef %1247)
  %1249 = icmp ne i32 %1248, 0
  br i1 %1249, label %1251, label %1250

1250:                                             ; preds = %1201
  br label %1251

1251:                                             ; preds = %1250, %1201
  %1252 = phi i1 [ true, %1201 ], [ true, %1250 ]
  %1253 = zext i1 %1252 to i32
  %1254 = sext i32 %1253 to i64
  %1255 = icmp ne i64 %1254, -1
  %1256 = zext i1 %1255 to i32
  %1257 = trunc i32 %1256 to i8
  %1258 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %1257, i8 noundef signext -2)
  %1259 = load i32, ptr %53, align 4
  %1260 = icmp slt i32 %1181, %1259
  %1261 = zext i1 %1260 to i32
  %1262 = load i32, ptr @g_276, align 4
  %1263 = icmp eq i32 %1261, %1262
  %1264 = zext i1 %1263 to i32
  store i32 %1264, ptr %70, align 4
  %1265 = load i32, ptr @g_252, align 4
  %1266 = icmp ult i32 %1265, -1092422947
  %1267 = zext i1 %1266 to i32
  %1268 = load i8, ptr %10, align 1
  %1269 = sext i8 %1268 to i32
  %1270 = and i32 %1267, %1269
  %1271 = trunc i32 %1270 to i8
  store i8 %1271, ptr @g_362, align 1
  %1272 = sext i8 %1271 to i64
  %1273 = icmp eq i64 %1272, 36494
  %1274 = zext i1 %1273 to i32
  %1275 = call i64 @safe_lshift_func_int64_t_s_s(i64 noundef 4, i32 noundef %1274)
  %1276 = icmp ne i64 %1275, 0
  br i1 %1276, label %1277, label %1342

1277:                                             ; preds = %1251
  %1278 = load i32, ptr @g_276, align 4
  %1279 = icmp ne i32 %1278, 0
  br i1 %1279, label %1280, label %1334

1280:                                             ; preds = %1277
  %1281 = load i32, ptr %8, align 4
  %1282 = load i32, ptr @g_252, align 4
  %1283 = trunc i32 %1282 to i8
  %1284 = call signext i8 @safe_unary_minus_func_int8_t_s(i8 noundef signext %1283)
  %1285 = sext i8 %1284 to i32
  %1286 = load i32, ptr %70, align 4
  %1287 = or i32 %1286, %1285
  store i32 %1287, ptr %70, align 4
  %1288 = icmp eq i32 %1281, %1287
  %1289 = zext i1 %1288 to i32
  %1290 = load i32, ptr %8, align 4
  %1291 = zext i32 %1290 to i64
  store i8 1, ptr @g_362, align 1
  %1292 = icmp ne i64 %1291, 254
  %1293 = zext i1 %1292 to i32
  %1294 = sext i32 %1293 to i64
  %1295 = load i32, ptr %22, align 4
  %1296 = zext i32 %1295 to i64
  store i64 %1296, ptr @g_84, align 8
  %1297 = or i64 %1294, %1296
  %1298 = icmp ne i64 %1297, 0
  br i1 %1298, label %1299, label %1300

1299:                                             ; preds = %1280
  store i32 1674513299, ptr %9, align 4
  br label %1300

1300:                                             ; preds = %1299, %1280
  %1301 = phi i1 [ false, %1280 ], [ true, %1299 ]
  %1302 = zext i1 %1301 to i32
  %1303 = sext i32 %1302 to i64
  %1304 = icmp ne i64 %1303, 0
  br i1 %1304, label %1305, label %1308

1305:                                             ; preds = %1300
  %1306 = load i32, ptr %56, align 4
  %1307 = icmp ne i32 %1306, 0
  br label %1308

1308:                                             ; preds = %1305, %1300
  %1309 = phi i1 [ false, %1300 ], [ %1307, %1305 ]
  %1310 = zext i1 %1309 to i32
  %1311 = sext i32 %1310 to i64
  %1312 = icmp sge i64 %1311, 0
  %1313 = zext i1 %1312 to i32
  %1314 = load i32, ptr %54, align 4
  %1315 = sext i32 %1314 to i64
  %1316 = load i32, ptr @g_252, align 4
  %1317 = zext i32 %1316 to i64
  %1318 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %1315, i64 noundef %1317)
  %1319 = load i8, ptr %10, align 1
  %1320 = sext i8 %1319 to i64
  %1321 = icmp ult i64 %1318, %1320
  %1322 = zext i1 %1321 to i32
  %1323 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef %1289, i32 noundef %1322)
  %1324 = trunc i32 %1323 to i8
  store i8 %1324, ptr @g_181, align 1
  %1325 = zext i8 %1324 to i32
  %1326 = load i32, ptr %8, align 4
  %1327 = or i32 %1325, %1326
  %1328 = icmp ne i32 %1327, 0
  br i1 %1328, label %1329, label %1332

1329:                                             ; preds = %1308
  %1330 = load i32, ptr %8, align 4
  %1331 = icmp ne i32 %1330, 0
  br label %1332

1332:                                             ; preds = %1329, %1308
  %1333 = phi i1 [ false, %1308 ], [ %1331, %1329 ]
  br label %1334

1334:                                             ; preds = %1332, %1277
  %1335 = phi i1 [ false, %1277 ], [ %1333, %1332 ]
  %1336 = zext i1 %1335 to i32
  %1337 = sext i32 %1336 to i64
  %1338 = icmp sle i64 %1337, 2171252656
  %1339 = zext i1 %1338 to i32
  %1340 = load i32, ptr @g_33, align 4
  %1341 = or i32 %1340, %1339
  store i32 %1341, ptr @g_33, align 4
  br label %1468

1342:                                             ; preds = %1251
  %1343 = load i8, ptr %10, align 1
  %1344 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext -23, i8 noundef signext -32)
  %1345 = sext i8 %1344 to i64
  %1346 = load i32, ptr %69, align 4
  %1347 = zext i32 %1346 to i64
  %1348 = or i64 3, %1347
  %1349 = icmp sge i64 %1345, %1348
  %1350 = zext i1 %1349 to i32
  %1351 = xor i32 %1350, -1
  %1352 = sext i32 %1351 to i64
  %1353 = load i64, ptr @g_84, align 8
  store i32 0, ptr %46, align 4
  br i1 false, label %1355, label %1354

1354:                                             ; preds = %1342
  br label %1355

1355:                                             ; preds = %1354, %1342
  %1356 = phi i1 [ true, %1342 ], [ true, %1354 ]
  %1357 = zext i1 %1356 to i32
  %1358 = load i8, ptr @g_181, align 1
  %1359 = zext i8 %1358 to i32
  %1360 = call i32 @safe_add_func_int32_t_s_s(i32 noundef 0, i32 noundef %1359)
  %1361 = trunc i32 %1360 to i16
  %1362 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext -14672, i16 noundef signext %1361)
  %1363 = sext i16 %1362 to i64
  %1364 = icmp uge i64 %1363, 0
  %1365 = zext i1 %1364 to i32
  %1366 = sext i32 %1365 to i64
  %1367 = icmp ugt i64 %1353, %1366
  %1368 = zext i1 %1367 to i32
  %1369 = sext i32 %1368 to i64
  %1370 = and i64 %1369, -1
  %1371 = icmp ne i64 %1370, 0
  %1372 = xor i1 %1371, true
  %1373 = zext i1 %1372 to i32
  %1374 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef 7883866621700701455, i64 noundef 4165398906541529953)
  %1375 = icmp ugt i64 %1352, %1374
  %1376 = zext i1 %1375 to i32
  %1377 = load i8, ptr %71, align 1
  %1378 = sext i8 %1377 to i32
  %1379 = icmp sle i32 %1376, %1378
  %1380 = zext i1 %1379 to i32
  store i32 %1380, ptr %54, align 4
  %1381 = load i32, ptr %8, align 4
  store i32 5, ptr @g_112, align 4
  %1382 = load i8, ptr %10, align 1
  %1383 = sext i8 %1382 to i32
  %1384 = icmp ule i32 5, %1383
  %1385 = zext i1 %1384 to i32
  store i32 %1385, ptr %53, align 4
  %1386 = trunc i32 %1385 to i8
  %1387 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext %1386, i8 noundef zeroext -1)
  %1388 = zext i8 %1387 to i64
  %1389 = load i32, ptr @g_33, align 4
  %1390 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %1388, i32 noundef %1389)
  %1391 = load i32, ptr @g_33, align 4
  %1392 = load i8, ptr %7, align 1
  %1393 = sext i8 %1392 to i32
  %1394 = icmp sle i32 %1391, %1393
  %1395 = zext i1 %1394 to i32
  %1396 = sext i32 %1395 to i64
  store i64 %1396, ptr @g_21, align 8
  %1397 = load i8, ptr %10, align 1
  %1398 = sext i8 %1397 to i64
  %1399 = or i64 %1396, %1398
  %1400 = icmp ugt i64 %1399, 1
  %1401 = zext i1 %1400 to i32
  store i32 %1401, ptr %70, align 4
  %1402 = load i32, ptr @g_252, align 4
  store i32 313488931, ptr %61, align 4
  %1403 = load i32, ptr %47, align 4
  %1404 = or i32 313488931, %1403
  %1405 = sext i32 %1404 to i64
  %1406 = load i16, ptr @g_76, align 2
  %1407 = sext i16 %1406 to i32
  %1408 = load volatile i32, ptr @g_116, align 4
  %1409 = trunc i32 %1408 to i16
  %1410 = load i8, ptr @g_181, align 1
  %1411 = add i8 %1410, -1
  store i8 %1411, ptr @g_181, align 1
  %1412 = zext i8 %1410 to i64
  %1413 = load i32, ptr @g_276, align 4
  %1414 = load i32, ptr @g_276, align 4
  store i32 %1414, ptr %8, align 4
  %1415 = call i32 @safe_div_func_int32_t_s_s(i32 noundef 0, i32 noundef %1414)
  %1416 = trunc i32 %1415 to i16
  %1417 = call signext i16 @safe_lshift_func_int16_t_s_u(i16 noundef signext %1416, i32 noundef 13)
  %1418 = sext i16 %1417 to i32
  %1419 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %1413, i32 noundef %1418)
  %1420 = zext i32 %1419 to i64
  %1421 = call i64 @safe_lshift_func_int64_t_s_s(i64 noundef %1420, i32 noundef 50)
  %1422 = xor i64 %1412, %1421
  %1423 = icmp eq i64 %1422, 0
  %1424 = zext i1 %1423 to i32
  %1425 = trunc i32 %1424 to i16
  %1426 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %1409, i16 noundef signext %1425)
  %1427 = sext i16 %1426 to i32
  %1428 = icmp ne i32 %1427, 0
  br i1 %1428, label %1430, label %1429

1429:                                             ; preds = %1355
  br label %1430

1430:                                             ; preds = %1429, %1355
  %1431 = phi i1 [ true, %1355 ], [ true, %1429 ]
  %1432 = zext i1 %1431 to i32
  %1433 = load i32, ptr @g_112, align 4
  %1434 = icmp ult i32 %1432, %1433
  %1435 = zext i1 %1434 to i32
  %1436 = and i32 %1407, %1435
  %1437 = call i64 @safe_unary_minus_func_int64_t_s(i64 noundef -1)
  %1438 = trunc i64 %1437 to i16
  %1439 = call signext i16 @safe_rshift_func_int16_t_s_u(i16 noundef signext %1438, i32 noundef 1)
  %1440 = sext i16 %1439 to i64
  %1441 = icmp sle i64 %1440, 44731
  %1442 = zext i1 %1441 to i32
  %1443 = trunc i32 %1442 to i16
  %1444 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %1443, i16 noundef zeroext 5)
  %1445 = zext i16 %1444 to i32
  %1446 = load i8, ptr %7, align 1
  %1447 = sext i8 %1446 to i32
  %1448 = xor i32 %1445, %1447
  %1449 = sext i32 %1448 to i64
  %1450 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %1405, i64 noundef %1449)
  %1451 = icmp ne i64 %1450, 0
  br i1 %1451, label %1452, label %1453

1452:                                             ; preds = %1430
  br label %1453

1453:                                             ; preds = %1452, %1430
  %1454 = phi i1 [ false, %1430 ], [ true, %1452 ]
  %1455 = zext i1 %1454 to i32
  %1456 = load i8, ptr %10, align 1
  %1457 = sext i8 %1456 to i32
  %1458 = or i32 %1455, %1457
  %1459 = sext i32 %1458 to i64
  %1460 = load i64, ptr @g_84, align 8
  %1461 = and i64 %1459, %1460
  %1462 = load i16, ptr @g_76, align 2
  %1463 = sext i16 %1462 to i64
  %1464 = icmp uge i64 %1461, %1463
  %1465 = zext i1 %1464 to i32
  store i32 %1465, ptr @g_125, align 4
  %1466 = load i16, ptr @g_409, align 2
  %1467 = add i16 %1466, -1
  store i16 %1467, ptr @g_409, align 2
  br label %1468

1468:                                             ; preds = %1453, %1334
  br label %1469

1469:                                             ; preds = %1468, %1084
  %1470 = load i16, ptr @g_409, align 2
  %1471 = zext i16 %1470 to i32
  store i32 %1471, ptr @g_276, align 4
  %1472 = load i32, ptr @g_125, align 4
  %1473 = xor i32 %1472, %1471
  store i32 %1473, ptr @g_125, align 4
  store i32 %1473, ptr @g_33, align 4
  %1474 = load i32, ptr %9, align 4
  %1475 = load i32, ptr %61, align 4
  %1476 = xor i32 %1475, %1474
  store i32 %1476, ptr %61, align 4
  store i32 -29, ptr @g_276, align 4
  br label %1477

1477:                                             ; preds = %1497, %1469
  %1478 = load i32, ptr @g_276, align 4
  %1479 = icmp slt i32 %1478, -7
  br i1 %1479, label %1480, label %1502

1480:                                             ; preds = %1477
  %1481 = load i16, ptr %11, align 2
  %1482 = zext i16 %1481 to i64
  %1483 = icmp ult i64 %1482, 1
  %1484 = zext i1 %1483 to i32
  %1485 = sext i32 %1484 to i64
  %1486 = load i32, ptr @g_252, align 4
  %1487 = call i64 @safe_lshift_func_int64_t_s_s(i64 noundef %1485, i32 noundef %1486)
  %1488 = load i32, ptr @g_252, align 4
  %1489 = trunc i32 %1488 to i16
  %1490 = call zeroext i16 @safe_unary_minus_func_uint16_t_u(i16 noundef zeroext %1489)
  %1491 = icmp ne i16 %1490, 0
  br i1 %1491, label %1492, label %1494

1492:                                             ; preds = %1480
  %1493 = load i64, ptr @g_21, align 8
  store i64 %1493, ptr %6, align 8
  br label %1803

1494:                                             ; preds = %1480
  %1495 = load i32, ptr %47, align 4
  %1496 = sext i32 %1495 to i64
  store i64 %1496, ptr %6, align 8
  br label %1803

1497:                                             ; No predecessors!
  %1498 = load i32, ptr @g_276, align 4
  %1499 = trunc i32 %1498 to i16
  %1500 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %1499, i16 noundef zeroext 3)
  %1501 = zext i16 %1500 to i32
  store i32 %1501, ptr @g_276, align 4
  br label %1477, !llvm.loop !13

1502:                                             ; preds = %1477
  br label %1571

1503:                                             ; preds = %842
  store i8 -75, ptr %72, align 1
  store i32 -1445542638, ptr %73, align 4
  %1504 = load i32, ptr @g_252, align 4
  %1505 = load i16, ptr @g_409, align 2
  %1506 = zext i16 %1505 to i32
  %1507 = or i32 %1506, %1504
  %1508 = trunc i32 %1507 to i16
  store i16 %1508, ptr @g_409, align 2
  %1509 = zext i16 %1508 to i32
  %1510 = load i8, ptr %10, align 1
  %1511 = sext i8 %1510 to i32
  %1512 = icmp sgt i32 %1509, %1511
  %1513 = zext i1 %1512 to i32
  %1514 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef %1513, i32 noundef 5)
  %1515 = load i32, ptr %56, align 4
  %1516 = sext i32 %1515 to i64
  store i16 20471, ptr @g_426, align 2
  %1517 = load i8, ptr %15, align 1
  %1518 = sext i8 %1517 to i32
  %1519 = call i32 @safe_mod_func_uint32_t_u_u(i32 noundef 20471, i32 noundef %1518)
  %1520 = load i8, ptr %72, align 1
  %1521 = sext i8 %1520 to i32
  %1522 = load i8, ptr @g_362, align 1
  %1523 = sext i8 %1522 to i32
  %1524 = icmp slt i32 %1521, %1523
  %1525 = zext i1 %1524 to i32
  %1526 = load i8, ptr %58, align 1
  %1527 = sext i8 %1526 to i32
  %1528 = call i32 @safe_rshift_func_int32_t_s_u(i32 noundef 0, i32 noundef %1527)
  %1529 = load i8, ptr @g_362, align 1
  %1530 = sext i8 %1529 to i32
  %1531 = load i32, ptr %73, align 4
  %1532 = or i32 %1531, %1530
  store i32 %1532, ptr %73, align 4
  %1533 = trunc i32 %1532 to i16
  %1534 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext 1, i16 noundef signext %1533)
  %1535 = sext i16 %1534 to i32
  %1536 = icmp eq i32 %1525, %1535
  %1537 = zext i1 %1536 to i32
  %1538 = sext i32 %1537 to i64
  %1539 = load i64, ptr %18, align 8
  %1540 = trunc i64 %1539 to i32
  %1541 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %1538, i32 noundef %1540)
  %1542 = or i64 %1541, 1
  %1543 = trunc i64 %1542 to i8
  %1544 = load i64, ptr %23, align 8
  %1545 = trunc i64 %1544 to i8
  %1546 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %1543, i8 noundef zeroext %1545)
  %1547 = zext i8 %1546 to i32
  %1548 = load i32, ptr %8, align 4
  %1549 = icmp ugt i32 %1547, %1548
  %1550 = zext i1 %1549 to i32
  %1551 = icmp ugt i32 %1519, %1550
  %1552 = zext i1 %1551 to i32
  %1553 = sext i32 %1552 to i64
  %1554 = load i8, ptr %45, align 1
  %1555 = sext i8 %1554 to i64
  %1556 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %1553, i64 noundef %1555)
  %1557 = trunc i64 %1556 to i32
  store i32 %1557, ptr %49, align 4
  %1558 = sext i32 %1557 to i64
  %1559 = call i64 @safe_unary_minus_func_int64_t_s(i64 noundef %1558)
  %1560 = icmp slt i64 %1516, %1559
  %1561 = zext i1 %1560 to i32
  %1562 = icmp sgt i32 %1514, %1561
  %1563 = zext i1 %1562 to i32
  %1564 = trunc i32 %1563 to i16
  %1565 = load i8, ptr @g_181, align 1
  %1566 = zext i8 %1565 to i16
  %1567 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %1564, i16 noundef signext %1566)
  %1568 = trunc i16 %1567 to i8
  store i8 %1568, ptr @g_439, align 1
  %1569 = load i8, ptr %72, align 1
  %1570 = sext i8 %1569 to i32
  store i32 %1570, ptr @g_276, align 4
  br label %1571

1571:                                             ; preds = %1503, %1502
  %1572 = load i32, ptr @g_112, align 4
  %1573 = load i16, ptr @g_409, align 2
  %1574 = zext i16 %1573 to i32
  %1575 = xor i32 %1574, %1572
  %1576 = trunc i32 %1575 to i16
  store i16 %1576, ptr @g_409, align 2
  %1577 = zext i16 %1576 to i32
  %1578 = icmp ne i32 %1577, 0
  br i1 %1578, label %1579, label %1587

1579:                                             ; preds = %1571
  %1580 = load i32, ptr @g_276, align 4
  %1581 = sext i32 %1580 to i64
  %1582 = or i64 %1581, 11023
  %1583 = icmp slt i64 %1582, 226
  %1584 = zext i1 %1583 to i32
  %1585 = sext i32 %1584 to i64
  %1586 = icmp sge i64 %1585, 26185
  br label %1587

1587:                                             ; preds = %1579, %1571
  %1588 = phi i1 [ false, %1571 ], [ %1586, %1579 ]
  %1589 = zext i1 %1588 to i32
  %1590 = sext i32 %1589 to i64
  %1591 = icmp ne i64 %1590, 0
  %1592 = zext i1 %1591 to i32
  store i32 %1592, ptr %49, align 4
  br label %1593

1593:                                             ; preds = %1587
  %1594 = load i16, ptr @g_426, align 2
  %1595 = sext i16 %1594 to i32
  %1596 = load i32, ptr %9, align 4
  %1597 = load i16, ptr %11, align 2
  %1598 = load i16, ptr @g_76, align 2
  %1599 = load i8, ptr %7, align 1
  %1600 = sext i8 %1599 to i32
  store i32 -293921390, ptr %13, align 4
  %1601 = load i32, ptr %48, align 4
  %1602 = xor i32 %1601, -293921390
  store i32 %1602, ptr %48, align 4
  %1603 = xor i32 %1600, %1602
  %1604 = load i32, ptr @g_408, align 4
  %1605 = sext i32 %1604 to i64
  %1606 = icmp slt i64 20678, %1605
  %1607 = zext i1 %1606 to i32
  %1608 = trunc i32 %1607 to i16
  %1609 = load i32, ptr %47, align 4
  %1610 = trunc i32 %1609 to i16
  %1611 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %1608, i16 noundef zeroext %1610)
  %1612 = zext i16 %1611 to i64
  %1613 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %1612, i64 noundef 3488250094023615558)
  %1614 = trunc i64 %1613 to i32
  store i32 %1614, ptr %8, align 4
  %1615 = zext i32 %1614 to i64
  %1616 = icmp sle i64 %1615, 1
  %1617 = zext i1 %1616 to i32
  %1618 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef 0, i32 noundef %1617)
  %1619 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %1618, i32 noundef 197403754)
  %1620 = load volatile i32, ptr @g_116, align 4
  %1621 = icmp ule i32 %1619, %1620
  %1622 = zext i1 %1621 to i32
  %1623 = sext i32 %1622 to i64
  %1624 = icmp ugt i64 %1623, 0
  %1625 = zext i1 %1624 to i32
  %1626 = load i8, ptr %20, align 1
  %1627 = sext i8 %1626 to i32
  %1628 = icmp slt i32 %1625, %1627
  %1629 = zext i1 %1628 to i32
  %1630 = load i8, ptr @g_362, align 1
  %1631 = sext i8 %1630 to i32
  %1632 = icmp sge i32 %1629, %1631
  %1633 = zext i1 %1632 to i32
  %1634 = sext i32 %1633 to i64
  %1635 = load i64, ptr @g_21, align 8
  %1636 = and i64 %1635, %1634
  store i64 %1636, ptr @g_21, align 8
  %1637 = load i8, ptr %10, align 1
  %1638 = sext i8 %1637 to i64
  %1639 = icmp sgt i64 %1636, %1638
  %1640 = zext i1 %1639 to i32
  store i32 %1640, ptr %49, align 4
  %1641 = icmp sge i32 %1603, %1640
  %1642 = zext i1 %1641 to i32
  %1643 = load i8, ptr @g_181, align 1
  %1644 = zext i8 %1643 to i32
  %1645 = icmp sge i32 %1642, %1644
  %1646 = zext i1 %1645 to i32
  %1647 = load i32, ptr %14, align 4
  %1648 = or i32 %1647, %1646
  store i32 %1648, ptr %14, align 4
  %1649 = sext i32 %1648 to i64
  %1650 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %1649, i64 noundef -7499757704179733400)
  %1651 = load i16, ptr %11, align 2
  %1652 = zext i16 %1651 to i64
  %1653 = or i64 %1650, %1652
  %1654 = trunc i64 %1653 to i32
  %1655 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %1654, i32 noundef 1)
  %1656 = load i32, ptr @g_125, align 4
  %1657 = icmp eq i32 %1655, %1656
  %1658 = zext i1 %1657 to i32
  %1659 = load i32, ptr @g_276, align 4
  %1660 = icmp sle i32 %1658, %1659
  %1661 = zext i1 %1660 to i32
  %1662 = sext i32 %1661 to i64
  %1663 = load i8, ptr %7, align 1
  %1664 = sext i8 %1663 to i64
  %1665 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %1662, i64 noundef %1664)
  %1666 = load i16, ptr @g_426, align 2
  %1667 = sext i16 %1666 to i64
  %1668 = and i64 %1665, %1667
  %1669 = icmp uge i64 %1668, 0
  %1670 = xor i1 %1669, true
  %1671 = zext i1 %1670 to i32
  %1672 = icmp ne i32 %1596, %1671
  %1673 = zext i1 %1672 to i32
  %1674 = load i8, ptr @g_439, align 1
  %1675 = sext i8 %1674 to i32
  %1676 = call i32 @safe_div_func_int32_t_s_s(i32 noundef -1983726097, i32 noundef %1675)
  %1677 = icmp ne i32 %1676, 0
  br i1 %1677, label %1686, label %1678

1678:                                             ; preds = %1593
  %1679 = load i16, ptr %11, align 2
  %1680 = zext i16 %1679 to i32
  %1681 = icmp ne i32 %1680, 0
  br i1 %1681, label %1686, label %1682

1682:                                             ; preds = %1678
  %1683 = load i8, ptr %7, align 1
  %1684 = sext i8 %1683 to i32
  %1685 = icmp ne i32 %1684, 0
  br label %1686

1686:                                             ; preds = %1682, %1678, %1593
  %1687 = phi i1 [ true, %1678 ], [ true, %1593 ], [ %1685, %1682 ]
  %1688 = zext i1 %1687 to i32
  %1689 = sext i32 %1688 to i64
  %1690 = icmp eq i64 %1689, 1
  %1691 = zext i1 %1690 to i32
  %1692 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %1691, i32 noundef -1951891536)
  %1693 = icmp ule i32 %1692, 5
  %1694 = zext i1 %1693 to i32
  %1695 = load i16, ptr %44, align 2
  %1696 = sext i16 %1695 to i32
  %1697 = icmp eq i32 %1694, %1696
  %1698 = zext i1 %1697 to i32
  %1699 = trunc i32 %1698 to i8
  %1700 = load i16, ptr @g_76, align 2
  %1701 = trunc i16 %1700 to i8
  %1702 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %1699, i8 noundef zeroext %1701)
  %1703 = zext i8 %1702 to i64
  %1704 = icmp eq i64 %1703, 0
  %1705 = zext i1 %1704 to i32
  %1706 = trunc i32 %1705 to i8
  %1707 = load i64, ptr @g_465, align 8
  %1708 = trunc i64 %1707 to i8
  %1709 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1706, i8 noundef signext %1708)
  %1710 = sext i8 %1709 to i32
  %1711 = icmp sle i32 %1595, %1710
  %1712 = zext i1 %1711 to i32
  store i32 %1712, ptr %46, align 4
  br label %1713

1713:                                             ; preds = %1686, %556
  %1714 = load i8, ptr %10, align 1
  %1715 = sext i8 %1714 to i32
  %1716 = xor i32 %1715, 5
  %1717 = trunc i32 %1716 to i8
  %1718 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext -43, i8 noundef zeroext %1717)
  %1719 = zext i8 %1718 to i32
  %1720 = load i16, ptr %11, align 2
  %1721 = zext i16 %1720 to i32
  %1722 = or i32 %1721, %1719
  %1723 = trunc i32 %1722 to i16
  store i16 %1723, ptr %11, align 2
  %1724 = zext i16 %1723 to i32
  %1725 = load i16, ptr @g_409, align 2
  %1726 = zext i16 %1725 to i32
  %1727 = xor i32 %1726, %1724
  %1728 = trunc i32 %1727 to i16
  store i16 %1728, ptr @g_409, align 2
  %1729 = load i16, ptr @g_426, align 2
  %1730 = load i8, ptr %10, align 1
  %1731 = sext i8 %1730 to i32
  %1732 = load i32, ptr @g_125, align 4
  %1733 = sext i32 %1732 to i64
  %1734 = load i64, ptr %18, align 8
  %1735 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef 5, i64 noundef %1734)
  %1736 = icmp ne i64 %1735, 0
  br i1 %1736, label %1737, label %1741

1737:                                             ; preds = %1713
  %1738 = load i16, ptr @g_426, align 2
  %1739 = sext i16 %1738 to i32
  %1740 = icmp ne i32 %1739, 0
  br label %1741

1741:                                             ; preds = %1737, %1713
  %1742 = phi i1 [ false, %1713 ], [ %1740, %1737 ]
  %1743 = zext i1 %1742 to i32
  %1744 = load i32, ptr @g_125, align 4
  %1745 = icmp slt i32 %1743, %1744
  %1746 = xor i1 %1745, true
  %1747 = zext i1 %1746 to i32
  %1748 = load i32, ptr @g_276, align 4
  %1749 = xor i32 %1748, %1747
  store i32 %1749, ptr @g_276, align 4
  %1750 = sext i32 %1749 to i64
  %1751 = icmp ule i64 %1750, 0
  %1752 = zext i1 %1751 to i32
  %1753 = load i32, ptr %8, align 4
  %1754 = icmp ugt i32 %1752, %1753
  %1755 = zext i1 %1754 to i32
  %1756 = trunc i32 %1755 to i16
  %1757 = load i32, ptr @g_125, align 4
  %1758 = trunc i32 %1757 to i16
  %1759 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %1756, i16 noundef signext %1758)
  %1760 = sext i16 %1759 to i32
  %1761 = load i32, ptr @g_408, align 4
  %1762 = icmp eq i32 %1760, %1761
  %1763 = zext i1 %1762 to i32
  %1764 = sext i32 %1763 to i64
  %1765 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef %1764, i64 noundef 1)
  %1766 = icmp sle i64 %1733, %1765
  %1767 = zext i1 %1766 to i32
  %1768 = sext i32 %1767 to i64
  %1769 = load i8, ptr %10, align 1
  %1770 = sext i8 %1769 to i64
  %1771 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %1768, i64 noundef %1770)
  %1772 = trunc i64 %1771 to i16
  %1773 = load i8, ptr %15, align 1
  %1774 = sext i8 %1773 to i16
  %1775 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %1772, i16 noundef signext %1774)
  %1776 = sext i16 %1775 to i32
  %1777 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %1731, i32 noundef %1776)
  store i32 %1777, ptr %13, align 4
  %1778 = icmp ne i32 %1777, 0
  %1779 = xor i1 %1778, true
  %1780 = zext i1 %1779 to i32
  %1781 = load i32, ptr %8, align 4
  %1782 = zext i32 %1781 to i64
  %1783 = xor i64 0, %1782
  %1784 = trunc i64 %1783 to i32
  %1785 = call zeroext i16 @safe_lshift_func_uint16_t_u_s(i16 noundef zeroext %1728, i32 noundef %1784)
  %1786 = zext i16 %1785 to i64
  %1787 = xor i64 %1786, 1
  %1788 = load i64, ptr @g_84, align 8
  %1789 = xor i64 %1787, %1788
  %1790 = load i32, ptr %22, align 4
  %1791 = zext i32 %1790 to i64
  %1792 = xor i64 %1789, %1791
  %1793 = load i64, ptr @g_21, align 8
  %1794 = icmp ule i64 %1792, %1793
  %1795 = zext i1 %1794 to i32
  %1796 = load i32, ptr %9, align 4
  %1797 = icmp eq i32 %1795, %1796
  %1798 = zext i1 %1797 to i32
  store i32 %1798, ptr %14, align 4
  %1799 = load volatile i8, ptr @g_488, align 1
  %1800 = add i8 %1799, 1
  store volatile i8 %1800, ptr @g_488, align 1
  %1801 = load i32, ptr %8, align 4
  %1802 = zext i32 %1801 to i64
  store i64 %1802, ptr %6, align 8
  br label %1803

1803:                                             ; preds = %1741, %1494, %1492, %780, %366
  %1804 = load i64, ptr %6, align 8
  ret i64 %1804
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
define internal i64 @safe_unary_minus_func_uint64_t_u(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  %3 = load i64, ptr %2, align 8
  %4 = sub i64 0, %3
  ret i64 %4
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
define internal signext i16 @safe_lshift_func_int16_t_s_s(i16 noundef signext %0, i32 noundef %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i32, align 4
  store i16 %0, ptr %3, align 2
  store i32 %1, ptr %4, align 4
  %5 = load i16, ptr %3, align 2
  %6 = sext i16 %5 to i32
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
  %15 = load i16, ptr %3, align 2
  %16 = sext i16 %15 to i32
  %17 = load i32, ptr %4, align 4
  %18 = ashr i32 32767, %17
  %19 = icmp sgt i32 %16, %18
  br i1 %19, label %20, label %23

20:                                               ; preds = %14, %11, %8, %2
  %21 = load i16, ptr %3, align 2
  %22 = sext i16 %21 to i32
  br label %28

23:                                               ; preds = %14
  %24 = load i16, ptr %3, align 2
  %25 = sext i16 %24 to i32
  %26 = load i32, ptr %4, align 4
  %27 = shl i32 %25, %26
  br label %28

28:                                               ; preds = %23, %20
  %29 = phi i32 [ %22, %20 ], [ %27, %23 ]
  %30 = trunc i32 %29 to i16
  ret i16 %30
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
define internal signext i8 @safe_unary_minus_func_int8_t_s(i8 noundef signext %0) #0 {
  %2 = alloca i8, align 1
  store i8 %0, ptr %2, align 1
  %3 = load i8, ptr %2, align 1
  %4 = sext i8 %3 to i32
  %5 = sub nsw i32 0, %4
  %6 = trunc i32 %5 to i8
  ret i8 %6
}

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
