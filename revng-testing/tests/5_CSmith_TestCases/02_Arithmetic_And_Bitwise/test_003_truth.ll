; ModuleID = '/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/02_Arithmetic_And_Bitwise/test_003.c'
source_filename = "/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/02_Arithmetic_And_Bitwise/test_003.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"1\00", align 1
@g_2 = internal global i16 0, align 2
@.str.1 = private unnamed_addr constant [4 x i8] c"g_2\00", align 1
@g_3 = internal global i32 -1, align 4
@.str.2 = private unnamed_addr constant [4 x i8] c"g_3\00", align 1
@g_15 = internal global i8 0, align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"g_15\00", align 1
@g_28 = internal global i64 -9, align 8
@.str.4 = private unnamed_addr constant [5 x i8] c"g_28\00", align 1
@g_31 = internal global i32 -936414130, align 4
@.str.5 = private unnamed_addr constant [5 x i8] c"g_31\00", align 1
@g_85 = internal global i16 -9, align 2
@.str.6 = private unnamed_addr constant [5 x i8] c"g_85\00", align 1
@g_87 = internal global i32 1933159048, align 4
@.str.7 = private unnamed_addr constant [5 x i8] c"g_87\00", align 1
@g_98 = internal global i8 -9, align 1
@.str.8 = private unnamed_addr constant [5 x i8] c"g_98\00", align 1
@g_99 = internal global i8 0, align 1
@.str.9 = private unnamed_addr constant [5 x i8] c"g_99\00", align 1
@g_101 = internal global i32 -1944781502, align 4
@.str.10 = private unnamed_addr constant [6 x i8] c"g_101\00", align 1
@g_105 = internal global i16 30251, align 2
@.str.11 = private unnamed_addr constant [6 x i8] c"g_105\00", align 1
@g_201 = internal global i32 -1, align 4
@.str.12 = private unnamed_addr constant [6 x i8] c"g_201\00", align 1
@g_288 = internal global i64 3330434286168624507, align 8
@.str.13 = private unnamed_addr constant [6 x i8] c"g_288\00", align 1
@g_299 = internal global i16 -1, align 2
@.str.14 = private unnamed_addr constant [6 x i8] c"g_299\00", align 1
@g_373 = internal global i16 25156, align 2
@.str.15 = private unnamed_addr constant [6 x i8] c"g_373\00", align 1
@g_420 = internal global i16 -28763, align 2
@.str.16 = private unnamed_addr constant [6 x i8] c"g_420\00", align 1
@g_500 = internal global i64 5, align 8
@.str.17 = private unnamed_addr constant [6 x i8] c"g_500\00", align 1
@g_508 = internal global i32 -1641069076, align 4
@.str.18 = private unnamed_addr constant [6 x i8] c"g_508\00", align 1
@g_518 = internal global i32 709563328, align 4
@.str.19 = private unnamed_addr constant [6 x i8] c"g_518\00", align 1
@g_520 = internal global i8 65, align 1
@.str.20 = private unnamed_addr constant [6 x i8] c"g_520\00", align 1
@g_523 = internal global i16 1, align 2
@.str.21 = private unnamed_addr constant [6 x i8] c"g_523\00", align 1
@g_525 = internal global i8 1, align 1
@.str.22 = private unnamed_addr constant [6 x i8] c"g_525\00", align 1
@.str.23 = private unnamed_addr constant [6 x i8] c"g_561\00", align 1
@g_565 = internal global i8 1, align 1
@.str.24 = private unnamed_addr constant [6 x i8] c"g_565\00", align 1
@g_608 = internal global i32 -482074265, align 4
@.str.25 = private unnamed_addr constant [6 x i8] c"g_608\00", align 1
@g_738 = internal global i64 -2529141048058508928, align 8
@.str.26 = private unnamed_addr constant [6 x i8] c"g_738\00", align 1
@g_744 = internal global i8 -43, align 1
@.str.27 = private unnamed_addr constant [6 x i8] c"g_744\00", align 1
@g_858 = internal global i16 1, align 2
@.str.28 = private unnamed_addr constant [6 x i8] c"g_858\00", align 1
@crc32_context = internal global i32 -1, align 4
@crc32_tab = internal global [256 x i32] zeroinitializer, align 16
@.str.29 = private unnamed_addr constant [36 x i8] c"...checksum after hashing %s : %lX\0A\00", align 1
@.str.30 = private unnamed_addr constant [15 x i8] c"checksum = %X\0A\00", align 1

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
  %18 = load i16, ptr @g_2, align 2
  %19 = zext i16 %18 to i64
  %20 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %19, ptr noundef @.str.1, i32 noundef %20)
  %21 = load i32, ptr @g_3, align 4
  %22 = zext i32 %21 to i64
  %23 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %22, ptr noundef @.str.2, i32 noundef %23)
  %24 = load i8, ptr @g_15, align 1
  %25 = zext i8 %24 to i64
  %26 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %25, ptr noundef @.str.3, i32 noundef %26)
  %27 = load i64, ptr @g_28, align 8
  %28 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %27, ptr noundef @.str.4, i32 noundef %28)
  %29 = load i32, ptr @g_31, align 4
  %30 = sext i32 %29 to i64
  %31 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %30, ptr noundef @.str.5, i32 noundef %31)
  %32 = load i16, ptr @g_85, align 2
  %33 = sext i16 %32 to i64
  %34 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %33, ptr noundef @.str.6, i32 noundef %34)
  %35 = load i32, ptr @g_87, align 4
  %36 = sext i32 %35 to i64
  %37 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %36, ptr noundef @.str.7, i32 noundef %37)
  %38 = load volatile i8, ptr @g_98, align 1
  %39 = sext i8 %38 to i64
  %40 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %39, ptr noundef @.str.8, i32 noundef %40)
  %41 = load i8, ptr @g_99, align 1
  %42 = sext i8 %41 to i64
  %43 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %42, ptr noundef @.str.9, i32 noundef %43)
  %44 = load volatile i32, ptr @g_101, align 4
  %45 = sext i32 %44 to i64
  %46 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %45, ptr noundef @.str.10, i32 noundef %46)
  %47 = load i16, ptr @g_105, align 2
  %48 = zext i16 %47 to i64
  %49 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %48, ptr noundef @.str.11, i32 noundef %49)
  %50 = load i32, ptr @g_201, align 4
  %51 = zext i32 %50 to i64
  %52 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %51, ptr noundef @.str.12, i32 noundef %52)
  %53 = load i64, ptr @g_288, align 8
  %54 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %53, ptr noundef @.str.13, i32 noundef %54)
  %55 = load i16, ptr @g_299, align 2
  %56 = sext i16 %55 to i64
  %57 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %56, ptr noundef @.str.14, i32 noundef %57)
  %58 = load i16, ptr @g_373, align 2
  %59 = zext i16 %58 to i64
  %60 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %59, ptr noundef @.str.15, i32 noundef %60)
  %61 = load volatile i16, ptr @g_420, align 2
  %62 = sext i16 %61 to i64
  %63 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %62, ptr noundef @.str.16, i32 noundef %63)
  %64 = load i64, ptr @g_500, align 8
  %65 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %64, ptr noundef @.str.17, i32 noundef %65)
  %66 = load i32, ptr @g_508, align 4
  %67 = zext i32 %66 to i64
  %68 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %67, ptr noundef @.str.18, i32 noundef %68)
  %69 = load volatile i32, ptr @g_518, align 4
  %70 = sext i32 %69 to i64
  %71 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %70, ptr noundef @.str.19, i32 noundef %71)
  %72 = load volatile i8, ptr @g_520, align 1
  %73 = zext i8 %72 to i64
  %74 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %73, ptr noundef @.str.20, i32 noundef %74)
  %75 = load i16, ptr @g_523, align 2
  %76 = sext i16 %75 to i64
  %77 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %76, ptr noundef @.str.21, i32 noundef %77)
  %78 = load i8, ptr @g_525, align 1
  %79 = zext i8 %78 to i64
  %80 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %79, ptr noundef @.str.22, i32 noundef %80)
  %81 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef 8, ptr noundef @.str.23, i32 noundef %81)
  %82 = load i8, ptr @g_565, align 1
  %83 = zext i8 %82 to i64
  %84 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %83, ptr noundef @.str.24, i32 noundef %84)
  %85 = load i32, ptr @g_608, align 4
  %86 = sext i32 %85 to i64
  %87 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %86, ptr noundef @.str.25, i32 noundef %87)
  %88 = load volatile i64, ptr @g_738, align 8
  %89 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %88, ptr noundef @.str.26, i32 noundef %89)
  %90 = load i8, ptr @g_744, align 1
  %91 = sext i8 %90 to i64
  %92 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %91, ptr noundef @.str.27, i32 noundef %92)
  %93 = load i16, ptr @g_858, align 2
  %94 = sext i16 %93 to i64
  %95 = load i32, ptr %6, align 4
  call void @transparent_crc(i64 noundef %94, ptr noundef @.str.28, i32 noundef %95)
  %96 = load i32, ptr @crc32_context, align 4
  %97 = zext i32 %96 to i64
  %98 = xor i64 %97, 4294967295
  %99 = trunc i64 %98 to i32
  %100 = load i32, ptr %6, align 4
  call void @platform_main_end(i32 noundef %99, i32 noundef %100)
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
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i16, align 2
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 -1184062773, ptr %1, align 4
  store i32 1, ptr %2, align 4
  store i16 23400, ptr %3, align 2
  store i64 3341516559532782446, ptr %4, align 8
  store i32 1603545966, ptr %5, align 4
  store i32 0, ptr %6, align 4
  %7 = load i16, ptr @g_2, align 2
  %8 = zext i16 %7 to i32
  store i32 %8, ptr @g_3, align 4
  store i32 %8, ptr %1, align 4
  %9 = load i32, ptr @g_3, align 4
  %10 = load i16, ptr @g_2, align 2
  %11 = zext i16 %10 to i32
  %12 = load i32, ptr %2, align 4
  %13 = sext i32 %12 to i64
  %14 = xor i64 %13, -4255201091389900464
  %15 = trunc i64 %14 to i32
  store i32 %15, ptr %2, align 4
  %16 = load i32, ptr %1, align 4
  %17 = trunc i32 %16 to i8
  %18 = load i8, ptr @g_15, align 1
  %19 = zext i8 %18 to i32
  %20 = call i32 @func_13(i32 noundef %19)
  %21 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %20, i32 noundef 0)
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %78, label %23

23:                                               ; preds = %0
  %24 = load i16, ptr %3, align 2
  %25 = zext i16 %24 to i32
  %26 = load i32, ptr %2, align 4
  %27 = load i32, ptr @g_3, align 4
  %28 = xor i32 %26, %27
  %29 = zext i32 %28 to i64
  %30 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %29, i64 noundef 1)
  %31 = icmp sgt i64 %30, 26583
  %32 = zext i1 %31 to i32
  %33 = trunc i32 %32 to i8
  %34 = load i32, ptr %2, align 4
  %35 = trunc i32 %34 to i8
  %36 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %33, i8 noundef signext %35)
  %37 = sext i8 %36 to i64
  %38 = call i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %37, i32 noundef 59)
  %39 = icmp ule i64 %38, 0
  %40 = zext i1 %39 to i32
  %41 = icmp slt i32 %25, %40
  br i1 %41, label %42, label %45

42:                                               ; preds = %23
  %43 = load i32, ptr %2, align 4
  %44 = icmp ne i32 %43, 0
  br label %45

45:                                               ; preds = %42, %23
  %46 = phi i1 [ false, %23 ], [ %44, %42 ]
  %47 = zext i1 %46 to i32
  %48 = sext i32 %47 to i64
  %49 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %48, i64 noundef 6543303690161451441)
  %50 = trunc i64 %49 to i32
  %51 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %50, i32 noundef -655573311)
  %52 = load i16, ptr @g_299, align 2
  %53 = sext i16 %52 to i32
  %54 = icmp ne i32 %51, %53
  br i1 %54, label %55, label %56

55:                                               ; preds = %45
  br label %56

56:                                               ; preds = %55, %45
  %57 = phi i1 [ false, %45 ], [ true, %55 ]
  %58 = zext i1 %57 to i32
  store i32 %58, ptr %2, align 4
  %59 = trunc i32 %58 to i16
  %60 = call zeroext i16 @safe_lshift_func_uint16_t_u_s(i16 noundef zeroext %59, i32 noundef 1)
  %61 = zext i16 %60 to i64
  %62 = load i64, ptr %4, align 8
  %63 = or i64 %61, %62
  %64 = trunc i64 %63 to i32
  store i32 %64, ptr %5, align 4
  %65 = load i32, ptr @g_3, align 4
  %66 = icmp uge i32 %64, %65
  %67 = zext i1 %66 to i32
  %68 = trunc i32 %67 to i8
  %69 = load i16, ptr %3, align 2
  %70 = trunc i16 %69 to i8
  %71 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext %68, i8 noundef zeroext %70)
  %72 = zext i8 %71 to i64
  %73 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %72, i64 noundef 1)
  %74 = load i32, ptr @g_608, align 4
  %75 = sext i32 %74 to i64
  %76 = xor i64 %73, %75
  %77 = icmp ult i64 %76, 0
  br label %78

78:                                               ; preds = %56, %0
  %79 = phi i1 [ true, %0 ], [ %77, %56 ]
  %80 = zext i1 %79 to i32
  %81 = sext i32 %80 to i64
  %82 = icmp sge i64 %81, 113
  %83 = zext i1 %82 to i32
  %84 = load i16, ptr %3, align 2
  %85 = zext i16 %84 to i32
  %86 = load i16, ptr @g_858, align 2
  %87 = sext i16 %86 to i32
  %88 = xor i32 %87, %85
  %89 = trunc i32 %88 to i16
  store i16 %89, ptr @g_858, align 2
  %90 = sext i16 %89 to i32
  %91 = icmp ne i32 %90, 0
  br i1 %91, label %92, label %93

92:                                               ; preds = %78
  br label %93

93:                                               ; preds = %92, %78
  %94 = phi i1 [ false, %78 ], [ true, %92 ]
  %95 = zext i1 %94 to i32
  %96 = trunc i32 %95 to i16
  %97 = call signext i16 @func_6(i8 noundef signext %17, i16 noundef zeroext %96)
  %98 = sext i16 %97 to i32
  %99 = xor i32 %11, %98
  %100 = load i32, ptr %1, align 4
  %101 = icmp ule i32 %99, %100
  %102 = zext i1 %101 to i32
  %103 = icmp ult i32 %9, %102
  %104 = zext i1 %103 to i32
  %105 = load i32, ptr %2, align 4
  %106 = load i32, ptr %1, align 4
  %107 = and i32 %105, %106
  %108 = load i16, ptr %3, align 2
  %109 = zext i16 %108 to i32
  %110 = icmp uge i32 %107, %109
  %111 = zext i1 %110 to i32
  store i32 %111, ptr %6, align 4
  %112 = load i32, ptr %1, align 4
  %113 = zext i32 %112 to i64
  ret i64 %113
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
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.29, ptr noundef %11, i64 noundef %14)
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
  %6 = call i32 (ptr, ...) @printf(ptr noundef @.str.30, i32 noundef %5)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal signext i16 @func_6(i8 noundef signext %0, i16 noundef zeroext %1) #0 {
  %3 = alloca i16, align 2
  %4 = alloca i8, align 1
  %5 = alloca i16, align 2
  %6 = alloca i8, align 1
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i16, align 2
  store i8 %0, ptr %4, align 1
  store i16 %1, ptr %5, align 2
  store i8 1, ptr %6, align 1
  store i32 2041010602, ptr %7, align 4
  store i32 -1, ptr %8, align 4
  store i32 -1, ptr %9, align 4
  store i16 -6, ptr %10, align 2
  %11 = load i8, ptr %6, align 1
  %12 = sext i8 %11 to i32
  store i32 %12, ptr %7, align 4
  %13 = call i32 @safe_lshift_func_int32_t_s_s(i32 noundef %12, i32 noundef 3)
  %14 = load i16, ptr %5, align 2
  %15 = zext i16 %14 to i32
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %17, label %22

17:                                               ; preds = %2
  %18 = load volatile i8, ptr @g_98, align 1
  %19 = sext i8 %18 to i32
  store i32 -6, ptr %8, align 4
  store i32 -6, ptr %9, align 4
  %20 = xor i32 %19, -6
  %21 = icmp ne i32 %20, 0
  br label %22

22:                                               ; preds = %17, %2
  %23 = phi i1 [ false, %2 ], [ %21, %17 ]
  %24 = zext i1 %23 to i32
  %25 = call i32 @safe_div_func_int32_t_s_s(i32 noundef %13, i32 noundef %24)
  %26 = trunc i32 %25 to i16
  store i16 %26, ptr %10, align 2
  %27 = load i8, ptr @g_565, align 1
  %28 = zext i8 %27 to i32
  %29 = load i8, ptr %4, align 1
  %30 = sext i8 %29 to i32
  %31 = xor i32 %28, %30
  %32 = load i32, ptr @g_87, align 4
  %33 = xor i32 %32, %31
  store i32 %33, ptr @g_87, align 4
  store i16 0, ptr @g_105, align 2
  br label %34

34:                                               ; preds = %41, %22
  %35 = load i16, ptr @g_105, align 2
  %36 = zext i16 %35 to i32
  %37 = icmp eq i32 %36, 51
  br i1 %37, label %38, label %44

38:                                               ; preds = %34
  %39 = load i32, ptr %9, align 4
  %40 = trunc i32 %39 to i16
  store i16 %40, ptr %3, align 2
  br label %47

41:                                               ; No predecessors!
  %42 = load i16, ptr @g_105, align 2
  %43 = add i16 %42, 1
  store i16 %43, ptr @g_105, align 2
  br label %34, !llvm.loop !9

44:                                               ; preds = %34
  %45 = load i8, ptr %4, align 1
  %46 = sext i8 %45 to i16
  store i16 %46, ptr %3, align 2
  br label %47

47:                                               ; preds = %44, %38
  %48 = load i16, ptr %3, align 2
  ret i16 %48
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
define internal i32 @func_13(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i16, align 2
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i16, align 2
  %11 = alloca i32, align 4
  %12 = alloca i16, align 2
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i16, align 2
  %17 = alloca i16, align 2
  %18 = alloca i16, align 2
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i64, align 8
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i64, align 8
  %30 = alloca i64, align 8
  %31 = alloca i32, align 4
  %32 = alloca i64, align 8
  %33 = alloca i8, align 1
  %34 = alloca i32, align 4
  %35 = alloca i8, align 1
  %36 = alloca i32, align 4
  %37 = alloca i8, align 1
  %38 = alloca i32, align 4
  %39 = alloca i32, align 4
  %40 = alloca i32, align 4
  %41 = alloca i8, align 1
  %42 = alloca i32, align 4
  %43 = alloca i16, align 2
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca i8, align 1
  %47 = alloca i32, align 4
  %48 = alloca i64, align 8
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca i64, align 8
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i8, align 1
  %55 = alloca i32, align 4
  %56 = alloca i32, align 4
  %57 = alloca i32, align 4
  %58 = alloca i32, align 4
  %59 = alloca i64, align 8
  %60 = alloca i32, align 4
  %61 = alloca i16, align 2
  %62 = alloca i16, align 2
  %63 = alloca i32, align 4
  %64 = alloca i32, align 4
  %65 = alloca i32, align 4
  %66 = alloca i32, align 4
  %67 = alloca i64, align 8
  %68 = alloca i8, align 1
  %69 = alloca i32, align 4
  %70 = alloca i32, align 4
  %71 = alloca i32, align 4
  %72 = alloca i32, align 4
  %73 = alloca i64, align 8
  %74 = alloca i32, align 4
  %75 = alloca i32, align 4
  %76 = alloca i32, align 4
  %77 = alloca i16, align 2
  %78 = alloca i16, align 2
  %79 = alloca i32, align 4
  %80 = alloca i32, align 4
  %81 = alloca i8, align 1
  %82 = alloca i16, align 2
  %83 = alloca i32, align 4
  %84 = alloca i32, align 4
  %85 = alloca i64, align 8
  %86 = alloca i32, align 4
  %87 = alloca i64, align 8
  %88 = alloca i32, align 4
  %89 = alloca i8, align 1
  %90 = alloca i32, align 4
  %91 = alloca i32, align 4
  %92 = alloca i64, align 8
  %93 = alloca i16, align 2
  %94 = alloca i32, align 4
  %95 = alloca i32, align 4
  %96 = alloca i32, align 4
  %97 = alloca i8, align 1
  %98 = alloca i32, align 4
  %99 = alloca i32, align 4
  %100 = alloca i16, align 2
  %101 = alloca i32, align 4
  %102 = alloca i32, align 4
  %103 = alloca i32, align 4
  %104 = alloca i8, align 1
  %105 = alloca i32, align 4
  %106 = alloca i32, align 4
  %107 = alloca i8, align 1
  %108 = alloca i64, align 8
  %109 = alloca i32, align 4
  %110 = alloca i32, align 4
  %111 = alloca i32, align 4
  %112 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 0, ptr %4, align 4
  store i16 -4192, ptr %5, align 2
  store i32 -1, ptr %6, align 4
  store i32 -3, ptr %7, align 4
  store i32 1, ptr %8, align 4
  store i32 -8, ptr %9, align 4
  store i16 -18588, ptr %10, align 2
  store i32 1369740247, ptr %11, align 4
  store i16 1, ptr %12, align 2
  store i32 4, ptr %13, align 4
  store i32 1835302472, ptr %14, align 4
  store i32 -1, ptr %15, align 4
  store i16 17305, ptr %16, align 2
  store i16 -10, ptr %17, align 2
  store i16 -6, ptr %18, align 2
  store i32 -100439661, ptr %19, align 4
  store i32 9, ptr %20, align 4
  store i64 -4424126078227341223, ptr %21, align 8
  br label %113

113:                                              ; preds = %1744, %1
  %114 = load i16, ptr @g_2, align 2
  %115 = zext i16 %114 to i32
  %116 = load i32, ptr %3, align 4
  %117 = xor i32 %115, %116
  %118 = load i16, ptr @g_2, align 2
  %119 = load i32, ptr @g_3, align 4
  store i64 -2, ptr @g_28, align 8
  %120 = load i16, ptr %5, align 2
  %121 = sext i16 %120 to i64
  %122 = icmp eq i64 -2, %121
  %123 = zext i1 %122 to i32
  %124 = icmp ne i32 0, %123
  %125 = zext i1 %124 to i32
  %126 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef 0, i32 noundef %125)
  %127 = sext i32 %126 to i64
  %128 = icmp slt i64 %127, 68
  %129 = zext i1 %128 to i32
  store i32 1, ptr %6, align 4
  br i1 true, label %133, label %130

