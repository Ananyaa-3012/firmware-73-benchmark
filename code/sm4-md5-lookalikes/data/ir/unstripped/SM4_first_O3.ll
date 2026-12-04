source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@Lucifer__outerbridge__DFLTKY_at_3090 = local_unnamed_addr constant [16 x i8] c"\01#Eg\89\AB\CD\EF\FE\DC\BA\98vT2\10"
@global_var_45040 = global i64 0
@global_var_5040 = global i64 0
@global_var_400 = global i64 0
@global_var_8000 = local_unnamed_addr global i64 0
@0 = external global i32
@global_var_3010 = external local_unnamed_addr constant i128
@global_var_3020 = external local_unnamed_addr constant i128
@global_var_3030 = external local_unnamed_addr constant i128
@global_var_30a0 = external local_unnamed_addr constant i128
@global_var_3040 = external local_unnamed_addr constant i128
@global_var_3050 = external local_unnamed_addr constant i128
@global_var_3060 = external local_unnamed_addr constant i128
@global_var_3070 = external local_unnamed_addr constant i128
@global_var_3080 = external local_unnamed_addr constant i128
@global_var_5020 = local_unnamed_addr global i8 0
@global_var_85040 = external global i8*





define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1080:
  %0 = alloca i64
  %storemerge.reg2mem = alloca i64
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-56 = alloca i128, align 8
  %stack_var_-216 = alloca i128, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-344 = alloca i64, align 8
  %3 = load i128, i128* @global_var_3010, align 8
  %4 = call i128 @__asm_movdqa(i128 %3)
  %5 = call i128 @__asm_movdqa(i128 21528975894082904090066538856997790465)
  %6 = call i64 @__readfsqword(i64 40)
  %7 = ptrtoint i64* %stack_var_-72 to i64
  %8 = call i64 @__asm_movaps(i128 %4)
  %9 = sext i64 %8 to i128
  store i128 %9, i128* %stack_var_-216, align 8
  %10 = load i128, i128* @global_var_3020, align 8
  %11 = call i128 @__asm_movdqa(i128 %10)
  %12 = ptrtoint i64* %stack_var_-344 to i64
  %13 = call i64 @__asm_movaps(i128 %5)
  store i64 %13, i64* %stack_var_-72, align 8
  %14 = call i64 @__asm_movaps(i128 %11)
  %15 = load i128, i128* @global_var_3030, align 8
  %16 = call i128 @__asm_movdqa(i128 %15)
  %17 = call i64 @__asm_movaps(i128 %5)
  %18 = sext i64 %17 to i128
  store i128 %18, i128* %stack_var_-56, align 8
  %19 = load i128, i128* @global_var_30a0, align 8
  %20 = call i128 @__asm_movdqa(i128 %19)
  %21 = call i64 @__asm_movaps(i128 %16)
  %22 = load i128, i128* @global_var_3040, align 8
  %23 = call i128 @__asm_movdqa(i128 %22)
  %24 = call i64 @__asm_movaps(i128 %20)
  %25 = call i64 @__asm_movaps(i128 %23)
  %26 = load i128, i128* @global_var_3050, align 8
  %27 = call i128 @__asm_movdqa(i128 %26)
  %28 = call i64 @__asm_movaps(i128 %27)
  %29 = load i128, i128* @global_var_3060, align 8
  %30 = call i128 @__asm_movdqa(i128 %29)
  %31 = call i64 @__asm_movaps(i128 %30)
  %32 = load i128, i128* @global_var_3070, align 8
  %33 = call i128 @__asm_movdqa(i128 %32)
  %34 = call i64 @__asm_movaps(i128 %33)
  %35 = load i128, i128* @global_var_3080, align 8
  %36 = call i128 @__asm_movdqa(i128 %35)
  %37 = call i64 @__asm_movaps(i128 %36)
  %38 = call i64 @sms4_set_encrypt_key(i64 %12, i64 %7)
  %39 = bitcast i128* %stack_var_-216 to i64*
  %40 = call i32 @memcmp(i64* nonnull %stack_var_-344, i64* nonnull %39, i32 128)
  %41 = icmp eq i32 %40, 0
  %42 = icmp eq i1 %41, false
  store i64 4294967295, i64* %storemerge.reg2mem
  br i1 %42, label %dec_label_pc_11b6, label %dec_label_pc_1173

dec_label_pc_1173:                                ; preds = %dec_label_pc_1080
  %43 = call i64 @sms4_encrypt(i64* nonnull %stack_var_-344, i128* nonnull %stack_var_-56, i64* nonnull %stack_var_-88)
  %44 = load i64, i64* %stack_var_-88, align 8
  %45 = icmp eq i64 %44, %24
  %46 = icmp eq i64 %2, %1
  %47 = icmp eq i1 %46, %45
  %48 = icmp eq i1 %47, false
  %49 = select i1 %48, i64 4294967295, i64 0
  store i64 %49, i64* %storemerge.reg2mem
  br label %dec_label_pc_11b6

dec_label_pc_11b6:                                ; preds = %dec_label_pc_1080, %dec_label_pc_1173
  %50 = call i64 @__readfsqword(i64 40)
  %51 = icmp eq i64 %6, %50
  %52 = icmp eq i1 %51, false
  br i1 %52, label %dec_label_pc_11d7, label %dec_label_pc_11c9

dec_label_pc_11c9:                                ; preds = %dec_label_pc_11b6
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload

dec_label_pc_11d7:                                ; preds = %dec_label_pc_11b6
  call void @__stack_chk_fail()
  ret i64 ptrtoint (i32* @0 to i64)

; uselistorder directives
  uselistorder i128 %5, { 1, 0 }
  uselistorder i64* %stack_var_-88, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder label %dec_label_pc_11b6, { 1, 0 }
}






define i64 @sms4_init_sbox32() local_unnamed_addr {
dec_label_pc_12d0:
  %0 = alloca i128
  %rax.0.reg2mem = alloca i64
  %rdi.0.reg2mem = alloca i64
  %rdx.0.reg2mem = alloca i64
  %rcx.0.reg2mem = alloca i64
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i128 @__asm_pxor(i128 %1, i128 %1)
  %4 = call i128 @__asm_pxor(i128 %2, i128 %2)
  store i64 ptrtoint (i64* @global_var_5040 to i64), i64* %rcx.0.reg2mem
  store i64 ptrtoint (i64* @global_var_45040 to i64), i64* %rdx.0.reg2mem
  store i64 ptrtoint (i8** @global_var_85040 to i64), i64* %rdi.0.reg2mem
  br label %dec_label_pc_1300

dec_label_pc_1300:                                ; preds = %dec_label_pc_138f, %dec_label_pc_12d0
  %rdi.0.reload = load i64, i64* %rdi.0.reg2mem
  %rdx.0.reload = load i64, i64* %rdx.0.reg2mem
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %5 = inttoptr i64 %rdi.0.reload to i8*
  %6 = load i8, i8* %5, align 1
  %7 = zext i8 %6 to i32
  %8 = mul i32 %7, 256
  %9 = call i128 @__asm_movd(i32 %8)
  %10 = call i128 @__asm_punpcklwd(i128 %9, i128 %9)
  %11 = call i128 @__asm_pshufd(i128 %10, i8 0)
  store i64 0, i64* %rax.0.reg2mem
  br label %dec_label_pc_1318

dec_label_pc_1318:                                ; preds = %dec_label_pc_1318, %dec_label_pc_1300
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %12 = add i64 %rax.0.reload, ptrtoint (i8** @global_var_85040 to i64)
  %13 = inttoptr i64 %12 to i128*
  %14 = load i128, i128* %13, align 8
  %15 = call i128 @__asm_movdqa(i128 %14)
  %16 = call i128 @__asm_movdqa(i128 %15)
  %17 = call i128 @__asm_punpckhbw(i128 %15, i128 %3)
  %18 = call i128 @__asm_punpcklbw(i128 %16, i128 %3)
  %19 = call i128 @__asm_por(i128 %17, i128 %11)
  %20 = call i128 @__asm_por(i128 %18, i128 %11)
  %21 = call i128 @__asm_movdqa(i128 %19)
  %22 = call i128 @__asm_punpckhwd(i128 %19, i128 %4)
  %23 = call i128 @__asm_movdqa(i128 %20)
  %24 = call i128 @__asm_punpcklwd(i128 %21, i128 %4)
  %25 = call i128 @__asm_punpckhwd(i128 %20, i128 %4)
  %26 = call i64 @__asm_movaps(i128 %22)
  %27 = mul i64 %rax.0.reload, 4
  %28 = add i64 %27, %rdx.0.reload
  %29 = add i64 %28, 48
  %30 = sext i64 %26 to i128
  %31 = inttoptr i64 %29 to i128*
  store i128 %30, i128* %31, align 8
  %32 = call i128 @__asm_punpcklwd(i128 %23, i128 %4)
  %33 = call i64 @__asm_movaps(i128 %25)
  %34 = add i64 %28, 16
  %35 = sext i64 %33 to i128
  %36 = inttoptr i64 %34 to i128*
  store i128 %35, i128* %36, align 8
  %37 = call i128 @__asm_pslld(i128 %22, i8 16)
  %38 = call i64 @__asm_movaps(i128 %32)
  %39 = sext i64 %38 to i128
  %40 = inttoptr i64 %28 to i128*
  store i128 %39, i128* %40, align 8
  %41 = call i128 @__asm_pslld(i128 %25, i8 16)
  %42 = call i128 @__asm_pslld(i128 %32, i8 16)
  %43 = call i64 @__asm_movaps(i128 %24)
  %44 = add i64 %28, 32
  %45 = sext i64 %43 to i128
  %46 = inttoptr i64 %44 to i128*
  store i128 %45, i128* %46, align 8
  %47 = call i128 @__asm_pslld(i128 %24, i8 16)
  %48 = call i64 @__asm_movaps(i128 %42)
  %49 = add i64 %27, %rcx.0.reload
  %50 = sext i64 %48 to i128
  %51 = inttoptr i64 %49 to i128*
  store i128 %50, i128* %51, align 8
  %52 = call i64 @__asm_movaps(i128 %41)
  %53 = add i64 %49, 16
  %54 = sext i64 %52 to i128
  %55 = inttoptr i64 %53 to i128*
  store i128 %54, i128* %55, align 8
  %56 = call i64 @__asm_movaps(i128 %47)
  %57 = add i64 %49, 32
  %58 = sext i64 %56 to i128
  %59 = inttoptr i64 %57 to i128*
  store i128 %58, i128* %59, align 8
  %60 = call i64 @__asm_movaps(i128 %37)
  %61 = add i64 %49, 48
  %62 = sext i64 %60 to i128
  %63 = inttoptr i64 %61 to i128*
  store i128 %62, i128* %63, align 8
  %64 = add nuw nsw i64 %rax.0.reload, 16
  %65 = icmp eq i64 %rax.0.reload, 240
  %66 = icmp eq i1 %65, false
  store i64 %64, i64* %rax.0.reg2mem
  br i1 %66, label %dec_label_pc_1318, label %dec_label_pc_138f

dec_label_pc_138f:                                ; preds = %dec_label_pc_1318
  %67 = add i64 %rdx.0.reload, ptrtoint (i64* @global_var_400 to i64)
  %68 = add i64 %rdi.0.reload, 1
  %69 = add i64 %rcx.0.reload, ptrtoint (i64* @global_var_400 to i64)
  %70 = icmp eq i64 %67, ptrtoint (i8** @global_var_85040 to i64)
  %71 = icmp eq i1 %70, false
  store i64 %69, i64* %rcx.0.reg2mem
  store i64 %67, i64* %rdx.0.reg2mem
  store i64 %68, i64* %rdi.0.reg2mem
  br i1 %71, label %dec_label_pc_1300, label %dec_label_pc_13aa

dec_label_pc_13aa:                                ; preds = %dec_label_pc_138f
  ret i64 256

; uselistorder directives
  uselistorder i128 %32, { 1, 0 }
  uselistorder i64 %27, { 1, 0 }
  uselistorder i128 %25, { 1, 0 }
  uselistorder i128 %24, { 1, 0 }
  uselistorder i128 %22, { 1, 0 }
  uselistorder i128 %20, { 1, 0 }
  uselistorder i128 %19, { 1, 0 }
  uselistorder i128 %15, { 1, 0 }
  uselistorder i64 %rax.0.reload, { 0, 1, 3, 2 }
  uselistorder i128 %11, { 1, 0 }
  uselistorder i128 %9, { 1, 0 }
  uselistorder i64 %rdi.0.reload, { 1, 0 }
  uselistorder i128 %4, { 0, 3, 2, 1 }
  uselistorder i128 %3, { 1, 0 }
  uselistorder i64* %rcx.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rdx.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rdi.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 1, 0, 2 }
  uselistorder i128* %0, { 1, 0 }
  uselistorder i8 0, { 1, 2, 0 }
  uselistorder i64 ptrtoint (i8** @global_var_85040 to i64), { 2, 1, 0 }
  uselistorder i64 0, { 0, 8, 2, 3, 1, 9, 4, 5, 6, 7 }
}

