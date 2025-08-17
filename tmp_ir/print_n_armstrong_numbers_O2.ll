; ModuleID = 'C:\Users\Ochitya Singhal\Downloads\ML-Assisted-Compiler-Optimizations-main\scripts\..\c_sources\print_n_armstrong_numbers.c'
source_filename = "C:\\Users\\Ochitya Singhal\\Downloads\\ML-Assisted-Compiler-Optimizations-main\\scripts\\..\\c_sources\\print_n_armstrong_numbers.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [49 x i8] c"Enter the number of Armstrong numbers to print: \00", align 1
@.str.1 = private unnamed_addr constant [3 x i8] c"%d\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

; Function Attrs: nofree nounwind memory(write) uwtable
define dso_local range(i32 0, 2) i32 @is_armstrong(i32 noundef %0) local_unnamed_addr #0 {
  %2 = icmp eq i32 %0, 0
  br i1 %2, label %24, label %5

3:                                                ; preds = %5
  %4 = uitofp nneg i32 %9 to double
  br label %12

5:                                                ; preds = %1, %5
  %6 = phi i32 [ %8, %5 ], [ %0, %1 ]
  %7 = phi i32 [ %9, %5 ], [ 0, %1 ]
  %8 = sdiv i32 %6, 10
  %9 = add nuw nsw i32 %7, 1
  %10 = add i32 %6, 9
  %11 = icmp ult i32 %10, 19
  br i1 %11, label %3, label %5, !llvm.loop !5

12:                                               ; preds = %3, %12
  %13 = phi i32 [ %21, %12 ], [ %0, %3 ]
  %14 = phi i32 [ %20, %12 ], [ 0, %3 ]
  %15 = srem i32 %13, 10
  %16 = sitofp i32 %15 to double
  %17 = tail call double @pow(double noundef %16, double noundef %4) #6, !tbaa !7
  %18 = sitofp i32 %14 to double
  %19 = fadd double %17, %18
  %20 = fptosi double %19 to i32
  %21 = sdiv i32 %13, 10
  %22 = add i32 %13, 9
  %23 = icmp ult i32 %22, 19
  br i1 %23, label %24, label %12, !llvm.loop !11

24:                                               ; preds = %12, %1
  %25 = phi i32 [ 0, %1 ], [ %20, %12 ]
  %26 = icmp eq i32 %25, %0
  %27 = zext i1 %26 to i32
  ret i32 %27
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(write)
declare dso_local double @pow(double noundef, double noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #3 {
  %1 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #6
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str)
  %3 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1, ptr noundef nonnull %1)
  %4 = load i32, ptr %1, align 4, !tbaa !7
  %5 = icmp sgt i32 %4, 0
  br i1 %5, label %6, label %40

6:                                                ; preds = %0, %35
  %7 = phi i32 [ %37, %35 ], [ 1, %0 ]
  %8 = phi i32 [ %36, %35 ], [ 0, %0 ]
  br label %11

9:                                                ; preds = %11
  %10 = uitofp nneg i32 %15 to double
  br label %18

11:                                               ; preds = %6, %11
  %12 = phi i32 [ %14, %11 ], [ %7, %6 ]
  %13 = phi i32 [ %15, %11 ], [ 0, %6 ]
  %14 = sdiv i32 %12, 10
  %15 = add nuw nsw i32 %13, 1
  %16 = add i32 %12, 9
  %17 = icmp ult i32 %16, 19
  br i1 %17, label %9, label %11, !llvm.loop !5

18:                                               ; preds = %18, %9
  %19 = phi i32 [ %27, %18 ], [ %7, %9 ]
  %20 = phi i32 [ %26, %18 ], [ 0, %9 ]
  %21 = srem i32 %19, 10
  %22 = sitofp i32 %21 to double
  %23 = call double @pow(double noundef %22, double noundef %10) #6, !tbaa !7
  %24 = sitofp i32 %20 to double
  %25 = fadd double %23, %24
  %26 = fptosi double %25 to i32
  %27 = sdiv i32 %19, 10
  %28 = add i32 %19, 9
  %29 = icmp ult i32 %28, 19
  br i1 %29, label %30, label %18, !llvm.loop !11

30:                                               ; preds = %18
  %31 = icmp eq i32 %7, %26
  br i1 %31, label %32, label %35

32:                                               ; preds = %30
  %33 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, i32 noundef %7)
  %34 = add nsw i32 %8, 1
  br label %35

35:                                               ; preds = %32, %30
  %36 = phi i32 [ %34, %32 ], [ %8, %30 ]
  %37 = add nuw nsw i32 %7, 1
  %38 = load i32, ptr %1, align 4, !tbaa !7
  %39 = icmp slt i32 %36, %38
  br i1 %39, label %6, label %40, !llvm.loop !12

40:                                               ; preds = %35, %0
  %41 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #6
  ret i32 0
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr nocapture noundef readonly, ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #5

attributes #0 = { nofree nounwind memory(write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree nounwind willreturn memory(write) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nounwind }
attributes #6 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 1, !"MaxTLSAlign", i32 65536}
!4 = !{!"clang version 20.1.5"}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
!7 = !{!8, !8, i64 0}
!8 = !{!"int", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = distinct !{!11, !6}
!12 = distinct !{!12, !6}