130:                                              ; preds = %113
  %131 = load i32, ptr @g_3, align 4
  %132 = icmp ne i32 %131, 0
  br label %133

133:                                              ; preds = %130, %113
  %134 = phi i1 [ true, %113 ], [ %132, %130 ]
  %135 = zext i1 %134 to i32
  %136 = trunc i32 %135 to i8
  %137 = load i16, ptr @g_2, align 2
  %138 = trunc i16 %137 to i8
  %139 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %136, i8 noundef zeroext %138)
  %140 = zext i8 %139 to i32
  %141 = load i8, ptr @g_15, align 1
  %142 = zext i8 %141 to i32
  %143 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef %140, i32 noundef %142)
  %144 = trunc i32 %143 to i16
  %145 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext %118, i16 noundef signext %144)
  %146 = sext i16 %145 to i32
  %147 = icmp ugt i32 %117, %146
  %148 = zext i1 %147 to i32
  %149 = load i32, ptr %3, align 4
  %150 = or i32 %148, %149
  %151 = load i32, ptr %3, align 4
  store i32 %151, ptr @g_31, align 4
  %152 = load i32, ptr %3, align 4
  %153 = load i32, ptr @g_31, align 4
  %154 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext 0, i32 noundef 7)
  %155 = sext i8 %154 to i32
  %156 = icmp ugt i32 %152, %155
  %157 = zext i1 %156 to i32
  %158 = load i32, ptr @g_31, align 4
  %159 = trunc i32 %158 to i16
  %160 = load i32, ptr %3, align 4
  %161 = icmp ne i32 %160, 0
  br i1 %161, label %162, label %174

162:                                              ; preds = %133
  %163 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef -488127195, i32 noundef -1982426162)
  %164 = load i32, ptr %3, align 4
  %165 = icmp ult i32 %163, %164
  %166 = zext i1 %165 to i32
  %167 = load i32, ptr %3, align 4
  %168 = trunc i32 %167 to i16
  %169 = load i32, ptr %3, align 4
  %170 = trunc i32 %169 to i16
  %171 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %168, i16 noundef signext %170)
  %172 = sext i16 %171 to i32
  %173 = icmp ne i32 %172, 0
  br label %174

174:                                              ; preds = %162, %133
  %175 = phi i1 [ false, %133 ], [ %173, %162 ]
  %176 = zext i1 %175 to i32
  %177 = trunc i32 %176 to i16
  %178 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %177, i16 noundef zeroext -20831)
  %179 = zext i16 %178 to i32
  %180 = load i32, ptr %6, align 4
  %181 = or i32 %179, %180
  %182 = icmp ne i32 %181, 0
  br i1 %182, label %186, label %183

183:                                              ; preds = %174
  %184 = load i32, ptr %6, align 4
  %185 = icmp ne i32 %184, 0
  br label %186

186:                                              ; preds = %183, %174
  %187 = phi i1 [ true, %174 ], [ %185, %183 ]
  %188 = zext i1 %187 to i32
  %189 = trunc i32 %188 to i16
  %190 = call signext i16 @safe_rshift_func_int16_t_s_s(i16 noundef signext %189, i32 noundef 12)
  %191 = sext i16 %190 to i32
  %192 = load i32, ptr @g_3, align 4
  %193 = icmp ugt i32 %191, %192
  %194 = zext i1 %193 to i32
  %195 = load i32, ptr %6, align 4
  %196 = trunc i32 %195 to i16
  %197 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %159, i16 noundef zeroext %196)
  %198 = load i32, ptr %3, align 4
  %199 = trunc i32 %198 to i16
  %200 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %197, i16 noundef zeroext %199)
  %201 = zext i16 %200 to i32
  %202 = icmp ne i32 %157, %201
  br i1 %202, label %204, label %203

203:                                              ; preds = %186
  br label %204

204:                                              ; preds = %203, %186
  %205 = phi i1 [ true, %186 ], [ true, %203 ]
  %206 = zext i1 %205 to i32
  %207 = load i16, ptr %5, align 2
  %208 = sext i16 %207 to i32
  %209 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %206, i32 noundef %208)
  %210 = trunc i32 %209 to i8
  %211 = load i32, ptr %3, align 4
  %212 = trunc i32 %211 to i8
  %213 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %210, i8 noundef signext %212)
  %214 = sext i8 %213 to i64
  store i64 %214, ptr @g_28, align 8
  %215 = load i32, ptr %7, align 4
  store i32 %215, ptr %6, align 4
  %216 = icmp ne i32 %215, 0
  br i1 %216, label %217, label %223

217:                                              ; preds = %204
  store i32 3, ptr %22, align 4
  %218 = load i32, ptr %3, align 4
  %219 = load i32, ptr %3, align 4
  %220 = xor i32 %218, %219
  store i32 %220, ptr %22, align 4
  %221 = load i64, ptr @g_28, align 8
  %222 = trunc i64 %221 to i32
  store i32 %222, ptr %2, align 4
  br label %2744

223:                                              ; preds = %204
  store i32 1, ptr %23, align 4
  store i32 -3, ptr %24, align 4
  store i32 791447709, ptr %25, align 4
  store i32 -1260167456, ptr %26, align 4
  store i32 391788937, ptr %27, align 4
  store i32 117064940, ptr %28, align 4
  store i64 -1, ptr %29, align 8
  store i64 -748176499791139193, ptr %30, align 8
  store i32 6, ptr %31, align 4
  store i64 -10, ptr %32, align 8
  %224 = load i32, ptr @g_3, align 4
  %225 = icmp ne i32 %224, 0
  br i1 %225, label %226, label %812

226:                                              ; preds = %223
  store i8 -5, ptr %33, align 1
  store i32 0, ptr %34, align 4
  store i8 122, ptr %35, align 1
  store i32 -4, ptr %36, align 4
  %227 = load i32, ptr %3, align 4
  %228 = trunc i32 %227 to i8
  %229 = call zeroext i8 @safe_lshift_func_uint8_t_u_s(i8 noundef zeroext %228, i32 noundef 7)
  %230 = icmp ne i8 %229, 0
  br i1 %230, label %231, label %545

231:                                              ; preds = %226
  store i8 103, ptr %37, align 1
  store i32 0, ptr %38, align 4
  store i32 1, ptr %39, align 4
  store i32 0, ptr %40, align 4
  br label %232

232:                                              ; preds = %318, %231
  %233 = load i32, ptr %23, align 4
  %234 = add i32 %233, 1
  store i32 %234, ptr %23, align 4
  %235 = load i32, ptr %3, align 4
  %236 = trunc i32 %235 to i8
  store i8 %236, ptr %33, align 1
  %237 = load i32, ptr %3, align 4
  %238 = icmp ne i32 %237, 0
  br i1 %238, label %239, label %477

239:                                              ; preds = %232
  store i8 -46, ptr %41, align 1
  store i32 -4, ptr %42, align 4
  %240 = load i8, ptr %37, align 1
  %241 = zext i8 %240 to i16
  %242 = load i32, ptr %3, align 4
  %243 = zext i32 %242 to i64
  %244 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef 844022731306731921, i64 noundef %243)
  %245 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef 4102212438926094774, i64 noundef %244)
  %246 = trunc i64 %245 to i16
  %247 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %241, i16 noundef zeroext %246)
  %248 = zext i16 %247 to i32
  %249 = load i32, ptr %3, align 4
  %250 = trunc i32 %249 to i8
  store i8 %250, ptr %41, align 1
  %251 = sext i8 %250 to i64
  %252 = load i32, ptr %3, align 4
  %253 = load i8, ptr %33, align 1
  %254 = zext i8 %253 to i32
  %255 = call i32 @safe_unary_minus_func_uint32_t_u(i32 noundef %254)
  %256 = trunc i32 %255 to i8
  %257 = load i32, ptr %3, align 4
  %258 = xor i32 0, %257
  store i32 %258, ptr @g_31, align 4
  %259 = trunc i32 %258 to i16
  store i16 %259, ptr @g_85, align 2
  %260 = load i16, ptr @g_2, align 2
  %261 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext 29461, i16 noundef zeroext %260)
  %262 = zext i16 %261 to i32
  %263 = icmp ne i32 %262, 0
  br i1 %263, label %264, label %267

264:                                              ; preds = %239
  %265 = load i32, ptr @g_3, align 4
  %266 = icmp ne i32 %265, 0
  br label %267

267:                                              ; preds = %264, %239
  %268 = phi i1 [ false, %239 ], [ %266, %264 ]
  %269 = zext i1 %268 to i32
  %270 = trunc i32 %269 to i8
  %271 = load i16, ptr @g_2, align 2
  %272 = trunc i16 %271 to i8
  %273 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %270, i8 noundef zeroext %272)
  %274 = zext i8 %273 to i32
  store i32 %274, ptr %6, align 4
  %275 = load i32, ptr %3, align 4
  %276 = zext i32 %275 to i64
  %277 = load i32, ptr %23, align 4
  %278 = zext i32 %277 to i64
  %279 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %276, i64 noundef %278)
  %280 = load i32, ptr %3, align 4
  %281 = zext i32 %280 to i64
  %282 = icmp ugt i64 %279, %281
  %283 = zext i1 %282 to i32
  %284 = sext i32 %283 to i64
  %285 = or i64 -3650946534232934227, %284
  %286 = load i32, ptr %42, align 4
  %287 = sext i32 %286 to i64
  %288 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %285, i64 noundef %287)
  %289 = trunc i64 %288 to i8
  %290 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %256, i8 noundef signext %289)
  %291 = sext i8 %290 to i32
  store i32 %291, ptr @g_87, align 4
  %292 = load i32, ptr %3, align 4
  %293 = icmp eq i32 %291, %292
  %294 = zext i1 %293 to i32
  %295 = load i32, ptr %3, align 4
  %296 = load i32, ptr @g_3, align 4
  %297 = trunc i32 %296 to i8
  %298 = load i16, ptr @g_2, align 2
  %299 = trunc i16 %298 to i8
  %300 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext %297, i8 noundef zeroext %299)
  %301 = zext i8 %300 to i64
  %302 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %301, i64 noundef 6125408784670422534)
  %303 = icmp ne i64 %251, %302
  %304 = zext i1 %303 to i32
  %305 = trunc i32 %304 to i16
  %306 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %305, i16 noundef zeroext 0)
  %307 = zext i16 %306 to i32
  %308 = load i32, ptr @g_3, align 4
  %309 = icmp uge i32 %307, %308
  %310 = zext i1 %309 to i32
  br i1 true, label %312, label %311

311:                                              ; preds = %267
  br label %312

312:                                              ; preds = %311, %267
  %313 = phi i1 [ true, %267 ], [ true, %311 ]
  %314 = zext i1 %313 to i32
  %315 = xor i32 %248, %314
  store i32 %315, ptr %42, align 4
  %316 = load i16, ptr %5, align 2
  %317 = icmp ne i16 %316, 0
  br i1 %317, label %318, label %319

318:                                              ; preds = %312
  br label %232

319:                                              ; preds = %312
  store i32 0, ptr %7, align 4
  br label %320

320:                                              ; preds = %338, %319
  %321 = load i32, ptr %7, align 4
  %322 = icmp eq i32 %321, -23
  br i1 %322, label %323, label %341

323:                                              ; preds = %320
  store i16 -1, ptr %43, align 2
  store i32 0, ptr %44, align 4
  store i32 -1, ptr %45, align 4
  %324 = load i32, ptr %3, align 4
  %325 = load i16, ptr %43, align 2
  %326 = sext i16 %325 to i32
  %327 = and i32 %326, %324
  %328 = trunc i32 %327 to i16
  store i16 %328, ptr %43, align 2
  %329 = load i16, ptr @g_105, align 2
  %330 = add i16 %329, -1
  store i16 %330, ptr @g_105, align 2
  %331 = load volatile i8, ptr @g_98, align 1
  %332 = sext i8 %331 to i32
  %333 = load i32, ptr @g_87, align 4
  %334 = xor i32 %333, %332
  store i32 %334, ptr @g_87, align 4
  %335 = load volatile i32, ptr @g_101, align 4
  %336 = load i32, ptr %38, align 4
  %337 = or i32 %336, %335
  store i32 %337, ptr %38, align 4
  br label %338

338:                                              ; preds = %323
  %339 = load i32, ptr %7, align 4
  %340 = add nsw i32 %339, -1
  store i32 %340, ptr %7, align 4
  br label %320, !llvm.loop !10

341:                                              ; preds = %320
  %342 = load i64, ptr @g_28, align 8
  %343 = trunc i64 %342 to i16
  %344 = load i8, ptr @g_99, align 1
  %345 = sext i8 %344 to i32
  %346 = load i32, ptr %3, align 4
  %347 = icmp ne i32 %345, %346
  %348 = zext i1 %347 to i32
  %349 = trunc i32 %348 to i16
  %350 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %343, i16 noundef zeroext %349)
  %351 = zext i16 %350 to i32
  %352 = load i16, ptr @g_105, align 2
  %353 = add i16 %352, -1
  store i16 %353, ptr @g_105, align 2
  %354 = zext i16 %353 to i32
  %355 = and i32 %351, %354
  %356 = load i32, ptr @g_87, align 4
  %357 = load i16, ptr @g_85, align 2
  %358 = sext i16 %357 to i32
  %359 = load i32, ptr %3, align 4
  %360 = zext i32 %359 to i64
  %361 = icmp sge i64 %360, 1
  %362 = zext i1 %361 to i32
  %363 = trunc i32 %362 to i8
  %364 = call zeroext i8 @safe_unary_minus_func_uint8_t_u(i8 noundef zeroext %363)
  %365 = zext i8 %364 to i32
  %366 = icmp eq i32 %358, %365
  %367 = zext i1 %366 to i32
  %368 = load volatile i32, ptr @g_101, align 4
  %369 = sext i32 %368 to i64
  store i32 1, ptr %9, align 4
  store i32 1, ptr %38, align 4
  %370 = load i16, ptr %5, align 2
  %371 = sext i16 %370 to i32
  %372 = icmp ne i32 1, %371
  %373 = zext i1 %372 to i32
  %374 = load i16, ptr @g_85, align 2
  %375 = sext i16 %374 to i32
  %376 = and i32 %373, %375
  %377 = load i8, ptr %37, align 1
  %378 = zext i8 %377 to i32
  %379 = or i32 %376, %378
  %380 = sext i32 %379 to i64
  %381 = load i64, ptr @g_28, align 8
  %382 = or i64 %380, %381
  %383 = icmp slt i64 %369, %382
  %384 = zext i1 %383 to i32
  %385 = load i8, ptr %37, align 1
  %386 = zext i8 %385 to i32
  %387 = xor i32 %384, %386
  %388 = load i32, ptr %26, align 4
  %389 = icmp sle i32 %387, %388
  %390 = zext i1 %389 to i32
  %391 = icmp sge i32 %367, %390
  %392 = zext i1 %391 to i32
  store i32 %392, ptr %39, align 4
  %393 = load i32, ptr %24, align 4
  %394 = icmp ne i32 %393, 0
  br i1 %394, label %395, label %396

395:                                              ; preds = %341
  br label %396

396:                                              ; preds = %395, %341
  %397 = phi i1 [ false, %341 ], [ true, %395 ]
  %398 = zext i1 %397 to i32
  %399 = trunc i32 %398 to i8
  %400 = call zeroext i8 @safe_lshift_func_uint8_t_u_u(i8 noundef zeroext %399, i32 noundef 7)
  %401 = zext i8 %400 to i32
  %402 = load i8, ptr @g_15, align 1
  %403 = zext i8 %402 to i32
  %404 = xor i32 %401, %403
  %405 = and i32 %355, %404
  %406 = icmp ne i32 %405, 0
  br i1 %406, label %407, label %474

407:                                              ; preds = %396
  store i8 -80, ptr %46, align 1
  store i32 808284727, ptr %47, align 4
  %408 = load volatile i32, ptr @g_101, align 4
  %409 = sext i32 %408 to i64
  store i64 %409, ptr %29, align 8
  %410 = load i32, ptr %42, align 4
  %411 = sext i32 %410 to i64
  %412 = or i64 %411, %409
  %413 = trunc i64 %412 to i32
  store i32 %413, ptr %42, align 4
  %414 = load i32, ptr %3, align 4
  %415 = icmp ne i32 %414, 0
  br i1 %415, label %416, label %420

416:                                              ; preds = %407
  %417 = load i8, ptr %33, align 1
  %418 = zext i8 %417 to i32
  %419 = icmp ne i32 %418, 0
  br label %420

420:                                              ; preds = %416, %407
  %421 = phi i1 [ false, %407 ], [ %419, %416 ]
  %422 = zext i1 %421 to i32
  store i32 %422, ptr @g_31, align 4
  %423 = load i32, ptr %3, align 4
  store i32 %423, ptr @g_87, align 4
  %424 = load i32, ptr %42, align 4
  %425 = trunc i32 %424 to i16
  %426 = load i8, ptr %46, align 1
  %427 = zext i8 %426 to i16
  %428 = load i16, ptr %5, align 2
  %429 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %427, i16 noundef zeroext %428)
  %430 = zext i16 %429 to i64
  %431 = icmp sge i64 %430, -1
  br i1 %431, label %432, label %454

432:                                              ; preds = %420
  %433 = load i8, ptr %37, align 1
  %434 = zext i8 %433 to i16
  %435 = load i8, ptr %33, align 1
  %436 = zext i8 %435 to i32
  %437 = load i32, ptr %3, align 4
  %438 = trunc i32 %437 to i8
  %439 = call zeroext i8 @safe_rshift_func_uint8_t_u_u(i8 noundef zeroext %438, i32 noundef 6)
  %440 = zext i8 %439 to i32
  %441 = icmp sle i32 %436, %440
  %442 = zext i1 %441 to i32
  %443 = load i32, ptr %7, align 4
  %444 = trunc i32 %443 to i16
  %445 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %444, i16 noundef signext -29671)
  %446 = sext i16 %445 to i32
  %447 = xor i32 %442, %446
  %448 = load volatile i32, ptr @g_101, align 4
  %449 = xor i32 %447, %448
  %450 = trunc i32 %449 to i16
  %451 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %434, i16 noundef zeroext %450)
  %452 = zext i16 %451 to i64
  %453 = icmp eq i64 %452, -3
  br label %454

454:                                              ; preds = %432, %420
  %455 = phi i1 [ false, %420 ], [ %453, %432 ]
  %456 = zext i1 %455 to i32
  %457 = icmp eq i32 1, %456
  %458 = zext i1 %457 to i32
  %459 = trunc i32 %458 to i16
  %460 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %425, i16 noundef signext %459)
  %461 = load i8, ptr @g_99, align 1
  %462 = sext i8 %461 to i32
  %463 = call i32 @safe_lshift_func_int32_t_s_u(i32 noundef %462, i32 noundef 28)
  %464 = icmp ne i32 %463, 0
  br i1 %464, label %465, label %468

465:                                              ; preds = %454
  %466 = load i32, ptr %3, align 4
  %467 = icmp ne i32 %466, 0
  br label %468

468:                                              ; preds = %465, %454
  %469 = phi i1 [ false, %454 ], [ %467, %465 ]
  %470 = zext i1 %469 to i32
  %471 = load i32, ptr %25, align 4
  %472 = load i8, ptr %33, align 1
  %473 = zext i8 %472 to i32
  store i32 %473, ptr %47, align 4
  br label %476

474:                                              ; preds = %396
  %475 = load i32, ptr %3, align 4
  store i32 %475, ptr %2, align 4
  br label %2744

476:                                              ; preds = %468
  br label %544

477:                                              ; preds = %232
  %478 = load i32, ptr %27, align 4
  %479 = icmp ne i32 %478, 0
  br i1 %479, label %480, label %516

480:                                              ; preds = %477
  %481 = load i16, ptr @g_105, align 2
  %482 = load i32, ptr %3, align 4
  %483 = load i32, ptr %40, align 4
  %484 = load i8, ptr @g_15, align 1
  %485 = add i8 %484, -1
  store i8 %485, ptr @g_15, align 1
  %486 = zext i8 %484 to i32
  %487 = call i64 @safe_lshift_func_int64_t_s_u(i64 noundef 0, i32 noundef 41)
  %488 = load i16, ptr %10, align 2
  %489 = zext i16 %488 to i64
  %490 = xor i64 %487, %489
  %491 = load i32, ptr %3, align 4
  %492 = zext i32 %491 to i64
  %493 = icmp sgt i64 %490, %492
  %494 = zext i1 %493 to i32
  %495 = trunc i32 %494 to i16
  %496 = load i16, ptr @g_105, align 2
  %497 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %495, i16 noundef zeroext %496)
  %498 = zext i16 %497 to i32
  %499 = and i32 %486, %498
  %500 = load i16, ptr %10, align 2
  %501 = load i32, ptr %3, align 4
  %502 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef 0, i32 noundef %501)
  %503 = sext i32 %502 to i64
  %504 = icmp sgt i64 %503, -1
  %505 = zext i1 %504 to i32
  %506 = icmp ne i32 %483, %505
  %507 = zext i1 %506 to i32
  %508 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %507, i32 noundef 490805654)
  %509 = load i32, ptr %3, align 4
  %510 = zext i32 %509 to i64
  %511 = icmp ule i64 4, %510
  %512 = zext i1 %511 to i32
  %513 = load i8, ptr %37, align 1
  %514 = zext i8 %513 to i32
  %515 = icmp sle i32 %512, %514
  br label %516