define i64 @sms4_set_encrypt_key(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg2, 4
  %3 = inttoptr i64 %2 to i8*
  %4 = load i8, i8* %3, align 1
  %5 = add i64 %arg2, 7
  %6 = inttoptr i64 %5 to i8*
  %7 = load i8, i8* %6, align 1
  %8 = zext i8 %7 to i64
  %9 = add i64 %arg2, 11
  %10 = inttoptr i64 %9 to i8*
  %11 = load i8, i8* %10, align 1
  %12 = zext i8 %11 to i64
  %13 = add i64 %arg2, 15
  %14 = inttoptr i64 %13 to i8*
  %15 = load i8, i8* %14, align 1
  %16 = zext i8 %15 to i64
  %17 = zext i8 %4 to i64
  %18 = mul i64 %17, 16777216
  %19 = add i64 %arg2, 3
  %20 = inttoptr i64 %19 to i8*
  %21 = load i8, i8* %20, align 1
  %22 = zext i8 %21 to i64
  %23 = add nuw nsw i64 %18, 4023233417
  %24 = add nuw nsw i64 %23, %8
  %25 = add i64 %arg2, 5
  %26 = inttoptr i64 %25 to i8*
  %27 = load i8, i8* %26, align 1
  %28 = zext i8 %27 to i64
  %29 = mul i64 %28, 65536
  %30 = add nuw nsw i64 %24, %29
  %31 = add i64 %arg2, 6
  %32 = inttoptr i64 %31 to i8*
  %33 = load i8, i8* %32, align 1
  %34 = zext i8 %33 to i64
  %35 = mul i64 %34, 256
  %36 = add nuw nsw i64 %30, %35
  %37 = add i64 %arg2, 8
  %38 = inttoptr i64 %37 to i8*
  %39 = load i8, i8* %38, align 1
  %40 = zext i8 %39 to i64
  %41 = mul i64 %40, 16777216
  %42 = add i64 %arg2, 9
  %43 = inttoptr i64 %42 to i8*
  %44 = load i8, i8* %43, align 1
  %45 = zext i8 %44 to i64
  %46 = mul i64 %45, 65536
  %47 = add i64 %arg2, 10
  %48 = inttoptr i64 %47 to i8*
  %49 = load i8, i8* %48, align 1
  %50 = zext i8 %49 to i64
  %51 = mul i64 %50, 256
  %52 = add nuw nsw i64 %12, 2562383102
  %53 = add nuw nsw i64 %52, %41
  %54 = add nuw nsw i64 %53, %46
  %55 = add nuw nsw i64 %54, %51
  %56 = add i64 %arg2, 12
  %57 = inttoptr i64 %56 to i8*
  %58 = load i8, i8* %57, align 1
  %59 = zext i8 %58 to i64
  %60 = mul i64 %59, 16777216
  %61 = add i64 %arg2, 13
  %62 = inttoptr i64 %61 to i8*
  %63 = load i8, i8* %62, align 1
  %64 = zext i8 %63 to i64
  %65 = mul i64 %64, 65536
  %66 = add i64 %arg2, 14
  %67 = inttoptr i64 %66 to i8*
  %68 = load i8, i8* %67, align 1
  %69 = zext i8 %68 to i64
  %70 = mul i64 %69, 256
  %71 = add nuw nsw i64 %16, 271733878
  %72 = add nuw nsw i64 %71, %60
  %73 = add nuw nsw i64 %72, %65
  %74 = add nuw nsw i64 %73, %70
  %75 = mul i64 %1, 16777216
  %76 = and i64 %75, 4278190080
  %77 = add i64 %arg2, 1
  %78 = inttoptr i64 %77 to i8*
  %79 = load i8, i8* %78, align 1
  %80 = add i64 %arg2, 2
  %81 = inttoptr i64 %80 to i8*
  %82 = load i8, i8* %81, align 1
  %83 = zext i8 %79 to i64
  %84 = mul i64 %83, 65536
  %85 = zext i8 %82 to i64
  %86 = mul i64 %85, 256
  %87 = add nuw nsw i64 %36, 3250441966
  %88 = add i64 %87, %55
  %89 = add nuw nsw i64 %76, 1343019607
  %90 = add nuw nsw i64 %89, %22
  %91 = add nuw nsw i64 %90, %36
  %92 = add i64 %91, %84
  %93 = add i64 %92, %86
  %94 = add nuw nsw i64 %74, %55
  %95 = trunc i64 %88 to i32
  %96 = add i64 %arg1, 4
  %97 = inttoptr i64 %96 to i32*
  store i32 %95, i32* %97, align 4
  %98 = add nuw nsw i64 %94, 1200080426
  %99 = add nuw nsw i64 %74, 4249261313
  %100 = add i64 %99, %93
  %101 = trunc i64 %93 to i32
  %102 = inttoptr i64 %arg1 to i32*
  store i32 %101, i32* %102, align 4
  %103 = trunc i64 %98 to i32
  %104 = add i64 %arg1, 8
  %105 = inttoptr i64 %104 to i32*
  store i32 %103, i32* %105, align 4
  %106 = add i64 %98, %88
  %107 = add i64 %88, 2336552879
  %108 = add i64 %107, %93
  %109 = add nuw nsw i64 %94, 1159739325
  %110 = add i64 %109, %100
  %111 = add i64 %106, 2304563134
  %112 = add i64 %100, 1236535329
  %113 = add i64 %112, %108
  %114 = add i64 %110, %106
  %115 = trunc i64 %100 to i32
  %116 = add i64 %arg1, 12
  %117 = inttoptr i64 %116 to i32*
  store i32 %115, i32* %117, align 4
  %118 = add i64 %111, %108
  %119 = trunc i64 %108 to i32
  %120 = add i64 %arg1, 16
  %121 = inttoptr i64 %120 to i32*
  store i32 %119, i32* %121, align 4
  %122 = add i64 %110, 38016083
  %123 = add i64 %122, %113
  %124 = add i64 %118, 3225465664
  %125 = trunc i64 %111 to i32
  %126 = add i64 %arg1, 20
  %127 = inttoptr i64 %126 to i32*
  store i32 %125, i32* %127, align 4
  %128 = add i64 %114, 1930665832
  %129 = trunc i64 %110 to i32
  %130 = add i64 %arg1, 24
  %131 = inttoptr i64 %130 to i32*
  store i32 %129, i32* %131, align 4
  %132 = add i64 %124, %113
  %133 = add i64 %128, %118
  %134 = trunc i64 %124 to i32
  %135 = add i64 %arg1, 32
  %136 = inttoptr i64 %135 to i32*
  store i32 %134, i32* %136, align 4
  %137 = add i64 %132, 3889429448
  %138 = trunc i64 %113 to i32
  %139 = add i64 %arg1, 28
  %140 = inttoptr i64 %139 to i32*
  store i32 %138, i32* %140, align 4
  %141 = add i64 %114, 3094197333
  %142 = add i64 %141, %123
  %143 = add i64 %137, %123
  %144 = trunc i64 %128 to i32
  %145 = add i64 %arg1, 36
  %146 = inttoptr i64 %145 to i32*
  store i32 %144, i32* %146, align 4
  %147 = add i64 %133, 2205661974
  %148 = add i64 %147, %132
  %149 = trunc i64 %137 to i32
  %150 = add i64 %arg1, 44
  %151 = inttoptr i64 %150 to i32*
  store i32 %149, i32* %151, align 4
  %152 = add i64 %143, 4243563512
  %153 = trunc i64 %123 to i32
  %154 = add i64 %arg1, 40
  %155 = inttoptr i64 %154 to i32*
  store i32 %153, i32* %155, align 4
  %156 = add i64 %133, 183087511
  %157 = add i64 %156, %142
  %158 = add i64 %152, %142
  %159 = trunc i64 %147 to i32
  %160 = add i64 %arg1, 48
  %161 = inttoptr i64 %160 to i32*
  store i32 %159, i32* %161, align 4
  %162 = add i64 %148, 1962821714
  %163 = trunc i64 %152 to i32
  %164 = add i64 %arg1, 56
  %165 = inttoptr i64 %164 to i32*
  store i32 %163, i32* %165, align 4
  %166 = add i64 %162, %143
  %167 = add i64 %158, 4259657740
  %168 = trunc i64 %142 to i32
  %169 = add i64 %arg1, 52
  %170 = inttoptr i64 %169 to i32*
  store i32 %168, i32* %170, align 4
  %171 = add i64 %148, 868091074
  %172 = add i64 %171, %157
  %173 = trunc i64 %162 to i32
  %174 = add i64 %arg1, 60
  %175 = inttoptr i64 %174 to i32*
  store i32 %173, i32* %175, align 4
  %176 = add i64 %166, 1221489569
  %177 = add i64 %172, 799673734
  %178 = add i64 %177, %166
  %179 = trunc i64 %157 to i32
  %180 = add i64 %arg1, 64
  %181 = inttoptr i64 %180 to i32*
  store i32 %179, i32* %181, align 4
  %182 = add i64 %167, %157
  %183 = add i64 %176, %158
  %184 = trunc i64 %167 to i32
  %185 = add i64 %arg1, 68
  %186 = inttoptr i64 %185 to i32*
  store i32 %184, i32* %186, align 4
  %187 = add i64 %182, 3936430074
  %188 = add i64 %183, 40719633
  %189 = trunc i64 %172 to i32
  %190 = add i64 %arg1, 76
  %191 = inttoptr i64 %190 to i32*
  store i32 %189, i32* %191, align 4
  %192 = add i64 %187, %172
  %193 = add i64 %188, %182
  %194 = add i64 %178, 4278252874
  %195 = add i64 %194, %183
  %196 = trunc i64 %187 to i32
  %197 = add i64 %arg1, 80
  %198 = inttoptr i64 %197 to i32*
  store i32 %196, i32* %198, align 4
  %199 = add i64 %192, 3299628645
  %200 = trunc i64 %188 to i32
  %201 = add i64 %arg1, 84
  %202 = inttoptr i64 %201 to i32*
  store i32 %200, i32* %202, align 4
  %203 = add i64 %193, 768354193
  %204 = add i64 %195, 737742449
  %205 = add i64 %204, %193
  %206 = trunc i64 %178 to i32
  %207 = add i64 %arg1, 88
  %208 = inttoptr i64 %207 to i32*
  store i32 %206, i32* %208, align 4
  %209 = add i64 %199, %178
  %210 = add i64 %203, %192
  %211 = trunc i64 %199 to i32
  %212 = add i64 %arg1, 92
  %213 = inttoptr i64 %212 to i32*
  store i32 %211, i32* %213, align 4
  %214 = add i64 %209, 2399980690
  %215 = trunc i64 %203 to i32
  %216 = add i64 %arg1, 96
  %217 = inttoptr i64 %216 to i32*
  store i32 %215, i32* %217, align 4
  %218 = add i64 %210, 1244705846
  %219 = add i64 %205, 901220295
  %220 = add i64 %219, %210
  %221 = trunc i64 %220 to i32
  %222 = trunc i64 %195 to i32
  %223 = add i64 %arg1, 100
  %224 = inttoptr i64 %223 to i32*
  store i32 %222, i32* %224, align 4
  %225 = add i64 %195, 1309151649
  %226 = add i64 %225, %214
  %227 = trunc i64 %226 to i32
  %228 = add i64 %arg1, 116
  %229 = inttoptr i64 %228 to i32*
  store i32 %227, i32* %229, align 4
  %230 = add i64 %209, 1279770311
  %231 = add i64 %230, %218
  %232 = trunc i64 %231 to i32
  %233 = trunc i64 %176 to i32
  %234 = add i64 %arg1, 72
  %235 = inttoptr i64 %234 to i32*
  store i32 %233, i32* %235, align 4
  %236 = trunc i64 %214 to i32
  %237 = add i64 %arg1, 104
  %238 = inttoptr i64 %237 to i32*
  store i32 %236, i32* %238, align 4
  %239 = trunc i64 %218 to i32
  %240 = add i64 %arg1, 108
  %241 = inttoptr i64 %240 to i32*
  store i32 %239, i32* %241, align 4
  %242 = trunc i64 %205 to i32
  %243 = add i64 %arg1, 112
  %244 = inttoptr i64 %243 to i32*
  store i32 %242, i32* %244, align 4
  %245 = add i64 %arg1, 120
  %246 = inttoptr i64 %245 to i32*
  store i32 %232, i32* %246, align 4
  %247 = add i64 %arg1, 124
  %248 = inttoptr i64 %247 to i32*
  store i32 %221, i32* %248, align 4
  ret i64 %arg1

; uselistorder directives
  uselistorder i64 %203, { 1, 0 }
  uselistorder i64 %199, { 1, 0 }
  uselistorder i64 %188, { 1, 0 }
  uselistorder i64 %187, { 1, 0 }
  uselistorder i64 %176, { 1, 0 }
  uselistorder i64 %167, { 1, 0 }
  uselistorder i64 %162, { 1, 0 }
  uselistorder i64 %157, { 1, 2, 0 }
  uselistorder i64 %152, { 1, 0 }
  uselistorder i64 %147, { 1, 0 }
  uselistorder i64 %142, { 2, 1, 0 }
  uselistorder i64 %137, { 1, 0 }
  uselistorder i64 %128, { 1, 0 }
  uselistorder i64 %124, { 1, 0 }
  uselistorder i64 %123, { 1, 0, 2 }
  uselistorder i64 %113, { 1, 0, 2 }
  uselistorder i64 %111, { 1, 0 }
  uselistorder i64 %110, { 1, 2, 0 }
  uselistorder i64 %108, { 2, 1, 0 }
  uselistorder i64 %88, { 1, 0, 2 }
  uselistorder i64 %74, { 1, 0 }
  uselistorder i64 %arg2, { 1, 8, 12, 11, 10, 3, 9, 5, 7, 6, 4, 2, 0, 14, 13 }
  uselistorder i64 %arg1, { 18, 32, 31, 8, 0, 10, 1, 11, 2, 21, 14, 4, 26, 24, 5, 22, 17, 7, 9, 12, 30, 23, 15, 28, 27, 25, 29, 6, 20, 19, 16, 13, 3 }
}

