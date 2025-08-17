; ModuleID = 'C:\Users\Ochitya Singhal\Downloads\ML-Assisted-Compiler-Optimizations-main\scripts\..\c_sources\data_structures.c'
source_filename = "C:\\Users\\Ochitya Singhal\\Downloads\\ML-Assisted-Compiler-Optimizations-main\\scripts\\..\\c_sources\\data_structures.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Student = type { [50 x i8], i32, float }

@front = dso_local local_unnamed_addr global i32 -1, align 4
@rear = dso_local local_unnamed_addr global i32 -1, align 4
@queue = dso_local local_unnamed_addr global [5 x i32] zeroinitializer, align 16
@top = dso_local local_unnamed_addr global i32 -1, align 4
@stack = dso_local local_unnamed_addr global [5 x i32] zeroinitializer, align 16
@head = dso_local local_unnamed_addr global ptr null, align 8
@.str = private unnamed_addr constant [4 x i8] c"%d \00", align 1
@__const.main.s1 = private unnamed_addr constant { [50 x i8], [2 x i8], i32, float } { [50 x i8] c"Alice\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", [2 x i8] zeroinitializer, i32 20, float 0x400E666660000000 }, align 4
@.str.2 = private unnamed_addr constant [10 x i8] c"Name: %s\0A\00", align 1
@.str.3 = private unnamed_addr constant [9 x i8] c"Age: %d\0A\00", align 1
@.str.4 = private unnamed_addr constant [11 x i8] c"GPA: %.2f\0A\00", align 1
@.str.5 = private unnamed_addr constant [14 x i8] c"Dequeued: %d\0A\00", align 1
@.str.6 = private unnamed_addr constant [12 x i8] c"Popped: %d\0A\00", align 1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @enqueue(i32 noundef %0) local_unnamed_addr #0 {
  %2 = load i32, ptr @rear, align 4, !tbaa !5
  %3 = icmp eq i32 %2, 4
  br i1 %3, label %12, label %4

4:                                                ; preds = %1
  %5 = load i32, ptr @front, align 4, !tbaa !5
  %6 = icmp eq i32 %5, -1
  br i1 %6, label %7, label %8

7:                                                ; preds = %4
  store i32 0, ptr @front, align 4, !tbaa !5
  br label %8

8:                                                ; preds = %7, %4
  %9 = add nsw i32 %2, 1
  store i32 %9, ptr @rear, align 4, !tbaa !5
  %10 = sext i32 %9 to i64
  %11 = getelementptr inbounds [5 x i32], ptr @queue, i64 0, i64 %10
  store i32 %0, ptr %11, align 4, !tbaa !5
  br label %12

12:                                               ; preds = %1, %8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local i32 @dequeue() local_unnamed_addr #0 {
  %1 = load i32, ptr @front, align 4, !tbaa !5
  %2 = icmp eq i32 %1, -1
  %3 = load i32, ptr @rear, align 4
  %4 = icmp sgt i32 %1, %3
  %5 = select i1 %2, i1 true, i1 %4
  br i1 %5, label %11, label %6

6:                                                ; preds = %0
  %7 = add nuw nsw i32 %1, 1
  store i32 %7, ptr @front, align 4, !tbaa !5
  %8 = sext i32 %1 to i64
  %9 = getelementptr inbounds [5 x i32], ptr @queue, i64 0, i64 %8
  %10 = load i32, ptr %9, align 4, !tbaa !5
  br label %11

11:                                               ; preds = %0, %6
  %12 = phi i32 [ %10, %6 ], [ -1, %0 ]
  ret i32 %12
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @push(i32 noundef %0) local_unnamed_addr #0 {
  %2 = load i32, ptr @top, align 4, !tbaa !5
  %3 = icmp eq i32 %2, 4
  br i1 %3, label %8, label %4

4:                                                ; preds = %1
  %5 = add nsw i32 %2, 1
  store i32 %5, ptr @top, align 4, !tbaa !5
  %6 = sext i32 %5 to i64
  %7 = getelementptr inbounds [5 x i32], ptr @stack, i64 0, i64 %6
  store i32 %0, ptr %7, align 4, !tbaa !5
  br label %8