516:                                              ; preds = %480, %477
  %517 = phi i1 [ false, %477 ], [ %515, %480 ]
  %518 = zext i1 %517 to i32
  %519 = sext i32 %518 to i64
  %520 = load i32, ptr %3, align 4
  %521 = zext i32 %520 to i64
  %522 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %519, i64 noundef %521)
  %523 = load i32, ptr %3, align 4
  %524 = load i32, ptr %3, align 4
  %525 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %523, i32 noundef %524)
  %526 = trunc i32 %525 to i8
  %527 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %526, i8 noundef signext -115)
  %528 = sext i8 %527 to i64
  %529 = icmp ugt i64 %528, -1
  %530 = zext i1 %529 to i32
  %531 = trunc i32 %530 to i16
  %532 = load i32, ptr %40, align 4
  %533 = trunc i32 %532 to i16
  %534 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext %531, i16 noundef zeroext %533)
  %535 = zext i16 %534 to i64
  %536 = load i32, ptr %8, align 4
  %537 = sext i32 %536 to i64
  %538 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %535, i64 noundef %537)
  %539 = icmp sgt i64 %538, 76
  %540 = zext i1 %539 to i32
  %541 = sext i32 %540 to i64
  %542 = call i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %541, i32 noundef 12)
  %543 = trunc i64 %542 to i32
  store i32 %543, ptr %9, align 4
  br label %544

544:                                              ; preds = %516, %476
  br label %558

545:                                              ; preds = %226
  store i32 26, ptr %7, align 4
  br label %546

546:                                              ; preds = %552, %545
  %547 = load i32, ptr %7, align 4
  %548 = icmp sle i32 %547, -21
  br i1 %548, label %549, label %557

549:                                              ; preds = %546
  %550 = load i8, ptr %33, align 1
  %551 = zext i8 %550 to i32
  store i32 %551, ptr %2, align 4
  br label %2744

552:                                              ; No predecessors!
  %553 = load i32, ptr %7, align 4
  %554 = sext i32 %553 to i64
  %555 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %554, i64 noundef 6)
  %556 = trunc i64 %555 to i32
  store i32 %556, ptr %7, align 4
  br label %546, !llvm.loop !11

557:                                              ; preds = %546
  br label %558

558:                                              ; preds = %557, %544
  %559 = load i16, ptr @g_85, align 2
  %560 = sext i16 %559 to i32
  %561 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef %560, i32 noundef 8)
  %562 = trunc i32 %561 to i8
  %563 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %562, i8 noundef signext -6)
  %564 = sext i8 %563 to i32
  %565 = load i32, ptr %26, align 4
  %566 = and i32 %564, %565
  %567 = load i8, ptr %33, align 1
  %568 = zext i8 %567 to i64
  %569 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %568, i32 noundef 61)
  %570 = load i32, ptr %3, align 4
  %571 = trunc i32 %570 to i8
  %572 = call zeroext i8 @safe_lshift_func_uint8_t_u_u(i8 noundef zeroext %571, i32 noundef 0)
  %573 = zext i8 %572 to i64
  %574 = icmp eq i64 %569, %573
  %575 = zext i1 %574 to i32
  %576 = trunc i32 %575 to i8
  %577 = load i32, ptr %3, align 4
  %578 = load i32, ptr %3, align 4
  %579 = icmp ne i32 %578, 0
  br i1 %579, label %580, label %597

580:                                              ; preds = %558
  %581 = load i32, ptr %6, align 4
  %582 = trunc i32 %581 to i8
  %583 = load i8, ptr @g_99, align 1
  %584 = sext i8 %583 to i32
  %585 = load i32, ptr %6, align 4
  %586 = icmp eq i32 %584, %585
  %587 = zext i1 %586 to i32
  %588 = sext i32 %587 to i64
  %589 = icmp ne i64 %588, 65535
  %590 = zext i1 %589 to i32
  %591 = sext i32 %590 to i64
  %592 = and i64 %591, -8
  %593 = trunc i64 %592 to i8
  %594 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %582, i8 noundef signext %593)
  %595 = sext i8 %594 to i32
  %596 = icmp ne i32 %595, 0
  br label %597

597:                                              ; preds = %580, %558
  %598 = phi i1 [ false, %558 ], [ %596, %580 ]
  %599 = zext i1 %598 to i32
  %600 = trunc i32 %599 to i8
  %601 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext %576, i8 noundef zeroext %600)
  %602 = zext i8 %601 to i32
  store i32 %602, ptr %8, align 4
  %603 = load i32, ptr %3, align 4
  %604 = icmp ne i32 %602, %603
  %605 = zext i1 %604 to i32
  %606 = icmp sge i32 %566, %605
  %607 = zext i1 %606 to i32
  %608 = sext i32 %607 to i64
  %609 = or i64 %608, 0
  %610 = load i64, ptr %30, align 8
  %611 = trunc i64 %610 to i16
  %612 = load i32, ptr %3, align 4
  %613 = trunc i32 %612 to i16
  %614 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %611, i16 noundef zeroext %613)
  %615 = zext i16 %614 to i32
  store i32 %615, ptr %27, align 4
  %616 = load i16, ptr @g_85, align 2
  %617 = sext i16 %616 to i32
  %618 = xor i32 %615, %617
  %619 = trunc i32 %618 to i8
  store i8 %619, ptr @g_99, align 1
  %620 = sext i8 %619 to i32
  %621 = icmp ne i32 %620, 0
  br i1 %621, label %625, label %622

622:                                              ; preds = %597
  %623 = load i32, ptr %3, align 4
  %624 = icmp ne i32 %623, 0
  br label %625

625:                                              ; preds = %622, %597
  %626 = phi i1 [ true, %597 ], [ %624, %622 ]
  %627 = zext i1 %626 to i32
  %628 = trunc i32 %627 to i16
  %629 = call zeroext i16 @safe_lshift_func_uint16_t_u_s(i16 noundef zeroext %628, i32 noundef 1)
  %630 = zext i16 %629 to i32
  %631 = load i32, ptr %9, align 4
  %632 = xor i32 %631, %630
  store i32 %632, ptr %9, align 4
  %633 = load i8, ptr %33, align 1
  %634 = load i32, ptr %28, align 4
  %635 = load i32, ptr %3, align 4
  %636 = load i32, ptr @g_87, align 4
  %637 = load i32, ptr @g_31, align 4
  %638 = and i32 %637, 0
  store i32 %638, ptr @g_31, align 4
  store i32 %638, ptr %27, align 4
  %639 = load i32, ptr %3, align 4
  %640 = load i8, ptr %33, align 1
  %641 = zext i8 %640 to i32
  %642 = load i32, ptr @g_201, align 4
  %643 = add i32 %642, 1
  store i32 %643, ptr @g_201, align 4
  %644 = load i32, ptr %3, align 4
  %645 = trunc i32 %644 to i16
  %646 = load volatile i8, ptr @g_98, align 1
  %647 = sext i8 %646 to i32
  %648 = call zeroext i16 @safe_lshift_func_uint16_t_u_u(i16 noundef zeroext %645, i32 noundef %647)
  %649 = zext i16 %648 to i32
  %650 = or i32 %642, %649
  %651 = icmp ult i32 %641, %650
  %652 = zext i1 %651 to i32
  %653 = trunc i32 %652 to i8
  %654 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %653, i8 noundef zeroext 0)
  %655 = zext i8 %654 to i32
  %656 = icmp uge i32 %639, %655
  %657 = zext i1 %656 to i32
  %658 = load i16, ptr %5, align 2
  %659 = sext i16 %658 to i32
  %660 = or i32 %657, %659
  %661 = trunc i32 %660 to i8
  %662 = load i32, ptr @g_87, align 4
  %663 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %661, i32 noundef %662)
  %664 = sext i8 %663 to i64
  %665 = xor i64 %664, 6894240499166029199
  %666 = icmp sgt i64 %665, 37887
  %667 = zext i1 %666 to i32
  %668 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %638, i32 noundef %667)
  %669 = load i8, ptr %35, align 1
  %670 = zext i8 %669 to i32
  %671 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %668, i32 noundef %670)
  %672 = trunc i32 %671 to i8
  %673 = load i32, ptr %3, align 4
  %674 = trunc i32 %673 to i8
  %675 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %672, i8 noundef zeroext %674)
  %676 = zext i8 %675 to i32
  %677 = xor i32 %636, %676
  %678 = call i32 @safe_unary_minus_func_int32_t_s(i32 noundef %677)
  %679 = icmp ne i32 %678, 0
  br i1 %679, label %680, label %683

680:                                              ; preds = %625
  %681 = load i32, ptr %31, align 4
  %682 = icmp ne i32 %681, 0
  br label %683

683:                                              ; preds = %680, %625
  %684 = phi i1 [ false, %625 ], [ %682, %680 ]
  %685 = zext i1 %684 to i32
  %686 = sext i32 %685 to i64
  %687 = load i16, ptr @g_2, align 2
  %688 = zext i16 %687 to i32
  %689 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %686, i32 noundef %688)
  %690 = trunc i64 %689 to i8
  %691 = load i32, ptr %26, align 4
  %692 = trunc i32 %691 to i8
  %693 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %690, i8 noundef signext %692)
  %694 = sext i8 %693 to i32
  %695 = icmp ne i32 %694, 0
  br i1 %695, label %699, label %696

696:                                              ; preds = %683
  %697 = load i32, ptr @g_87, align 4
  %698 = icmp ne i32 %697, 0
  br label %699

699:                                              ; preds = %696, %683
  %700 = phi i1 [ true, %683 ], [ %698, %696 ]
  %701 = zext i1 %700 to i32
  %702 = load i8, ptr %33, align 1
  %703 = zext i8 %702 to i32
  %704 = icmp sgt i32 %701, %703
  %705 = zext i1 %704 to i32
  %706 = load i32, ptr %3, align 4
  %707 = and i32 %705, %706
  %708 = trunc i32 %707 to i16
  %709 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %708, i16 noundef zeroext 23123)
  %710 = trunc i16 %709 to i8
  %711 = load i32, ptr %3, align 4
  %712 = call signext i8 @safe_rshift_func_int8_t_s_s(i8 noundef signext %710, i32 noundef %711)
  %713 = sext i8 %712 to i32
  %714 = load i32, ptr %3, align 4
  %715 = icmp uge i32 %713, %714
  %716 = zext i1 %715 to i32
  %717 = sext i32 %716 to i64
  %718 = icmp slt i64 %717, 56883
  %719 = zext i1 %718 to i32
  %720 = load i32, ptr %26, align 4
  %721 = icmp slt i32 %634, %720
  %722 = zext i1 %721 to i32
  %723 = sext i32 %722 to i64
  %724 = call i64 @safe_sub_func_int64_t_s_s(i64 noundef %723, i64 noundef -3477998346010939175)
  %725 = load i32, ptr %24, align 4
  %726 = sext i32 %725 to i64
  %727 = or i64 %726, %724
  %728 = trunc i64 %727 to i32
  store i32 %728, ptr %24, align 4
  store volatile i32 %728, ptr @g_101, align 4
  %729 = load i8, ptr %35, align 1
  %730 = load i32, ptr %3, align 4
  %731 = load i32, ptr %3, align 4
  %732 = icmp ne i32 %731, 0
  br i1 %732, label %783, label %733

733:                                              ; preds = %699
  %734 = load i64, ptr %32, align 8
  %735 = load i32, ptr %36, align 4
  %736 = icmp ne i32 %735, 0
  %737 = xor i1 %736, true
  %738 = zext i1 %737 to i32
  %739 = load i32, ptr %3, align 4
  %740 = trunc i32 %739 to i16
  %741 = load i32, ptr %3, align 4
  %742 = load i16, ptr @g_105, align 2
  %743 = zext i16 %742 to i32
  %744 = icmp uge i32 %741, %743
  %745 = zext i1 %744 to i32
  store i32 %745, ptr %25, align 4
  %746 = load i32, ptr %8, align 4
  %747 = and i32 %746, %745
  store i32 %747, ptr %8, align 4
  %748 = call zeroext i16 @safe_rshift_func_uint16_t_u_u(i16 noundef zeroext %740, i32 noundef %747)
  %749 = zext i16 %748 to i32
  %750 = icmp ne i32 %749, 0
  br i1 %750, label %751, label %754

751:                                              ; preds = %733
  %752 = load i32, ptr %3, align 4
  %753 = icmp ne i32 %752, 0
  br label %754

754:                                              ; preds = %751, %733
  %755 = phi i1 [ false, %733 ], [ %753, %751 ]
  %756 = zext i1 %755 to i32
  %757 = trunc i32 %756 to i8
  %758 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext -9, i8 noundef zeroext %757)
  %759 = zext i8 %758 to i32
  store i32 %759, ptr @g_31, align 4
  %760 = load i32, ptr @g_201, align 4
  %761 = icmp ult i32 %759, %760
  %762 = zext i1 %761 to i32
  %763 = load i32, ptr %3, align 4
  %764 = xor i32 %762, %763
  %765 = zext i32 %764 to i64
  %766 = load i8, ptr @g_99, align 1
  %767 = sext i8 %766 to i64
  %768 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %765, i64 noundef %767)
  %769 = load i32, ptr @g_3, align 4
  %770 = zext i32 %769 to i64
  %771 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef 3620215223553844673, i64 noundef %770)
  %772 = trunc i64 %771 to i32
  %773 = load i16, ptr @g_2, align 2
  %774 = zext i16 %773 to i32
  %775 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %772, i32 noundef %774)
  %776 = icmp sle i32 %738, %775
  %777 = zext i1 %776 to i32
  %778 = load i32, ptr %3, align 4
  %779 = icmp ugt i32 %777, %778
  %780 = zext i1 %779 to i32
  %781 = sext i32 %780 to i64
  %782 = icmp ne i64 %734, %781
  br label %783

783:                                              ; preds = %754, %699
  %784 = phi i1 [ true, %699 ], [ %782, %754 ]
  %785 = zext i1 %784 to i32
  %786 = sext i32 %785 to i64
  %787 = load i64, ptr %30, align 8
  %788 = icmp eq i64 %786, %787
  %789 = zext i1 %788 to i32
  %790 = icmp eq i32 %730, %789
  %791 = zext i1 %790 to i32
  %792 = load i32, ptr %3, align 4
  %793 = icmp ugt i32 %791, %792
  %794 = zext i1 %793 to i32
  %795 = load i8, ptr %33, align 1
  %796 = zext i8 %795 to i32
  %797 = icmp sle i32 %794, %796
  %798 = zext i1 %797 to i32
  %799 = trunc i32 %798 to i8
  %800 = call signext i8 @safe_lshift_func_int8_t_s_s(i8 noundef signext %799, i32 noundef 0)
  %801 = load volatile i32, ptr @g_101, align 4
  %802 = sext i32 %801 to i64
  %803 = icmp sge i64 1219748144, %802
  br i1 %803, label %807, label %804

804:                                              ; preds = %783
  %805 = load i32, ptr @g_3, align 4
  %806 = icmp ne i32 %805, 0
  br label %807

807:                                              ; preds = %804, %783
  %808 = phi i1 [ true, %783 ], [ %806, %804 ]
  %809 = zext i1 %808 to i32
  %810 = load i32, ptr %34, align 4
  %811 = xor i32 %810, %809
  store i32 %811, ptr %34, align 4
  br label %1364

812:                                              ; preds = %223
  store i64 0, ptr %48, align 8
  store i32 547418100, ptr %49, align 4
  store i32 2107727068, ptr %50, align 4
  br label %813

813:                                              ; preds = %1355, %812
  %814 = load i64, ptr %30, align 8
  %815 = trunc i64 %814 to i16
  %816 = load i8, ptr @g_15, align 1
  %817 = zext i8 %816 to i32
  %818 = load i64, ptr %29, align 8
  %819 = trunc i64 %818 to i32
  store i32 %819, ptr %9, align 4
  %820 = or i32 %817, %819
  %821 = load i32, ptr @g_201, align 4
  %822 = icmp uge i32 %820, %821
  %823 = zext i1 %822 to i32
  %824 = trunc i32 %823 to i16
  %825 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %815, i16 noundef zeroext %824)
  %826 = load i32, ptr %24, align 4
  %827 = load i32, ptr %3, align 4
  %828 = xor i32 %827, -1
  %829 = trunc i32 %828 to i16
  %830 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext 0, i16 noundef zeroext %829)
  %831 = zext i16 %830 to i32
  %832 = xor i32 %831, -1
  %833 = or i32 %826, %832
  %834 = trunc i32 %833 to i16
  store i32 157, ptr %6, align 4
  %835 = load i16, ptr %10, align 2
  %836 = trunc i16 %835 to i8
  %837 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext -99, i8 noundef zeroext %836)
  %838 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %837, i8 noundef signext -39)
  %839 = sext i8 %838 to i16
  %840 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %834, i16 noundef signext %839)
  %841 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %825, i16 noundef signext %840)
  %842 = sext i16 %841 to i32
  %843 = load i32, ptr %3, align 4
  %844 = call i32 @safe_div_func_int32_t_s_s(i32 noundef %842, i32 noundef %843)
  %845 = load volatile i32, ptr @g_101, align 4
  %846 = or i32 %844, %845
  %847 = sext i32 %846 to i64
  store i64 %847, ptr %48, align 8
  br label %848

848:                                              ; preds = %1359, %813
  %849 = load i32, ptr %3, align 4
  %850 = zext i32 %849 to i64
  %851 = load i32, ptr %27, align 4
  %852 = sext i32 %851 to i64
  %853 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %850, i64 noundef %852)
  %854 = icmp ne i64 %853, 0
  br i1 %854, label %855, label %1352

855:                                              ; preds = %848
  store i64 -6179747489493457572, ptr %51, align 8
  store i32 -520844747, ptr %52, align 4
  %856 = load i64, ptr %48, align 8
  %857 = load i32, ptr %3, align 4
  %858 = zext i32 %857 to i64
  %859 = load i64, ptr %48, align 8
  %860 = load i16, ptr @g_105, align 2
  %861 = add i16 %860, -1
  store i16 %861, ptr @g_105, align 2
  %862 = load i32, ptr @g_31, align 4
  %863 = load volatile i32, ptr @g_101, align 4
  %864 = sext i32 %863 to i64
  %865 = or i64 %864, 41359
  %866 = load i64, ptr %51, align 8
  %867 = icmp ne i64 %866, 0
  br i1 %867, label %876, label %868

868:                                              ; preds = %855
  %869 = load i64, ptr @g_28, align 8
  %870 = icmp slt i64 %869, 3902276790
  %871 = zext i1 %870 to i32
  %872 = trunc i32 %871 to i8
  %873 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext -128, i8 noundef zeroext %872)
  %874 = zext i8 %873 to i32
  %875 = icmp ne i32 %874, 0
  br label %876

876:                                              ; preds = %868, %855
  %877 = phi i1 [ true, %855 ], [ %875, %868 ]
  %878 = zext i1 %877 to i32
  %879 = trunc i32 %878 to i8
  %880 = load i16, ptr @g_2, align 2
  %881 = trunc i16 %880 to i8
  %882 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %879, i8 noundef zeroext %881)
  %883 = icmp ne i8 %882, 0
  %884 = xor i1 %883, true
  %885 = zext i1 %884 to i32
  %886 = sext i32 %885 to i64
  %887 = icmp eq i64 %865, %886
  %888 = zext i1 %887 to i32
  %889 = sext i32 %888 to i64
  %890 = load i64, ptr %51, align 8
  %891 = icmp sgt i64 %889, %890
  %892 = zext i1 %891 to i32
  %893 = icmp sle i32 %862, %892
  %894 = zext i1 %893 to i32
  %895 = sext i32 %894 to i64
  %896 = and i64 %895, 255
  %897 = trunc i64 %896 to i32
  %898 = call zeroext i16 @safe_lshift_func_uint16_t_u_s(i16 noundef zeroext %860, i32 noundef %897)
  %899 = trunc i16 %898 to i8
  %900 = load i16, ptr %5, align 2
  %901 = trunc i16 %900 to i8
  %902 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %899, i8 noundef signext %901)
  %903 = sext i8 %902 to i64
  %904 = and i64 %859, %903
  %905 = or i64 %858, %904
  %906 = icmp eq i64 %905, 65533
  %907 = zext i1 %906 to i32
  %908 = load i32, ptr %8, align 4
  %909 = icmp ne i32 %908, 0
  br i1 %909, label %913, label %910

910:                                              ; preds = %876
  %911 = load i32, ptr %3, align 4
  %912 = icmp ne i32 %911, 0
  br label %913

913:                                              ; preds = %910, %876
  %914 = phi i1 [ true, %876 ], [ %912, %910 ]
  %915 = zext i1 %914 to i32
  %916 = load i8, ptr @g_99, align 1
  %917 = sext i8 %916 to i64
  %918 = icmp sle i64 %917, 807600286
  %919 = zext i1 %918 to i32
  %920 = load i32, ptr %27, align 4
  %921 = sext i32 %920 to i64
  %922 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %921, i64 noundef 1)
  %923 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %856, i64 noundef %922)
  %924 = load i32, ptr %3, align 4
  %925 = zext i32 %924 to i64
  %926 = icmp ule i64 %925, 65535
  %927 = zext i1 %926 to i32
  %928 = sext i32 %927 to i64
  %929 = xor i64 %928, 250
  %930 = load i8, ptr @g_15, align 1
  %931 = zext i8 %930 to i64
  %932 = icmp eq i64 %929, %931
  br i1 %932, label %933, label %989

