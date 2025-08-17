; ModuleID = 'C:\Users\Ochitya Singhal\Downloads\ML-Assisted-Compiler-Optimizations-main\scripts\..\c_sources\factorial_of_a_number.c'
source_filename = "C:\\Users\\Ochitya Singhal\\Downloads\\ML-Assisted-Compiler-Optimizations-main\\scripts\\..\\c_sources\\factorial_of_a_number.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [17 x i8] c"Enter a number: \00", align 1
@.str.1 = private unnamed_addr constant [3 x i8] c"%d\00", align 1
@.str.2 = private unnamed_addr constant [25 x i8] c"Factorial of %d is %llu\0A\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #3
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str)
  %3 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1, ptr noundef nonnull %1)
  %4 = load i32, ptr %1, align 4, !tbaa !5
  %5 = icmp slt i32 %4, 1
  br i1 %5, label %47, label %6

6:                                                ; preds = %0
  %7 = zext nneg i32 %4 to i64
  %8 = and i64 %7, 7
  %9 = icmp ult i32 %4, 8
  br i1 %9, label %34, label %10

10:                                               ; preds = %6
  %11 = and i64 %7, 2147483640
  br label %12

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 1, %10 ], [ %31, %12 ]
  %14 = phi i64 [ 1, %10 ], [ %30, %12 ]
  %15 = phi i64 [ 0, %10 ], [ %32, %12 ]
  %16 = mul i64 %14, %13
  %17 = add nuw nsw i64 %13, 1
  %18 = mul i64 %16, %17
  %19 = add nuw nsw i64 %13, 2
  %20 = mul i64 %18, %19
  %21 = add nuw nsw i64 %13, 3
  %22 = mul i64 %20, %21
  %23 = add nuw nsw i64 %13, 4
  %24 = mul i64 %22, %23
  %25 = add nuw nsw i64 %13, 5
  %26 = mul i64 %24, %25
  %27 = add nuw nsw i64 %13, 6
  %28 = mul i64 %26, %27
  %29 = add nuw nsw i64 %13, 7
  %30 = mul i64 %28, %29
  %31 = add nuw nsw i64 %13, 8
  %32 = add i64 %15, 8
  %33 = icmp eq i64 %32, %11
  br i1 %33, label %34, label %12, !llvm.loop !9

34:                                               ; preds = %12, %6
  %35 = phi i64 [ poison, %6 ], [ %30, %12 ]
  %36 = phi i64 [ 1, %6 ], [ %31, %12 ]
  %37 = phi i64 [ 1, %6 ], [ %30, %12 ]
  %38 = icmp eq i64 %8, 0
  br i1 %38, label %47, label %39

39:                                               ; preds = %34, %39
  %40 = phi i64 [ %44, %39 ], [ %36, %34 ]
  %41 = phi i64 [ %43, %39 ], [ %37, %34 ]
  %42 = phi i64 [ %45, %39 ], [ 0, %34 ]
  %43 = mul i64 %41, %40
  %44 = add nuw nsw i64 %40, 1
  %45 = add i64 %42, 1
  %46 = icmp eq i64 %45, %8
  br i1 %46, label %47, label %39, !llvm.loop !11

47:                                               ; preds = %34, %39, %0
  %48 = phi i64 [ 1, %0 ], [ %35, %34 ], [ %43, %39 ]
  %49 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, i32 noundef %4, i64 noundef %48)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #3
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr nocapture noundef readonly, ...) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

attributes #0 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 1, !"MaxTLSAlign", i32 65536}
!4 = !{!"clang version 20.1.5"}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !12}
!12 = !{!"llvm.loop.unroll.disable"}
