; ModuleID = 'C:\Users\Ochitya Singhal\Downloads\ML-Assisted-Compiler-Optimizations-main\scripts\..\c_sources\print_all_prime_numbers_in_an_interval.c'
source_filename = "C:\\Users\\Ochitya Singhal\\Downloads\\ML-Assisted-Compiler-Optimizations-main\\scripts\\..\\c_sources\\print_all_prime_numbers_in_an_interval.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [33 x i8] c"Enter the interval (start end): \00", align 1
@.str.1 = private unnamed_addr constant [6 x i8] c"%d %d\00", align 1
@.str.2 = private unnamed_addr constant [38 x i8] c"Prime numbers between %d and %d are: \00", align 1
@.str.3 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

; Function Attrs: nofree norecurse nosync nounwind memory(none) uwtable
define dso_local range(i32 0, 2) i32 @is_prime(i32 noundef %0) local_unnamed_addr #0 {
  %2 = icmp slt i32 %0, 2
  br i1 %2, label %13, label %3

3:                                                ; preds = %1
  %4 = icmp samesign ult i32 %0, 4
  br i1 %4, label %13, label %9

5:                                                ; preds = %9
  %6 = add nuw nsw i32 %10, 1
  %7 = mul nuw nsw i32 %6, %6
  %8 = icmp sgt i32 %7, %0
  br i1 %8, label %13, label %9, !llvm.loop !5

9:                                                ; preds = %3, %5
  %10 = phi i32 [ %6, %5 ], [ 2, %3 ]
  %11 = urem i32 %0, %10
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %5

13:                                               ; preds = %9, %5, %3, %1
  %14 = phi i32 [ 0, %1 ], [ 1, %3 ], [ 0, %9 ], [ 1, %5 ]
  ret i32 %14
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #2 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str)
  %4 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1, ptr noundef nonnull %1, ptr noundef nonnull %2)
  %5 = load i32, ptr %1, align 4, !tbaa !7
  %6 = load i32, ptr %2, align 4, !tbaa !7
  %7 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, i32 noundef %5, i32 noundef %6)
  %8 = load i32, ptr %1, align 4, !tbaa !7
  %9 = load i32, ptr %2, align 4, !tbaa !7
  %10 = icmp sgt i32 %8, %9
  br i1 %10, label %11, label %13

11:                                               ; preds = %30, %0
  %12 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #5
  ret i32 0

13:                                               ; preds = %0, %30
  %14 = phi i32 [ %31, %30 ], [ %9, %0 ]
  %15 = phi i32 [ %32, %30 ], [ %8, %0 ]
  %16 = icmp slt i32 %15, 2
  br i1 %16, label %30, label %17

17:                                               ; preds = %13
  %18 = icmp samesign ult i32 %15, 4
  br i1 %18, label %27, label %23

19:                                               ; preds = %23
  %20 = add nuw nsw i32 %24, 1
  %21 = mul nuw nsw i32 %20, %20
  %22 = icmp sgt i32 %21, %15
  br i1 %22, label %27, label %23, !llvm.loop !5

23:                                               ; preds = %17, %19
  %24 = phi i32 [ %20, %19 ], [ 2, %17 ]
  %25 = urem i32 %15, %24
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %30, label %19

27:                                               ; preds = %19, %17
  %28 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %15)
  %29 = load i32, ptr %2, align 4, !tbaa !7
  br label %30

30:                                               ; preds = %23, %13, %27
  %31 = phi i32 [ %14, %13 ], [ %29, %27 ], [ %14, %23 ]
  %32 = add nsw i32 %15, 1
  %33 = icmp slt i32 %15, %31
  br i1 %33, label %13, label %11, !llvm.loop !11
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #3

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr nocapture noundef readonly, ...) local_unnamed_addr #3

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #4

attributes #0 = { nofree norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind }
attributes #5 = { nounwind }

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