933:                                              ; preds = %913
  store i32 8, ptr %53, align 4
  %934 = load i64, ptr @g_28, align 8
  %935 = trunc i64 %934 to i8
  %936 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %935, i8 noundef zeroext 1)
  %937 = zext i8 %936 to i32
  %938 = icmp ne i32 %937, 0
  br i1 %938, label %939, label %940

939:                                              ; preds = %933
  br label %940

940:                                              ; preds = %939, %933
  %941 = phi i1 [ false, %933 ], [ true, %939 ]
  %942 = zext i1 %941 to i32
  %943 = xor i32 %942, -1
  %944 = sext i32 %943 to i64
  %945 = icmp ne i64 126, %944
  %946 = zext i1 %945 to i32
  %947 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %946, i32 noundef 14)
  %948 = load i8, ptr @g_15, align 1
  %949 = load i32, ptr %24, align 4
  %950 = load i32, ptr %53, align 4
  %951 = trunc i32 %950 to i8
  %952 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %948, i8 noundef signext %951)
  %953 = sext i8 %952 to i32
  %954 = icmp ne i32 %953, 0
  br i1 %954, label %977, label %955

955:                                              ; preds = %940
  %956 = load i32, ptr %3, align 4
  %957 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %956, i32 noundef 29)
  %958 = load i8, ptr @g_99, align 1
  %959 = sext i8 %958 to i32
  %960 = or i32 %959, %957
  %961 = trunc i32 %960 to i8
  store i8 %961, ptr @g_99, align 1
  %962 = sext i8 %961 to i32
  %963 = load i32, ptr %53, align 4
  %964 = load i32, ptr %3, align 4
  %965 = icmp ne i32 %963, %964
  %966 = zext i1 %965 to i32
  %967 = icmp sge i32 %962, %966
  %968 = zext i1 %967 to i32
  %969 = load i32, ptr %3, align 4
  %970 = trunc i32 %969 to i16
  %971 = load i64, ptr %51, align 8
  %972 = trunc i64 %971 to i16
  %973 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %970, i16 noundef signext %972)
  %974 = load i16, ptr @g_2, align 2
  %975 = zext i16 %974 to i32
  %976 = icmp ne i32 %975, 0
  br label %977

977:                                              ; preds = %955, %940
  %978 = phi i1 [ true, %940 ], [ %976, %955 ]
  %979 = zext i1 %978 to i32
  %980 = call i32 @safe_rshift_func_int32_t_s_u(i32 noundef %979, i32 noundef 11)
  %981 = trunc i32 %980 to i16
  %982 = load i32, ptr @g_201, align 4
  %983 = call zeroext i16 @safe_lshift_func_uint16_t_u_s(i16 noundef zeroext %981, i32 noundef %982)
  %984 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %983, i16 noundef zeroext 10725)
  %985 = zext i16 %984 to i32
  %986 = and i32 %947, %985
  store i32 %986, ptr @g_31, align 4
  %987 = load i16, ptr @g_85, align 2
  %988 = sext i16 %987 to i32
  store i32 %988, ptr %2, align 4
  br label %2744

989:                                              ; preds = %913
  store i8 53, ptr %54, align 1
  %990 = load i32, ptr %3, align 4
  %991 = trunc i32 %990 to i16
  %992 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %991, i16 noundef signext 5)
  %993 = sext i16 %992 to i32
  %994 = load i32, ptr @g_31, align 4
  %995 = load i32, ptr %9, align 4
  %996 = xor i32 %993, %995
  %997 = trunc i32 %996 to i16
  %998 = load i16, ptr @g_2, align 2
  %999 = zext i16 %998 to i64
  %1000 = load i64, ptr @g_288, align 8
  %1001 = xor i64 %1000, %999
  store i64 %1001, ptr @g_288, align 8
  %1002 = load i8, ptr %54, align 1
  %1003 = add i8 %1002, 1
  store i8 %1003, ptr %54, align 1
  %1004 = load volatile i8, ptr @g_98, align 1
  %1005 = sext i8 %1004 to i32
  %1006 = load i32, ptr %3, align 4
  %1007 = trunc i32 %1006 to i16
  %1008 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext -12332, i16 noundef zeroext %1007)
  %1009 = zext i16 %1008 to i32
  %1010 = icmp sgt i32 %1005, %1009
  %1011 = zext i1 %1010 to i32
  %1012 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %1011, i32 noundef -2)
  %1013 = xor i32 %1012, -1
  %1014 = zext i32 %1013 to i64
  %1015 = icmp slt i64 %1001, %1014
  %1016 = zext i1 %1015 to i32
  %1017 = sext i32 %1016 to i64
  %1018 = icmp sle i64 103763187, %1017
  %1019 = zext i1 %1018 to i32
  %1020 = sext i32 %1019 to i64
  %1021 = icmp sgt i64 %1020, 46458
  %1022 = zext i1 %1021 to i32
  %1023 = sext i32 %1022 to i64
  %1024 = icmp eq i64 9094300091376410699, %1023
  %1025 = zext i1 %1024 to i32
  %1026 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %1025, i32 noundef 8)
  %1027 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %997, i16 noundef signext -28588)
  %1028 = sext i16 %1027 to i32
  store volatile i32 %1028, ptr @g_101, align 4
  br label %1029

1029:                                             ; preds = %989
  store i64 -8, ptr @g_28, align 8
  br label %1030

1030:                                             ; preds = %1346, %1029
  %1031 = load i64, ptr @g_28, align 8
  %1032 = icmp sgt i64 %1031, -22
  br i1 %1032, label %1033, label %1351

1033:                                             ; preds = %1030
  store i32 1, ptr %55, align 4
  store i32 1, ptr %56, align 4
  store i32 -2022403453, ptr %57, align 4
  store i32 -904838378, ptr %58, align 4
  %1034 = load i16, ptr @g_299, align 2
  %1035 = sext i16 %1034 to i32
  %1036 = load i32, ptr %3, align 4
  %1037 = zext i32 %1036 to i64
  %1038 = call i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %1037, i32 noundef 46)
  %1039 = trunc i64 %1038 to i32
  %1040 = call i32 @safe_div_func_int32_t_s_s(i32 noundef %1039, i32 noundef -1)
  %1041 = load i16, ptr %10, align 2
  %1042 = zext i16 %1041 to i32
  %1043 = load i32, ptr %3, align 4
  %1044 = load i64, ptr @g_28, align 8
  %1045 = icmp slt i64 %1044, 7
  %1046 = zext i1 %1045 to i32
  %1047 = and i32 %1042, %1046
  %1048 = icmp ne i32 %1047, 0
  br i1 %1048, label %1059, label %1049

1049:                                             ; preds = %1033
  %1050 = load i64, ptr @g_288, align 8
  %1051 = icmp sge i64 %1050, 9
  %1052 = zext i1 %1051 to i32
  %1053 = sext i32 %1052 to i64
  %1054 = load i32, ptr %3, align 4
  %1055 = zext i32 %1054 to i64
  %1056 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %1053, i64 noundef %1055)
  %1057 = xor i64 %1056, -1
  %1058 = icmp ne i64 %1057, 0
  br i1 %1058, label %1059, label %1060

1059:                                             ; preds = %1049, %1033
  br label %1060

1060:                                             ; preds = %1059, %1049
  %1061 = phi i1 [ false, %1049 ], [ true, %1059 ]
  %1062 = zext i1 %1061 to i32
  %1063 = sext i32 %1062 to i64
  %1064 = icmp uge i64 %1063, 0
  %1065 = zext i1 %1064 to i32
  %1066 = trunc i32 %1065 to i16
  %1067 = load i64, ptr %48, align 8
  %1068 = trunc i64 %1067 to i32
  %1069 = call signext i16 @safe_rshift_func_int16_t_s_s(i16 noundef signext %1066, i32 noundef %1068)
  %1070 = sext i16 %1069 to i32
  %1071 = icmp slt i32 %1040, %1070
  %1072 = zext i1 %1071 to i32
  %1073 = icmp sge i32 %1035, %1072
  br i1 %1073, label %1074, label %1273

1074:                                             ; preds = %1060
  store i64 -5469160012430643152, ptr %59, align 8
  store i32 7956664, ptr %60, align 4
  %1075 = load i32, ptr %23, align 4
  %1076 = load i32, ptr @g_31, align 4
  %1077 = trunc i32 %1076 to i8
  %1078 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %1077, i32 noundef 5)
  %1079 = sext i8 %1078 to i16
  %1080 = call zeroext i16 @safe_rshift_func_uint16_t_u_u(i16 noundef zeroext %1079, i32 noundef 12)
  %1081 = zext i16 %1080 to i32
  %1082 = load i32, ptr %3, align 4
  %1083 = load i32, ptr %24, align 4
  %1084 = icmp ne i32 %1083, 0
  br i1 %1084, label %1150, label %1085

1085:                                             ; preds = %1074
  %1086 = load i8, ptr @g_15, align 1
  %1087 = zext i8 %1086 to i32
  %1088 = load i64, ptr %59, align 8
  %1089 = load volatile i32, ptr @g_101, align 4
  %1090 = load i16, ptr @g_299, align 2
  %1091 = sext i16 %1090 to i32
  %1092 = icmp sle i32 %1089, %1091
  %1093 = zext i1 %1092 to i32
  %1094 = load i64, ptr %48, align 8
  %1095 = icmp ult i64 %1094, 2898580648
  %1096 = zext i1 %1095 to i32
  %1097 = load i32, ptr %3, align 4
  %1098 = and i32 %1096, %1097
  %1099 = load i32, ptr %3, align 4
  %1100 = icmp ult i32 %1098, %1099
  %1101 = zext i1 %1100 to i32
  %1102 = sext i32 %1101 to i64
  %1103 = icmp sge i64 %1102, 0
  %1104 = zext i1 %1103 to i32
  %1105 = trunc i32 %1104 to i16
  %1106 = load i32, ptr @g_201, align 4
  %1107 = trunc i32 %1106 to i16
  %1108 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %1105, i16 noundef signext %1107)
  %1109 = sext i16 %1108 to i64
  %1110 = load i32, ptr %55, align 4
  %1111 = zext i32 %1110 to i64
  %1112 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %1109, i64 noundef %1111)
  %1113 = trunc i64 %1112 to i32
  %1114 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef %1113, i32 noundef 23)
  %1115 = call i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %1088, i32 noundef %1114)
  %1116 = xor i64 %1115, 4
  %1117 = call i64 @safe_unary_minus_func_int64_t_s(i64 noundef %1116)
  %1118 = icmp ne i64 %1117, 0
  br i1 %1118, label %1119, label %1122

1119:                                             ; preds = %1085
  %1120 = load i32, ptr %3, align 4
  %1121 = icmp ne i32 %1120, 0
  br label %1122

1122:                                             ; preds = %1119, %1085
  %1123 = phi i1 [ false, %1085 ], [ %1121, %1119 ]
  %1124 = zext i1 %1123 to i32
  %1125 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %1087, i32 noundef %1124)
  %1126 = trunc i32 %1125 to i8
  %1127 = load i64, ptr %51, align 8
  %1128 = trunc i64 %1127 to i8
  %1129 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1126, i8 noundef signext %1128)
  %1130 = sext i8 %1129 to i64
  %1131 = xor i64 7191, %1130
  %1132 = trunc i64 %1131 to i32
  %1133 = load i64, ptr %48, align 8
  %1134 = trunc i64 %1133 to i32
  %1135 = call i32 @safe_mod_func_uint32_t_u_u(i32 noundef %1132, i32 noundef %1134)
  %1136 = zext i32 %1135 to i64
  %1137 = call i64 @safe_sub_func_int64_t_s_s(i64 noundef %1136, i64 noundef -3)
  %1138 = icmp ne i64 %1137, 0
  br i1 %1138, label %1142, label %1139

1139:                                             ; preds = %1122
  %1140 = load i32, ptr %3, align 4
  %1141 = icmp ne i32 %1140, 0
  br label %1142

1142:                                             ; preds = %1139, %1122
  %1143 = phi i1 [ true, %1122 ], [ %1141, %1139 ]
  %1144 = zext i1 %1143 to i32
  %1145 = sext i32 %1144 to i64
  %1146 = load i16, ptr @g_2, align 2
  %1147 = zext i16 %1146 to i64
  %1148 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %1145, i64 noundef %1147)
  %1149 = icmp eq i64 %1148, 6
  br label %1150

1150:                                             ; preds = %1142, %1074
  %1151 = phi i1 [ true, %1074 ], [ %1149, %1142 ]
  %1152 = zext i1 %1151 to i32
  %1153 = load i32, ptr %3, align 4
  %1154 = icmp ule i32 %1152, %1153
  %1155 = zext i1 %1154 to i32
  %1156 = sext i32 %1155 to i64
  %1157 = icmp eq i64 %1156, 1
  %1158 = zext i1 %1157 to i32
  %1159 = load i32, ptr %3, align 4
  %1160 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %1158, i32 noundef %1159)
  %1161 = load i32, ptr @g_201, align 4
  %1162 = icmp uge i32 %1160, %1161
  %1163 = zext i1 %1162 to i32
  %1164 = sext i32 %1163 to i64
  %1165 = icmp ugt i64 %1164, -3
  %1166 = zext i1 %1165 to i32
  %1167 = trunc i32 %1166 to i16
  %1168 = call zeroext i16 @safe_rshift_func_uint16_t_u_s(i16 noundef zeroext %1167, i32 noundef 7)
  %1169 = zext i16 %1168 to i32
  %1170 = load i16, ptr @g_105, align 2
  %1171 = zext i16 %1170 to i32
  %1172 = icmp sgt i32 %1169, %1171
  %1173 = zext i1 %1172 to i32
  %1174 = load i8, ptr @g_99, align 1
  %1175 = sext i8 %1174 to i32
  %1176 = icmp ne i32 %1173, %1175
  %1177 = zext i1 %1176 to i32
  %1178 = load i64, ptr %59, align 8
  %1179 = trunc i64 %1178 to i32
  %1180 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %1177, i32 noundef %1179)
  %1181 = load i32, ptr %3, align 4
  %1182 = zext i32 %1181 to i64
  %1183 = icmp slt i64 %1182, 114
  %1184 = zext i1 %1183 to i32
  %1185 = load i16, ptr @g_299, align 2
  %1186 = sext i16 %1185 to i32
  %1187 = icmp slt i32 %1184, %1186
  br i1 %1187, label %1191, label %1188

1188:                                             ; preds = %1150
  %1189 = load i32, ptr %3, align 4
  %1190 = icmp ne i32 %1189, 0
  br label %1191

1191:                                             ; preds = %1188, %1150
  %1192 = phi i1 [ true, %1150 ], [ %1190, %1188 ]
  %1193 = zext i1 %1192 to i32
  %1194 = load i32, ptr %3, align 4
  %1195 = icmp uge i32 %1193, %1194
  %1196 = zext i1 %1195 to i32
  %1197 = icmp ne i32 %1081, %1196
  %1198 = zext i1 %1197 to i32
  %1199 = load i32, ptr @g_201, align 4
  %1200 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %1198, i32 noundef %1199)
  %1201 = icmp ugt i32 %1075, %1200
  %1202 = zext i1 %1201 to i32
  store i32 %1202, ptr @g_31, align 4
  %1203 = load volatile i32, ptr @g_101, align 4
  %1204 = sext i32 %1203 to i64
  %1205 = call i64 @safe_div_func_int64_t_s_s(i64 noundef -4, i64 noundef %1204)
  store i64 8237982607372853304, ptr @g_288, align 8
  %1206 = load i32, ptr %3, align 4
  %1207 = trunc i32 %1206 to i16
  %1208 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext 248, i16 noundef signext %1207)
  %1209 = sext i16 %1208 to i64
  %1210 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef 8237982607372853304, i64 noundef %1209)
  %1211 = load i32, ptr %3, align 4
  %1212 = trunc i32 %1211 to i8
  %1213 = load i8, ptr @g_99, align 1
  %1214 = sext i8 %1213 to i32
  %1215 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %1214, i32 noundef -2092150008)
  %1216 = trunc i32 %1215 to i8
  %1217 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %1212, i8 noundef signext %1216)
  %1218 = sext i8 %1217 to i64
  %1219 = icmp sge i64 %1210, %1218
  %1220 = zext i1 %1219 to i32
  %1221 = trunc i32 %1220 to i8
  %1222 = load i16, ptr @g_2, align 2
  %1223 = zext i16 %1222 to i32
  %1224 = load i8, ptr @g_15, align 1
  %1225 = zext i8 %1224 to i32
  %1226 = and i32 %1223, %1225
  %1227 = load i32, ptr %3, align 4
  %1228 = icmp uge i32 %1226, %1227
  %1229 = zext i1 %1228 to i32
  %1230 = load i32, ptr %7, align 4
  %1231 = icmp sgt i32 %1229, %1230
  %1232 = zext i1 %1231 to i32
  %1233 = load i32, ptr %56, align 4
  %1234 = and i32 %1233, %1232
  store i32 %1234, ptr %56, align 4
  %1235 = trunc i32 %1234 to i8
  %1236 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %1221, i8 noundef zeroext %1235)
  %1237 = zext i8 %1236 to i32
  store i32 %1237, ptr %57, align 4
  %1238 = trunc i32 %1237 to i16
  store i16 %1238, ptr @g_85, align 2
  %1239 = sext i16 %1238 to i32
  %1240 = load i32, ptr %3, align 4
  %1241 = icmp ult i32 %1239, %1240
  %1242 = zext i1 %1241 to i32
  %1243 = trunc i32 %1242 to i8
  %1244 = load i32, ptr %58, align 4
  %1245 = trunc i32 %1244 to i8
  %1246 = call signext i8 @safe_mod_func_int8_t_s_s(i8 noundef signext %1243, i8 noundef signext %1245)
  %1247 = sext i8 %1246 to i32
  %1248 = load i32, ptr %3, align 4
  %1249 = icmp ugt i32 %1247, %1248
  br i1 %1249, label %1250, label %1253

1250:                                             ; preds = %1191
  %1251 = load i32, ptr @g_3, align 4
  %1252 = icmp ne i32 %1251, 0
  br label %1253

1253:                                             ; preds = %1250, %1191
  %1254 = phi i1 [ false, %1191 ], [ %1252, %1250 ]
  %1255 = zext i1 %1254 to i32
  %1256 = load i32, ptr @g_201, align 4
  %1257 = icmp ugt i32 %1255, %1256
  %1258 = zext i1 %1257 to i32
  store i32 %1258, ptr %60, align 4
  %1259 = load i32, ptr %3, align 4
  %1260 = icmp ne i32 %1259, 0
  br i1 %1260, label %1265, label %1261

1261:                                             ; preds = %1253
  %1262 = load volatile i32, ptr @g_101, align 4
  %1263 = call i32 @safe_rshift_func_uint32_t_u_s(i32 noundef %1262, i32 noundef 23)
  %1264 = icmp ne i32 %1263, 0
  br label %1265

1265:                                             ; preds = %1261, %1253
  %1266 = phi i1 [ true, %1253 ], [ %1264, %1261 ]
  %1267 = zext i1 %1266 to i32
  %1268 = trunc i32 %1267 to i8
  store i8 %1268, ptr @g_15, align 1
  %1269 = call zeroext i8 @safe_lshift_func_uint8_t_u_u(i8 noundef zeroext %1268, i32 noundef 3)
  %1270 = zext i8 %1269 to i32
  store i32 %1270, ptr %52, align 4
  %1271 = load i16, ptr @g_373, align 2
  %1272 = add i16 %1271, 1
  store i16 %1272, ptr @g_373, align 2
  br label %1345

1273:                                             ; preds = %1060
  store i16 7, ptr %61, align 2
  %1274 = load i8, ptr @g_99, align 1
  %1275 = sext i8 %1274 to i64
  %1276 = load i32, ptr %3, align 4
  %1277 = load i16, ptr %61, align 2
  %1278 = trunc i16 %1277 to i8
  %1279 = load i16, ptr @g_299, align 2
  %1280 = load i32, ptr %3, align 4
  %1281 = load i32, ptr %3, align 4
  %1282 = trunc i32 %1281 to i8
  %1283 = call zeroext i8 @safe_unary_minus_func_uint8_t_u(i8 noundef zeroext %1282)
  %1284 = load i16, ptr @g_2, align 2
  %1285 = zext i16 %1284 to i32
  %1286 = load i16, ptr @g_373, align 2
  %1287 = zext i16 %1286 to i32
  %1288 = and i32 %1285, %1287
  %1289 = sext i32 %1288 to i64
  %1290 = icmp ne i64 %1289, 5
  %1291 = zext i1 %1290 to i32
  %1292 = sext i32 %1291 to i64
  %1293 = icmp ult i64 0, %1292
  %1294 = zext i1 %1293 to i32
  %1295 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef %1280, i32 noundef %1294)
  %1296 = load i16, ptr @g_299, align 2
  %1297 = sext i16 %1296 to i32
  %1298 = xor i32 %1295, %1297
  %1299 = load volatile i8, ptr @g_98, align 1
  %1300 = sext i8 %1299 to i32
  %1301 = icmp sle i32 %1298, %1300
  %1302 = zext i1 %1301 to i32
  %1303 = load i32, ptr %56, align 4
  %1304 = xor i32 %1303, %1302
  store i32 %1304, ptr %56, align 4
  %1305 = trunc i32 %1304 to i8
  %1306 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %1278, i8 noundef zeroext %1305)
  %1307 = zext i8 %1306 to i32
  %1308 = xor i32 %1276, %1307
  %1309 = icmp ne i32 %1308, 0
  br i1 %1309, label %1310, label %1311

1310:                                             ; preds = %1273
  br label %1311