8:                                                ; preds = %1, %4
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local i32 @pop() local_unnamed_addr #0 {
  %1 = load i32, ptr @top, align 4, !tbaa !5
  %2 = icmp eq i32 %1, -1
  br i1 %2, label %8, label %3

3:                                                ; preds = %0
  %4 = add nsw i32 %1, -1
  store i32 %4, ptr @top, align 4, !tbaa !5
  %5 = sext i32 %1 to i64
  %6 = getelementptr inbounds [5 x i32], ptr @stack, i64 0, i64 %5
  %7 = load i32, ptr %6, align 4, !tbaa !5
  br label %8

8:                                                ; preds = %0, %3
  %9 = phi i32 [ %7, %3 ], [ -1, %0 ]
  ret i32 %9
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none) uwtable
define dso_local void @insert(i32 noundef %0) local_unnamed_addr #1 {
  %2 = tail call dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #8
  store i32 %0, ptr %2, align 8, !tbaa !9
  %3 = load ptr, ptr @head, align 8, !tbaa !13
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store ptr %3, ptr %4, align 8, !tbaa !14
  store ptr %2, ptr @head, align 8, !tbaa !13
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @display() local_unnamed_addr #4 {
  %1 = load ptr, ptr @head, align 8, !tbaa !13
  %2 = icmp eq ptr %1, null
  br i1 %2, label %10, label %3

3:                                                ; preds = %0, %3
  %4 = phi ptr [ %8, %3 ], [ %1, %0 ]
  %5 = load i32, ptr %4, align 8, !tbaa !9
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %5)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = load ptr, ptr %7, align 8, !tbaa !13
  %9 = icmp eq ptr %8, null
  br i1 %9, label %10, label %3, !llvm.loop !15

10:                                               ; preds = %3, %0
  %11 = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #4 {
  %1 = alloca %struct.Student, align 4
  call void @llvm.lifetime.start.p0(i64 60, ptr nonnull %1) #9
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(60) %1, ptr noundef nonnull align 4 dereferenceable(60) @__const.main.s1, i64 60, i1 false)
  %2 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, ptr noundef nonnull %1)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %4 = load i32, ptr %3, align 4, !tbaa !17
  %5 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 56
  %7 = load float, ptr %6, align 4, !tbaa !20
  %8 = fpext float %7 to double
  %9 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4, double noundef %8)
  %10 = load i32, ptr @rear, align 4, !tbaa !5
  %11 = icmp eq i32 %10, 4
  %12 = load i32, ptr @front, align 4, !tbaa !5
  br i1 %11, label %26, label %13

13:                                               ; preds = %0
  %14 = icmp eq i32 %12, -1
  br i1 %14, label %15, label %16

15:                                               ; preds = %13
  store i32 0, ptr @front, align 4, !tbaa !5
  br label %16

16:                                               ; preds = %13, %15
  %17 = phi i32 [ %12, %13 ], [ 0, %15 ]
  %18 = add nsw i32 %10, 1
  store i32 %18, ptr @rear, align 4, !tbaa !5
  %19 = sext i32 %18 to i64
  %20 = getelementptr inbounds [5 x i32], ptr @queue, i64 0, i64 %19
  store i32 10, ptr %20, align 4, !tbaa !5
  %21 = icmp eq i32 %18, 4
  br i1 %21, label %26, label %22

22:                                               ; preds = %16
  %23 = add nsw i32 %10, 2
  store i32 %23, ptr @rear, align 4, !tbaa !5
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds [5 x i32], ptr @queue, i64 0, i64 %24
  store i32 20, ptr %25, align 4, !tbaa !5
  br label %26

26:                                               ; preds = %0, %16, %22
  %27 = phi i32 [ 4, %0 ], [ 4, %16 ], [ %23, %22 ]
  %28 = phi i32 [ %12, %0 ], [ %17, %16 ], [ %17, %22 ]
  %29 = icmp eq i32 %28, -1
  %30 = icmp sgt i32 %28, %27
  %31 = or i1 %29, %30
  br i1 %31, label %37, label %32

