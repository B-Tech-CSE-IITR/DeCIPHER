; ModuleID = '/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/03_Pointers_And_Arrays/test_002.c'
source_filename = "/home/decompiler/BTechProject/revng-testing/tests/5_CSmith_TestCases/03_Pointers_And_Arrays/test_002.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"1\00", align 1
@g_4 = internal global [6 x i16] [i16 28113, i16 28113, i16 28113, i16 28113, i16 28113, i16 28113], align 2
@.str.1 = private unnamed_addr constant [7 x i8] c"g_4[i]\00", align 1
@.str.2 = private unnamed_addr constant [14 x i8] c"index = [%d]\0A\00", align 1
@g_28 = internal global i32 142728616, align 4
@.str.3 = private unnamed_addr constant [5 x i8] c"g_28\00", align 1
@g_29 = internal global i64 -1211688219214172611, align 8
@.str.4 = private unnamed_addr constant [5 x i8] c"g_29\00", align 1
@g_31 = internal global [6 x [7 x i32]] [[7 x i32] [i32 0, i32 560400865, i32 0, i32 0, i32 560400865, i32 0, i32 0], [7 x i32] [i32 560400865, i32 560400865, i32 700585201, i32 560400865, i32 560400865, i32 700585201, i32 560400865], [7 x i32] [i32 560400865, i32 0, i32 0, i32 560400865, i32 0, i32 0, i32 560400865], [7 x i32] [i32 0, i32 560400865, i32 0, i32 0, i32 560400865, i32 0, i32 0], [7 x i32] [i32 560400865, i32 560400865, i32 700585201, i32 560400865, i32 560400865, i32 700585201, i32 560400865], [7 x i32] [i32 560400865, i32 0, i32 0, i32 560400865, i32 0, i32 700585201, i32 0]], align 16
@.str.5 = private unnamed_addr constant [11 x i8] c"g_31[i][j]\00", align 1
@.str.6 = private unnamed_addr constant [18 x i8] c"index = [%d][%d]\0A\00", align 1
@g_34 = internal global i8 -5, align 1
@.str.7 = private unnamed_addr constant [5 x i8] c"g_34\00", align 1
@g_36 = internal global i64 -2, align 8
@.str.8 = private unnamed_addr constant [5 x i8] c"g_36\00", align 1
@g_38 = internal global i16 -4, align 2
@.str.9 = private unnamed_addr constant [5 x i8] c"g_38\00", align 1
@crc32_context = internal global i32 -1, align 4
@crc32_tab = internal global [256 x i32] zeroinitializer, align 16
@__const.func_1.l_37 = private unnamed_addr constant [10 x i32] [i32 7, i32 -1812970216, i32 7, i32 759773204, i32 759773204, i32 7, i32 -1812970216, i32 7, i32 759773204, i32 759773204], align 16
@__const.func_1.l_41 = private unnamed_addr constant [8 x i32] [i32 4, i32 4, i32 -1, i32 4, i32 4, i32 -1, i32 4, i32 4], align 16
@.str.10 = private unnamed_addr constant [36 x i8] c"...checksum after hashing %s : %lX\0A\00", align 1
@.str.11 = private unnamed_addr constant [15 x i8] c"checksum = %X\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  store i32 0, ptr %8, align 4
  %9 = load i32, ptr %4, align 4
  %10 = icmp eq i32 %9, 2
  br i1 %10, label %11, label %18

11:                                               ; preds = %2
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds ptr, ptr %12, i64 1
  %14 = load ptr, ptr %13, align 8
  %15 = call i32 @strcmp(ptr noundef %14, ptr noundef @.str) #5
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %11
  store i32 1, ptr %8, align 4
  br label %18

18:                                               ; preds = %17, %11, %2
  call void @platform_main_begin()
  call void @crc32_gentab()
  %19 = call zeroext i16 @func_1()
  store i32 0, ptr %6, align 4
  br label %20