1311:                                             ; preds = %1310, %1273
  %1312 = phi i1 [ false, %1273 ], [ true, %1310 ]
  %1313 = zext i1 %1312 to i32
  %1314 = trunc i32 %1313 to i8
  %1315 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %1314, i32 noundef 0)
  %1316 = load i64, ptr @g_288, align 8
  %1317 = xor i64 %1316, 1424012981
  %1318 = load i32, ptr %3, align 4
  %1319 = call i64 @safe_rshift_func_uint64_t_u_u(i64 noundef %1317, i32 noundef %1318)
  %1320 = icmp uge i64 %1275, %1319
  %1321 = zext i1 %1320 to i32
  %1322 = trunc i32 %1321 to i16
  %1323 = load i16, ptr %61, align 2
  %1324 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %1322, i16 noundef zeroext %1323)
  %1325 = zext i16 %1324 to i64
  %1326 = load i64, ptr @g_28, align 8
  %1327 = trunc i64 %1326 to i32
  %1328 = call i64 @safe_rshift_func_int64_t_s_u(i64 noundef %1325, i32 noundef %1327)
  %1329 = icmp ne i64 %1328, 0
  br i1 %1329, label %1331, label %1330

1330:                                             ; preds = %1311
  br label %1331

1331:                                             ; preds = %1330, %1311
  %1332 = phi i1 [ true, %1311 ], [ true, %1330 ]
  %1333 = zext i1 %1332 to i32
  %1334 = sext i32 %1333 to i64
  %1335 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef %1334, i32 noundef 0)
  %1336 = trunc i64 %1335 to i32
  store i32 %1336, ptr %52, align 4
  %1337 = trunc i32 %1336 to i16
  %1338 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %1337, i16 noundef zeroext 8)
  %1339 = load i32, ptr %55, align 4
  %1340 = zext i32 %1339 to i64
  %1341 = icmp ugt i64 -5349400207186156071, %1340
  %1342 = zext i1 %1341 to i32
  %1343 = load i32, ptr %50, align 4
  %1344 = xor i32 %1342, %1343
  store i32 %1344, ptr %49, align 4
  br label %1345

1345:                                             ; preds = %1331, %1265
  br label %1346

1346:                                             ; preds = %1345
  %1347 = load i64, ptr @g_28, align 8
  %1348 = trunc i64 %1347 to i16
  %1349 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %1348, i16 noundef zeroext 4)
  %1350 = zext i16 %1349 to i64
  store i64 %1350, ptr @g_28, align 8
  br label %1030, !llvm.loop !12

1351:                                             ; preds = %1030
  br label %1361

1352:                                             ; preds = %848
  %1353 = load i64, ptr %48, align 8
  %1354 = icmp ne i64 %1353, 0
  br i1 %1354, label %1355, label %1356

1355:                                             ; preds = %1352
  br label %813

1356:                                             ; preds = %1352
  %1357 = load i32, ptr %24, align 4
  %1358 = icmp ne i32 %1357, 0
  br i1 %1358, label %1359, label %1360

1359:                                             ; preds = %1356
  br label %848

1360:                                             ; preds = %1356
  br label %1361

1361:                                             ; preds = %1360, %1351
  %1362 = load i8, ptr @g_15, align 1
  %1363 = zext i8 %1362 to i32
  store i32 %1363, ptr %2, align 4
  br label %2744

1364:                                             ; preds = %807
  br label %1365

1365:                                             ; preds = %1364
  %1366 = load i32, ptr %3, align 4
  %1367 = load i32, ptr %9, align 4
  %1368 = and i32 %1367, %1366
  store i32 %1368, ptr %9, align 4
  store i32 %1368, ptr %11, align 4
  %1369 = load i16, ptr %12, align 2
  %1370 = zext i16 %1369 to i32
  store i32 %1370, ptr %8, align 4
  %1371 = icmp eq i32 %1368, %1370
  %1372 = zext i1 %1371 to i32
  %1373 = load i32, ptr %3, align 4
  %1374 = load i32, ptr %3, align 4
  %1375 = icmp ne i32 %1374, 0
  br i1 %1375, label %1376, label %1420

1376:                                             ; preds = %1365
  store i32 0, ptr %6, align 4
  %1377 = call zeroext i8 @safe_unary_minus_func_uint8_t_u(i8 noundef zeroext 0)
  %1378 = zext i8 %1377 to i64
  %1379 = call i64 @safe_lshift_func_uint64_t_u_u(i64 noundef %1378, i32 noundef 58)
  %1380 = load i32, ptr @g_31, align 4
  %1381 = sext i32 %1380 to i64
  %1382 = load i32, ptr %13, align 4
  %1383 = sext i32 %1382 to i64
  %1384 = and i64 %1383, -1
  %1385 = trunc i64 %1384 to i32
  store i32 %1385, ptr %13, align 4
  %1386 = trunc i32 %1385 to i16
  %1387 = call signext i16 @safe_lshift_func_int16_t_s_s(i16 noundef signext %1386, i32 noundef 11)
  %1388 = sext i16 %1387 to i64
  %1389 = load i8, ptr @g_15, align 1
  %1390 = zext i8 %1389 to i64
  %1391 = icmp ne i64 %1390, 42207
  %1392 = zext i1 %1391 to i32
  %1393 = sext i32 %1392 to i64
  %1394 = icmp sle i64 %1393, 3046473241
  %1395 = zext i1 %1394 to i32
  %1396 = trunc i32 %1395 to i16
  %1397 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %1396, i16 noundef zeroext -10)
  %1398 = load i16, ptr %12, align 2
  %1399 = zext i16 %1398 to i64
  %1400 = or i64 %1399, 1
  %1401 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %1388, i64 noundef %1400)
  %1402 = icmp sge i64 %1401, 229683847
  %1403 = zext i1 %1402 to i32
  %1404 = sext i32 %1403 to i64
  %1405 = icmp ult i64 %1404, -5
  %1406 = zext i1 %1405 to i32
  %1407 = sext i32 %1406 to i64
  %1408 = xor i64 %1407, 5
  %1409 = icmp sge i64 %1381, %1408
  %1410 = zext i1 %1409 to i32
  %1411 = sext i32 %1410 to i64
  %1412 = icmp eq i64 %1411, 0
  %1413 = zext i1 %1412 to i32
  %1414 = sext i32 %1413 to i64
  %1415 = icmp slt i64 %1414, -1
  %1416 = zext i1 %1415 to i32
  %1417 = sext i32 %1416 to i64
  %1418 = icmp ugt i64 %1379, %1417
  %1419 = zext i1 %1418 to i32
  store i32 %1419, ptr %14, align 4
  br label %1420

1420:                                             ; preds = %1376, %1365
  %1421 = phi i1 [ false, %1365 ], [ %1418, %1376 ]
  %1422 = zext i1 %1421 to i32
  %1423 = sext i32 %1422 to i64
  %1424 = load i64, ptr @g_288, align 8
  %1425 = icmp sle i64 %1423, %1424
  %1426 = zext i1 %1425 to i32
  %1427 = load i16, ptr %12, align 2
  %1428 = zext i16 %1427 to i32
  %1429 = icmp eq i32 %1426, %1428
  %1430 = zext i1 %1429 to i32
  %1431 = trunc i32 %1430 to i8
  %1432 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1431, i8 noundef signext 0)
  %1433 = sext i8 %1432 to i32
  %1434 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %1433, i32 noundef -5)
  %1435 = icmp ult i32 %1373, %1434
  %1436 = zext i1 %1435 to i32
  %1437 = load volatile i16, ptr @g_420, align 2
  %1438 = sext i16 %1437 to i32
  %1439 = icmp eq i32 %1436, %1438
  %1440 = zext i1 %1439 to i32
  %1441 = sext i32 %1440 to i64
  %1442 = call i64 @safe_sub_func_int64_t_s_s(i64 noundef 2712140025597468278, i64 noundef %1441)
  %1443 = load i32, ptr %15, align 4
  %1444 = sext i32 %1443 to i64
  %1445 = or i64 %1444, %1442
  %1446 = trunc i64 %1445 to i32
  store i32 %1446, ptr %15, align 4
  %1447 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %1372, i32 noundef %1446)
  %1448 = icmp ne i32 %1447, 0
  br i1 %1448, label %1452, label %1449

1449:                                             ; preds = %1420
  %1450 = load i32, ptr %3, align 4
  %1451 = icmp ne i32 %1450, 0
  br label %1452

1452:                                             ; preds = %1449, %1420
  %1453 = phi i1 [ true, %1420 ], [ %1451, %1449 ]
  %1454 = zext i1 %1453 to i32
  %1455 = trunc i32 %1454 to i16
  %1456 = load i32, ptr %3, align 4
  %1457 = trunc i32 %1456 to i16
  %1458 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %1455, i16 noundef signext %1457)
  %1459 = icmp ne i16 %1458, 0
  %1460 = xor i1 %1459, true
  %1461 = zext i1 %1460 to i32
  %1462 = load i32, ptr %3, align 4
  %1463 = icmp ule i32 %1461, %1462
  br i1 %1463, label %1464, label %2706

1464:                                             ; preds = %1452
  store i16 14015, ptr %62, align 2
  store i32 872180418, ptr %63, align 4
  store i32 2, ptr %64, align 4
  store i32 -1, ptr %65, align 4
  store i32 -9, ptr %66, align 4
  %1465 = load i64, ptr @g_288, align 8
  %1466 = and i64 %1465, 6746920994926704297
  store i64 %1466, ptr @g_288, align 8
  %1467 = icmp ne i64 %1466, 0
  br i1 %1467, label %1468, label %2157

1468:                                             ; preds = %1464
  %1469 = load i16, ptr @g_85, align 2
  %1470 = load i32, ptr %3, align 4
  %1471 = load i16, ptr %5, align 2
  %1472 = sext i16 %1471 to i64
  %1473 = load i32, ptr %3, align 4
  %1474 = load i32, ptr %3, align 4
  %1475 = load i32, ptr %8, align 4
  %1476 = icmp eq i32 %1474, %1475
  %1477 = zext i1 %1476 to i32
  %1478 = load i32, ptr %7, align 4
  %1479 = icmp slt i32 %1477, %1478
  %1480 = zext i1 %1479 to i32
  %1481 = load i16, ptr %62, align 2
  %1482 = zext i16 %1481 to i32
  %1483 = or i32 %1480, %1482
  %1484 = sext i32 %1483 to i64
  %1485 = load i32, ptr %3, align 4
  %1486 = zext i32 %1485 to i64
  %1487 = call i64 @safe_add_func_int64_t_s_s(i64 noundef %1484, i64 noundef %1486)
  %1488 = trunc i64 %1487 to i8
  %1489 = load i16, ptr %62, align 2
  %1490 = trunc i16 %1489 to i8
  %1491 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1488, i8 noundef signext %1490)
  %1492 = sext i8 %1491 to i32
  store i32 %1492, ptr %9, align 4
  %1493 = sext i32 %1492 to i64
  %1494 = icmp sgt i64 %1493, 0
  %1495 = zext i1 %1494 to i32
  %1496 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef %1495, i32 noundef 23)
  %1497 = load i16, ptr %62, align 2
  %1498 = zext i16 %1497 to i32
  %1499 = icmp uge i32 %1496, %1498
  %1500 = zext i1 %1499 to i32
  %1501 = sext i32 %1500 to i64
  %1502 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef %1472, i64 noundef %1501)
  %1503 = load i16, ptr @g_2, align 2
  %1504 = zext i16 %1503 to i64
  %1505 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %1502, i64 noundef %1504)
  %1506 = load i16, ptr @g_373, align 2
  %1507 = zext i16 %1506 to i64
  %1508 = icmp uge i64 %1505, %1507
  %1509 = zext i1 %1508 to i32
  %1510 = load i16, ptr %62, align 2
  %1511 = zext i16 %1510 to i32
  %1512 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %1509, i32 noundef %1511)
  %1513 = icmp ult i32 %1470, %1512
  %1514 = zext i1 %1513 to i32
  %1515 = sext i32 %1514 to i64
  %1516 = xor i64 %1515, 0
  %1517 = load i32, ptr %3, align 4
  %1518 = zext i32 %1517 to i64
  %1519 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %1516, i64 noundef %1518)
  %1520 = load i32, ptr %3, align 4
  %1521 = zext i32 %1520 to i64
  %1522 = icmp sge i64 %1521, 49259
  %1523 = zext i1 %1522 to i32
  %1524 = load i16, ptr %10, align 2
  %1525 = zext i16 %1524 to i32
  %1526 = icmp sgt i32 %1523, %1525
  %1527 = zext i1 %1526 to i32
  %1528 = load i32, ptr %3, align 4
  %1529 = icmp eq i32 %1527, %1528
  %1530 = zext i1 %1529 to i32
  %1531 = trunc i32 %1530 to i8
  %1532 = load i16, ptr @g_373, align 2
  %1533 = trunc i16 %1532 to i8
  %1534 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext %1531, i8 noundef zeroext %1533)
  %1535 = zext i8 %1534 to i64
  %1536 = or i64 2068076643, %1535
  %1537 = load i32, ptr %9, align 4
  %1538 = call i64 @safe_unary_minus_func_int64_t_s(i64 noundef 0)
  %1539 = trunc i64 %1538 to i8
  store i8 %1539, ptr @g_15, align 1
  %1540 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %1539, i8 noundef zeroext 4)
  %1541 = zext i8 %1540 to i64
  %1542 = icmp ugt i64 %1541, 1
  %1543 = zext i1 %1542 to i32
  %1544 = sext i32 %1543 to i64
  %1545 = icmp eq i64 %1544, 277426993
  br i1 %1545, label %1546, label %2157

1546:                                             ; preds = %1468
  store i64 5, ptr %67, align 8
  store i8 -9, ptr %68, align 1
  store i32 655104412, ptr %69, align 4
  store i32 1428023989, ptr %70, align 4
  store i32 0, ptr %71, align 4
  br label %1547

1547:                                             ; preds = %1880, %1546
  store i16 -17, ptr @g_105, align 2
  br label %1548

1548:                                             ; preds = %1889, %1547
  %1549 = load i16, ptr @g_105, align 2
  %1550 = zext i16 %1549 to i32
  %1551 = icmp ne i32 %1550, 59
  br i1 %1551, label %1552, label %1894

1552:                                             ; preds = %1548
  store i32 410561109, ptr %72, align 4
  store i64 8320416022886126336, ptr %73, align 8
  store i32 -3, ptr %74, align 4
  store i32 -1129580499, ptr %75, align 4
  store i32 -2002779883, ptr %76, align 4
  store i16 11913, ptr %77, align 2
  %1553 = load volatile i32, ptr @g_101, align 4
  %1554 = xor i32 %1553, -1
  %1555 = call zeroext i8 @safe_unary_minus_func_uint8_t_u(i8 noundef zeroext 1)
  %1556 = zext i8 %1555 to i32
  %1557 = load i16, ptr %62, align 2
  %1558 = zext i16 %1557 to i32
  %1559 = load i16, ptr %62, align 2
  %1560 = load i32, ptr %72, align 4
  %1561 = load i32, ptr @g_201, align 4
  %1562 = icmp uge i32 %1560, %1561
  %1563 = zext i1 %1562 to i32
  %1564 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %1563, i32 noundef 28)
  %1565 = load i32, ptr %3, align 4
  %1566 = load i32, ptr %3, align 4
  %1567 = zext i32 %1566 to i64
  %1568 = xor i64 -8418082726640347303, %1567
  %1569 = load i32, ptr @g_3, align 4
  %1570 = icmp ne i32 %1569, 0
  br i1 %1570, label %1572, label %1571

1571:                                             ; preds = %1552
  br label %1572

1572:                                             ; preds = %1571, %1552
  %1573 = phi i1 [ true, %1552 ], [ true, %1571 ]
  %1574 = zext i1 %1573 to i32
  %1575 = icmp ugt i32 %1564, %1574
  %1576 = zext i1 %1575 to i32
  %1577 = sext i32 %1576 to i64
  %1578 = icmp ne i64 %1577, -3629254192209171570
  %1579 = zext i1 %1578 to i32
  %1580 = load i32, ptr @g_201, align 4
  %1581 = icmp uge i32 %1558, %1580
  %1582 = zext i1 %1581 to i32
  %1583 = load i32, ptr %72, align 4
  %1584 = zext i32 %1583 to i64
  %1585 = icmp eq i64 89, %1584
  %1586 = zext i1 %1585 to i32
  %1587 = icmp sle i32 %1556, %1586
  %1588 = zext i1 %1587 to i32
  %1589 = sext i32 %1588 to i64
  %1590 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %1589, i64 noundef 571676346285016111)
  %1591 = trunc i64 %1590 to i8
  store i8 %1591, ptr @g_15, align 1
  %1592 = zext i8 %1591 to i32
  %1593 = load i8, ptr @g_99, align 1
  %1594 = sext i8 %1593 to i32
  %1595 = icmp sge i32 %1592, %1594
  %1596 = zext i1 %1595 to i32
  %1597 = trunc i32 %1596 to i8
  %1598 = load i16, ptr %62, align 2
  %1599 = zext i16 %1598 to i32
  %1600 = call zeroext i8 @safe_rshift_func_uint8_t_u_s(i8 noundef zeroext %1597, i32 noundef %1599)
  %1601 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext 4, i8 noundef signext %1600)
  %1602 = sext i8 %1601 to i64
  %1603 = load i64, ptr @g_288, align 8
  %1604 = icmp slt i64 %1602, %1603
  %1605 = zext i1 %1604 to i32
  %1606 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %1554, i32 noundef %1605)
  %1607 = trunc i32 %1606 to i8
  %1608 = load i64, ptr %67, align 8
  %1609 = trunc i64 %1608 to i8
  %1610 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %1607, i8 noundef signext %1609)
  %1611 = sext i8 %1610 to i32
  %1612 = load i32, ptr %3, align 4
  %1613 = icmp ugt i32 %1611, %1612
  %1614 = zext i1 %1613 to i32
  %1615 = trunc i32 %1614 to i8
  %1616 = load i16, ptr @g_373, align 2
  %1617 = trunc i16 %1616 to i8
  %1618 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %1615, i8 noundef zeroext %1617)
  %1619 = icmp ne i8 %1618, 0
  br i1 %1619, label %1620, label %1882

1620:                                             ; preds = %1572
  store i16 -28743, ptr %78, align 2
  store i32 -1851262969, ptr %79, align 4
  store i32 363157177, ptr %80, align 4
  store i8 0, ptr %81, align 1
  %1621 = load i32, ptr %3, align 4
  %1622 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %1621, i32 noundef -1781328269)
  %1623 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %1622, i32 noundef 24)
  %1624 = icmp ne i32 %1623, 0
  br i1 %1624, label %1698, label %1625

1625:                                             ; preds = %1620
  %1626 = load i64, ptr %67, align 8
  %1627 = icmp ne i64 %1626, 0
  br i1 %1627, label %1682, label %1628

1628:                                             ; preds = %1625
  %1629 = call zeroext i8 @safe_rshift_func_uint8_t_u_u(i8 noundef zeroext 12, i32 noundef 2)
  %1630 = call signext i8 @safe_rshift_func_int8_t_s_s(i8 noundef signext %1629, i32 noundef 0)
  %1631 = sext i8 %1630 to i64
  %1632 = and i64 %1631, 371377135
  %1633 = trunc i64 %1632 to i8
  %1634 = call zeroext i16 @safe_lshift_func_uint16_t_u_u(i16 noundef zeroext 8669, i32 noundef 13)
  %1635 = trunc i16 %1634 to i8
  %1636 = load i8, ptr @g_15, align 1
  %1637 = add i8 %1636, 1
  store i8 %1637, ptr @g_15, align 1
  %1638 = zext i8 %1636 to i64
  %1639 = load i64, ptr %73, align 8
  %1640 = icmp ugt i64 %1638, %1639
  %1641 = zext i1 %1640 to i32
  %1642 = load i32, ptr @g_508, align 4
  %1643 = add i32 %1642, 1
  store i32 %1643, ptr @g_508, align 4
  %1644 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %1641, i32 noundef %1642)
  %1645 = trunc i32 %1644 to i8
  %1646 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %1635, i8 noundef signext %1645)
  %1647 = load i32, ptr %74, align 4
  %1648 = sext i32 %1647 to i64
  %1649 = and i64 %1648, 5
  %1650 = load i16, ptr %62, align 2
  %1651 = zext i16 %1650 to i64
  %1652 = icmp sle i64 %1649, %1651
  %1653 = zext i1 %1652 to i32
  store i32 %1653, ptr %14, align 4
  %1654 = load i32, ptr @g_508, align 4
  %1655 = icmp ugt i32 %1653, %1654
  %1656 = zext i1 %1655 to i32
  store i32 %1656, ptr @g_508, align 4
  %1657 = load i16, ptr @g_85, align 2
  %1658 = sext i16 %1657 to i32
  %1659 = or i32 %1656, %1658
  %1660 = load i32, ptr %3, align 4
  %1661 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef %1659, i32 noundef %1660)
  %1662 = load i32, ptr %63, align 4
  %1663 = call i32 @safe_rshift_func_uint32_t_u_s(i32 noundef %1661, i32 noundef %1662)
  %1664 = load i32, ptr @g_31, align 4
  %1665 = or i32 %1663, %1664
  %1666 = call zeroext i8 @safe_rshift_func_uint8_t_u_s(i8 noundef zeroext %1633, i32 noundef %1665)
  %1667 = zext i8 %1666 to i32
  %1668 = load i64, ptr @g_500, align 8
  %1669 = trunc i64 %1668 to i32
  %1670 = call i32 @safe_mod_func_uint32_t_u_u(i32 noundef %1667, i32 noundef %1669)
  %1671 = trunc i32 %1670 to i8
  %1672 = load volatile i16, ptr @g_420, align 2
  %1673 = trunc i16 %1672 to i8
  %1674 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %1671, i8 noundef zeroext %1673)
  %1675 = zext i8 %1674 to i64
  %1676 = icmp uge i64 %1675, 1
  %1677 = zext i1 %1676 to i32
  %1678 = trunc i32 %1677 to i8
  %1679 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %1678, i8 noundef signext -114)
  %1680 = sext i8 %1679 to i32
  %1681 = icmp ne i32 %1680, 0
  br label %1682

