; ModuleID = 'C:\Users\Ochitya Singhal\Downloads\ML-Assisted-Compiler-Optimizations-main\scripts\..\ir\square_matrix_calculation.ll'
source_filename = "C:\\Users\\Ochitya Singhal\\Downloads\\ML-Assisted-Compiler-Optimizations-main\\scripts\\..\\c_sources\\square_matrix_calculation.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@msize = dso_local global i32 0, align 4
@.str = private unnamed_addr constant [33 x i8] c"\0AEnter elements of 2x2 Matrix: \0A\00", align 1
@.str.1 = private unnamed_addr constant [9 x i8] c"%d%d%d%d\00", align 1
@.str.2 = private unnamed_addr constant [20 x i8] c"\0AEntered matrix is:\00", align 1
@.str.3 = private unnamed_addr constant [11 x i8] c"\0A| %d %d |\00", align 1
@.str.4 = private unnamed_addr constant [45 x i8] c"\0A\0AThe determinant of the above matrix is %d\0A\00", align 1
@.str.5 = private unnamed_addr constant [33 x i8] c"\0AEnter elements of 3x3 Matrix: \0A\00", align 1
@.str.6 = private unnamed_addr constant [19 x i8] c"%d%d%d%d%d%d%d%d%d\00", align 1
@.str.7 = private unnamed_addr constant [14 x i8] c"\0A| %d %d %d |\00", align 1
@.str.8 = private unnamed_addr constant [15 x i8] c"Invalid Option\00", align 1
@.str.9 = private unnamed_addr constant [65 x i8] c"Select an option:\0AEnter 2 for 2x2 Matrix\0AEnter 3 for 3x3 Matrix\0A\00", align 1
@.str.10 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @detsquarematrix(i32 noundef %0) local_unnamed_addr #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %13 = load i32, ptr %2, align 4
  %14 = icmp eq i32 %13, 2
  br i1 %14, label %15, label %34

15:                                               ; preds = %1
  %16 = call i32 (ptr, ...) @printf(ptr noundef @.str)
  %17 = call i32 (ptr, ...) @scanf(ptr noundef @.str.1, ptr noundef %3, ptr noundef %6, ptr noundef %4, ptr noundef %7)
  %18 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  %19 = load i32, ptr %3, align 4
  %20 = load i32, ptr %6, align 4
  %21 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %19, i32 noundef %20)
  %22 = load i32, ptr %4, align 4
  %23 = load i32, ptr %7, align 4
  %24 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %22, i32 noundef %23)
  %25 = load i32, ptr %3, align 4
  %26 = load i32, ptr %7, align 4
  %27 = mul nsw i32 %25, %26
  %28 = load i32, ptr %6, align 4
  %29 = load i32, ptr %4, align 4
  %30 = mul nsw i32 %28, %29
  %31 = sub nsw i32 %27, %30
  store i32 %31, ptr %12, align 4
  %32 = load i32, ptr %12, align 4
  %33 = call i32 (ptr, ...) @printf(ptr noundef @.str.4, i32 noundef %32)
  br label %87

34:                                               ; preds = %1
  %35 = load i32, ptr %2, align 4
  %36 = icmp eq i32 %35, 3
  br i1 %36, label %37, label %84

37:                                               ; preds = %34
  %38 = call i32 (ptr, ...) @printf(ptr noundef @.str.5)
  %39 = call i32 (ptr, ...) @scanf(ptr noundef @.str.6, ptr noundef %3, ptr noundef %6, ptr noundef %9, ptr noundef %4, ptr noundef %7, ptr noundef %10, ptr noundef %5, ptr noundef %8, ptr noundef %11)
  %40 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  %41 = load i32, ptr %3, align 4
  %42 = load i32, ptr %6, align 4
  %43 = load i32, ptr %9, align 4
  %44 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %41, i32 noundef %42, i32 noundef %43)
  %45 = load i32, ptr %4, align 4
  %46 = load i32, ptr %7, align 4
  %47 = load i32, ptr %10, align 4
  %48 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %45, i32 noundef %46, i32 noundef %47)
  %49 = load i32, ptr %5, align 4
  %50 = load i32, ptr %8, align 4
  %51 = load i32, ptr %11, align 4
  %52 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %49, i32 noundef %50, i32 noundef %51)
  %53 = load i32, ptr %3, align 4
  %54 = load i32, ptr %7, align 4
  %55 = load i32, ptr %11, align 4
  %56 = mul nsw i32 %54, %55
  %57 = load i32, ptr %10, align 4
  %58 = load i32, ptr %8, align 4
  %59 = mul nsw i32 %57, %58
  %60 = sub nsw i32 %56, %59
  %61 = mul nsw i32 %53, %60
  %62 = load i32, ptr %6, align 4
  %63 = load i32, ptr %4, align 4
  %64 = load i32, ptr %11, align 4
  %65 = mul nsw i32 %63, %64
  %66 = load i32, ptr %10, align 4
  %67 = load i32, ptr %5, align 4
  %68 = mul nsw i32 %66, %67
  %69 = sub nsw i32 %65, %68
  %70 = mul nsw i32 %62, %69
  %71 = sub nsw i32 %61, %70
  %72 = load i32, ptr %9, align 4
  %73 = load i32, ptr %4, align 4
  %74 = load i32, ptr %8, align 4
  %75 = mul nsw i32 %73, %74
  %76 = load i32, ptr %7, align 4
  %77 = load i32, ptr %5, align 4
  %78 = mul nsw i32 %76, %77
  %79 = sub nsw i32 %75, %78
  %80 = mul nsw i32 %72, %79
  %81 = add nsw i32 %71, %80
  store i32 %81, ptr %12, align 4
  %82 = load i32, ptr %12, align 4
  %83 = call i32 (ptr, ...) @printf(ptr noundef @.str.4, i32 noundef %82)
  br label %86

84:                                               ; preds = %34
  %85 = call i32 (ptr, ...) @printf(ptr noundef @.str.8)
  br label %86

86:                                               ; preds = %84, %37
  br label %87

87:                                               ; preds = %86, %15
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #1

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr nocapture noundef readonly, ...) local_unnamed_addr #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @main() local_unnamed_addr #0 {
  %1 = call i32 (ptr, ...) @printf(ptr noundef @.str.9)
  %2 = call i32 (ptr, ...) @scanf(ptr noundef @.str.10, ptr noundef @msize)
  %3 = load i32, ptr @msize, align 4
  call void @detsquarematrix(i32 noundef %3)
  ret void
}

attributes #0 = { noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 1, !"MaxTLSAlign", i32 65536}
!4 = !{!"clang version 20.1.5"}