20:                                               ; preds = %36, %18
  %21 = load i32, ptr %6, align 4
  %22 = icmp slt i32 %21, 6
  br i1 %22, label %23, label %39

23:                                               ; preds = %20
  %24 = load i32, ptr %6, align 4
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds [6 x i16], ptr @g_4, i64 0, i64 %25
  %27 = load i16, ptr %26, align 2
  %28 = zext i16 %27 to i64
  %29 = load i32, ptr %8, align 4
  call void @transparent_crc(i64 noundef %28, ptr noundef @.str.1, i32 noundef %29)
  %30 = load i32, ptr %8, align 4
  %31 = icmp ne i32 %30, 0
  br i1 %31, label %32, label %35

32:                                               ; preds = %23
  %33 = load i32, ptr %6, align 4
  %34 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef %33)
  br label %35

35:                                               ; preds = %32, %23
  br label %36

36:                                               ; preds = %35
  %37 = load i32, ptr %6, align 4
  %38 = add nsw i32 %37, 1
  store i32 %38, ptr %6, align 4
  br label %20, !llvm.loop !6

39:                                               ; preds = %20
  %40 = load i32, ptr @g_28, align 4
  %41 = zext i32 %40 to i64
  %42 = load i32, ptr %8, align 4
  call void @transparent_crc(i64 noundef %41, ptr noundef @.str.3, i32 noundef %42)
  %43 = load i64, ptr @g_29, align 8
  %44 = load i32, ptr %8, align 4
  call void @transparent_crc(i64 noundef %43, ptr noundef @.str.4, i32 noundef %44)
  store i32 0, ptr %6, align 4
  br label %45

45:                                               ; preds = %73, %39
  %46 = load i32, ptr %6, align 4
  %47 = icmp slt i32 %46, 6
  br i1 %47, label %48, label %76

48:                                               ; preds = %45
  store i32 0, ptr %7, align 4
  br label %49

49:                                               ; preds = %69, %48
  %50 = load i32, ptr %7, align 4
  %51 = icmp slt i32 %50, 7
  br i1 %51, label %52, label %72

52:                                               ; preds = %49
  %53 = load i32, ptr %6, align 4
  %54 = sext i32 %53 to i64
  %55 = getelementptr inbounds [6 x [7 x i32]], ptr @g_31, i64 0, i64 %54
  %56 = load i32, ptr %7, align 4
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds [7 x i32], ptr %55, i64 0, i64 %57
  %59 = load i32, ptr %58, align 4
  %60 = sext i32 %59 to i64
  %61 = load i32, ptr %8, align 4
  call void @transparent_crc(i64 noundef %60, ptr noundef @.str.5, i32 noundef %61)
  %62 = load i32, ptr %8, align 4
  %63 = icmp ne i32 %62, 0
  br i1 %63, label %64, label %68

64:                                               ; preds = %52
  %65 = load i32, ptr %6, align 4
  %66 = load i32, ptr %7, align 4
  %67 = call i32 (ptr, ...) @printf(ptr noundef @.str.6, i32 noundef %65, i32 noundef %66)
  br label %68

68:                                               ; preds = %64, %52
  br label %69

69:                                               ; preds = %68
  %70 = load i32, ptr %7, align 4
  %71 = add nsw i32 %70, 1
  store i32 %71, ptr %7, align 4
  br label %49, !llvm.loop !8

72:                                               ; preds = %49
  br label %73

73:                                               ; preds = %72
  %74 = load i32, ptr %6, align 4
  %75 = add nsw i32 %74, 1
  store i32 %75, ptr %6, align 4
  br label %45, !llvm.loop !9