1682:                                             ; preds = %1628, %1625
  %1683 = phi i1 [ true, %1625 ], [ %1681, %1628 ]
  %1684 = zext i1 %1683 to i32
  %1685 = call i32 @safe_rshift_func_int32_t_s_u(i32 noundef %1684, i32 noundef 1)
  %1686 = load i16, ptr @g_85, align 2
  %1687 = sext i16 %1686 to i32
  %1688 = and i32 %1685, %1687
  %1689 = sext i32 %1688 to i64
  %1690 = load i32, ptr %3, align 4
  %1691 = call i64 @safe_rshift_func_int64_t_s_u(i64 noundef %1689, i32 noundef %1690)
  %1692 = trunc i64 %1691 to i8
  %1693 = load i64, ptr @g_288, align 8
  %1694 = trunc i64 %1693 to i8
  %1695 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %1692, i8 noundef signext %1694)
  %1696 = sext i8 %1695 to i32
  %1697 = icmp ne i32 %1696, 0
  br label %1698

1698:                                             ; preds = %1682, %1620
  %1699 = phi i1 [ true, %1620 ], [ %1697, %1682 ]
  %1700 = zext i1 %1699 to i32
  %1701 = load i64, ptr @g_288, align 8
  %1702 = load i32, ptr %63, align 4
  %1703 = sext i32 %1702 to i64
  %1704 = icmp eq i64 %1701, %1703
  %1705 = zext i1 %1704 to i32
  %1706 = load i32, ptr %11, align 4
  %1707 = sext i32 %1706 to i64
  %1708 = load i64, ptr @g_500, align 8
  %1709 = icmp sge i64 %1707, %1708
  %1710 = zext i1 %1709 to i32
  %1711 = load i32, ptr %63, align 4
  %1712 = or i32 %1710, %1711
  %1713 = load i8, ptr %81, align 1
  %1714 = sext i8 %1713 to i32
  %1715 = and i32 %1714, %1712
  %1716 = trunc i32 %1715 to i8
  store i8 %1716, ptr %81, align 1
  %1717 = sext i8 %1716 to i32
  %1718 = icmp ne i32 %1717, 0
  br i1 %1718, label %1719, label %1722

1719:                                             ; preds = %1698
  %1720 = load i32, ptr %3, align 4
  %1721 = icmp ne i32 %1720, 0
  br label %1722

1722:                                             ; preds = %1719, %1698
  %1723 = phi i1 [ false, %1698 ], [ %1721, %1719 ]
  %1724 = zext i1 %1723 to i32
  %1725 = trunc i32 %1724 to i8
  store i8 %1725, ptr @g_99, align 1
  %1726 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext -98, i8 noundef signext %1725)
  %1727 = sext i8 %1726 to i64
  %1728 = icmp eq i64 %1727, 248
  %1729 = zext i1 %1728 to i32
  %1730 = sext i32 %1729 to i64
  %1731 = or i64 %1730, 1
  %1732 = trunc i64 %1731 to i8
  %1733 = call zeroext i8 @safe_rshift_func_uint8_t_u_u(i8 noundef zeroext %1732, i32 noundef 0)
  %1734 = zext i8 %1733 to i64
  %1735 = icmp ne i64 %1734, 219
  br i1 %1735, label %1736, label %1741

1736:                                             ; preds = %1722
  store i16 12150, ptr %82, align 2
  store i32 1, ptr %83, align 4
  store i32 -1, ptr %84, align 4
  %1737 = load volatile i8, ptr @g_520, align 1
  %1738 = add i8 %1737, 1
  store volatile i8 %1738, ptr @g_520, align 1
  %1739 = load i8, ptr @g_525, align 1
  %1740 = add i8 %1739, 1
  store i8 %1740, ptr @g_525, align 1
  br label %1877

1741:                                             ; preds = %1722
  store i64 -2, ptr %85, align 8
  store volatile i32 -253241713, ptr %86, align 4
  %1742 = load i32, ptr %8, align 4
  %1743 = icmp ne i32 %1742, 0
  br i1 %1743, label %1744, label %1745

1744:                                             ; preds = %1741
  br label %113

1745:                                             ; preds = %1741
  %1746 = load i64, ptr @g_500, align 8
  %1747 = trunc i64 %1746 to i16
  store i16 %1747, ptr %16, align 2
  %1748 = sext i16 %1747 to i64
  %1749 = load i64, ptr %85, align 8
  %1750 = load i8, ptr %81, align 1
  %1751 = sext i8 %1750 to i64
  %1752 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %1748, i64 noundef %1751)
  %1753 = load i32, ptr @g_31, align 4
  %1754 = sext i32 %1753 to i64
  %1755 = and i64 %1754, %1752
  %1756 = trunc i64 %1755 to i32
  store i32 %1756, ptr @g_31, align 4
  %1757 = load i32, ptr @g_508, align 4
  %1758 = load i32, ptr %76, align 4
  %1759 = xor i32 %1757, %1758
  %1760 = trunc i32 %1759 to i8
  %1761 = load i32, ptr %3, align 4
  store i32 %1761, ptr %69, align 4
  %1762 = sext i32 %1761 to i64
  %1763 = load i32, ptr %70, align 4
  %1764 = sext i32 %1763 to i64
  %1765 = and i64 %1764, 3
  %1766 = trunc i64 %1765 to i32
  store i32 %1766, ptr %70, align 4
  %1767 = trunc i32 %1766 to i8
  %1768 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext %1767, i8 noundef zeroext -1)
  %1769 = zext i8 %1768 to i16
  %1770 = load volatile i8, ptr @g_520, align 1
  %1771 = zext i8 %1770 to i64
  %1772 = or i64 %1771, 21615
  %1773 = trunc i64 %1772 to i32
  %1774 = call signext i16 @safe_lshift_func_int16_t_s_s(i16 noundef signext %1769, i32 noundef %1773)
  %1775 = sext i16 %1774 to i32
  %1776 = load i16, ptr @g_373, align 2
  %1777 = zext i16 %1776 to i32
  %1778 = icmp sle i32 %1775, %1777
  %1779 = zext i1 %1778 to i32
  %1780 = load i8, ptr %68, align 1
  %1781 = sext i8 %1780 to i32
  %1782 = icmp slt i32 %1779, %1781
  %1783 = zext i1 %1782 to i32
  %1784 = load i64, ptr %67, align 8
  %1785 = load i32, ptr %71, align 4
  %1786 = sext i32 %1785 to i64
  %1787 = icmp uge i64 %1784, %1786
  %1788 = zext i1 %1787 to i32
  %1789 = load i64, ptr %67, align 8
  %1790 = trunc i64 %1789 to i32
  %1791 = call i32 @safe_rshift_func_int32_t_s_s(i32 noundef %1788, i32 noundef %1790)
  %1792 = icmp ult i32 %1791, 8
  %1793 = zext i1 %1792 to i32
  %1794 = sext i32 %1793 to i64
  %1795 = icmp ne i64 %1794, 0
  %1796 = zext i1 %1795 to i32
  %1797 = sext i32 %1796 to i64
  %1798 = icmp ne i64 %1797, 255
  %1799 = zext i1 %1798 to i32
  %1800 = load i16, ptr %62, align 2
  %1801 = zext i16 %1800 to i32
  %1802 = and i32 %1799, %1801
  %1803 = load i32, ptr %80, align 4
  %1804 = and i32 %1802, %1803
  %1805 = sext i32 %1804 to i64
  %1806 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef %1805, i64 noundef -2125834429454543282)
  %1807 = call i64 @safe_rshift_func_int64_t_s_u(i64 noundef %1806, i32 noundef 22)
  %1808 = icmp sle i64 %1762, %1807
  %1809 = zext i1 %1808 to i32
  %1810 = sext i32 %1809 to i64
  %1811 = icmp ne i64 %1810, -6718995579300470977
  %1812 = zext i1 %1811 to i32
  %1813 = load i16, ptr @g_2, align 2
  %1814 = zext i16 %1813 to i32
  %1815 = or i32 %1812, %1814
  %1816 = sext i32 %1815 to i64
  %1817 = or i64 %1816, -4
  %1818 = trunc i64 %1817 to i8
  %1819 = load i8, ptr %81, align 1
  %1820 = sext i8 %1819 to i32
  %1821 = call signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %1818, i32 noundef %1820)
  %1822 = sext i8 %1821 to i32
  store i32 %1822, ptr %63, align 4
  %1823 = load i8, ptr %68, align 1
  %1824 = sext i8 %1823 to i32
  %1825 = icmp sge i32 %1822, %1824
  br i1 %1825, label %1826, label %1829

1826:                                             ; preds = %1745
  %1827 = load i32, ptr @g_3, align 4
  %1828 = icmp ne i32 %1827, 0
  br label %1829

1829:                                             ; preds = %1826, %1745
  %1830 = phi i1 [ false, %1745 ], [ %1828, %1826 ]
  %1831 = zext i1 %1830 to i32
  %1832 = trunc i32 %1831 to i8
  %1833 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext -9, i8 noundef zeroext %1832)
  %1834 = zext i8 %1833 to i64
  %1835 = icmp sle i64 %1834, 2940308201101934512
  %1836 = zext i1 %1835 to i32
  %1837 = load i32, ptr @g_87, align 4
  %1838 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef %1836, i32 noundef %1837)
  %1839 = load i32, ptr %13, align 4
  %1840 = load i8, ptr %81, align 1
  %1841 = sext i8 %1840 to i32
  %1842 = icmp eq i32 %1839, %1841
  %1843 = zext i1 %1842 to i32
  %1844 = trunc i32 %1843 to i16
  %1845 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %1844, i16 noundef signext 1933)
  %1846 = sext i16 %1845 to i64
  %1847 = icmp ne i64 %1846, 138
  %1848 = zext i1 %1847 to i32
  %1849 = load volatile i32, ptr @g_101, align 4
  %1850 = trunc i32 %1849 to i16
  %1851 = load i32, ptr @g_3, align 4
  %1852 = trunc i32 %1851 to i16
  %1853 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %1850, i16 noundef signext %1852)
  %1854 = trunc i16 %1853 to i8
  %1855 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %1760, i8 noundef zeroext %1854)
  %1856 = zext i8 %1855 to i64
  %1857 = or i64 173, %1856
  %1858 = load i32, ptr %3, align 4
  %1859 = zext i32 %1858 to i64
  %1860 = icmp slt i64 %1857, %1859
  %1861 = zext i1 %1860 to i32
  %1862 = load i16, ptr @g_105, align 2
  %1863 = zext i16 %1862 to i32
  %1864 = icmp eq i32 %1861, %1863
  %1865 = zext i1 %1864 to i32
  %1866 = sext i32 %1865 to i64
  %1867 = call i64 @safe_lshift_func_int64_t_s_s(i64 noundef %1866, i32 noundef 49)
  %1868 = load i32, ptr %14, align 4
  %1869 = sext i32 %1868 to i64
  %1870 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %1867, i64 noundef %1869)
  %1871 = load i32, ptr %15, align 4
  %1872 = sext i32 %1871 to i64
  %1873 = xor i64 %1872, %1870
  %1874 = trunc i64 %1873 to i32
  store i32 %1874, ptr %15, align 4
  %1875 = load volatile i16, ptr @g_420, align 2
  %1876 = sext i16 %1875 to i32
  store volatile i32 %1876, ptr %86, align 4
  br label %1877

1877:                                             ; preds = %1829, %1736
  %1878 = load i8, ptr %81, align 1
  %1879 = icmp ne i8 %1878, 0
  br i1 %1879, label %1880, label %1881

1880:                                             ; preds = %1877
  br label %1547

1881:                                             ; preds = %1877
  br label %1884

1882:                                             ; preds = %1572
  %1883 = load volatile i32, ptr @g_101, align 4
  store i32 %1883, ptr @g_87, align 4
  br label %1884

1884:                                             ; preds = %1882, %1881
  %1885 = load i8, ptr @g_565, align 1
  %1886 = add i8 %1885, 1
  store i8 %1886, ptr @g_565, align 1
  %1887 = load i16, ptr @g_299, align 2
  %1888 = sext i16 %1887 to i32
  store i32 %1888, ptr %2, align 4
  br label %2744

1889:                                             ; No predecessors!
  %1890 = load i16, ptr @g_105, align 2
  %1891 = trunc i16 %1890 to i8
  %1892 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %1891, i8 noundef zeroext 1)
  %1893 = zext i8 %1892 to i16
  store i16 %1893, ptr @g_105, align 2
  br label %1548, !llvm.loop !13

1894:                                             ; preds = %1548
  store i16 0, ptr %10, align 2
  br label %1895

1895:                                             ; preds = %2150, %1894
  %1896 = load i16, ptr %10, align 2
  %1897 = zext i16 %1896 to i32
  %1898 = icmp sgt i32 %1897, 38
  br i1 %1898, label %1899, label %2155

1899:                                             ; preds = %1895
  store i64 -10, ptr %87, align 8
  store i32 7, ptr %88, align 4
  store i8 52, ptr %89, align 1
  store i32 -246460748, ptr %90, align 4
  %1900 = load i16, ptr @g_2, align 2
  %1901 = zext i16 %1900 to i32
  %1902 = load i64, ptr @g_288, align 8
  %1903 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef -7813997019058208170, i64 noundef %1902)
  %1904 = trunc i64 %1903 to i16
  %1905 = call zeroext i16 @safe_rshift_func_uint16_t_u_s(i16 noundef zeroext %1904, i32 noundef 6)
  %1906 = zext i16 %1905 to i32
  %1907 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %1906, i32 noundef -455752402)
  %1908 = load i32, ptr @g_201, align 4
  %1909 = trunc i32 %1908 to i16
  %1910 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext 28087, i16 noundef signext %1909)
  %1911 = sext i16 %1910 to i32
  %1912 = load i32, ptr %63, align 4
  %1913 = trunc i32 %1912 to i16
  %1914 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext -3, i16 noundef zeroext %1913)
  %1915 = zext i16 %1914 to i32
  %1916 = and i32 %1911, %1915
  %1917 = sext i32 %1916 to i64
  %1918 = call i64 @safe_mod_func_int64_t_s_s(i64 noundef %1917, i64 noundef 6238192556822228942)
  %1919 = trunc i64 %1918 to i8
  %1920 = load volatile i32, ptr @g_101, align 4
  %1921 = call signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %1919, i32 noundef %1920)
  %1922 = load i32, ptr %3, align 4
  %1923 = zext i32 %1922 to i64
  store i64 %1923, ptr %87, align 8
  %1924 = call i64 @safe_lshift_func_int64_t_s_u(i64 noundef %1923, i32 noundef 23)
  %1925 = icmp uge i64 %1924, 4294967286
  %1926 = zext i1 %1925 to i32
  %1927 = trunc i32 %1926 to i8
  %1928 = call zeroext i8 @safe_lshift_func_uint8_t_u_u(i8 noundef zeroext %1927, i32 noundef 1)
  %1929 = zext i8 %1928 to i32
  %1930 = load i32, ptr @g_87, align 4
  %1931 = icmp sle i32 %1929, %1930
  %1932 = zext i1 %1931 to i32
  %1933 = call i32 @safe_mul_func_uint32_t_u_u(i32 noundef %1932, i32 noundef -979053932)
  %1934 = load i16, ptr %62, align 2
  %1935 = trunc i16 %1934 to i8
  %1936 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext -10, i8 noundef signext %1935)
  %1937 = sext i8 %1936 to i32
  %1938 = icmp eq i32 %1907, %1937
  %1939 = zext i1 %1938 to i32
  %1940 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %1939, i32 noundef 14)
  %1941 = load i32, ptr %70, align 4
  %1942 = xor i32 %1941, %1940
  store i32 %1942, ptr %70, align 4
  %1943 = icmp ne i32 %1942, 0
  br i1 %1943, label %1947, label %1944

1944:                                             ; preds = %1899
  %1945 = load i32, ptr %3, align 4
  %1946 = icmp ne i32 %1945, 0
  br label %1947

1947:                                             ; preds = %1944, %1899
  %1948 = phi i1 [ true, %1899 ], [ %1946, %1944 ]
  %1949 = zext i1 %1948 to i32
  %1950 = call i32 @safe_div_func_uint32_t_u_u(i32 noundef %1901, i32 noundef %1949)
  %1951 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef -1833260574, i32 noundef %1950)
  %1952 = call i32 @safe_rshift_func_int32_t_s_u(i32 noundef -1149478532, i32 noundef %1951)
  %1953 = load i32, ptr @g_201, align 4
  %1954 = call i32 @safe_div_func_int32_t_s_s(i32 noundef %1953, i32 noundef -159505880)
  %1955 = load i32, ptr %3, align 4
  %1956 = icmp ne i32 %1955, 0
  br i1 %1956, label %1957, label %2040

1957:                                             ; preds = %1947
  %1958 = load i16, ptr @g_373, align 2
  %1959 = add i16 %1958, -1
  store i16 %1959, ptr @g_373, align 2
  %1960 = load volatile i32, ptr @g_518, align 4
  %1961 = icmp ne i32 %1960, 0
  %1962 = xor i1 %1961, true
  %1963 = zext i1 %1962 to i32
  %1964 = sext i32 %1963 to i64
  %1965 = call i64 @safe_unary_minus_func_int64_t_s(i64 noundef %1964)
  %1966 = trunc i64 %1965 to i8
  %1967 = load i32, ptr %70, align 4
  %1968 = load i32, ptr @g_201, align 4
  %1969 = load i32, ptr %63, align 4
  %1970 = and i32 %1969, %1968
  store i32 %1970, ptr %63, align 4
  %1971 = call signext i16 @safe_rshift_func_int16_t_s_s(i16 noundef signext 1, i32 noundef %1970)
  %1972 = trunc i16 %1971 to i8
  %1973 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext -2, i8 noundef zeroext %1972)
  %1974 = zext i8 %1973 to i32
  %1975 = load i32, ptr %3, align 4
  %1976 = zext i32 %1975 to i64
  store i64 %1976, ptr @g_288, align 8
  %1977 = load i16, ptr @g_85, align 2
  %1978 = load i8, ptr @g_525, align 1
  %1979 = zext i8 %1978 to i16
  %1980 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext 1500, i16 noundef zeroext %1979)
  %1981 = trunc i16 %1980 to i8
  %1982 = load i16, ptr %16, align 2
  %1983 = trunc i16 %1982 to i8
  %1984 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %1981, i8 noundef signext %1983)
  %1985 = sext i8 %1984 to i64
  %1986 = load i64, ptr @g_500, align 8
  %1987 = xor i64 %1986, %1985
  store i64 %1987, ptr @g_500, align 8
  store i64 %1987, ptr @g_28, align 8
  %1988 = call i64 @safe_sub_func_int64_t_s_s(i64 noundef %1987, i64 noundef 1)
  %1989 = trunc i64 %1988 to i32
  store i32 %1989, ptr %15, align 4
  %1990 = load i32, ptr %64, align 4
  %1991 = icmp sle i32 %1989, %1990
  %1992 = zext i1 %1991 to i32
  %1993 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %1977, i16 noundef zeroext 18443)
  %1994 = zext i16 %1993 to i32
  %1995 = load i32, ptr %11, align 4
  %1996 = icmp sgt i32 %1994, %1995
  %1997 = zext i1 %1996 to i32
  %1998 = sext i32 %1997 to i64
  %1999 = xor i64 %1998, 1
  %2000 = trunc i64 %1999 to i32
  %2001 = load i8, ptr @g_565, align 1
  %2002 = zext i8 %2001 to i32
  %2003 = call i32 @safe_mod_func_uint32_t_u_u(i32 noundef %2000, i32 noundef %2002)
  %2004 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef 0, i32 noundef %2003)
  %2005 = zext i32 %2004 to i64
  %2006 = xor i64 %1976, %2005
  %2007 = icmp ne i64 %2006, 0
  br i1 %2007, label %2011, label %2008

2008:                                             ; preds = %1957
  %2009 = load i32, ptr %69, align 4
  %2010 = icmp ne i32 %2009, 0
  br label %2011

2011:                                             ; preds = %2008, %1957
  %2012 = phi i1 [ true, %1957 ], [ %2010, %2008 ]
  %2013 = zext i1 %2012 to i32
  %2014 = icmp eq i32 %1974, %2013
  %2015 = zext i1 %2014 to i32
  %2016 = load i32, ptr %3, align 4
  %2017 = load i32, ptr %3, align 4
  %2018 = icmp eq i32 %2016, %2017
  %2019 = zext i1 %2018 to i32
  %2020 = sext i32 %2019 to i64
  %2021 = icmp ule i64 %2020, -4366762561702091666
  %2022 = zext i1 %2021 to i32
  %2023 = load i32, ptr @g_508, align 4
  %2024 = xor i32 %2022, %2023
  %2025 = trunc i32 %2024 to i8
  %2026 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %1966, i8 noundef signext %2025)
  %2027 = sext i8 %2026 to i32
  store i32 %2027, ptr %88, align 4
  br i1 true, label %2028, label %2031

2028:                                             ; preds = %2011
  %2029 = load i32, ptr %6, align 4
  %2030 = icmp ne i32 %2029, 0
  br label %2031

2031:                                             ; preds = %2028, %2011
  %2032 = phi i1 [ false, %2011 ], [ %2030, %2028 ]
  %2033 = zext i1 %2032 to i32
  %2034 = load i8, ptr @g_99, align 1
  %2035 = sext i8 %2034 to i32
  %2036 = and i32 %2035, %2033
  %2037 = trunc i32 %2036 to i8
  store i8 %2037, ptr @g_99, align 1
  %2038 = load volatile i8, ptr @g_98, align 1
  %2039 = sext i8 %2038 to i32
  store i32 %2039, ptr %70, align 4
  br label %2053

2040:                                             ; preds = %1947
  %2041 = load i32, ptr @g_3, align 4
  %2042 = icmp ne i32 %2041, 0
  br i1 %2042, label %2043, label %2044

2043:                                             ; preds = %2040
  br label %2155

