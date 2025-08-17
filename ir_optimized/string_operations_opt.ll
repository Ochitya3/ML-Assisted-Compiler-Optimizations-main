; ModuleID = 'C:\Users\Ochitya Singhal\Downloads\ML-Assisted-Compiler-Optimizations-main\scripts\..\ir\string_operations.ll'
source_filename = "C:\\Users\\Ochitya Singhal\\Downloads\\ML-Assisted-Compiler-Optimizations-main\\scripts\\..\\c_sources\\string_operations.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [21 x i8] c"Length of str1: %lu\0A\00", align 1
@.str.1 = private unnamed_addr constant [19 x i8] c"Copied string: %s\0A\00", align 1
@.str.2 = private unnamed_addr constant [25 x i8] c"Concatenated string: %s\0A\00", align 1
@.str.3 = private unnamed_addr constant [23 x i8] c"Comparison result: %d\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() local_unnamed_addr #0 {
  %1 = alloca i32, align 4
  %2 = alloca [50 x i8], align 16
  %3 = alloca [50 x i8], align 16
  %4 = alloca [100 x i8], align 16
  store i32 0, ptr %1, align 4
  call void @llvm.memset.p0.i64(ptr align 16 %2, i8 0, i64 50, i1 false)
  %5 = getelementptr inbounds nuw [50 x i8], ptr %2, i32 0, i32 0
  store i8 72, ptr %5, align 16
  %6 = getelementptr inbounds nuw [50 x i8], ptr %2, i32 0, i32 1
  store i8 101, ptr %6, align 1
  %7 = getelementptr inbounds nuw [50 x i8], ptr %2, i32 0, i32 2
  store i8 108, ptr %7, align 2
  %8 = getelementptr inbounds nuw [50 x i8], ptr %2, i32 0, i32 3
  store i8 108, ptr %8, align 1
  %9 = getelementptr inbounds nuw [50 x i8], ptr %2, i32 0, i32 4
  store i8 111, ptr %9, align 4
  call void @llvm.memset.p0.i64(ptr align 16 %3, i8 0, i64 50, i1 false)
  %10 = getelementptr inbounds nuw [50 x i8], ptr %3, i32 0, i32 0
  store i8 87, ptr %10, align 16
  %11 = getelementptr inbounds nuw [50 x i8], ptr %3, i32 0, i32 1
  store i8 111, ptr %11, align 1
  %12 = getelementptr inbounds nuw [50 x i8], ptr %3, i32 0, i32 2
  store i8 114, ptr %12, align 2
  %13 = getelementptr inbounds nuw [50 x i8], ptr %3, i32 0, i32 3
  store i8 108, ptr %13, align 1
  %14 = getelementptr inbounds nuw [50 x i8], ptr %3, i32 0, i32 4
  store i8 100, ptr %14, align 4
  %15 = getelementptr inbounds nuw [50 x i8], ptr %2, i64 0, i64 0
  %16 = call i64 @strlen(ptr noundef %15) #5
  %17 = call i32 (ptr, ...) @printf(ptr noundef @.str, i64 noundef %16)
  %18 = getelementptr inbounds nuw [100 x i8], ptr %4, i64 0, i64 0
  %19 = getelementptr inbounds nuw [50 x i8], ptr %2, i64 0, i64 0
  %20 = call ptr @strcpy(ptr noundef %18, ptr noundef %19) #5
  %21 = getelementptr inbounds nuw [100 x i8], ptr %4, i64 0, i64 0
  %22 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, ptr noundef %21)
  %23 = getelementptr inbounds nuw [50 x i8], ptr %2, i64 0, i64 0
  %24 = getelementptr inbounds nuw [50 x i8], ptr %3, i64 0, i64 0
  %25 = call ptr @strcat(ptr noundef %23, ptr noundef %24) #5
  %26 = getelementptr inbounds nuw [50 x i8], ptr %2, i64 0, i64 0
  %27 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, ptr noundef %26)
  %28 = getelementptr inbounds nuw [50 x i8], ptr %2, i64 0, i64 0
  %29 = getelementptr inbounds nuw [50 x i8], ptr %3, i64 0, i64 0
  %30 = call i32 @strcmp(ptr noundef %28, ptr noundef %29) #5
  %31 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %30)
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #1

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #2

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr nocapture noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare dso_local ptr @strcpy(ptr noalias noundef returned writeonly, ptr noalias nocapture noundef readonly) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: readwrite)
declare dso_local ptr @strcat(ptr noalias noundef returned, ptr noalias nocapture noundef readonly) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strcmp(ptr nocapture noundef, ptr nocapture noundef) local_unnamed_addr #3

attributes #0 = { noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nounwind willreturn memory(argmem: readwrite) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 1, !"MaxTLSAlign", i32 65536}
!4 = !{!"clang version 20.1.5"}