76:                                               ; preds = %45
  %77 = load i8, ptr @g_34, align 1
  %78 = sext i8 %77 to i64
  %79 = load i32, ptr %8, align 4
  call void @transparent_crc(i64 noundef %78, ptr noundef @.str.7, i32 noundef %79)
  %80 = load i64, ptr @g_36, align 8
  %81 = load i32, ptr %8, align 4
  call void @transparent_crc(i64 noundef %80, ptr noundef @.str.8, i32 noundef %81)
  %82 = load i16, ptr @g_38, align 2
  %83 = sext i16 %82 to i64
  %84 = load i32, ptr %8, align 4
  call void @transparent_crc(i64 noundef %83, ptr noundef @.str.9, i32 noundef %84)
  %85 = load i32, ptr @crc32_context, align 4
  %86 = zext i32 %85 to i64
  %87 = xor i64 %86, 4294967295
  %88 = trunc i64 %87 to i32
  %89 = load i32, ptr %8, align 4
  call void @platform_main_end(i32 noundef %88, i32 noundef %89)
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
  br label %10, !llvm.loop !10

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
  br label %5, !llvm.loop !11

36:                                               ; preds = %5
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i16 @func_1() #0 {
  %1 = alloca i8, align 1
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca [3 x ptr], align 16
  %7 = alloca [10 x i32], align 16
  %8 = alloca i32, align 4
  %9 = alloca [8 x i32], align 16
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca [10 x ptr], align 16
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  store i8 -1, ptr %1, align 1
  store ptr @g_28, ptr %2, align 8
  store ptr getelementptr inbounds ([6 x [7 x i32]], ptr @g_31, i64 0, i64 1, i64 2), ptr %3, align 8
  store i32 -482423360, ptr %4, align 4
  store ptr @g_34, ptr %5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %7, ptr align 16 @__const.func_1.l_37, i64 40, i1 false)
  store i32 0, ptr %8, align 4
  br label %22

22:                                               ; preds = %29, %0
  %23 = load i32, ptr %8, align 4
  %24 = icmp slt i32 %23, 3
  br i1 %24, label %25, label %32

25:                                               ; preds = %22
  %26 = load i32, ptr %8, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds [3 x ptr], ptr %6, i64 0, i64 %27
  store ptr @g_36, ptr %28, align 8
  br label %29

29:                                               ; preds = %25
  %30 = load i32, ptr %8, align 4
  %31 = add nsw i32 %30, 1
  store i32 %31, ptr %8, align 4
  br label %22, !llvm.loop !12

32:                                               ; preds = %22
  %33 = load i16, ptr getelementptr inbounds ([6 x i16], ptr @g_4, i64 0, i64 1), align 2
  %34 = zext i16 %33 to i64
  %35 = load i8, ptr %1, align 1
  %36 = call signext i8 @safe_lshift_func_int8_t_s_u(i8 noundef signext %35, i32 noundef 3)
  %37 = sext i8 %36 to i32
  %38 = load i16, ptr getelementptr inbounds ([6 x i16], ptr @g_4, i64 0, i64 1), align 2
  %39 = zext i16 %38 to i32
  %40 = icmp ne i32 %39, 0
  br i1 %40, label %62, label %41

41:                                               ; preds = %32
  %42 = load i8, ptr %1, align 1
  %43 = zext i8 %42 to i32
  %44 = load i8, ptr %1, align 1
  %45 = call zeroext i8 @safe_mod_func_uint8_t_u_u(i8 noundef zeroext -59, i8 noundef zeroext -9)
  %46 = zext i8 %45 to i64
  %47 = icmp ule i64 %46, -5426982835627986060
  %48 = zext i1 %47 to i32
  %49 = icmp sgt i32 %43, %48
  %50 = zext i1 %49 to i32
  %51 = trunc i32 %50 to i16
  %52 = load i16, ptr getelementptr inbounds ([6 x i16], ptr @g_4, i64 0, i64 1), align 2
  %53 = call signext i16 @safe_mul_func_int16_t_s_s(i16 noundef signext %51, i16 noundef signext %52)
  %54 = sext i16 %53 to i32
  %55 = load ptr, ptr %2, align 8
  store i32 %54, ptr %55, align 4
  %56 = call i32 @safe_rshift_func_uint32_t_u_u(i32 noundef %54, i32 noundef 11)
  store i64 -4, ptr @g_29, align 8
  %57 = load i8, ptr %1, align 1
  %58 = zext i8 %57 to i16
  %59 = call signext i16 @safe_sub_func_int16_t_s_s(i16 noundef signext -4, i16 noundef signext %58)
  %60 = sext i16 %59 to i32
  %61 = icmp ne i32 %60, 0
  br label %62

