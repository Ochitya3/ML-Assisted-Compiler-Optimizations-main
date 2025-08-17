; ModuleID = 'C:\Users\Ochitya Singhal\Downloads\ML-Assisted-Compiler-Optimizations-main\scripts\..\c_sources\check_prime_number.c'
source_filename = "C:\\Users\\Ochitya Singhal\\Downloads\\ML-Assisted-Compiler-Optimizations-main\\scripts\\..\\c_sources\\check_prime_number.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str.1 = private unnamed_addr constant [3 x i8] c"%d\00", align 1
@.str.2 = private unnamed_addr constant [20 x i8] c"%d is prime number.\00", align 1
@.str.3 = private unnamed_addr constant [26 x i8] c"%d is not a prime number.\00", align 1
@str = private unnamed_addr constant [18 x i8] c"Enter value of n:\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local void @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #5
  %2 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  %3 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.1, ptr noundef nonnull %1)
  %4 = load i32, ptr %1, align 4, !tbaa !5
  %5 = icmp slt i32 %4, 1
  br i1 %5, label %44, label %6

6:                                                ; preds = %0
  %7 = icmp ult i32 %4, 8
  br i1 %7, label %29, label %8

8:                                                ; preds = %6
  %9 = and i32 %4, 2147483640
  %10 = or disjoint i32 %9, 1
  br label %11

11:                                               ; preds = %11, %8
  %12 = phi i32 [ 0, %8 ], [ %22, %11 ]
  %13 = phi <4 x i32> [ <i32 undef, i32 0, i32 0, i32 0>, %8 ], [ %20, %11 ]
  %14 = phi <4 x i32> [ zeroinitializer, %8 ], [ %21, %11 ]
  %15 = phi <4 x i32> [ <i32 1, i32 2, i32 3, i32 4>, %8 ], [ %23, %11 ]
  %16 = and <4 x i32> %15, splat (i32 1)
  %17 = and <4 x i32> %15, splat (i32 1)
  %18 = xor <4 x i32> %16, splat (i32 1)
  %19 = xor <4 x i32> %17, splat (i32 1)
  %20 = add <4 x i32> %18, %13
  %21 = add <4 x i32> %19, %14
  %22 = add nuw i32 %12, 8
  %23 = add <4 x i32> %15, splat (i32 8)
  %24 = icmp eq i32 %22, %9
  br i1 %24, label %25, label %11, !llvm.loop !9

25:                                               ; preds = %11
  %26 = add <4 x i32> %21, %20
  %27 = call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %26)
  %28 = icmp eq i32 %4, %9
  br i1 %28, label %40, label %29

29:                                               ; preds = %6, %25
  %30 = phi i32 [ undef, %6 ], [ %27, %25 ]
  %31 = phi i32 [ 1, %6 ], [ %10, %25 ]
  br label %32

32:                                               ; preds = %29, %32
  %33 = phi i32 [ %37, %32 ], [ %30, %29 ]
  %34 = phi i32 [ %38, %32 ], [ %31, %29 ]
  %35 = and i32 %34, 1
  %36 = xor i32 %35, 1
  %37 = add i32 %36, %33
  %38 = add nuw i32 %34, 1
  %39 = icmp eq i32 %34, %4
  br i1 %39, label %40, label %32, !llvm.loop !13

40:                                               ; preds = %32, %25
  %41 = phi i32 [ %27, %25 ], [ %37, %32 ]
  %42 = icmp eq i32 %41, 2
  %43 = select i1 %42, ptr @.str.2, ptr @.str.3
  br label %44

44:                                               ; preds = %40, %0
  %45 = phi ptr [ @.str.2, %0 ], [ %43, %40 ]
  %46 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) %45, i32 noundef %4)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #5
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr nocapture noundef readonly, ...) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr nocapture noundef readonly) local_unnamed_addr #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v4i32(<4 x i32>) #4

attributes #0 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }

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
!9 = distinct !{!9, !10, !11, !12}
!10 = !{!"llvm.loop.mustprogress"}
!11 = !{!"llvm.loop.isvectorized", i32 1}
!12 = !{!"llvm.loop.unroll.runtime.disable"}
!13 = distinct !{!13, !10, !12, !11}