2044:                                             ; preds = %2040
  %2045 = load volatile i8, ptr @g_520, align 1
  %2046 = icmp ne i8 %2045, 0
  br i1 %2046, label %2047, label %2048

2047:                                             ; preds = %2044
  br label %2155

2048:                                             ; preds = %2044
  %2049 = load i8, ptr @g_525, align 1
  %2050 = icmp ne i8 %2049, 0
  br i1 %2050, label %2051, label %2052

2051:                                             ; preds = %2048
  br label %2150

2052:                                             ; preds = %2048
  br label %2053

2053:                                             ; preds = %2052, %2031
  %2054 = load i32, ptr @g_608, align 4
  %2055 = sext i32 %2054 to i64
  %2056 = icmp eq i64 %2055, 6554
  %2057 = zext i1 %2056 to i32
  %2058 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext 0, i8 noundef zeroext 8)
  %2059 = zext i8 %2058 to i32
  %2060 = load i32, ptr %3, align 4
  %2061 = icmp eq i32 %2059, %2060
  %2062 = zext i1 %2061 to i32
  %2063 = icmp sge i32 %2057, %2062
  %2064 = zext i1 %2063 to i32
  store i32 %2064, ptr %88, align 4
  %2065 = load i32, ptr %3, align 4
  %2066 = zext i32 %2065 to i64
  %2067 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef 8, i32 noundef -1470581735)
  %2068 = load i16, ptr @g_105, align 2
  %2069 = zext i16 %2068 to i32
  %2070 = icmp ne i32 %2069, 0
  %2071 = zext i1 %2070 to i32
  %2072 = sext i32 %2071 to i64
  %2073 = icmp slt i64 64530, %2072
  %2074 = zext i1 %2073 to i32
  store i32 %2074, ptr %69, align 4
  %2075 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %2067, i32 noundef %2074)
  %2076 = load i32, ptr %3, align 4
  %2077 = zext i32 %2076 to i64
  %2078 = and i64 %2077, 99
  %2079 = load i16, ptr @g_373, align 2
  %2080 = zext i16 %2079 to i64
  %2081 = and i64 %2078, %2080
  %2082 = load i32, ptr %63, align 4
  %2083 = sext i32 %2082 to i64
  %2084 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %2081, i64 noundef %2083)
  %2085 = load i32, ptr %65, align 4
  %2086 = load volatile i16, ptr @g_420, align 2
  %2087 = sext i16 %2086 to i32
  %2088 = icmp sle i32 %2085, %2087
  %2089 = zext i1 %2088 to i32
  %2090 = icmp ugt i32 %2075, %2089
  %2091 = zext i1 %2090 to i32
  %2092 = sext i32 %2091 to i64
  %2093 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %2066, i64 noundef %2092)
  %2094 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef 1939138204863066809, i64 noundef %2093)
  %2095 = trunc i64 %2094 to i8
  %2096 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext 47, i8 noundef zeroext %2095)
  store i32 4, ptr %70, align 4
  %2097 = load volatile i8, ptr @g_520, align 1
  %2098 = load i32, ptr %3, align 4
  store i32 %2098, ptr %71, align 4
  %2099 = load i8, ptr %89, align 1
  %2100 = sext i8 %2099 to i32
  store i32 %2100, ptr %13, align 4
  %2101 = sext i32 %2100 to i64
  %2102 = icmp sle i64 %2101, 150
  %2103 = zext i1 %2102 to i32
  %2104 = icmp sle i32 %2098, %2103
  %2105 = zext i1 %2104 to i32
  %2106 = sext i32 %2105 to i64
  %2107 = load i32, ptr @g_87, align 4
  %2108 = load i32, ptr @g_608, align 4
  %2109 = or i32 %2107, %2108
  %2110 = icmp ne i32 %2109, 0
  %2111 = xor i1 %2110, true
  %2112 = zext i1 %2111 to i32
  %2113 = sext i32 %2112 to i64
  %2114 = load i64, ptr @g_500, align 8
  %2115 = and i64 %2113, %2114
  %2116 = load i16, ptr @g_373, align 2
  %2117 = load i32, ptr %69, align 4
  %2118 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef %2117, i32 noundef 27)
  %2119 = zext i32 %2118 to i64
  %2120 = load i64, ptr %67, align 8
  %2121 = icmp ult i64 %2119, %2120
  br i1 %2121, label %2122, label %2125

2122:                                             ; preds = %2053
  %2123 = load i32, ptr %3, align 4
  %2124 = icmp ne i32 %2123, 0
  br label %2125

2125:                                             ; preds = %2122, %2053
  %2126 = phi i1 [ false, %2053 ], [ %2124, %2122 ]
  %2127 = zext i1 %2126 to i32
  %2128 = trunc i32 %2127 to i16
  %2129 = load i32, ptr %3, align 4
  %2130 = call signext i16 @safe_rshift_func_int16_t_s_u(i16 noundef signext %2128, i32 noundef %2129)
  %2131 = trunc i16 %2130 to i8
  %2132 = call signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %2131, i32 noundef 7)
  %2133 = sext i8 %2132 to i32
  %2134 = load i32, ptr %88, align 4
  %2135 = or i32 %2134, %2133
  store i32 %2135, ptr %88, align 4
  %2136 = sext i32 %2135 to i64
  %2137 = xor i64 %2115, %2136
  %2138 = and i64 %2106, %2137
  %2139 = load i16, ptr @g_85, align 2
  %2140 = sext i16 %2139 to i64
  %2141 = icmp sle i64 %2138, %2140
  %2142 = zext i1 %2141 to i32
  %2143 = load i8, ptr @g_525, align 1
  %2144 = zext i8 %2143 to i64
  %2145 = icmp eq i64 %2144, 1
  %2146 = zext i1 %2145 to i32
  %2147 = sext i32 %2146 to i64
  %2148 = call i64 @safe_rshift_func_int64_t_s_u(i64 noundef %2147, i32 noundef 53)
  %2149 = trunc i64 %2148 to i32
  store i32 %2149, ptr %90, align 4
  br label %2150

2150:                                             ; preds = %2125, %2051
  %2151 = load i16, ptr %10, align 2
  %2152 = trunc i16 %2151 to i8
  %2153 = call signext i8 @safe_add_func_int8_t_s_s(i8 noundef signext %2152, i8 noundef signext 4)
  %2154 = sext i8 %2153 to i16
  store i16 %2154, ptr %10, align 2
  br label %1895, !llvm.loop !14

2155:                                             ; preds = %2047, %2043, %1895
  %2156 = load i32, ptr %64, align 4
  store i32 %2156, ptr %66, align 4
  br label %2236

2157:                                             ; preds = %1468, %1464
  store i32 380992105, ptr %91, align 4
  store i64 0, ptr %92, align 8
  %2158 = load i32, ptr %66, align 4
  store i32 %2158, ptr %15, align 4
  store i32 %2158, ptr %91, align 4
  %2159 = load i64, ptr @g_500, align 8
  %2160 = trunc i64 %2159 to i8
  %2161 = call signext i8 @safe_rshift_func_int8_t_s_u(i8 noundef signext %2160, i32 noundef 6)
  %2162 = sext i8 %2161 to i32
  %2163 = icmp ne i32 %2162, 0
  br i1 %2163, label %2231, label %2164

2164:                                             ; preds = %2157
  %2165 = load i32, ptr %15, align 4
  %2166 = trunc i32 %2165 to i16
  %2167 = load i32, ptr @g_3, align 4
  %2168 = zext i32 %2167 to i64
  %2169 = load i32, ptr %91, align 4
  %2170 = load volatile i8, ptr @g_98, align 1
  %2171 = sext i8 %2170 to i32
  %2172 = load i32, ptr %3, align 4
  %2173 = call i32 @safe_sub_func_uint32_t_u_u(i32 noundef 75182020, i32 noundef %2172)
  %2174 = icmp ne i32 %2173, 0
  br i1 %2174, label %2175, label %2176

2175:                                             ; preds = %2164
  br label %2176

2176:                                             ; preds = %2175, %2164
  %2177 = phi i1 [ false, %2164 ], [ true, %2175 ]
  %2178 = zext i1 %2177 to i32
  %2179 = sext i32 %2178 to i64
  %2180 = icmp ule i64 %2179, 0
  %2181 = zext i1 %2180 to i32
  %2182 = icmp eq i32 %2171, %2181
  %2183 = zext i1 %2182 to i32
  %2184 = sext i32 %2183 to i64
  %2185 = call i64 @safe_div_func_int64_t_s_s(i64 noundef %2184, i64 noundef -1)
  %2186 = and i64 %2185, 0
  %2187 = icmp ne i64 %2186, 0
  br i1 %2187, label %2188, label %2192

2188:                                             ; preds = %2176
  %2189 = load i8, ptr @g_565, align 1
  %2190 = zext i8 %2189 to i32
  %2191 = icmp ne i32 %2190, 0
  br label %2192

2192:                                             ; preds = %2188, %2176
  %2193 = phi i1 [ false, %2176 ], [ %2191, %2188 ]
  %2194 = zext i1 %2193 to i32
  %2195 = load i32, ptr %6, align 4
  %2196 = icmp sgt i32 %2194, %2195
  %2197 = zext i1 %2196 to i32
  %2198 = trunc i32 %2197 to i8
  %2199 = call signext i8 @safe_sub_func_int8_t_s_s(i8 noundef signext %2198, i8 noundef signext 121)
  %2200 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext -83, i8 noundef zeroext %2199)
  %2201 = zext i8 %2200 to i64
  %2202 = or i64 %2201, 187
  %2203 = load i32, ptr %3, align 4
  %2204 = zext i32 %2203 to i64
  %2205 = icmp sle i64 %2202, %2204
  %2206 = zext i1 %2205 to i32
  %2207 = sext i32 %2206 to i64
  %2208 = icmp ne i64 %2207, -3523155268594647023
  %2209 = zext i1 %2208 to i32
  %2210 = load i8, ptr @g_525, align 1
  %2211 = icmp ne i8 %2210, 0
  %2212 = xor i1 %2211, true
  %2213 = zext i1 %2212 to i32
  %2214 = sext i32 %2213 to i64
  %2215 = or i64 %2214, 1
  %2216 = and i64 2433280552, %2215
  %2217 = trunc i64 %2216 to i8
  %2218 = call zeroext i8 @safe_add_func_uint8_t_u_u(i8 noundef zeroext %2217, i8 noundef zeroext 8)
  %2219 = call signext i8 @safe_div_func_int8_t_s_s(i8 noundef signext %2218, i8 noundef signext 2)
  %2220 = sext i8 %2219 to i32
  %2221 = icmp sle i32 %2169, %2220
  %2222 = zext i1 %2221 to i32
  %2223 = load i32, ptr @g_508, align 4
  %2224 = icmp eq i32 %2222, %2223
  %2225 = zext i1 %2224 to i32
  %2226 = call i64 @safe_rshift_func_int64_t_s_u(i64 noundef %2168, i32 noundef %2225)
  %2227 = trunc i64 %2226 to i32
  %2228 = call signext i16 @safe_rshift_func_int16_t_s_s(i16 noundef signext %2166, i32 noundef %2227)
  %2229 = sext i16 %2228 to i32
  %2230 = icmp ne i32 %2229, 0
  br label %2231

2231:                                             ; preds = %2192, %2157
  %2232 = phi i1 [ true, %2157 ], [ %2230, %2192 ]
  %2233 = zext i1 %2232 to i32
  store volatile i32 %2233, ptr @g_101, align 4
  %2234 = load i32, ptr @g_508, align 4
  %2235 = trunc i32 %2234 to i16
  store i16 %2235, ptr %17, align 2
  br label %2236

2236:                                             ; preds = %2231, %2155
  %2237 = load i32, ptr %6, align 4
  %2238 = call zeroext i16 @safe_rshift_func_uint16_t_u_u(i16 noundef zeroext 25158, i32 noundef %2237)
  %2239 = load i64, ptr @g_288, align 8
  %2240 = load i32, ptr @g_508, align 4
  %2241 = load i16, ptr %18, align 2
  %2242 = trunc i16 %2241 to i8
  %2243 = call zeroext i8 @safe_unary_minus_func_uint8_t_u(i8 noundef zeroext %2242)
  %2244 = load i8, ptr @g_15, align 1
  %2245 = zext i8 %2244 to i32
  %2246 = load i16, ptr @g_2, align 2
  %2247 = zext i16 %2246 to i32
  store i32 %2247, ptr %14, align 4
  %2248 = trunc i32 %2247 to i16
  store i16 %2248, ptr @g_105, align 2
  %2249 = load i32, ptr %3, align 4
  %2250 = zext i32 %2249 to i64
  %2251 = and i64 %2250, 8
  %2252 = load i8, ptr @g_525, align 1
  %2253 = zext i8 %2252 to i64
  %2254 = or i64 %2251, %2253
  %2255 = load i32, ptr %3, align 4
  %2256 = zext i32 %2255 to i64
  %2257 = icmp eq i64 %2254, %2256
  %2258 = zext i1 %2257 to i32
  %2259 = sext i32 %2258 to i64
  %2260 = icmp eq i64 %2259, 0
  %2261 = zext i1 %2260 to i32
  %2262 = load i32, ptr %3, align 4
  %2263 = icmp ule i32 1, %2262
  br i1 %2263, label %2267, label %2264

2264:                                             ; preds = %2236
  %2265 = load i32, ptr @g_31, align 4
  %2266 = icmp ne i32 %2265, 0
  br label %2267

2267:                                             ; preds = %2264, %2236
  %2268 = phi i1 [ true, %2236 ], [ %2266, %2264 ]
  %2269 = zext i1 %2268 to i32
  %2270 = load i16, ptr @g_299, align 2
  %2271 = sext i16 %2270 to i32
  %2272 = icmp slt i32 %2269, %2271
  %2273 = zext i1 %2272 to i32
  %2274 = icmp ule i32 %2273, 8
  %2275 = zext i1 %2274 to i32
  %2276 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %2275, i32 noundef 1351695567)
  %2277 = load i32, ptr %3, align 4
  %2278 = load i32, ptr %3, align 4
  %2279 = zext i32 %2278 to i64
  %2280 = or i64 4294967294, %2279
  %2281 = trunc i64 %2280 to i16
  %2282 = load i32, ptr %3, align 4
  %2283 = call zeroext i16 @safe_rshift_func_uint16_t_u_s(i16 noundef zeroext %2281, i32 noundef %2282)
  %2284 = zext i16 %2283 to i64
  %2285 = icmp ne i64 -4203234216921547329, %2284
  %2286 = zext i1 %2285 to i32
  %2287 = sext i32 %2286 to i64
  %2288 = xor i64 %2287, 1
  %2289 = trunc i64 %2288 to i32
  store i32 %2289, ptr %64, align 4
  %2290 = sext i32 %2289 to i64
  %2291 = icmp sle i64 %2290, 0
  %2292 = zext i1 %2291 to i32
  %2293 = load i32, ptr %3, align 4
  %2294 = xor i32 %2292, %2293
  %2295 = load i32, ptr %3, align 4
  %2296 = call i32 @safe_div_func_int32_t_s_s(i32 noundef %2294, i32 noundef %2295)
  %2297 = load i32, ptr %65, align 4
  %2298 = icmp sge i32 %2296, %2297
  %2299 = zext i1 %2298 to i32
  %2300 = sext i32 %2299 to i64
  %2301 = icmp slt i64 %2300, 2778165259
  %2302 = zext i1 %2301 to i32
  %2303 = load i32, ptr @g_201, align 4
  %2304 = trunc i32 %2303 to i16
  %2305 = load i32, ptr %3, align 4
  %2306 = call signext i16 @safe_lshift_func_int16_t_s_u(i16 noundef signext %2304, i32 noundef %2305)
  %2307 = call zeroext i16 @safe_mod_func_uint16_t_u_u(i16 noundef zeroext %2248, i16 noundef zeroext %2306)
  %2308 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %2307, i16 noundef zeroext 27027)
  %2309 = zext i16 %2308 to i32
  %2310 = load i32, ptr %3, align 4
  %2311 = call i32 @safe_mod_func_uint32_t_u_u(i32 noundef %2309, i32 noundef %2310)
  %2312 = trunc i32 %2311 to i16
  %2313 = load i32, ptr @g_508, align 4
  %2314 = trunc i32 %2313 to i16
  %2315 = call signext i16 @safe_add_func_int16_t_s_s(i16 noundef signext %2312, i16 noundef signext %2314)
  %2316 = sext i16 %2315 to i64
  %2317 = icmp ne i64 %2316, 42413
  %2318 = zext i1 %2317 to i32
  %2319 = load i32, ptr %3, align 4
  %2320 = load i32, ptr %65, align 4
  %2321 = icmp ne i32 %2319, %2320
  %2322 = zext i1 %2321 to i32
  %2323 = icmp sgt i32 %2245, %2322
  %2324 = zext i1 %2323 to i32
  %2325 = load i32, ptr %3, align 4
  %2326 = call i32 @safe_mul_func_int32_t_s_s(i32 noundef %2324, i32 noundef %2325)
  %2327 = load i32, ptr %65, align 4
  %2328 = xor i32 %2326, %2327
  %2329 = sext i32 %2328 to i64
  %2330 = load i32, ptr %3, align 4
  %2331 = zext i32 %2330 to i64
  %2332 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %2329, i64 noundef %2331)
  %2333 = icmp ne i64 %2332, 0
  br i1 %2333, label %2334, label %2335

2334:                                             ; preds = %2267
  br label %2335

2335:                                             ; preds = %2334, %2267
  %2336 = phi i1 [ false, %2267 ], [ false, %2334 ]
  %2337 = zext i1 %2336 to i32
  %2338 = trunc i32 %2337 to i16
  %2339 = call zeroext i16 @safe_sub_func_uint16_t_u_u(i16 noundef zeroext %2338, i16 noundef zeroext -7)
  %2340 = zext i16 %2339 to i64
  %2341 = load i32, ptr %3, align 4
  %2342 = call i64 @safe_rshift_func_uint64_t_u_s(i64 noundef %2340, i32 noundef %2341)
  %2343 = icmp ne i64 %2342, 255
  %2344 = zext i1 %2343 to i32
  %2345 = load i32, ptr %11, align 4
  %2346 = and i32 %2344, %2345
  store i32 %2346, ptr %65, align 4
  %2347 = icmp ne i32 %2240, %2346
  %2348 = zext i1 %2347 to i32
  %2349 = load volatile i8, ptr @g_520, align 1
  %2350 = zext i8 %2349 to i64
  %2351 = icmp sle i64 2204075035, %2350
  %2352 = zext i1 %2351 to i32
  %2353 = sext i32 %2352 to i64
  %2354 = icmp sge i64 %2353, -9
  br i1 %2354, label %2356, label %2355

2355:                                             ; preds = %2335
  br label %2356

2356:                                             ; preds = %2355, %2335
  %2357 = phi i1 [ true, %2335 ], [ true, %2355 ]
  %2358 = zext i1 %2357 to i32
  %2359 = load i32, ptr %63, align 4
  %2360 = and i32 %2358, %2359
  %2361 = trunc i32 %2360 to i8
  %2362 = load i32, ptr %3, align 4
  %2363 = trunc i32 %2362 to i8
  %2364 = call zeroext i8 @safe_mul_func_uint8_t_u_u(i8 noundef zeroext %2361, i8 noundef zeroext %2363)
  %2365 = zext i8 %2364 to i64
  %2366 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %2239, i64 noundef %2365)
  %2367 = load i32, ptr %3, align 4
  %2368 = zext i32 %2367 to i64
  %2369 = icmp sgt i64 %2366, %2368
  %2370 = zext i1 %2369 to i32
  %2371 = load i32, ptr %20, align 4
  %2372 = load i32, ptr %3, align 4
  %2373 = zext i32 %2372 to i64
  %2374 = load i64, ptr %21, align 8
  %2375 = xor i64 %2374, %2373
  store i64 %2375, ptr %21, align 8
  %2376 = load i32, ptr @g_87, align 4
  %2377 = sext i32 %2376 to i64
  %2378 = xor i64 %2377, %2375
  %2379 = trunc i64 %2378 to i32
  store i32 %2379, ptr @g_87, align 4
  %2380 = load i64, ptr @g_28, align 8
  %2381 = icmp ne i64 %2380, 0
  br i1 %2381, label %2382, label %2385

2382:                                             ; preds = %2356
  store i16 7, ptr %93, align 2
  %2383 = load i16, ptr %93, align 2
  %2384 = add i16 %2383, -1
  store i16 %2384, ptr %93, align 2
  br label %2705

2385:                                             ; preds = %2356
  store i32 1, ptr %94, align 4
  store i32 -4, ptr %95, align 4
  store i32 1897564395, ptr %96, align 4
  store i8 -1, ptr %97, align 1
  store i32 0, ptr %98, align 4
  store i32 0, ptr %3, align 4
  br label %2386

2386:                                             ; preds = %2467, %2385
  %2387 = load i32, ptr %3, align 4
  %2388 = icmp ugt i32 %2387, 46
  br i1 %2388, label %2389, label %2470

2389:                                             ; preds = %2386
  store i32 -2092482022, ptr %99, align 4
  store i8 0, ptr @g_525, align 1
  br label %2390

2390:                                             ; preds = %2457, %2389
  %2391 = load i8, ptr @g_525, align 1
  %2392 = zext i8 %2391 to i32
  %2393 = icmp sge i32 %2392, 12
  br i1 %2393, label %2394, label %2462

