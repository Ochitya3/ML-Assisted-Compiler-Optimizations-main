; ModuleID = 'C:\Users\Ochitya Singhal\Downloads\ML-Assisted-Compiler-Optimizations-main\scripts\..\ir\variables,_data_types_and_type_conversion.ll'
source_filename = "C:\\Users\\Ochitya Singhal\\Downloads\\ML-Assisted-Compiler-Optimizations-main\\scripts\\..\\c_sources\\variables,_data_types_and_type_conversion.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [13 x i8] c"Integer: %d\0A\00", align 1
@.str.1 = private unnamed_addr constant [11 x i8] c"Float: %f\0A\00", align 1
@.str.2 = private unnamed_addr constant [15 x i8] c"Character: %c\0A\00", align 1
@.str.3 = private unnamed_addr constant [13 x i8] c"Double: %lf\0A\00", align 1
@.str.4 = private unnamed_addr constant [32 x i8] c"Converted Float to Integer: %d\0A\00", align 1
@.str.5 = private unnamed_addr constant [32 x i8] c"Sum of Integer and Double: %lf\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca float, align 4
  %4 = alloca i8, align 1
  %5 = alloca double, align 8
  %6 = alloca i32, align 4
  %7 = alloca double, align 8
  store i32 0, ptr %1, align 4
  store i32 10, ptr %2, align 4
  store float 5.500000e+00, ptr %3, align 4
  store i8 65, ptr %4, align 1
  store double 2.012340e+01, ptr %5, align 8
  %8 = load i32, ptr %2, align 4
  %9 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %8)
  %10 = load float, ptr %3, align 4
  %11 = fpext float %10 to double
  %12 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, double noundef %11)
  %13 = load i8, ptr %4, align 1
  %14 = sext i8 %13 to i32
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef %14)
  %16 = load double, ptr %5, align 8
  %17 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, double noundef %16)
  %18 = load float, ptr %3, align 4
  %19 = fptosi float %18 to i32
  store i32 %19, ptr %6, align 4
  %20 = load i32, ptr %6, align 4
  %21 = call i32 (ptr, ...) @printf(ptr noundef @.str.4, i32 noundef %20)
  %22 = load i32, ptr %2, align 4
  %23 = sitofp i32 %22 to double
  %24 = load double, ptr %5, align 8
  %25 = fadd double %23, %24
  store double %25, ptr %7, align 8
  %26 = load double, ptr %7, align 8
  %27 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, double noundef %26)
  ret i32 0
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #1

attributes #0 = { noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 1, !"MaxTLSAlign", i32 65536}
!4 = !{!"clang version 20.1.5"}