62:                                               ; preds = %41, %32
  %63 = phi i1 [ true, %32 ], [ %61, %41 ]
  %64 = zext i1 %63 to i32
  %65 = sext i32 %64 to i64
  %66 = xor i64 5517555317921378639, %65
  %67 = trunc i64 %66 to i32
  %68 = load ptr, ptr %3, align 8
  store i32 %67, ptr %68, align 4
  %69 = call i32 @safe_mod_func_int32_t_s_s(i32 noundef %67, i32 noundef -482423360)
  %70 = icmp ne i32 %69, 0
  br i1 %70, label %72, label %71

71:                                               ; preds = %62
  br i1 true, label %72, label %76

72:                                               ; preds = %71, %62
  %73 = load ptr, ptr %3, align 8
  %74 = load i32, ptr %73, align 4
  %75 = icmp ne i32 %74, 0
  br label %76

76:                                               ; preds = %72, %71
  %77 = phi i1 [ false, %71 ], [ %75, %72 ]
  %78 = zext i1 %77 to i32
  %79 = sext i32 %78 to i64
  %80 = icmp sgt i64 %79, 6
  %81 = zext i1 %80 to i32
  %82 = icmp sgt i32 %37, %81
  %83 = zext i1 %82 to i32
  %84 = load i16, ptr getelementptr inbounds ([6 x i16], ptr @g_4, i64 0, i64 1), align 2
  %85 = zext i16 %84 to i32
  %86 = call i32 @safe_rshift_func_uint32_t_u_s(i32 noundef %83, i32 noundef %85)
  %87 = zext i32 %86 to i64
  %88 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %87, i64 noundef 0)
  %89 = icmp ne i64 %88, 0
  %90 = xor i1 %89, true
  %91 = zext i1 %90 to i32
  %92 = load i16, ptr getelementptr inbounds ([6 x i16], ptr @g_4, i64 0, i64 1), align 2
  %93 = zext i16 %92 to i32
  %94 = or i32 %91, %93
  %95 = sext i32 %94 to i64
  %96 = icmp ugt i64 4, %95
  %97 = zext i1 %96 to i32
  %98 = trunc i32 %97 to i8
  %99 = load ptr, ptr %5, align 8
  store i8 %98, ptr %99, align 1
  %100 = call signext i8 @safe_mul_func_int8_t_s_s(i8 noundef signext %98, i8 noundef signext 8)
  %101 = sext i8 %100 to i32
  %102 = getelementptr inbounds [10 x i32], ptr %7, i64 0, i64 6
  %103 = load i32, ptr %102, align 8
  %104 = xor i32 %103, %101
  store i32 %104, ptr %102, align 8
  %105 = sext i32 %104 to i64
  store i64 %105, ptr @g_36, align 8
  %106 = load ptr, ptr %3, align 8
  %107 = load i32, ptr %106, align 4
  %108 = sext i32 %107 to i64
  %109 = icmp ne i64 %108, 1
  %110 = zext i1 %109 to i32
  %111 = sext i32 %110 to i64
  %112 = call i64 @safe_mul_func_int64_t_s_s(i64 noundef %111, i64 noundef -482423360)
  %113 = load i8, ptr %1, align 1
  %114 = zext i8 %113 to i64
  %115 = or i64 %112, %114
  %116 = icmp ne i64 %115, 0
  br i1 %116, label %117, label %118

117:                                              ; preds = %76
  br label %118

