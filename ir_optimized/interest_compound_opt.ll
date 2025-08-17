; ModuleID = 'C:\Users\Ochitya Singhal\Downloads\ML-Assisted-Compiler-Optimizations-main\scripts\..\ir\interest_compound.ll'
source_filename = "C:\\Users\\Ochitya Singhal\\Downloads\\ML-Assisted-Compiler-Optimizations-main\\scripts\\..\\c_sources\\interest_compound.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [25 x i8] c"Enter principal amount: \00", align 1
@.str.1 = private unnamed_addr constant [4 x i8] c"%lf\00", align 1
@.str.2 = private unnamed_addr constant [45 x i8] c"Enter annual interest rate (in percentage): \00", align 1
@.str.3 = private unnamed_addr constant [24 x i8] c"Enter time (in years): \00", align 1
@.str.4 = private unnamed_addr constant [26 x i8] c"Compound Interest: %.2lf\0A\00", align 1
@.str.5 = private unnamed_addr constant [21 x i8] c"Total Amount: %.2lf\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca double, align 8
  %3 = alloca double, align 8
  %4 = alloca double, align 8
  %5 = alloca double, align 8
  %6 = alloca double, align 8
  store i32 0, ptr %1, align 4
  %7 = call i32 (ptr, ...) @printf(ptr noundef @.str)
  %8 = call i32 (ptr, ...) @scanf(ptr noundef @.str.1, ptr noundef %2)
  %9 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  %10 = call i32 (ptr, ...) @scanf(ptr noundef @.str.1, ptr noundef %3)
  %11 = call i32 (ptr, ...) @printf(ptr noundef @.str.3)
  %12 = call i32 (ptr, ...) @scanf(ptr noundef @.str.1, ptr noundef %4)
  %13 = load double, ptr %2, align 8
  %14 = load double, ptr %3, align 8
  %15 = fdiv double %14, 1.000000e+02
  %16 = fadd double 1.000000e+00, %15
  %17 = load double, ptr %4, align 8
  %18 = call double @pow(double noundef %16, double noundef %17) #3
  %19 = fmul double %13, %18
  store double %19, ptr %5, align 8
  %20 = load double, ptr %5, align 8
  %21 = load double, ptr %2, align 8
  %22 = fsub double %20, %21
  store double %22, ptr %6, align 8
  %23 = load double, ptr %6, align 8
  %24 = call i32 (ptr, ...) @printf(ptr noundef @.str.4, double noundef %23)
  %25 = load double, ptr %5, align 8
  %26 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, double noundef %25)
  ret i32 0
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #1

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr nocapture noundef readonly, ...) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(write)
declare dso_local double @pow(double noundef, double noundef) local_unnamed_addr #2

attributes #0 = { noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree nounwind willreturn memory(write) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 1, !"MaxTLSAlign", i32 65536}
!4 = !{!"clang version 20.1.5"}