2394:                                             ; preds = %2390
  store i16 2, ptr %100, align 2
  store i32 -9, ptr %101, align 4
  store i32 0, ptr %102, align 4
  store i32 -988078670, ptr %103, align 4
  store i8 66, ptr %104, align 1
  %2395 = load i32, ptr %3, align 4
  %2396 = zext i32 %2395 to i64
  %2397 = icmp eq i64 %2396, -1
  %2398 = xor i1 %2397, true
  %2399 = zext i1 %2398 to i32
  %2400 = load i32, ptr %65, align 4
  %2401 = xor i32 %2400, %2399
  store i32 %2401, ptr %65, align 4
  %2402 = load i32, ptr %3, align 4
  %2403 = load volatile i32, ptr @g_518, align 4
  %2404 = icmp ult i32 %2402, %2403
  %2405 = zext i1 %2404 to i32
  %2406 = sext i32 %2405 to i64
  %2407 = load i32, ptr %99, align 4
  %2408 = load i32, ptr %3, align 4
  %2409 = xor i32 %2408, -1
  %2410 = zext i32 %2409 to i64
  %2411 = and i64 %2410, 6
  %2412 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %2406, i64 noundef %2411)
  %2413 = trunc i64 %2412 to i32
  store i32 %2413, ptr %9, align 4
  %2414 = load i32, ptr %3, align 4
  %2415 = trunc i32 %2414 to i8
  %2416 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext -1, i8 noundef zeroext %2415)
  %2417 = zext i8 %2416 to i32
  %2418 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef %2413, i32 noundef %2417)
  store i32 %2418, ptr %64, align 4
  %2419 = load i32, ptr %3, align 4
  store i32 %2419, ptr %94, align 4
  %2420 = sext i32 %2419 to i64
  store i64 -6, ptr @g_28, align 8
  %2421 = load i32, ptr @g_31, align 4
  %2422 = sext i32 %2421 to i64
  %2423 = or i64 -6, %2422
  %2424 = trunc i64 %2423 to i32
  %2425 = call i32 @safe_lshift_func_int32_t_s_u(i32 noundef %2424, i32 noundef 10)
  %2426 = sext i32 %2425 to i64
  %2427 = and i64 %2426, 255
  %2428 = and i64 %2420, %2427
  %2429 = load i32, ptr %3, align 4
  %2430 = zext i32 %2429 to i64
  %2431 = icmp uge i64 %2428, %2430
  %2432 = zext i1 %2431 to i32
  %2433 = icmp ne i32 %2418, %2432
  %2434 = zext i1 %2433 to i32
  %2435 = load i32, ptr @g_201, align 4
  %2436 = icmp ule i32 %2434, %2435
  br i1 %2436, label %2437, label %2448

2437:                                             ; preds = %2394
  %2438 = load i16, ptr %100, align 2
  %2439 = add i16 %2438, -1
  store i16 %2439, ptr %100, align 2
  %2440 = load i8, ptr @g_744, align 1
  %2441 = icmp ne i8 %2440, 0
  br i1 %2441, label %2442, label %2443

2442:                                             ; preds = %2437
  br label %2462

2443:                                             ; preds = %2437
  %2444 = load i16, ptr %100, align 2
  %2445 = icmp ne i16 %2444, 0
  br i1 %2445, label %2446, label %2447

2446:                                             ; preds = %2443
  br label %2457

2447:                                             ; preds = %2443
  br label %2454

2448:                                             ; preds = %2394
  %2449 = load i32, ptr %94, align 4
  %2450 = icmp ne i32 %2449, 0
  br i1 %2450, label %2451, label %2452

2451:                                             ; preds = %2448
  br label %2462

2452:                                             ; preds = %2448
  %2453 = load i32, ptr %3, align 4
  store i32 %2453, ptr %2, align 4
  br label %2744

2454:                                             ; preds = %2447
  %2455 = load i8, ptr %104, align 1
  %2456 = add i8 %2455, -1
  store i8 %2456, ptr %104, align 1
  br label %2457

2457:                                             ; preds = %2454, %2446
  %2458 = load i8, ptr @g_525, align 1
  %2459 = zext i8 %2458 to i32
  %2460 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %2459, i32 noundef 4)
  %2461 = trunc i32 %2460 to i8
  store i8 %2461, ptr @g_525, align 1
  br label %2390, !llvm.loop !15

2462:                                             ; preds = %2451, %2442, %2390
  %2463 = load i16, ptr %62, align 2
  %2464 = icmp ne i16 %2463, 0
  br i1 %2464, label %2465, label %2466

2465:                                             ; preds = %2462
  br label %2470

2466:                                             ; preds = %2462
  br label %2467

2467:                                             ; preds = %2466
  %2468 = load i32, ptr %3, align 4
  %2469 = add i32 %2468, 1
  store i32 %2469, ptr %3, align 4
  br label %2386, !llvm.loop !16

2470:                                             ; preds = %2465, %2386
  store i32 22, ptr %94, align 4
  br label %2471

2471:                                             ; preds = %2699, %2470
  %2472 = load i32, ptr %94, align 4
  %2473 = icmp sgt i32 %2472, 27
  br i1 %2473, label %2474, label %2704

2474:                                             ; preds = %2471
  store i32 3, ptr %105, align 4
  store i32 1740507191, ptr %106, align 4
  %2475 = load i8, ptr %97, align 1
  %2476 = sext i8 %2475 to i32
  %2477 = load i32, ptr @g_87, align 4
  %2478 = or i32 %2477, %2476
  store i32 %2478, ptr @g_87, align 4
  store i16 0, ptr @g_523, align 2
  br label %2479

2479:                                             ; preds = %2486, %2474
  %2480 = load i16, ptr @g_523, align 2
  %2481 = sext i16 %2480 to i32
  %2482 = icmp ne i32 %2481, 12
  br i1 %2482, label %2483, label %2489

2483:                                             ; preds = %2479
  store i8 9, ptr %107, align 1
  %2484 = load i32, ptr %3, align 4
  %2485 = trunc i32 %2484 to i8
  store i8 %2485, ptr %107, align 1
  br label %2486

2486:                                             ; preds = %2483
  %2487 = load i16, ptr @g_523, align 2
  %2488 = add i16 %2487, 1
  store i16 %2488, ptr @g_523, align 2
  br label %2479, !llvm.loop !17

2489:                                             ; preds = %2479
  %2490 = load i8, ptr %97, align 1
  %2491 = icmp ne i8 %2490, 0
  br i1 %2491, label %2492, label %2493

2492:                                             ; preds = %2489
  br label %2704

2493:                                             ; preds = %2489
  store i32 0, ptr %20, align 4
  br label %2494

2494:                                             ; preds = %2693, %2493
  %2495 = load i32, ptr %20, align 4
  %2496 = icmp eq i32 %2495, 8
  br i1 %2496, label %2497, label %2698

2497:                                             ; preds = %2494
  store i64 1186359241251867892, ptr %108, align 8
  store i32 -1210952359, ptr %109, align 4
  store i32 949076062, ptr %110, align 4
  %2498 = load i16, ptr @g_373, align 2
  %2499 = add i16 %2498, 1
  store i16 %2499, ptr @g_373, align 2
  %2500 = call zeroext i16 @safe_div_func_uint16_t_u_u(i16 noundef zeroext %2498, i16 noundef zeroext 24106)
  %2501 = zext i16 %2500 to i32
  %2502 = load i32, ptr %3, align 4
  %2503 = load i32, ptr @g_508, align 4
  %2504 = add i32 %2503, 1
  store i32 %2504, ptr @g_508, align 4
  %2505 = icmp ne i32 %2503, 0
  %2506 = xor i1 %2505, true
  %2507 = zext i1 %2506 to i32
  %2508 = xor i32 %2502, %2507
  %2509 = load i16, ptr %62, align 2
  %2510 = icmp ne i16 %2509, 0
  %2511 = xor i1 %2510, true
  %2512 = zext i1 %2511 to i32
  %2513 = icmp ule i32 %2508, %2512
  %2514 = zext i1 %2513 to i32
  %2515 = load i32, ptr %3, align 4
  %2516 = zext i32 %2515 to i64
  %2517 = load i32, ptr @g_3, align 4
  %2518 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %2517, i32 noundef 20)
  %2519 = zext i32 %2518 to i64
  %2520 = load i32, ptr %3, align 4
  %2521 = load i32, ptr %3, align 4
  %2522 = and i32 %2520, %2521
  %2523 = load i32, ptr %64, align 4
  %2524 = icmp ugt i32 %2522, %2523
  %2525 = zext i1 %2524 to i32
  %2526 = sext i32 %2525 to i64
  %2527 = icmp sgt i64 %2526, -1
  %2528 = zext i1 %2527 to i32
  %2529 = load i8, ptr @g_99, align 1
  %2530 = sext i8 %2529 to i32
  %2531 = icmp eq i32 %2528, %2530
  %2532 = zext i1 %2531 to i32
  %2533 = sext i32 %2532 to i64
  %2534 = icmp sgt i64 %2533, -1
  %2535 = zext i1 %2534 to i32
  %2536 = trunc i32 %2535 to i16
  %2537 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %2536, i16 noundef zeroext -4)
  %2538 = zext i16 %2537 to i64
  %2539 = load i32, ptr %105, align 4
  %2540 = zext i32 %2539 to i64
  %2541 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %2538, i64 noundef %2540)
  %2542 = trunc i64 %2541 to i32
  %2543 = load i32, ptr %3, align 4
  %2544 = call i32 @safe_lshift_func_int32_t_s_u(i32 noundef %2542, i32 noundef %2543)
  %2545 = trunc i32 %2544 to i8
  %2546 = load i32, ptr @g_608, align 4
  %2547 = trunc i32 %2546 to i8
  %2548 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext %2545, i8 noundef zeroext %2547)
  %2549 = zext i8 %2548 to i64
  %2550 = call i64 @safe_sub_func_uint64_t_u_u(i64 noundef -6515415503484372533, i64 noundef %2549)
  %2551 = icmp uge i64 %2519, %2550
  %2552 = zext i1 %2551 to i32
  %2553 = load volatile i32, ptr @g_518, align 4
  %2554 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %2552, i32 noundef %2553)
  %2555 = trunc i32 %2554 to i16
  %2556 = call zeroext i16 @safe_mul_func_uint16_t_u_u(i16 noundef zeroext 13285, i16 noundef zeroext %2555)
  %2557 = load i32, ptr @g_87, align 4
  %2558 = trunc i32 %2557 to i16
  %2559 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext %2556, i16 noundef signext %2558)
  %2560 = sext i16 %2559 to i64
  %2561 = load i16, ptr @g_2, align 2
  %2562 = zext i16 %2561 to i64
  %2563 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %2560, i64 noundef %2562)
  %2564 = icmp ugt i64 %2516, %2563
  %2565 = zext i1 %2564 to i32
  %2566 = trunc i32 %2565 to i8
  %2567 = load i32, ptr %3, align 4
  %2568 = trunc i32 %2567 to i8
  %2569 = call zeroext i8 @safe_sub_func_uint8_t_u_u(i8 noundef zeroext %2566, i8 noundef zeroext %2568)
  %2570 = zext i8 %2569 to i32
  %2571 = call i32 @safe_div_func_int32_t_s_s(i32 noundef %2514, i32 noundef %2570)
  %2572 = icmp eq i32 %2501, %2571
  %2573 = zext i1 %2572 to i32
  %2574 = sext i32 %2573 to i64
  store i64 %2574, ptr %108, align 8
  %2575 = load i32, ptr %3, align 4
  %2576 = load i32, ptr %3, align 4
  %2577 = zext i32 %2576 to i64
  %2578 = load i16, ptr @g_105, align 2
  %2579 = zext i16 %2578 to i32
  %2580 = and i32 1, %2579
  %2581 = load i16, ptr @g_523, align 2
  %2582 = sext i16 %2581 to i32
  %2583 = icmp eq i32 %2580, %2582
  %2584 = zext i1 %2583 to i32
  %2585 = load i16, ptr @g_299, align 2
  %2586 = sext i16 %2585 to i32
  %2587 = call i32 @safe_add_func_int32_t_s_s(i32 noundef %2584, i32 noundef %2586)
  %2588 = load i32, ptr %105, align 4
  %2589 = or i32 %2587, %2588
  %2590 = call i64 @safe_lshift_func_uint64_t_u_s(i64 noundef -2, i32 noundef %2589)
  %2591 = icmp ne i64 %2590, 0
  %2592 = xor i1 %2591, true
  %2593 = zext i1 %2592 to i32
  %2594 = call i32 @safe_lshift_func_uint32_t_u_u(i32 noundef %2593, i32 noundef 25)
  %2595 = load i16, ptr %17, align 2
  %2596 = zext i16 %2595 to i32
  %2597 = icmp ne i32 %2594, %2596
  %2598 = zext i1 %2597 to i32
  %2599 = load i32, ptr @g_608, align 4
  %2600 = icmp slt i32 %2598, %2599
  %2601 = zext i1 %2600 to i32
  store i32 %2601, ptr @g_508, align 4
  %2602 = zext i1 %2600 to i32
  %2603 = sext i32 %2602 to i64
  %2604 = icmp sle i64 22010, %2603
  %2605 = zext i1 %2604 to i32
  store i32 %2605, ptr %110, align 4
  br i1 %2604, label %2607, label %2606

2606:                                             ; preds = %2497
  br label %2607

2607:                                             ; preds = %2606, %2497
  %2608 = phi i1 [ true, %2497 ], [ true, %2606 ]
  %2609 = zext i1 %2608 to i32
  %2610 = load i64, ptr @g_500, align 8
  %2611 = icmp ule i64 %2610, 1
  %2612 = zext i1 %2611 to i32
  store i32 %2612, ptr %106, align 4
  %2613 = trunc i32 %2612 to i16
  %2614 = call signext i16 @safe_div_func_int16_t_s_s(i16 noundef signext %2613, i16 noundef signext 29905)
  %2615 = sext i16 %2614 to i64
  %2616 = load i32, ptr %3, align 4
  %2617 = zext i32 %2616 to i64
  %2618 = call i64 @safe_mul_func_uint64_t_u_u(i64 noundef %2615, i64 noundef %2617)
  %2619 = or i64 %2618, -7557289339271446872
  %2620 = icmp ult i64 %2577, %2619
  %2621 = zext i1 %2620 to i32
  %2622 = icmp eq i32 %2575, %2621
  %2623 = zext i1 %2622 to i32
  %2624 = sext i32 %2623 to i64
  %2625 = or i64 %2624, 4294967289
  %2626 = load i32, ptr %65, align 4
  %2627 = sext i32 %2626 to i64
  %2628 = xor i64 %2627, %2625
  %2629 = trunc i64 %2628 to i32
  store i32 %2629, ptr %65, align 4
  %2630 = load i32, ptr %3, align 4
  %2631 = load i16, ptr @g_299, align 2
  %2632 = sext i16 %2631 to i32
  %2633 = call i32 @safe_add_func_uint32_t_u_u(i32 noundef 0, i32 noundef %2632)
  %2634 = call i64 @safe_rshift_func_int64_t_s_s(i64 noundef -1, i32 noundef 10)
  %2635 = trunc i64 %2634 to i16
  %2636 = load i32, ptr %105, align 4
  %2637 = load i32, ptr %3, align 4
  %2638 = load volatile i32, ptr @g_518, align 4
  %2639 = icmp ugt i32 %2637, %2638
  %2640 = zext i1 %2639 to i32
  %2641 = load i32, ptr %3, align 4
  %2642 = trunc i32 %2641 to i8
  %2643 = load i32, ptr %95, align 4
  %2644 = trunc i32 %2643 to i8
  %2645 = call zeroext i8 @safe_div_func_uint8_t_u_u(i8 noundef zeroext %2642, i8 noundef zeroext %2644)
  %2646 = zext i8 %2645 to i64
  %2647 = icmp ne i64 %2646, 81
  %2648 = zext i1 %2647 to i32
  %2649 = load i32, ptr %105, align 4
  %2650 = icmp ugt i32 %2648, %2649
  %2651 = zext i1 %2650 to i32
  %2652 = load i16, ptr @g_85, align 2
  %2653 = sext i16 %2652 to i32
  %2654 = xor i32 %2651, %2653
  store i32 %2654, ptr %109, align 4
  %2655 = load i32, ptr %66, align 4
  %2656 = icmp eq i32 %2640, %2655
  %2657 = zext i1 %2656 to i32
  %2658 = sext i32 %2657 to i64
  %2659 = load i64, ptr @g_500, align 8
  %2660 = icmp ne i64 %2658, %2659
  %2661 = zext i1 %2660 to i32
  br i1 true, label %2663, label %2662

2662:                                             ; preds = %2607
  br label %2663

2663:                                             ; preds = %2662, %2607
  %2664 = phi i1 [ true, %2607 ], [ true, %2662 ]
  %2665 = zext i1 %2664 to i32
  %2666 = load i16, ptr @g_85, align 2
  %2667 = sext i16 %2666 to i32
  %2668 = xor i32 %2665, %2667
  store i32 %2668, ptr %6, align 4
  %2669 = load i8, ptr @g_525, align 1
  %2670 = zext i8 %2669 to i32
  %2671 = call i32 @safe_sub_func_int32_t_s_s(i32 noundef %2668, i32 noundef %2670)
  %2672 = sext i32 %2671 to i64
  %2673 = and i64 %2672, 0
  %2674 = trunc i64 %2673 to i16
  store i16 %2674, ptr @g_523, align 2
  %2675 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %2635, i16 noundef signext %2674)
  %2676 = sext i16 %2675 to i32
  %2677 = icmp ne i32 %2676, 0
  br i1 %2677, label %2678, label %2681

2678:                                             ; preds = %2663
  %2679 = load i32, ptr %14, align 4
  %2680 = icmp ne i32 %2679, 0
  br label %2681

2681:                                             ; preds = %2678, %2663
  %2682 = phi i1 [ false, %2663 ], [ %2680, %2678 ]
  %2683 = zext i1 %2682 to i32
  store i32 %2683, ptr %96, align 4
  %2684 = or i32 %2633, %2683
  %2685 = zext i32 %2684 to i64
  %2686 = load i64, ptr @g_28, align 8
  %2687 = icmp slt i64 %2685, %2686
  %2688 = zext i1 %2687 to i32
  %2689 = load i32, ptr %98, align 4
  %2690 = and i32 %2689, %2688
  store i32 %2690, ptr %98, align 4
  %2691 = load i32, ptr @g_87, align 4
  %2692 = and i32 %2691, %2690
  store i32 %2692, ptr @g_87, align 4
  br label %2693

2693:                                             ; preds = %2681
  %2694 = load i32, ptr %20, align 4
  %2695 = trunc i32 %2694 to i16
  %2696 = call zeroext i16 @safe_add_func_uint16_t_u_u(i16 noundef zeroext %2695, i16 noundef zeroext 5)
  %2697 = zext i16 %2696 to i32
  store i32 %2697, ptr %20, align 4
  br label %2494, !llvm.loop !18

2698:                                             ; preds = %2494
  br label %2699

2699:                                             ; preds = %2698
  %2700 = load i32, ptr %94, align 4
  %2701 = sext i32 %2700 to i64
  %2702 = call i64 @safe_add_func_uint64_t_u_u(i64 noundef %2701, i64 noundef 2)
  %2703 = trunc i64 %2702 to i32
  store i32 %2703, ptr %94, align 4
  br label %2471, !llvm.loop !19

2704:                                             ; preds = %2492, %2471
  br label %2705

2705:                                             ; preds = %2704, %2382
  br label %2740

2706:                                             ; preds = %1452
  store i32 1, ptr %111, align 4
  store i32 -546509143, ptr %112, align 4
  store i32 1, ptr %8, align 4
  %2707 = load i8, ptr @g_565, align 1
  %2708 = zext i8 %2707 to i16
  %2709 = call signext i16 @safe_mod_func_int16_t_s_s(i16 noundef signext 1, i16 noundef signext %2708)
  %2710 = sext i16 %2709 to i32
  store i32 513559524, ptr %6, align 4
  %2711 = xor i32 %2710, 513559524
  %2712 = load i32, ptr %111, align 4
  %2713 = icmp ne i32 %2711, %2712
  %2714 = zext i1 %2713 to i32
  %2715 = load i16, ptr @g_105, align 2
  %2716 = zext i16 %2715 to i64
  %2717 = load i32, ptr %3, align 4
  %2718 = load i32, ptr %3, align 4
  %2719 = call i32 @safe_lshift_func_uint32_t_u_s(i32 noundef %2718, i32 noundef 15)
  %2720 = zext i32 %2719 to i64
  %2721 = load volatile i32, ptr @g_101, align 4
  %2722 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef 1, i32 noundef %2721)
  %2723 = icmp ne i32 %2722, 0
  br i1 %2723, label %2724, label %2725

2724:                                             ; preds = %2706
  br label %2725

2725:                                             ; preds = %2724, %2706
  %2726 = phi i1 [ false, %2706 ], [ true, %2724 ]
  %2727 = zext i1 %2726 to i32
  %2728 = sext i32 %2727 to i64
  %2729 = call i64 @safe_div_func_uint64_t_u_u(i64 noundef %2720, i64 noundef %2728)
  %2730 = load i32, ptr %3, align 4
  %2731 = icmp ule i32 1, %2730
  %2732 = zext i1 %2731 to i32
  %2733 = sext i32 %2732 to i64
  %2734 = call i64 @safe_sub_func_int64_t_s_s(i64 noundef 4699016168646037013, i64 noundef %2733)
  %2735 = or i64 %2716, %2734
  %2736 = load i32, ptr %112, align 4
  %2737 = sext i32 %2736 to i64
  %2738 = and i64 %2737, %2735
  %2739 = trunc i64 %2738 to i32
  store i32 %2739, ptr %112, align 4
  br label %2740

2740:                                             ; preds = %2725, %2705
  %2741 = load i32, ptr %14, align 4
  store i32 %2741, ptr @g_87, align 4
  %2742 = load i8, ptr @g_15, align 1
  %2743 = zext i8 %2742 to i32
  store i32 %2743, ptr %2, align 4
  br label %2744

2744:                                             ; preds = %2740, %2452, %1884, %1361, %977, %549, %474, %217
  %2745 = load i32, ptr %2, align 4
  ret i32 %2745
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
define internal i32 @safe_unary_minus_func_uint32_t_u(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = sub i32 0, %3
  ret i32 %4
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