define i64 @sms4_set_decrypt_key(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_15e0:
  %0 = alloca i64
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = add i64 %arg2, 4
  %3 = inttoptr i64 %2 to i8*
  %4 = load i8, i8* %3, align 1
  %5 = add i64 %arg2, 7
  %6 = inttoptr i64 %5 to i8*
  %7 = load i8, i8* %6, align 1
  %8 = zext i8 %7 to i64
  %9 = add i64 %arg2, 11
  %10 = inttoptr i64 %9 to i8*
  %11 = load i8, i8* %10, align 1
  %12 = zext i8 %11 to i64
  %13 = add i64 %arg2, 15
  %14 = inttoptr i64 %13 to i8*
  %15 = load i8, i8* %14, align 1
  %16 = zext i8 %15 to i64
  %17 = zext i8 %4 to i64
  %18 = mul i64 %17, 16777216
  %19 = add i64 %arg2, 3
  %20 = inttoptr i64 %19 to i8*
  %21 = load i8, i8* %20, align 1
  %22 = zext i8 %21 to i64
  %23 = add nuw nsw i64 %18, 4023233417
  %24 = add nuw nsw i64 %23, %8
  %25 = add i64 %arg2, 5
  %26 = inttoptr i64 %25 to i8*
  %27 = load i8, i8* %26, align 1
  %28 = zext i8 %27 to i64
  %29 = mul i64 %28, 65536
  %30 = add nuw nsw i64 %24, %29
  %31 = add i64 %arg2, 6
  %32 = inttoptr i64 %31 to i8*
  %33 = load i8, i8* %32, align 1
  %34 = zext i8 %33 to i64
  %35 = mul i64 %34, 256
  %36 = add nuw nsw i64 %30, %35
  %37 = add i64 %arg2, 8
  %38 = inttoptr i64 %37 to i8*
  %39 = load i8, i8* %38, align 1
  %40 = zext i8 %39 to i64
  %41 = mul i64 %40, 16777216
  %42 = add i64 %arg2, 9
  %43 = inttoptr i64 %42 to i8*
  %44 = load i8, i8* %43, align 1
  %45 = zext i8 %44 to i64
  %46 = mul i64 %45, 65536
  %47 = add i64 %arg2, 10
  %48 = inttoptr i64 %47 to i8*
  %49 = load i8, i8* %48, align 1
  %50 = zext i8 %49 to i64
  %51 = mul i64 %50, 256
  %52 = add nuw nsw i64 %12, 2562383102
  %53 = add nuw nsw i64 %52, %41
  %54 = add nuw nsw i64 %53, %46
  %55 = add nuw nsw i64 %54, %51
  %56 = add i64 %arg2, 12
  %57 = inttoptr i64 %56 to i8*
  %58 = load i8, i8* %57, align 1
  %59 = zext i8 %58 to i64
  %60 = mul i64 %59, 16777216
  %61 = add i64 %arg2, 13
  %62 = inttoptr i64 %61 to i8*
  %63 = load i8, i8* %62, align 1
  %64 = zext i8 %63 to i64
  %65 = mul i64 %64, 65536
  %66 = add i64 %arg2, 14
  %67 = inttoptr i64 %66 to i8*
  %68 = load i8, i8* %67, align 1
  %69 = zext i8 %68 to i64
  %70 = mul i64 %69, 256
  %71 = add nuw nsw i64 %16, 271733878
  %72 = add nuw nsw i64 %71, %60
  %73 = add nuw nsw i64 %72, %65
  %74 = add nuw nsw i64 %73, %70
  %75 = mul i64 %1, 16777216
  %76 = and i64 %75, 4278190080
  %77 = add i64 %arg2, 1
  %78 = inttoptr i64 %77 to i8*
  %79 = load i8, i8* %78, align 1
  %80 = add i64 %arg2, 2
  %81 = inttoptr i64 %80 to i8*
  %82 = load i8, i8* %81, align 1
  %83 = zext i8 %79 to i64
  %84 = mul i64 %83, 65536
  %85 = zext i8 %82 to i64
  %86 = mul i64 %85, 256
  %87 = add nuw nsw i64 %36, 3250441966
  %88 = add i64 %87, %55
  %89 = add nuw nsw i64 %76, 1343019607
  %90 = add nuw nsw i64 %89, %22
  %91 = add nuw nsw i64 %90, %36
  %92 = add i64 %91, %84
  %93 = add i64 %92, %86
  %94 = add nuw nsw i64 %74, %55
  %95 = trunc i64 %88 to i32
  %96 = add i64 %arg1, 120
  %97 = inttoptr i64 %96 to i32*
  store i32 %95, i32* %97, align 4
  %98 = add nuw nsw i64 %94, 1200080426
  %99 = add nuw nsw i64 %74, 4249261313
  %100 = add i64 %99, %93
  %101 = trunc i64 %93 to i32
  %102 = add i64 %arg1, 124
  %103 = inttoptr i64 %102 to i32*
  store i32 %101, i32* %103, align 4
  %104 = trunc i64 %98 to i32
  %105 = add i64 %arg1, 116
  %106 = inttoptr i64 %105 to i32*
  store i32 %104, i32* %106, align 4
  %107 = add i64 %98, %88
  %108 = add nuw nsw i64 %94, 1159739325
  %109 = add i64 %108, %100
  %110 = add i64 %88, 2336552879
  %111 = add i64 %110, %93
  %112 = add i64 %107, 2304563134
  %113 = add i64 %109, %107
  %114 = add i64 %100, 1236535329
  %115 = add i64 %114, %111
  %116 = trunc i64 %100 to i32
  %117 = add i64 %arg1, 112
  %118 = inttoptr i64 %117 to i32*
  store i32 %116, i32* %118, align 4
  %119 = add i64 %112, %111
  %120 = add i64 %113, 1930665832
  %121 = trunc i64 %112 to i32
  %122 = add i64 %arg1, 104
  %123 = inttoptr i64 %122 to i32*
  store i32 %121, i32* %123, align 4
  %124 = add i64 %119, 3225465664
  %125 = trunc i64 %111 to i32
  %126 = add i64 %arg1, 108
  %127 = inttoptr i64 %126 to i32*
  store i32 %125, i32* %127, align 4
  %128 = add i64 %120, %119
  %129 = add i64 %109, 38016083
  %130 = add i64 %129, %115
  %131 = trunc i64 %109 to i32
  %132 = add i64 %arg1, 100
  %133 = inttoptr i64 %132 to i32*
  store i32 %131, i32* %133, align 4
  %134 = add i64 %124, %115
  %135 = trunc i64 %124 to i32
  %136 = add i64 %arg1, 92
  %137 = inttoptr i64 %136 to i32*
  store i32 %135, i32* %137, align 4
  %138 = add i64 %134, 3889429448
  %139 = trunc i64 %120 to i32
  %140 = add i64 %arg1, 88
  %141 = inttoptr i64 %140 to i32*
  store i32 %139, i32* %141, align 4
  %142 = add i64 %128, 2205661974
  %143 = add i64 %142, %134
  %144 = trunc i64 %115 to i32
  %145 = add i64 %arg1, 96
  %146 = inttoptr i64 %145 to i32*
  store i32 %144, i32* %146, align 4
  %147 = add i64 %113, 3094197333
  %148 = add i64 %147, %130
  %149 = add i64 %138, %130
  %150 = trunc i64 %138 to i32
  %151 = add i64 %arg1, 80
  %152 = inttoptr i64 %151 to i32*
  store i32 %150, i32* %152, align 4
  %153 = add i64 %149, 4243563512
  %154 = trunc i64 %142 to i32
  %155 = add i64 %arg1, 76
  %156 = inttoptr i64 %155 to i32*
  store i32 %154, i32* %156, align 4
  %157 = add i64 %143, 1962821714
  %158 = trunc i64 %130 to i32
  %159 = add i64 %arg1, 84
  %160 = inttoptr i64 %159 to i32*
  store i32 %158, i32* %160, align 4
  %161 = add i64 %157, %149
  %162 = add i64 %128, 183087511
  %163 = add i64 %162, %148
  %164 = add i64 %153, %148
  %165 = trunc i64 %153 to i32
  %166 = add i64 %arg1, 68
  %167 = inttoptr i64 %166 to i32*
  store i32 %165, i32* %167, align 4
  %168 = add i64 %164, 4259657740
  %169 = trunc i64 %157 to i32
  %170 = add i64 %arg1, 64
  %171 = inttoptr i64 %170 to i32*
  store i32 %169, i32* %171, align 4
  %172 = add i64 %161, 1221489569
  %173 = trunc i64 %148 to i32
  %174 = add i64 %arg1, 72
  %175 = inttoptr i64 %174 to i32*
  store i32 %173, i32* %175, align 4
  %176 = add i64 %172, %164
  %177 = add i64 %143, 868091074
  %178 = add i64 %177, %163
  %179 = trunc i64 %163 to i32
  %180 = add i64 %arg1, 60
  %181 = inttoptr i64 %180 to i32*
  store i32 %179, i32* %181, align 4
  %182 = add i64 %168, %163
  %183 = add i64 %161, 799673734
  %184 = add i64 %183, %178
  %185 = add i64 %182, 3936430074
  %186 = trunc i64 %172 to i32
  %187 = add i64 %arg1, 52
  %188 = inttoptr i64 %187 to i32*
  store i32 %186, i32* %188, align 4
  %189 = add i64 %176, 40719633
  %190 = add i64 %189, %182
  %191 = trunc i64 %178 to i32
  %192 = add i64 %arg1, 48
  %193 = inttoptr i64 %192 to i32*
  store i32 %191, i32* %193, align 4
  %194 = add i64 %185, %178
  %195 = add i64 %176, 4278252874
  %196 = add i64 %195, %184
  %197 = trunc i64 %185 to i32
  %198 = add i64 %arg1, 44
  %199 = inttoptr i64 %198 to i32*
  store i32 %197, i32* %199, align 4
  %200 = add i64 %194, 3299628645
  %201 = trunc i64 %189 to i32
  %202 = add i64 %arg1, 40
  %203 = inttoptr i64 %202 to i32*
  store i32 %201, i32* %203, align 4
  %204 = add i64 %190, 768354193
  %205 = add i64 %190, 737742449
  %206 = add i64 %205, %196
  %207 = add i64 %204, %194
  %208 = trunc i64 %184 to i32
  %209 = add i64 %arg1, 36
  %210 = inttoptr i64 %209 to i32*
  store i32 %208, i32* %210, align 4
  %211 = add i64 %200, %184
  %212 = trunc i64 %206 to i32
  %213 = call i128 @__asm_movd(i32 %212)
  %214 = trunc i64 %200 to i32
  %215 = add i64 %arg1, 32
  %216 = inttoptr i64 %215 to i32*
  store i32 %214, i32* %216, align 4
  %217 = add i64 %211, 2399980690
  %218 = trunc i64 %204 to i32
  %219 = add i64 %arg1, 28
  %220 = inttoptr i64 %219 to i32*
  store i32 %218, i32* %220, align 4
  %221 = add i64 %207, 1244705846
  %222 = add i64 %207, 901220295
  %223 = add i64 %222, %206
  %224 = trunc i64 %223 to i32
  %225 = call i128 @__asm_movd(i32 %224)
  %226 = trunc i64 %196 to i32
  %227 = add i64 %arg1, 24
  %228 = inttoptr i64 %227 to i32*
  store i32 %226, i32* %228, align 4
  %229 = add i64 %211, 1279770311
  %230 = add i64 %229, %221
  %231 = trunc i64 %230 to i32
  %232 = add i64 %196, 1309151649
  %233 = add i64 %232, %217
  %234 = trunc i64 %233 to i32
  %235 = call i128 @__asm_movd(i32 %234)
  %236 = call i128 @__asm_movd(i32 %231)
  %237 = trunc i64 %168 to i32
  %238 = add i64 %arg1, 56
  %239 = inttoptr i64 %238 to i32*
  store i32 %237, i32* %239, align 4
  %240 = call i128 @__asm_punpckldq(i128 %235, i128 %213)
  %241 = call i128 @__asm_punpckldq(i128 %225, i128 %236)
  %242 = trunc i64 %217 to i32
  %243 = add i64 %arg1, 20
  %244 = inttoptr i64 %243 to i32*
  store i32 %242, i32* %244, align 4
  %245 = call i128 @__asm_punpcklqdq(i128 %241, i128 %240)
  %246 = trunc i64 %221 to i32
  %247 = add i64 %arg1, 16
  %248 = inttoptr i64 %247 to i32*
  store i32 %246, i32* %248, align 4
  %249 = bitcast i64* %rdi to i128*
  %250 = load i128, i128* %249, align 8
  call void @__asm_movups(i128 %250, i128 %245)
  ret i64 %arg1

; uselistorder directives
  uselistorder i64 %204, { 1, 0 }
  uselistorder i64 %200, { 1, 0 }
  uselistorder i64 %196, { 1, 2, 0 }
  uselistorder i64 %189, { 1, 0 }
  uselistorder i64 %185, { 1, 0 }
  uselistorder i64 %184, { 1, 2, 0 }
  uselistorder i64 %178, { 1, 2, 0 }
  uselistorder i64 %172, { 1, 0 }
  uselistorder i64 %168, { 1, 0 }
  uselistorder i64 %163, { 1, 2, 0 }
  uselistorder i64 %157, { 1, 0 }
  uselistorder i64 %153, { 1, 0 }
  uselistorder i64 %148, { 2, 1, 0 }
  uselistorder i64 %142, { 1, 0 }
  uselistorder i64 %138, { 1, 0 }
  uselistorder i64 %130, { 1, 0, 2 }
  uselistorder i64 %124, { 1, 0 }
  uselistorder i64 %120, { 1, 0 }
  uselistorder i64 %115, { 1, 0, 2 }
  uselistorder i64 %112, { 1, 0 }
  uselistorder i64 %111, { 2, 1, 0 }
  uselistorder i64 %109, { 1, 2, 0 }
  uselistorder i64 %88, { 1, 0, 2 }
  uselistorder i64 %74, { 1, 0 }
  uselistorder i64 1, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 8, 12, 11, 10, 3, 9, 5, 7, 6, 4, 2, 0, 14, 13 }
  uselistorder i64 %arg1, { 25, 28, 27, 7, 26, 21, 24, 23, 6, 10, 22, 20, 14, 19, 18, 17, 0, 2, 16, 12, 5, 9, 3, 8, 11, 13, 15, 4, 1 }
}