118:                                              ; preds = %117, %76
  %119 = phi i1 [ false, %76 ], [ true, %117 ]
  %120 = zext i1 %119 to i32
  %121 = trunc i32 %120 to i16
  store i16 %121, ptr @g_38, align 2
  %122 = sext i16 %121 to i64
  %123 = call i64 @safe_mod_func_uint64_t_u_u(i64 noundef %34, i64 noundef %122)
  %124 = icmp ne i64 %123, 0
  br i1 %124, label %125, label %127

125:                                              ; preds = %118
  %126 = load ptr, ptr %3, align 8
  store i32 -2069567493, ptr %126, align 4
  br label %149

127:                                              ; preds = %118
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %9, ptr align 16 @__const.func_1.l_41, i64 32, i1 false)
  store i32 186983175, ptr %10, align 4
  store i16 0, ptr @g_38, align 2
  br label %128

128:                                              ; preds = %145, %127
  %129 = load i16, ptr @g_38, align 2
  %130 = sext i16 %129 to i32
  %131 = icmp sgt i32 %130, -27
  br i1 %131, label %132, label %148

132:                                              ; preds = %128
  %133 = getelementptr inbounds [10 x i32], ptr %7, i64 0, i64 6
  store ptr %133, ptr %12, align 8
  store ptr null, ptr %13, align 8
  store ptr getelementptr inbounds ([6 x [7 x i32]], ptr @g_31, i64 0, i64 5), ptr %14, align 8
  %134 = getelementptr inbounds [10 x i32], ptr %7, i64 0, i64 6
  store ptr %134, ptr %15, align 8
  store ptr null, ptr %16, align 8
  %135 = getelementptr inbounds [10 x i32], ptr %7, i64 0, i64 0
  store ptr %135, ptr %17, align 8
  store ptr getelementptr inbounds ([6 x [7 x i32]], ptr @g_31, i64 0, i64 1, i64 2), ptr %18, align 8
  call void @llvm.memset.p0.i64(ptr align 16 %19, i8 0, i64 80, i1 false)
  %136 = getelementptr inbounds [10 x ptr], ptr %19, i32 0, i32 1
  store ptr getelementptr (i8, ptr @g_31, i64 32), ptr %136, align 8
  %137 = getelementptr inbounds [10 x ptr], ptr %19, i32 0, i32 4
  store ptr getelementptr (i8, ptr @g_31, i64 32), ptr %137, align 16
  %138 = getelementptr inbounds [10 x ptr], ptr %19, i32 0, i32 7
  store ptr getelementptr (i8, ptr @g_31, i64 32), ptr %138, align 8
  store i32 1, ptr %20, align 4
  %139 = load i32, ptr %20, align 4
  %140 = add i32 %139, -1
  store i32 %140, ptr %20, align 4
  %141 = load i64, ptr @g_36, align 8
  %142 = icmp ne i64 %141, 0
  br i1 %142, label %143, label %144

143:                                              ; preds = %132
  br label %148

144:                                              ; preds = %132
  br label %145

145:                                              ; preds = %144
  %146 = load i16, ptr @g_38, align 2
  %147 = add i16 %146, -1
  store i16 %147, ptr @g_38, align 2
  br label %128, !llvm.loop !13

148:                                              ; preds = %143, %128
  br label %149

149:                                              ; preds = %148, %125
  %150 = load i64, ptr @g_29, align 8
  %151 = load ptr, ptr %3, align 8
  %152 = load i32, ptr %151, align 4
  %153 = sext i32 %152 to i64
  %154 = or i64 %153, %150
  %155 = trunc i64 %154 to i32
  store i32 %155, ptr %151, align 4
  %156 = load i16, ptr @g_38, align 2
  ret i16 %156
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
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.10, ptr noundef %11, i64 noundef %14)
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
  %6 = call i32 (ptr, ...) @printf(ptr noundef @.str.11, i32 noundef %5)
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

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

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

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