32:                                               ; preds = %26
  %33 = add nuw nsw i32 %28, 1
  store i32 %33, ptr @front, align 4, !tbaa !5
  %34 = sext i32 %28 to i64
  %35 = getelementptr inbounds [5 x i32], ptr @queue, i64 0, i64 %34
  %36 = load i32, ptr %35, align 4, !tbaa !5
  br label %37

37:                                               ; preds = %26, %32
  %38 = phi i32 [ %36, %32 ], [ -1, %26 ]
  %39 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, i32 noundef %38)
  %40 = load i32, ptr @top, align 4, !tbaa !5
  %41 = icmp eq i32 %40, 4
  br i1 %41, label %52, label %42

42:                                               ; preds = %37
  %43 = add nsw i32 %40, 1
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds [5 x i32], ptr @stack, i64 0, i64 %44
  store i32 30, ptr %45, align 4, !tbaa !5
  %46 = icmp eq i32 %43, 4
  br i1 %46, label %52, label %47

47:                                               ; preds = %42
  %48 = add nsw i32 %40, 2
  store i32 %48, ptr @top, align 4, !tbaa !5
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds [5 x i32], ptr @stack, i64 0, i64 %49
  store i32 40, ptr %50, align 4, !tbaa !5
  %51 = icmp eq i32 %48, -1
  br i1 %51, label %58, label %52

52:                                               ; preds = %37, %42, %47
  %53 = phi i32 [ %48, %47 ], [ 4, %42 ], [ 4, %37 ]
  %54 = add nsw i32 %53, -1
  store i32 %54, ptr @top, align 4, !tbaa !5
  %55 = sext i32 %53 to i64
  %56 = getelementptr inbounds [5 x i32], ptr @stack, i64 0, i64 %55
  %57 = load i32, ptr %56, align 4, !tbaa !5
  br label %58

58:                                               ; preds = %47, %52
  %59 = phi i32 [ %57, %52 ], [ -1, %47 ]
  %60 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6, i32 noundef %59)
  %61 = call dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #8
  store i32 50, ptr %61, align 8, !tbaa !9
  %62 = load ptr, ptr @head, align 8, !tbaa !13
  %63 = getelementptr inbounds nuw i8, ptr %61, i64 8
  store ptr %62, ptr %63, align 8, !tbaa !14
  %64 = call dereferenceable_or_null(16) ptr @malloc(i64 noundef 16) #8
  store i32 60, ptr %64, align 8, !tbaa !9
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 8
  store ptr %61, ptr %65, align 8, !tbaa !14
  store ptr %64, ptr @head, align 8, !tbaa !13
  br label %66

66:                                               ; preds = %58, %66
  %67 = phi ptr [ %71, %66 ], [ %64, %58 ]
  %68 = load i32, ptr %67, align 8, !tbaa !9
  %69 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %68)
  %70 = getelementptr inbounds nuw i8, ptr %67, i64 8
  %71 = load ptr, ptr %70, align 8, !tbaa !13
  %72 = icmp eq ptr %71, null
  br i1 %72, label %73, label %66, !llvm.loop !15

73:                                               ; preds = %66
  %74 = call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 60, ptr nonnull %1) #9
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #6

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #7

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nofree nounwind }
attributes #8 = { allocsize(0) }
attributes #9 = { nounwind }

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
!9 = !{!10, !6, i64 0}
!10 = !{!"Node", !6, i64 0, !11, i64 8}
!11 = !{!"p1 _ZTS4Node", !12, i64 0}
!12 = !{!"any pointer", !7, i64 0}
!13 = !{!11, !11, i64 0}
!14 = !{!10, !11, i64 8}
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.mustprogress"}
!17 = !{!18, !6, i64 52}
!18 = !{!"Student", !7, i64 0, !6, i64 52, !19, i64 56}
!19 = !{!"float", !7, i64 0}
!20 = !{!18, !19, i64 56}