define i64 @sms4_encrypt(i64* %arg1, i128* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1820:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %rdx = alloca i64, align 8
  %3 = ptrtoint i128* %arg2 to i64
  %4 = ptrtoint i64* %arg1 to i64
  %5 = trunc i64 %1 to i32
  %6 = trunc i64 %2 to i32
  %7 = add i64 %3, 4
  %8 = inttoptr i64 %7 to i32*
  %9 = load i32, i32* %8, align 4
  %10 = add i64 %3, 8
  %11 = inttoptr i64 %10 to i32*
  %12 = load i32, i32* %11, align 4
  %13 = add i64 %3, 12
  %14 = inttoptr i64 %13 to i32*
  %15 = load i32, i32* %14, align 4
  %16 = add i32 %5, -680876936
  %17 = add i64 %4, 4
  %18 = inttoptr i64 %17 to i32*
  %19 = load i32, i32* %18, align 4
  %20 = mul i32 %16, 1024
  %21 = udiv i32 %16, 4194304
  %22 = or i32 %21, %20
  %23 = mul i32 %16, 4
  %24 = udiv i32 %16, 1073741824
  %25 = or i32 %24, %23
  %26 = call i32 @llvm.bswap.i32(i32 %12)
  %27 = call i32 @llvm.bswap.i32(i32 %15)
  %28 = and i32 %9, %6
  %29 = call i32 @llvm.bswap.i32(i32 %28)
  %30 = udiv i32 %16, 16384
  %31 = mul i32 %16, 262144
  %32 = or i32 %30, %31
  %33 = and i32 %12, %9
  %34 = call i32 @llvm.bswap.i32(i32 %33)
  %35 = add i64 %4, 36
  %36 = inttoptr i64 %35 to i32*
  %37 = load i32, i32* %36, align 4
  %38 = udiv i32 %16, 256
  %39 = mul i32 %16, 16777216
  %40 = or i32 %38, %39
  %41 = add i32 %22, %16
  %42 = add i32 %41, %25
  %43 = add i32 %42, %32
  %44 = add i32 %43, %40
  %45 = add i32 %44, %26
  %46 = add i32 %45, %29
  %47 = add i32 %46, %27
  %48 = add i32 %19, 606105819
  %49 = add i64 %4, 8
  %50 = inttoptr i64 %49 to i32*
  %51 = load i32, i32* %50, align 4
  %52 = mul i32 %48, 1024
  %53 = udiv i32 %48, 4194304
  %54 = or i32 %53, %52
  %55 = mul i32 %48, 4
  %56 = udiv i32 %48, 1073741824
  %57 = or i32 %56, %55
  %58 = udiv i32 %48, 16384
  %59 = mul i32 %48, 262144
  %60 = or i32 %58, %59
  %61 = udiv i32 %48, 256
  %62 = mul i32 %48, 16777216
  %63 = or i32 %61, %62
  %64 = add i32 %51, -176418897
  %65 = add i64 %4, 12
  %66 = inttoptr i64 %65 to i32*
  %67 = load i32, i32* %66, align 4
  %68 = mul i32 %64, 1024
  %69 = udiv i32 %64, 4194304
  %70 = or i32 %69, %68
  %71 = mul i32 %64, 4
  %72 = udiv i32 %64, 1073741824
  %73 = or i32 %72, %71
  %74 = add i32 %34, %27
  %75 = add i32 %74, %48
  %76 = add i32 %75, %47
  %77 = add i32 %76, %54
  %78 = add i32 %77, %57
  %79 = add i32 %78, %60
  %80 = add i32 %79, %63
  %81 = udiv i32 %64, 16384
  %82 = mul i32 %64, 262144
  %83 = or i32 %81, %82
  %84 = udiv i32 %64, 256
  %85 = mul i32 %64, 16777216
  %86 = or i32 %84, %85
  %87 = and i32 %27, %26
  %88 = add i32 %67, -1473231341
  %89 = add i64 %4, 16
  %90 = inttoptr i64 %89 to i32*
  %91 = load i32, i32* %90, align 4
  %92 = and i32 %47, %27
  %93 = mul i32 %88, 1024
  %94 = udiv i32 %88, 4194304
  %95 = or i32 %94, %93
  %96 = mul i32 %88, 4
  %97 = udiv i32 %88, 1073741824
  %98 = or i32 %97, %96
  %99 = and i32 %80, %47
  %100 = add i32 %47, %87
  %101 = add i32 %100, %64
  %102 = add i32 %101, %70
  %103 = add i32 %102, %73
  %104 = add i32 %103, %83
  %105 = add i32 %104, %86
  %106 = add i32 %105, %80
  %107 = udiv i32 %88, 16384
  %108 = mul i32 %88, 262144
  %109 = or i32 %107, %108
  %110 = udiv i32 %88, 256
  %111 = mul i32 %88, 16777216
  %112 = or i32 %110, %111
  %113 = add i32 %91, 1770035416
  %114 = add i64 %4, 20
  %115 = inttoptr i64 %114 to i32*
  %116 = load i32, i32* %115, align 4
  %117 = mul i32 %113, 1024
  %118 = udiv i32 %113, 4194304
  %119 = or i32 %118, %117
  %120 = mul i32 %113, 4
  %121 = udiv i32 %113, 1073741824
  %122 = or i32 %121, %120
  %123 = add i32 %88, %92
  %124 = add i32 %123, %95
  %125 = add i32 %124, %98
  %126 = add i32 %125, %109
  %127 = add i32 %126, %112
  %128 = add i32 %127, %80
  %129 = add i32 %128, %106
  %130 = udiv i32 %113, 16384
  %131 = mul i32 %113, 262144
  %132 = or i32 %130, %131
  %133 = udiv i32 %113, 256
  %134 = mul i32 %113, 16777216
  %135 = or i32 %133, %134
  %136 = add i32 %116, -42063
  %137 = add i64 %4, 24
  %138 = inttoptr i64 %137 to i32*
  %139 = load i32, i32* %138, align 4
  %140 = mul i32 %136, 1024
  %141 = udiv i32 %136, 4194304
  %142 = or i32 %141, %140
  %143 = mul i32 %136, 4
  %144 = udiv i32 %136, 1073741824
  %145 = or i32 %144, %143
  %146 = add i32 %119, %113
  %147 = add i32 %146, %122
  %148 = add i32 %147, %132
  %149 = add i32 %148, %135
  %150 = add i32 %149, %99
  %151 = add i32 %150, %106
  %152 = add i32 %151, %129
  %153 = udiv i32 %136, 16384
  %154 = mul i32 %136, 262144
  %155 = or i32 %153, %154
  %156 = and i32 %106, %80
  %157 = and i32 %129, %106
  %158 = udiv i32 %136, 256
  %159 = mul i32 %136, 16777216
  %160 = or i32 %158, %159
  %161 = add i32 %139, 1804603682
  %162 = add i64 %4, 28
  %163 = inttoptr i64 %162 to i32*
  %164 = load i32, i32* %163, align 4
  %165 = mul i32 %161, 1024
  %166 = udiv i32 %161, 4194304
  %167 = or i32 %166, %165
  %168 = mul i32 %161, 4
  %169 = udiv i32 %161, 1073741824
  %170 = or i32 %169, %168
  %171 = and i32 %152, %129
  %172 = add i32 %142, %136
  %173 = add i32 %172, %145
  %174 = add i32 %173, %155
  %175 = add i32 %174, %160
  %176 = add i32 %175, %156
  %177 = add i32 %176, %129
  %178 = add i32 %177, %152
  %179 = udiv i32 %161, 16384
  %180 = mul i32 %161, 262144
  %181 = or i32 %179, %180
  %182 = udiv i32 %161, 256
  %183 = mul i32 %161, 16777216
  %184 = or i32 %182, %183
  %185 = add i32 %164, -1502002290
  %186 = add i64 %4, 32
  %187 = inttoptr i64 %186 to i32*
  %188 = load i32, i32* %187, align 4
  %189 = mul i32 %185, 1024
  %190 = udiv i32 %185, 4194304
  %191 = or i32 %190, %189
  %192 = mul i32 %185, 4
  %193 = udiv i32 %185, 1073741824
  %194 = or i32 %193, %192
  %195 = add i32 %167, %161
  %196 = add i32 %195, %170
  %197 = add i32 %196, %181
  %198 = add i32 %197, %184
  %199 = add i32 %198, %157
  %200 = add i32 %199, %152
  %201 = add i32 %200, %178
  %202 = udiv i32 %185, 16384
  %203 = mul i32 %185, 262144
  %204 = or i32 %202, %203
  %205 = udiv i32 %185, 256
  %206 = mul i32 %185, 16777216
  %207 = or i32 %205, %206
  %208 = add i32 %188, -165796510
  %209 = add i64 %4, 40
  %210 = inttoptr i64 %209 to i32*
  %211 = load i32, i32* %210, align 4
  %212 = add i32 %191, %185
  %213 = add i32 %212, %194
  %214 = add i32 %213, %204
  %215 = add i32 %214, %207
  %216 = add i32 %215, %178
  %217 = add i32 %216, %171
  %218 = add i32 %217, %201
  %219 = mul i32 %208, 4
  %220 = udiv i32 %208, 1073741824
  %221 = or i32 %220, %219
  %222 = and i32 %178, %152
  %223 = and i32 %201, %178
  %224 = mul i32 %208, 1024
  %225 = udiv i32 %208, 4194304
  %226 = or i32 %225, %224
  %227 = udiv i32 %208, 16384
  %228 = mul i32 %208, 262144
  %229 = or i32 %227, %228
  %230 = udiv i32 %208, 256
  %231 = mul i32 %208, 16777216
  %232 = or i32 %230, %231
  %233 = add i32 %37, 643717713
  %234 = add i64 %4, 44
  %235 = inttoptr i64 %234 to i32*
  %236 = load i32, i32* %235, align 4
  %237 = mul i32 %233, 1024
  %238 = udiv i32 %233, 4194304
  %239 = or i32 %238, %237
  %240 = mul i32 %233, 4
  %241 = udiv i32 %233, 1073741824
  %242 = or i32 %241, %240
  %243 = add i32 %226, %208
  %244 = add i32 %243, %221
  %245 = add i32 %244, %229
  %246 = add i32 %245, %232
  %247 = add i32 %246, %222
  %248 = add i32 %247, %201
  %249 = add i32 %248, %218
  %250 = udiv i32 %233, 16384
  %251 = mul i32 %233, 262144
  %252 = or i32 %250, %251
  %253 = udiv i32 %233, 256
  %254 = mul i32 %233, 16777216
  %255 = or i32 %253, %254
  %256 = add i32 %211, -701558691
  %257 = add i64 %4, 48
  %258 = inttoptr i64 %257 to i32*
  %259 = load i32, i32* %258, align 4
  %260 = mul i32 %256, 1024
  %261 = udiv i32 %256, 4194304
  %262 = or i32 %261, %260
  %263 = mul i32 %256, 4
  %264 = udiv i32 %256, 1073741824
  %265 = or i32 %264, %263
  %266 = add i32 %239, %233
  %267 = add i32 %266, %242
  %268 = add i32 %267, %252
  %269 = add i32 %268, %255
  %270 = add i32 %269, %218
  %271 = add i32 %270, %223
  %272 = add i32 %271, %249
  %273 = udiv i32 %256, 16384
  %274 = mul i32 %256, 262144
  %275 = or i32 %273, %274
  %276 = udiv i32 %256, 256
  %277 = mul i32 %256, 16777216
  %278 = or i32 %276, %277
  %279 = add i32 %236, -660478335
  %280 = add i64 %4, 52
  %281 = inttoptr i64 %280 to i32*
  %282 = load i32, i32* %281, align 4
  %283 = and i32 %218, %201
  %284 = and i32 %249, %218
  %285 = mul i32 %279, 1024
  %286 = udiv i32 %279, 4194304
  %287 = or i32 %286, %285
  %288 = and i32 %272, %249
  %289 = mul i32 %279, 4
  %290 = udiv i32 %279, 1073741824
  %291 = or i32 %290, %289
  %292 = add i32 %262, %256
  %293 = add i32 %292, %265
  %294 = add i32 %293, %275
  %295 = add i32 %294, %278
  %296 = add i32 %295, %249
  %297 = add i32 %296, %283
  %298 = add i32 %297, %272
  %299 = udiv i32 %279, 16384
  %300 = mul i32 %279, 262144
  %301 = or i32 %299, %300
  %302 = udiv i32 %279, 256
  %303 = mul i32 %279, 16777216
  %304 = or i32 %302, %303
  %305 = add i32 %259, 568446438
  %306 = add i64 %4, 56
  %307 = inttoptr i64 %306 to i32*
  %308 = load i32, i32* %307, align 4
  %309 = mul i32 %305, 1024
  %310 = udiv i32 %305, 4194304
  %311 = or i32 %310, %309
  %312 = mul i32 %305, 4
  %313 = udiv i32 %305, 1073741824
  %314 = or i32 %313, %312
  %315 = add i32 %287, %279
  %316 = add i32 %315, %291
  %317 = add i32 %316, %301
  %318 = add i32 %317, %304
  %319 = add i32 %318, %284
  %320 = add i32 %319, %272
  %321 = add i32 %320, %298
  %322 = udiv i32 %305, 16384
  %323 = mul i32 %305, 262144
  %324 = or i32 %322, %323
  %325 = udiv i32 %305, 256
  %326 = mul i32 %305, 16777216
  %327 = or i32 %325, %326
  %328 = add i32 %282, -187363961
  %329 = add i64 %4, 60
  %330 = inttoptr i64 %329 to i32*
  %331 = load i32, i32* %330, align 4
  %332 = mul i32 %328, 1024
  %333 = udiv i32 %328, 4194304
  %334 = or i32 %333, %332
  %335 = mul i32 %328, 4
  %336 = udiv i32 %328, 1073741824
  %337 = or i32 %336, %335
  %338 = add i32 %311, %305
  %339 = add i32 %338, %314
  %340 = add i32 %339, %324
  %341 = add i32 %340, %327
  %342 = add i32 %341, %298
  %343 = add i32 %342, %288
  %344 = add i32 %343, %321
  %345 = udiv i32 %328, 16384
  %346 = mul i32 %328, 262144
  %347 = or i32 %345, %346
  %348 = and i32 %298, %272
  %349 = and i32 %321, %298
  %350 = udiv i32 %328, 256
  %351 = mul i32 %328, 16777216
  %352 = or i32 %350, %351
  %353 = add i32 %308, -1444681467
  %354 = add i64 %4, 64
  %355 = inttoptr i64 %354 to i32*
  %356 = load i32, i32* %355, align 4
  %357 = and i32 %344, %321
  %358 = mul i32 %353, 1024
  %359 = udiv i32 %353, 4194304
  %360 = or i32 %359, %358
  %361 = mul i32 %353, 4
  %362 = udiv i32 %353, 1073741824
  %363 = or i32 %362, %361
  %364 = add i32 %334, %328
  %365 = add i32 %364, %337
  %366 = add i32 %365, %347
  %367 = add i32 %366, %352
  %368 = add i32 %367, %321
  %369 = add i32 %368, %348
  %370 = add i32 %369, %344
  %371 = udiv i32 %353, 16384
  %372 = mul i32 %353, 262144
  %373 = or i32 %371, %372
  %374 = udiv i32 %353, 256
  %375 = mul i32 %353, 16777216
  %376 = or i32 %374, %375
  %377 = add i32 %331, 1735328473
  %378 = add i64 %4, 68
  %379 = inttoptr i64 %378 to i32*
  %380 = load i32, i32* %379, align 4
  %381 = mul i32 %377, 1024
  %382 = udiv i32 %377, 4194304
  %383 = or i32 %382, %381
  %384 = mul i32 %377, 4
  %385 = udiv i32 %377, 1073741824
  %386 = or i32 %385, %384
  %387 = add i32 %360, %353
  %388 = add i32 %387, %363
  %389 = add i32 %388, %373
  %390 = add i32 %389, %376
  %391 = add i32 %390, %349
  %392 = add i32 %391, %344
  %393 = add i32 %392, %370
  %394 = udiv i32 %377, 16384
  %395 = mul i32 %377, 262144
  %396 = or i32 %394, %395
  %397 = udiv i32 %377, 256
  %398 = mul i32 %377, 16777216
  %399 = or i32 %397, %398
  %400 = add i32 %356, -378558
  %401 = add i64 %4, 72
  %402 = inttoptr i64 %401 to i32*
  %403 = load i32, i32* %402, align 4
  %404 = add i32 %383, %377
  %405 = add i32 %404, %386
  %406 = add i32 %405, %396
  %407 = add i32 %406, %399
  %408 = add i32 %407, %370
  %409 = add i32 %408, %357
  %410 = add i32 %409, %393
  %411 = mul i32 %400, 4
  %412 = udiv i32 %400, 1073741824
  %413 = or i32 %412, %411
  %414 = and i32 %370, %344
  %415 = and i32 %393, %370
  %416 = mul i32 %400, 1024
  %417 = udiv i32 %400, 4194304
  %418 = or i32 %417, %416
  %419 = udiv i32 %400, 16384
  %420 = mul i32 %400, 262144
  %421 = or i32 %419, %420
  %422 = udiv i32 %400, 256
  %423 = mul i32 %400, 16777216
  %424 = or i32 %422, %423
  %425 = add i32 %380, 1839030562
  %426 = add i64 %4, 76
  %427 = inttoptr i64 %426 to i32*
  %428 = load i32, i32* %427, align 4
  %429 = mul i32 %425, 1024
  %430 = udiv i32 %425, 4194304
  %431 = or i32 %430, %429
  %432 = mul i32 %425, 4
  %433 = udiv i32 %425, 1073741824
  %434 = or i32 %433, %432
  %435 = add i32 %418, %400
  %436 = add i32 %435, %413
  %437 = add i32 %436, %421
  %438 = add i32 %437, %424
  %439 = add i32 %438, %393
  %440 = add i32 %439, %414
  %441 = add i32 %440, %410
  %442 = udiv i32 %425, 16384
  %443 = mul i32 %425, 262144
  %444 = or i32 %442, %443
  %445 = udiv i32 %425, 256
  %446 = mul i32 %425, 16777216
  %447 = or i32 %445, %446
  %448 = add i32 %403, -1530992060
  %449 = add i64 %4, 80
  %450 = inttoptr i64 %449 to i32*
  %451 = load i32, i32* %450, align 4
  %452 = mul i32 %448, 1024
  %453 = udiv i32 %448, 4194304
  %454 = or i32 %453, %452
  %455 = mul i32 %448, 4
  %456 = udiv i32 %448, 1073741824
  %457 = or i32 %456, %455
  %458 = add i32 %431, %425
  %459 = add i32 %458, %434
  %460 = add i32 %459, %444
  %461 = add i32 %460, %447
  %462 = add i32 %461, %415
  %463 = add i32 %462, %410
  %464 = add i32 %463, %441
  %465 = udiv i32 %448, 16384
  %466 = mul i32 %448, 262144
  %467 = or i32 %465, %466
  %468 = udiv i32 %448, 256
  %469 = mul i32 %448, 16777216
  %470 = or i32 %468, %469
  %471 = add i32 %428, -155497632
  %472 = add i64 %4, 84
  %473 = inttoptr i64 %472 to i32*
  %474 = load i32, i32* %473, align 4
  %475 = and i32 %410, %393
  %476 = and i32 %441, %410
  %477 = mul i32 %471, 1024
  %478 = udiv i32 %471, 4194304
  %479 = or i32 %478, %477
  %480 = and i32 %464, %441
  %481 = mul i32 %471, 4
  %482 = udiv i32 %471, 1073741824
  %483 = or i32 %482, %481
  %484 = add i32 %454, %448
  %485 = add i32 %484, %457
  %486 = add i32 %485, %467
  %487 = add i32 %486, %470
  %488 = add i32 %487, %441
  %489 = add i32 %488, %475
  %490 = add i32 %489, %464
  %491 = udiv i32 %471, 16384
  %492 = mul i32 %471, 262144
  %493 = or i32 %491, %492
  %494 = udiv i32 %471, 256
  %495 = mul i32 %471, 16777216
  %496 = or i32 %494, %495
  %497 = add i32 %451, 681279174
  %498 = add i64 %4, 88
  %499 = inttoptr i64 %498 to i32*
  %500 = load i32, i32* %499, align 4
  %501 = mul i32 %497, 1024
  %502 = udiv i32 %497, 4194304
  %503 = or i32 %502, %501
  %504 = mul i32 %497, 4
  %505 = udiv i32 %497, 1073741824
  %506 = or i32 %505, %504
  %507 = add i32 %479, %471
  %508 = add i32 %507, %483
  %509 = add i32 %508, %493
  %510 = add i32 %509, %496
  %511 = add i32 %510, %464
  %512 = add i32 %511, %476
  %513 = add i32 %512, %490
  %514 = udiv i32 %497, 16384
  %515 = mul i32 %497, 262144
  %516 = or i32 %514, %515
  %517 = udiv i32 %497, 256
  %518 = mul i32 %497, 16777216
  %519 = or i32 %517, %518
  %520 = add i32 %474, -722521979
  %521 = add i64 %4, 92
  %522 = inttoptr i64 %521 to i32*
  %523 = load i32, i32* %522, align 4
  %524 = mul i32 %520, 1024
  %525 = udiv i32 %520, 4194304
  %526 = or i32 %525, %524
  %527 = mul i32 %520, 4
  %528 = udiv i32 %520, 1073741824
  %529 = or i32 %528, %527
  %530 = add i32 %503, %497
  %531 = add i32 %530, %506
  %532 = add i32 %531, %516
  %533 = add i32 %532, %519
  %534 = add i32 %533, %480
  %535 = add i32 %534, %490
  %536 = add i32 %535, %513
  %537 = udiv i32 %520, 16384
  %538 = mul i32 %520, 262144
  %539 = or i32 %537, %538
  %540 = and i32 %490, %464
  %541 = and i32 %513, %490
  %542 = udiv i32 %520, 256
  %543 = mul i32 %520, 16777216
  %544 = or i32 %542, %543
  %545 = add i32 %500, -640364487
  %546 = add i64 %4, 96
  %547 = inttoptr i64 %546 to i32*
  %548 = load i32, i32* %547, align 4
  %549 = and i32 %536, %513
  %550 = mul i32 %545, 1024
  %551 = udiv i32 %545, 4194304
  %552 = or i32 %551, %550
  %553 = mul i32 %545, 4
  %554 = udiv i32 %545, 1073741824
  %555 = or i32 %554, %553
  %556 = add i32 %526, %520
  %557 = add i32 %556, %529
  %558 = add i32 %557, %539
  %559 = add i32 %558, %544
  %560 = add i32 %559, %513
  %561 = add i32 %560, %540
  %562 = add i32 %561, %536
  %563 = udiv i32 %545, 16384
  %564 = mul i32 %545, 262144
  %565 = or i32 %563, %564
  %566 = udiv i32 %545, 256
  %567 = mul i32 %545, 16777216
  %568 = or i32 %566, %567
  %569 = add i32 %523, 530742520
  %570 = add i64 %4, 100
  %571 = inttoptr i64 %570 to i32*
  %572 = load i32, i32* %571, align 4
  %573 = mul i32 %569, 1024
  %574 = udiv i32 %569, 4194304
  %575 = or i32 %574, %573
  %576 = mul i32 %569, 4
  %577 = udiv i32 %569, 1073741824
  %578 = or i32 %577, %576
  %579 = add i32 %552, %545
  %580 = add i32 %579, %555
  %581 = add i32 %580, %565
  %582 = add i32 %581, %568
  %583 = add i32 %582, %536
  %584 = add i32 %583, %541
  %585 = add i32 %584, %562
  %586 = udiv i32 %569, 16384
  %587 = mul i32 %569, 262144
  %588 = or i32 %586, %587
  %589 = udiv i32 %569, 256
  %590 = mul i32 %569, 16777216
  %591 = or i32 %589, %590
  %592 = add i32 %548, -198630844
  %593 = add i64 %4, 104
  %594 = inttoptr i64 %593 to i32*
  %595 = load i32, i32* %594, align 4
  %596 = add i32 %575, %569
  %597 = add i32 %596, %578
  %598 = add i32 %597, %588
  %599 = add i32 %598, %591
  %600 = add i32 %599, %549
  %601 = add i32 %600, %562
  %602 = add i32 %601, %585
  %603 = mul i32 %592, 4
  %604 = udiv i32 %592, 1073741824
  %605 = or i32 %604, %603
  %606 = and i32 %562, %536
  %607 = and i32 %585, %562
  %608 = mul i32 %592, 1024
  %609 = udiv i32 %592, 4194304
  %610 = or i32 %609, %608
  %611 = udiv i32 %592, 16384
  %612 = mul i32 %592, 262144
  %613 = or i32 %611, %612
  %614 = udiv i32 %592, 256
  %615 = mul i32 %592, 16777216
  %616 = or i32 %614, %615
  %617 = add i32 %572, -1416354905
  %618 = add i64 %4, 108
  %619 = inttoptr i64 %618 to i32*
  %620 = load i32, i32* %619, align 4
  %621 = mul i32 %617, 1024
  %622 = udiv i32 %617, 4194304
  %623 = or i32 %622, %621
  %624 = mul i32 %617, 4
  %625 = udiv i32 %617, 1073741824
  %626 = or i32 %625, %624
  %627 = add i32 %610, %592
  %628 = add i32 %627, %605
  %629 = add i32 %628, %613
  %630 = add i32 %629, %616
  %631 = add i32 %630, %585
  %632 = add i32 %631, %606
  %633 = add i32 %632, %602
  %634 = udiv i32 %617, 16384
  %635 = mul i32 %617, 262144
  %636 = or i32 %634, %635
  %637 = udiv i32 %617, 256
  %638 = mul i32 %617, 16777216
  %639 = or i32 %637, %638
  %640 = add i32 %595, 1700485571
  %641 = add i64 %4, 112
  %642 = inttoptr i64 %641 to i32*
  %643 = load i32, i32* %642, align 4
  %644 = mul i32 %640, 1024
  %645 = udiv i32 %640, 4194304
  %646 = or i32 %645, %644
  %647 = mul i32 %640, 4
  %648 = udiv i32 %640, 1073741824
  %649 = or i32 %648, %647
  %650 = add i32 %623, %617
  %651 = add i32 %650, %626
  %652 = add i32 %651, %636
  %653 = add i32 %652, %639
  %654 = add i32 %653, %602
  %655 = add i32 %654, %607
  %656 = add i32 %655, %633
  %657 = udiv i32 %640, 16384
  %658 = mul i32 %640, 262144
  %659 = or i32 %657, %658
  %660 = udiv i32 %640, 256
  %661 = mul i32 %640, 16777216
  %662 = or i32 %660, %661
  %663 = and i32 %602, %585
  %664 = add i32 %620, -1051523
  %665 = and i32 %633, %602
  %666 = add i64 %4, 116
  %667 = inttoptr i64 %666 to i32*
  %668 = load i32, i32* %667, align 4
  %669 = mul i32 %664, 1024
  %670 = udiv i32 %664, 4194304
  %671 = or i32 %670, %669
  %672 = mul i32 %664, 4
  %673 = udiv i32 %664, 1073741824
  %674 = or i32 %673, %672
  %675 = and i32 %656, %633
  %676 = add i32 %646, %640
  %677 = add i32 %676, %649
  %678 = add i32 %677, %659
  %679 = add i32 %678, %662
  %680 = add i32 %679, %663
  %681 = add i32 %680, %633
  %682 = add i32 %681, %656
  %683 = udiv i32 %664, 16384
  %684 = mul i32 %664, 262144
  %685 = or i32 %683, %684
  %686 = udiv i32 %664, 256
  %687 = mul i32 %664, 16777216
  %688 = or i32 %686, %687
  %689 = add i32 %643, 1873313359
  %690 = add i64 %4, 120
  %691 = inttoptr i64 %690 to i32*
  %692 = load i32, i32* %691, align 4
  %693 = add i64 %4, 124
  %694 = inttoptr i64 %693 to i32*
  %695 = load i32, i32* %694, align 4
  %696 = add i32 %671, %664
  %697 = add i32 %696, %674
  %698 = add i32 %697, %685
  %699 = add i32 %698, %688
  %700 = add i32 %699, %656
  %701 = add i32 %700, %665
  %702 = add i32 %701, %682
  %703 = mul i32 %689, 1024
  %704 = udiv i32 %689, 4194304
  %705 = or i32 %704, %703
  %706 = mul i32 %689, 4
  %707 = udiv i32 %689, 1073741824
  %708 = or i32 %707, %706
  %709 = udiv i32 %689, 16384
  %710 = mul i32 %689, 262144
  %711 = or i32 %709, %710
  %712 = udiv i32 %689, 256
  %713 = mul i32 %689, 16777216
  %714 = or i32 %712, %713
  %715 = add i32 %668, -1560198380
  %716 = add i32 %705, %689
  %717 = add i32 %716, %708
  %718 = add i32 %717, %711
  %719 = add i32 %718, %714
  %720 = add i32 %719, %682
  %721 = add i32 %720, %675
  %722 = add i32 %721, %702
  %723 = mul i32 %715, 1024
  %724 = udiv i32 %715, 4194304
  %725 = or i32 %724, %723
  %726 = mul i32 %715, 4
  %727 = udiv i32 %715, 1073741824
  %728 = or i32 %727, %726
  %729 = udiv i32 %715, 16384
  %730 = mul i32 %715, 262144
  %731 = or i32 %729, %730
  %732 = and i32 %682, %656
  %733 = add i32 %695, 718787259
  %734 = udiv i32 %715, 256
  %735 = mul i32 %715, 16777216
  %736 = or i32 %734, %735
  %737 = and i32 %702, %682
  %738 = mul i32 %733, 4
  %739 = udiv i32 %733, 1073741824
  %740 = or i32 %739, %738
  %741 = add i32 %692, -145523070
  %742 = and i32 %722, %702
  %743 = mul i32 %741, 1024
  %744 = udiv i32 %741, 4194304
  %745 = or i32 %744, %743
  %746 = mul i32 %741, 4
  %747 = udiv i32 %741, 1073741824
  %748 = or i32 %747, %746
  %749 = add i32 %725, %715
  %750 = add i32 %749, %728
  %751 = add i32 %750, %731
  %752 = add i32 %751, %736
  %753 = add i32 %752, %732
  %754 = add i32 %753, %702
  %755 = add i32 %754, %722
  %756 = udiv i32 %741, 16384
  %757 = mul i32 %741, 262144
  %758 = or i32 %756, %757
  %759 = udiv i32 %741, 256
  %760 = mul i32 %741, 16777216
  %761 = or i32 %759, %760
  %762 = mul i32 %733, 1024
  %763 = udiv i32 %733, 4194304
  %764 = or i32 %763, %762
  %765 = add i32 %745, %741
  %766 = add i32 %765, %748
  %767 = add i32 %766, %758
  %768 = add i32 %767, %761
  %769 = add i32 %768, %722
  %770 = add i32 %769, %737
  %771 = add i32 %770, %755
  %772 = udiv i32 %733, 16384
  %773 = mul i32 %733, 262144
  %774 = or i32 %772, %773
  %775 = udiv i32 %733, 256
  %776 = mul i32 %733, 16777216
  %777 = or i32 %775, %776
  %778 = add i32 %764, %733
  %779 = add i32 %778, %740
  %780 = add i32 %779, %774
  %781 = add i32 %780, %777
  %782 = add i32 %781, %755
  %783 = add i32 %782, %742
  %784 = add i32 %783, %771
  %785 = udiv i32 %784, 65536
  %786 = urem i32 %785, 256
  %787 = zext i32 %786 to i64
  %788 = udiv i32 %755, 65536
  %789 = call i32 @llvm.bswap.i32(i32 %771)
  %790 = zext i32 %789 to i64
  %791 = urem i32 %784, 256
  %792 = zext i32 %791 to i64
  %793 = udiv i32 %784, 256
  %794 = urem i32 %793, 256
  %795 = zext i32 %794 to i64
  %796 = mul i64 %790, 256
  %797 = udiv i32 %784, 16777216
  %798 = or i64 %796, %792
  %799 = udiv i32 %755, 16777216
  %800 = urem i32 %788, 256
  %801 = zext i32 %800 to i64
  %802 = mul i64 %798, 256
  %803 = zext i32 %797 to i64
  %804 = zext i32 %799 to i64
  %805 = or i64 %802, %795
  %806 = mul i64 %805, 256
  %807 = or i64 %806, %787
  %808 = mul i64 %807, 256
  %809 = call i32 @llvm.bswap.i32(i32 %722)
  %810 = zext i32 %809 to i64
  %811 = urem i32 %755, 256
  %812 = zext i32 %811 to i64
  %813 = udiv i32 %755, 256
  %814 = urem i32 %813, 256
  %815 = zext i32 %814 to i64
  %816 = mul i64 %810, 256
  %817 = or i64 %816, %812
  %818 = mul i64 %817, 256
  %819 = or i64 %818, %815
  %820 = mul i64 %819, 256
  %821 = or i64 %808, %803
  %822 = or i64 %820, %801
  %823 = mul i64 %822, 256
  %824 = or i64 %823, %804
  %825 = sext i64 %821 to i128
  %826 = call i128 @__asm_movdqa(i128 %825)
  %827 = bitcast i64* %rdx to i128*
  %828 = load i128, i128* %827, align 8
  call void @__asm_movups(i128 %828, i128 %826)
  ret i64 %824

; uselistorder directives
  uselistorder i32 %784, { 0, 1, 3, 2 }
  uselistorder i32 %755, { 0, 3, 1, 2, 5, 4 }
  uselistorder i32 %741, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %733, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %722, { 1, 2, 3, 0 }
  uselistorder i32 %715, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %702, { 2, 0, 1, 3 }
  uselistorder i32 %689, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %682, { 1, 2, 3, 0 }
  uselistorder i32 %664, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %656, { 0, 2, 3, 1 }
  uselistorder i32 %640, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %633, { 2, 0, 1, 3 }
  uselistorder i32 %617, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %602, { 1, 2, 3, 0 }
  uselistorder i32 %592, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %585, { 0, 2, 1, 3 }
  uselistorder i32 %569, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %545, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %536, { 1, 3, 0, 2 }
  uselistorder i32 %520, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %513, { 2, 0, 1, 3 }
  uselistorder i32 %497, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %471, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %464, { 1, 3, 0, 2 }
  uselistorder i32 %448, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %441, { 2, 0, 1, 3 }
  uselistorder i32 %425, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %400, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %393, { 1, 3, 2, 0 }
  uselistorder i32 %377, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %353, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %344, { 0, 2, 3, 1 }
  uselistorder i32 %328, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %321, { 3, 1, 2, 0 }
  uselistorder i32 %305, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %279, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %272, { 0, 2, 3, 1 }
  uselistorder i32 %256, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %249, { 3, 1, 2, 0 }
  uselistorder i32 %233, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %208, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %201, { 0, 2, 1, 3 }
  uselistorder i32 %185, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %178, { 1, 2, 3, 0 }
  uselistorder i32 %161, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %152, { 1, 0, 3, 2 }
  uselistorder i32 %136, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %129, { 2, 0, 1, 3 }
  uselistorder i32 %113, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %106, { 2, 3, 0, 1 }
  uselistorder i32 %88, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %80, { 2, 0, 1, 3 }
  uselistorder i32 %64, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %48, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %27, { 1, 2, 3, 0 }
  uselistorder i32 %16, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i64 %4, { 30, 14, 0, 27, 7, 28, 9, 10, 8, 12, 29, 11, 4, 13, 15, 16, 5, 18, 1, 17, 20, 19, 22, 25, 21, 24, 23, 26, 6, 3, 2 }
  uselistorder i64 %3, { 2, 1, 0 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder void (i128, i128)* @__asm_movups, { 1, 0 }
  uselistorder i128 (i128)* @__asm_movdqa, { 4, 0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14 }
  uselistorder i64 124, { 1, 0, 2 }
  uselistorder i64 120, { 1, 0, 2 }
  uselistorder i64 116, { 1, 0, 2 }
  uselistorder i64 112, { 1, 0, 2 }
  uselistorder i64 108, { 1, 0, 2 }
  uselistorder i64 104, { 1, 0, 2 }
  uselistorder i64 100, { 1, 0, 2 }
  uselistorder i64 96, { 1, 0, 2 }
  uselistorder i64 92, { 1, 0, 2 }
  uselistorder i64 88, { 1, 0, 2 }
  uselistorder i64 84, { 1, 0, 2 }
  uselistorder i64 80, { 1, 0, 2 }
  uselistorder i64 76, { 1, 0, 2 }
  uselistorder i64 72, { 1, 0, 2 }
  uselistorder i64 68, { 1, 0, 2 }
  uselistorder i64 64, { 1, 0, 2 }
  uselistorder i64 60, { 1, 0, 2 }
  uselistorder i64 56, { 1, 0, 2 }
  uselistorder i64 52, { 1, 0, 2 }
  uselistorder i64 48, { 3, 2, 4, 0, 1 }
  uselistorder i64 44, { 1, 0, 2 }
  uselistorder i64 40, { 3, 2, 4, 0, 1 }
  uselistorder i64 32, { 3, 2, 4, 0, 1 }
  uselistorder i64 28, { 1, 0, 2 }
  uselistorder i64 24, { 1, 0, 2 }
  uselistorder i64 20, { 1, 0, 2 }
  uselistorder i64 16, { 4, 2, 5, 3, 0, 1 }
  uselistorder i32 16777216, { 32, 33, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31 }
  uselistorder i32 256, { 35, 1, 36, 37, 38, 2, 39, 40, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 0 }
  uselistorder i64 36, { 1, 0, 2 }
  uselistorder i64 12, { 1, 2, 0, 3, 4 }
  uselistorder i64 8, { 1, 2, 0, 3, 4 }
  uselistorder i64 4, { 2, 3, 1, 4, 5, 0 }
}


declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @memcmp(i64*, i64*, i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_movdqa(i128) local_unnamed_addr

declare i64 @__asm_movaps(i128) local_unnamed_addr

; Function Attrs: nounwind readnone speculatable
declare i32 @llvm.bswap.i32(i32) #0

declare void @__asm_movups(i128, i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_movd(i32) local_unnamed_addr

declare i128 @__asm_punpcklwd(i128, i128) local_unnamed_addr

declare i128 @__asm_pshufd(i128, i8) local_unnamed_addr

declare i128 @__asm_punpckhbw(i128, i128) local_unnamed_addr

declare i128 @__asm_punpcklbw(i128, i128) local_unnamed_addr

declare i128 @__asm_por(i128, i128) local_unnamed_addr

declare i128 @__asm_punpckhwd(i128, i128) local_unnamed_addr

declare i128 @__asm_pslld(i128, i8) local_unnamed_addr

declare i128 @__asm_punpckldq(i128, i128) local_unnamed_addr

declare i128 @__asm_punpcklqdq(i128, i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

attributes #0 = { nounwind readnone speculatable }

