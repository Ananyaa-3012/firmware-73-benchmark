source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@Lucifer__outerbridge__DFLTKY_at_4090 = local_unnamed_addr constant [16 x i8] c"\01#Eg\89\AB\CD\EF\FE\DC\BA\98vT2\10"
@global_var_6120 = global i64 0
@SMS4_sbox_at_6020 = constant [256 x i8] c"\D6\90\E9\FE\CC\E1=\B7\16\B6\14\C2(\FB,\05+g\9Av*\BE\04\C3\AAD\13&I\86\06\99\9CBP\F4\91\EF\98z3T\0BC\ED\CF\ACb\E4\B3\1C\A9\C9\08\E8\95\80\DF\94\FAu\8F?\A6G\07\A7\FC\F3s\17\BA\83Y<\19\E6\85O\A8hk\81\B2qd\DA\8B\F8\EB\0FKpV\9D5\1E$\0E^cX\D1\A2%\22|;\01!x\87\D4\00FW\9F\D3'RL6\02\E7\A0\C4\C8\9E\EA\BF\8A\D2@\C78\B5\A3\F7\F2\CE\F9a\15\A1\E0\AE]\A4\9B4\1AU\AD\9320\F5\8C\B1\E3\1D\F6\E2.\82f\CA`\C0)#\AB\0DSNo\D5\DB7E\DE\FD\8E/\03\FFjrml[Q\8D\1B\AF\92\BB\DD\BC\7F\11\D9\5CA\1F\10Z\D8\0A\C11\88\A5\CD{\BD-t\D0\12\B8\E5\B4\B0\89i\97J\0C\96w~e\B9\F1\09\C5n\C6\84\18\F0}\EC:\DCM y\EE_>\D7\CB9H"
@global_var_46140 = global i64 0
@global_var_6140 = global i64 0
@global_var_400 = global i64 0
@global_var_8000 = local_unnamed_addr global i64 0
@0 = external global i32
@global_var_4010 = external local_unnamed_addr constant i128
@global_var_4020 = external local_unnamed_addr constant i128
@global_var_4030 = external local_unnamed_addr constant i128
@global_var_40a0 = external local_unnamed_addr constant i128
@global_var_4040 = external local_unnamed_addr constant i128
@global_var_4050 = external local_unnamed_addr constant i128
@global_var_4060 = external local_unnamed_addr constant i128
@global_var_4070 = external local_unnamed_addr constant i128
@global_var_4080 = external local_unnamed_addr constant i128
@global_var_70e15 = global i32 0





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
  %3 = load i128, i128* @global_var_4010, align 8
  %4 = call i128 @__asm_movdqa(i128 %3)
  %5 = call i128 @__asm_movdqa(i128 21528975894082904090066538856997790465)
  %6 = call i64 @__readfsqword(i64 40)
  %7 = ptrtoint i64* %stack_var_-72 to i64
  %8 = call i64 @__asm_movaps(i128 %4)
  %9 = sext i64 %8 to i128
  store i128 %9, i128* %stack_var_-216, align 8
  %10 = load i128, i128* @global_var_4020, align 8
  %11 = call i128 @__asm_movdqa(i128 %10)
  %12 = ptrtoint i64* %stack_var_-344 to i64
  %13 = call i64 @__asm_movaps(i128 %5)
  store i64 %13, i64* %stack_var_-72, align 8
  %14 = call i64 @__asm_movaps(i128 %11)
  %15 = load i128, i128* @global_var_4030, align 8
  %16 = call i128 @__asm_movdqa(i128 %15)
  %17 = call i64 @__asm_movaps(i128 %5)
  %18 = sext i64 %17 to i128
  store i128 %18, i128* %stack_var_-56, align 8
  %19 = load i128, i128* @global_var_40a0, align 8
  %20 = call i128 @__asm_movdqa(i128 %19)
  %21 = call i64 @__asm_movaps(i128 %16)
  %22 = load i128, i128* @global_var_4040, align 8
  %23 = call i128 @__asm_movdqa(i128 %22)
  %24 = call i64 @__asm_movaps(i128 %20)
  %25 = call i64 @__asm_movaps(i128 %23)
  %26 = load i128, i128* @global_var_4050, align 8
  %27 = call i128 @__asm_movdqa(i128 %26)
  %28 = call i64 @__asm_movaps(i128 %27)
  %29 = load i128, i128* @global_var_4060, align 8
  %30 = call i128 @__asm_movdqa(i128 %29)
  %31 = call i64 @__asm_movaps(i128 %30)
  %32 = load i128, i128* @global_var_4070, align 8
  %33 = call i128 @__asm_movdqa(i128 %32)
  %34 = call i64 @__asm_movaps(i128 %33)
  %35 = load i128, i128* @global_var_4080, align 8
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
  store i64 ptrtoint (i64* @global_var_6140 to i64), i64* %rcx.0.reg2mem
  store i64 ptrtoint (i64* @global_var_46140 to i64), i64* %rdx.0.reg2mem
  store i64 ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64), i64* %rdi.0.reg2mem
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
  %12 = add i64 %rax.0.reload, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %13 = inttoptr i64 %12 to i128*
  %14 = load i128, i128* %13, align 16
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
  %70 = icmp eq i64 %67, add (i64 ptrtoint (i64* @global_var_46140 to i64), i64 262144)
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
  uselistorder i64 ptrtoint (i64* @global_var_46140 to i64), { 1, 0 }
  uselistorder i64 0, { 0, 9, 2, 3, 1, 10, 4, 5, 6, 7, 8 }
}

define i64 @sms4_set_encrypt_key(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg2, 4
  %3 = inttoptr i64 %2 to i32*
  %4 = load i32, i32* %3, align 4
  %5 = add i64 %arg2, 12
  %6 = inttoptr i64 %5 to i32*
  %7 = load i32, i32* %6, align 4
  %8 = add i64 %arg2, 8
  %9 = inttoptr i64 %8 to i32*
  %10 = load i32, i32* %9, align 4
  %11 = xor i32 %4, 1345563222
  %12 = call i32 @llvm.bswap.i32(i32 %11)
  %13 = trunc i64 %1 to i32
  %14 = xor i32 %7, -601722702
  %15 = call i32 @llvm.bswap.i32(i32 %14)
  %16 = xor i32 %10, -1752072857
  %17 = call i32 @llvm.bswap.i32(i32 %16)
  %18 = xor i32 %17, %15
  %19 = xor i32 %12, ptrtoint (i32* @global_var_70e15 to i32)
  %20 = xor i32 %19, %18
  %21 = udiv i32 %20, 65536
  %22 = urem i32 %21, 256
  %23 = zext i32 %22 to i64
  %24 = add i64 %23, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %25 = inttoptr i64 %24 to i8*
  %26 = load i8, i8* %25, align 1
  %27 = udiv i32 %20, 16777216
  %28 = zext i32 %27 to i64
  %29 = add i64 %28, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %30 = inttoptr i64 %29 to i8*
  %31 = load i8, i8* %30, align 1
  %32 = zext i8 %26 to i32
  %33 = mul i32 %32, 65536
  %34 = zext i8 %31 to i32
  %35 = mul i32 %34, 16777216
  %36 = or i32 %35, %33
  %37 = udiv i32 %20, 256
  %38 = urem i32 %37, 256
  %39 = zext i32 %38 to i64
  %40 = urem i32 %20, 256
  %41 = zext i32 %40 to i64
  %42 = add i64 %39, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %43 = inttoptr i64 %42 to i8*
  %44 = load i8, i8* %43, align 1
  %45 = zext i8 %44 to i32
  %46 = mul i32 %45, 256
  %47 = or i32 %36, %46
  %48 = add i64 %41, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %49 = inttoptr i64 %48 to i8*
  %50 = load i8, i8* %49, align 1
  %51 = zext i8 %50 to i32
  %52 = or i32 %47, %51
  %53 = udiv i32 %47, 512
  %54 = mul i32 %52, 8388608
  %55 = or i32 %54, %53
  %56 = mul i32 %52, 8192
  %57 = udiv i32 %36, 524288
  %58 = or i32 %56, %57
  %59 = xor i32 %13, -960843357
  %60 = call i32 @llvm.bswap.i32(i32 %59)
  %61 = xor i32 %52, %60
  %62 = xor i32 %61, %55
  %63 = xor i32 %62, %58
  %64 = inttoptr i64 %arg1 to i32*
  store i32 %63, i32* %64, align 4
  %65 = xor i32 %18, 472066609
  %66 = xor i32 %65, %63
  %67 = udiv i32 %66, 65536
  %68 = udiv i32 %66, 16777216
  %69 = zext i32 %68 to i64
  %70 = urem i32 %67, 256
  %71 = zext i32 %70 to i64
  %72 = add i64 %69, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %73 = inttoptr i64 %72 to i8*
  %74 = load i8, i8* %73, align 1
  %75 = add i64 %71, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %76 = inttoptr i64 %75 to i8*
  %77 = load i8, i8* %76, align 1
  %78 = zext i8 %74 to i32
  %79 = mul i32 %78, 16777216
  %80 = zext i8 %77 to i32
  %81 = mul i32 %80, 65536
  %82 = or i32 %81, %79
  %83 = udiv i32 %66, 256
  %84 = urem i32 %83, 256
  %85 = zext i32 %84 to i64
  %86 = urem i32 %66, 256
  %87 = zext i32 %86 to i64
  %88 = add i64 %85, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %89 = inttoptr i64 %88 to i8*
  %90 = load i8, i8* %89, align 1
  %91 = zext i8 %90 to i32
  %92 = mul i32 %91, 256
  %93 = or i32 %82, %92
  %94 = add i64 %87, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %95 = inttoptr i64 %94 to i8*
  %96 = load i8, i8* %95, align 1
  %97 = zext i8 %96 to i32
  %98 = or i32 %93, %97
  %99 = udiv i32 %93, 512
  %100 = mul i32 %98, 8388608
  %101 = or i32 %100, %99
  %102 = mul i32 %98, 8192
  %103 = udiv i32 %82, 524288
  %104 = or i32 %102, %103
  %105 = xor i32 %98, %12
  %106 = xor i32 %105, %104
  %107 = xor i32 %106, %101
  %108 = add i64 %arg1, 4
  %109 = inttoptr i64 %108 to i32*
  store i32 %107, i32* %109, align 4
  %110 = xor i32 %107, %63
  %111 = xor i32 %110, 943670861
  %112 = xor i32 %111, %15
  %113 = udiv i32 %112, 65536
  %114 = udiv i32 %112, 16777216
  %115 = zext i32 %114 to i64
  %116 = urem i32 %113, 256
  %117 = zext i32 %116 to i64
  %118 = add i64 %115, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %119 = inttoptr i64 %118 to i8*
  %120 = load i8, i8* %119, align 1
  %121 = add i64 %117, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %122 = inttoptr i64 %121 to i8*
  %123 = load i8, i8* %122, align 1
  %124 = zext i8 %120 to i32
  %125 = mul i32 %124, 16777216
  %126 = zext i8 %123 to i32
  %127 = mul i32 %126, 65536
  %128 = or i32 %127, %125
  %129 = udiv i32 %112, 256
  %130 = urem i32 %129, 256
  %131 = zext i32 %130 to i64
  %132 = urem i32 %112, 256
  %133 = zext i32 %132 to i64
  %134 = add i64 %131, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %135 = inttoptr i64 %134 to i8*
  %136 = load i8, i8* %135, align 1
  %137 = zext i8 %136 to i32
  %138 = mul i32 %137, 256
  %139 = or i32 %128, %138
  %140 = add i64 %133, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %141 = inttoptr i64 %140 to i8*
  %142 = load i8, i8* %141, align 1
  %143 = zext i8 %142 to i32
  %144 = or i32 %139, %143
  %145 = xor i32 %144, %17
  %146 = mul i32 %144, 8192
  %147 = udiv i32 %128, 524288
  %148 = or i32 %146, %147
  %149 = udiv i32 %139, 512
  %150 = mul i32 %144, 8388608
  %151 = or i32 %150, %149
  %152 = xor i32 %145, %148
  %153 = xor i32 %152, %151
  %154 = add i64 %arg1, 8
  %155 = inttoptr i64 %154 to i32*
  store i32 %153, i32* %155, align 4
  %156 = xor i32 %110, 1415275113
  %157 = xor i32 %156, %153
  %158 = udiv i32 %157, 65536
  %159 = udiv i32 %157, 16777216
  %160 = zext i32 %159 to i64
  %161 = urem i32 %158, 256
  %162 = zext i32 %161 to i64
  %163 = add i64 %160, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %164 = inttoptr i64 %163 to i8*
  %165 = load i8, i8* %164, align 1
  %166 = add i64 %162, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %167 = inttoptr i64 %166 to i8*
  %168 = load i8, i8* %167, align 1
  %169 = zext i8 %165 to i32
  %170 = mul i32 %169, 16777216
  %171 = zext i8 %168 to i32
  %172 = mul i32 %171, 65536
  %173 = or i32 %172, %170
  %174 = udiv i32 %157, 256
  %175 = urem i32 %174, 256
  %176 = zext i32 %175 to i64
  %177 = urem i32 %157, 256
  %178 = zext i32 %177 to i64
  %179 = add i64 %176, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %180 = inttoptr i64 %179 to i8*
  %181 = load i8, i8* %180, align 1
  %182 = zext i8 %181 to i32
  %183 = mul i32 %182, 256
  %184 = or i32 %173, %183
  %185 = add i64 %178, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %186 = inttoptr i64 %185 to i8*
  %187 = load i8, i8* %186, align 1
  %188 = zext i8 %187 to i32
  %189 = or i32 %184, %188
  %190 = udiv i32 %184, 512
  %191 = mul i32 %189, 8388608
  %192 = or i32 %191, %190
  %193 = mul i32 %189, 8192
  %194 = udiv i32 %173, 524288
  %195 = or i32 %193, %194
  %196 = xor i32 %189, %15
  %197 = xor i32 %196, %195
  %198 = xor i32 %197, %192
  %199 = add i64 %arg1, 12
  %200 = inttoptr i64 %199 to i32*
  store i32 %198, i32* %200, align 4
  %201 = xor i32 %153, %107
  %202 = xor i32 %201, 1886879365
  %203 = xor i32 %202, %198
  %204 = udiv i32 %203, 256
  %205 = urem i32 %204, 256
  %206 = zext i32 %205 to i64
  %207 = urem i32 %203, 256
  %208 = zext i32 %207 to i64
  %209 = udiv i32 %203, 65536
  %210 = udiv i32 %203, 16777216
  %211 = zext i32 %210 to i64
  %212 = urem i32 %209, 256
  %213 = zext i32 %212 to i64
  %214 = add i64 %211, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %215 = inttoptr i64 %214 to i8*
  %216 = load i8, i8* %215, align 1
  %217 = add i64 %213, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %218 = inttoptr i64 %217 to i8*
  %219 = load i8, i8* %218, align 1
  %220 = zext i8 %216 to i32
  %221 = mul i32 %220, 16777216
  %222 = zext i8 %219 to i32
  %223 = mul i32 %222, 65536
  %224 = or i32 %223, %221
  %225 = add i64 %206, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %226 = inttoptr i64 %225 to i8*
  %227 = load i8, i8* %226, align 1
  %228 = zext i8 %227 to i32
  %229 = mul i32 %228, 256
  %230 = or i32 %224, %229
  %231 = add i64 %208, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %232 = inttoptr i64 %231 to i8*
  %233 = load i8, i8* %232, align 1
  %234 = zext i8 %233 to i32
  %235 = or i32 %230, %234
  %236 = xor i32 %235, %63
  %237 = mul i32 %235, 8192
  %238 = udiv i32 %224, 524288
  %239 = or i32 %237, %238
  %240 = udiv i32 %230, 512
  %241 = mul i32 %235, 8388608
  %242 = or i32 %241, %240
  %243 = xor i32 %236, %239
  %244 = xor i32 %243, %242
  %245 = add i64 %arg1, 16
  %246 = inttoptr i64 %245 to i32*
  store i32 %244, i32* %246, align 4
  %247 = xor i32 %198, %153
  %248 = xor i32 %247, -1936483679
  %249 = xor i32 %248, %244
  %250 = udiv i32 %249, 256
  %251 = urem i32 %250, 256
  %252 = zext i32 %251 to i64
  %253 = urem i32 %249, 256
  %254 = zext i32 %253 to i64
  %255 = udiv i32 %249, 65536
  %256 = udiv i32 %249, 16777216
  %257 = zext i32 %256 to i64
  %258 = urem i32 %255, 256
  %259 = zext i32 %258 to i64
  %260 = add i64 %257, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %261 = inttoptr i64 %260 to i8*
  %262 = load i8, i8* %261, align 1
  %263 = add i64 %259, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %264 = inttoptr i64 %263 to i8*
  %265 = load i8, i8* %264, align 1
  %266 = zext i8 %262 to i32
  %267 = mul i32 %266, 16777216
  %268 = zext i8 %265 to i32
  %269 = mul i32 %268, 65536
  %270 = or i32 %269, %267
  %271 = add i64 %252, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %272 = inttoptr i64 %271 to i8*
  %273 = load i8, i8* %272, align 1
  %274 = zext i8 %273 to i32
  %275 = mul i32 %274, 256
  %276 = or i32 %270, %275
  %277 = add i64 %254, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %278 = inttoptr i64 %277 to i8*
  %279 = load i8, i8* %278, align 1
  %280 = zext i8 %279 to i32
  %281 = or i32 %276, %280
  %282 = udiv i32 %276, 512
  %283 = mul i32 %281, 8388608
  %284 = or i32 %283, %282
  %285 = mul i32 %281, 8192
  %286 = udiv i32 %270, 524288
  %287 = or i32 %285, %286
  %288 = xor i32 %281, %107
  %289 = xor i32 %288, %287
  %290 = xor i32 %289, %284
  %291 = add i64 %arg1, 20
  %292 = inttoptr i64 %291 to i32*
  store i32 %290, i32* %292, align 4
  %293 = xor i32 %244, %198
  %294 = xor i32 %293, -1464879427
  %295 = xor i32 %294, %290
  %296 = udiv i32 %295, 256
  %297 = urem i32 %296, 256
  %298 = zext i32 %297 to i64
  %299 = urem i32 %295, 256
  %300 = zext i32 %299 to i64
  %301 = udiv i32 %295, 65536
  %302 = udiv i32 %295, 16777216
  %303 = zext i32 %302 to i64
  %304 = urem i32 %301, 256
  %305 = zext i32 %304 to i64
  %306 = add i64 %303, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %307 = inttoptr i64 %306 to i8*
  %308 = load i8, i8* %307, align 1
  %309 = add i64 %305, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %310 = inttoptr i64 %309 to i8*
  %311 = load i8, i8* %310, align 1
  %312 = zext i8 %308 to i32
  %313 = mul i32 %312, 16777216
  %314 = zext i8 %311 to i32
  %315 = mul i32 %314, 65536
  %316 = or i32 %315, %313
  %317 = add i64 %298, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %318 = inttoptr i64 %317 to i8*
  %319 = load i8, i8* %318, align 1
  %320 = zext i8 %319 to i32
  %321 = mul i32 %320, 256
  %322 = or i32 %316, %321
  %323 = add i64 %300, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %324 = inttoptr i64 %323 to i8*
  %325 = load i8, i8* %324, align 1
  %326 = zext i8 %325 to i32
  %327 = or i32 %322, %326
  %328 = xor i32 %327, %153
  %329 = mul i32 %327, 8192
  %330 = udiv i32 %316, 524288
  %331 = or i32 %329, %330
  %332 = udiv i32 %322, 512
  %333 = mul i32 %327, 8388608
  %334 = or i32 %333, %332
  %335 = xor i32 %328, %331
  %336 = xor i32 %335, %334
  %337 = add i64 %arg1, 24
  %338 = inttoptr i64 %337 to i32*
  store i32 %336, i32* %338, align 4
  %339 = xor i32 %290, %244
  %340 = xor i32 %339, -993275175
  %341 = xor i32 %340, %336
  %342 = udiv i32 %341, 256
  %343 = urem i32 %342, 256
  %344 = zext i32 %343 to i64
  %345 = urem i32 %341, 256
  %346 = zext i32 %345 to i64
  %347 = udiv i32 %341, 65536
  %348 = udiv i32 %341, 16777216
  %349 = zext i32 %348 to i64
  %350 = urem i32 %347, 256
  %351 = zext i32 %350 to i64
  %352 = add i64 %349, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %353 = inttoptr i64 %352 to i8*
  %354 = load i8, i8* %353, align 1
  %355 = add i64 %351, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %356 = inttoptr i64 %355 to i8*
  %357 = load i8, i8* %356, align 1
  %358 = zext i8 %354 to i32
  %359 = mul i32 %358, 16777216
  %360 = zext i8 %357 to i32
  %361 = mul i32 %360, 65536
  %362 = or i32 %361, %359
  %363 = add i64 %344, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %364 = inttoptr i64 %363 to i8*
  %365 = load i8, i8* %364, align 1
  %366 = zext i8 %365 to i32
  %367 = mul i32 %366, 256
  %368 = or i32 %362, %367
  %369 = add i64 %346, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %370 = inttoptr i64 %369 to i8*
  %371 = load i8, i8* %370, align 1
  %372 = zext i8 %371 to i32
  %373 = or i32 %368, %372
  %374 = udiv i32 %368, 512
  %375 = mul i32 %373, 8388608
  %376 = or i32 %375, %374
  %377 = mul i32 %373, 8192
  %378 = udiv i32 %362, 524288
  %379 = or i32 %377, %378
  %380 = xor i32 %373, %198
  %381 = xor i32 %380, %379
  %382 = xor i32 %381, %376
  %383 = add i64 %arg1, 28
  %384 = inttoptr i64 %383 to i32*
  store i32 %382, i32* %384, align 4
  %385 = xor i32 %336, %290
  %386 = xor i32 %385, -521670923
  %387 = xor i32 %386, %382
  %388 = udiv i32 %387, 65536
  %389 = udiv i32 %387, 16777216
  %390 = zext i32 %389 to i64
  %391 = urem i32 %388, 256
  %392 = zext i32 %391 to i64
  %393 = add i64 %390, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %394 = inttoptr i64 %393 to i8*
  %395 = load i8, i8* %394, align 1
  %396 = add i64 %392, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %397 = inttoptr i64 %396 to i8*
  %398 = load i8, i8* %397, align 1
  %399 = zext i8 %395 to i32
  %400 = mul i32 %399, 16777216
  %401 = zext i8 %398 to i32
  %402 = mul i32 %401, 65536
  %403 = or i32 %402, %400
  %404 = udiv i32 %387, 256
  %405 = urem i32 %404, 256
  %406 = zext i32 %405 to i64
  %407 = urem i32 %387, 256
  %408 = zext i32 %407 to i64
  %409 = add i64 %406, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %410 = inttoptr i64 %409 to i8*
  %411 = load i8, i8* %410, align 1
  %412 = zext i8 %411 to i32
  %413 = mul i32 %412, 256
  %414 = or i32 %403, %413
  %415 = add i64 %408, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %416 = inttoptr i64 %415 to i8*
  %417 = load i8, i8* %416, align 1
  %418 = zext i8 %417 to i32
  %419 = or i32 %414, %418
  %420 = xor i32 %419, %244
  %421 = mul i32 %419, 8192
  %422 = udiv i32 %403, 524288
  %423 = or i32 %421, %422
  %424 = udiv i32 %414, 512
  %425 = mul i32 %419, 8388608
  %426 = or i32 %425, %424
  %427 = xor i32 %420, %423
  %428 = xor i32 %427, %426
  %429 = add i64 %arg1, 32
  %430 = inttoptr i64 %429 to i32*
  store i32 %428, i32* %430, align 4
  %431 = xor i32 %382, %336
  %432 = xor i32 %431, -66909679
  %433 = xor i32 %432, %428
  %434 = udiv i32 %433, 65536
  %435 = udiv i32 %433, 16777216
  %436 = zext i32 %435 to i64
  %437 = urem i32 %434, 256
  %438 = zext i32 %437 to i64
  %439 = add i64 %436, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %440 = inttoptr i64 %439 to i8*
  %441 = load i8, i8* %440, align 1
  %442 = add i64 %438, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %443 = inttoptr i64 %442 to i8*
  %444 = load i8, i8* %443, align 1
  %445 = zext i8 %441 to i32
  %446 = mul i32 %445, 16777216
  %447 = zext i8 %444 to i32
  %448 = mul i32 %447, 65536
  %449 = or i32 %448, %446
  %450 = udiv i32 %433, 256
  %451 = urem i32 %450, 256
  %452 = zext i32 %451 to i64
  %453 = urem i32 %433, 256
  %454 = zext i32 %453 to i64
  %455 = add i64 %452, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %456 = inttoptr i64 %455 to i8*
  %457 = load i8, i8* %456, align 1
  %458 = add i64 %454, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %459 = inttoptr i64 %458 to i8*
  %460 = load i8, i8* %459, align 1
  %461 = zext i8 %457 to i32
  %462 = mul i32 %461, 256
  %463 = or i32 %449, %462
  %464 = zext i8 %460 to i32
  %465 = or i32 %463, %464
  %466 = udiv i32 %463, 512
  %467 = mul i32 %465, 8388608
  %468 = or i32 %467, %466
  %469 = mul i32 %465, 8192
  %470 = udiv i32 %449, 524288
  %471 = or i32 %469, %470
  %472 = xor i32 %465, %290
  %473 = xor i32 %472, %471
  %474 = xor i32 %473, %468
  %475 = add i64 %arg1, 36
  %476 = inttoptr i64 %475 to i32*
  store i32 %474, i32* %476, align 4
  %477 = xor i32 %428, %382
  %478 = xor i32 %477, 404694573
  %479 = xor i32 %478, %474
  %480 = udiv i32 %479, 256
  %481 = urem i32 %480, 256
  %482 = zext i32 %481 to i64
  %483 = urem i32 %479, 256
  %484 = zext i32 %483 to i64
  %485 = udiv i32 %479, 65536
  %486 = udiv i32 %479, 16777216
  %487 = zext i32 %486 to i64
  %488 = add i64 %484, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %489 = inttoptr i64 %488 to i8*
  %490 = load i8, i8* %489, align 1
  %491 = urem i32 %485, 256
  %492 = zext i32 %491 to i64
  %493 = add i64 %487, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %494 = inttoptr i64 %493 to i8*
  %495 = load i8, i8* %494, align 1
  %496 = add i64 %492, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %497 = inttoptr i64 %496 to i8*
  %498 = load i8, i8* %497, align 1
  %499 = zext i8 %495 to i32
  %500 = mul i32 %499, 16777216
  %501 = zext i8 %498 to i32
  %502 = mul i32 %501, 65536
  %503 = or i32 %502, %500
  %504 = add i64 %482, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %505 = inttoptr i64 %504 to i8*
  %506 = load i8, i8* %505, align 1
  %507 = zext i8 %506 to i32
  %508 = mul i32 %507, 256
  %509 = or i32 %503, %508
  %510 = zext i8 %490 to i32
  %511 = or i32 %509, %510
  %512 = xor i32 %511, %336
  %513 = mul i32 %511, 8192
  %514 = udiv i32 %503, 524288
  %515 = or i32 %513, %514
  %516 = udiv i32 %509, 512
  %517 = mul i32 %511, 8388608
  %518 = or i32 %517, %516
  %519 = xor i32 %512, %515
  %520 = xor i32 %519, %518
  %521 = add i64 %arg1, 40
  %522 = inttoptr i64 %521 to i32*
  store i32 %520, i32* %522, align 4
  %523 = xor i32 %474, %428
  %524 = xor i32 %523, 876298825
  %525 = xor i32 %524, %520
  %526 = udiv i32 %525, 256
  %527 = urem i32 %526, 256
  %528 = zext i32 %527 to i64
  %529 = urem i32 %525, 256
  %530 = zext i32 %529 to i64
  %531 = udiv i32 %525, 65536
  %532 = udiv i32 %525, 16777216
  %533 = zext i32 %532 to i64
  %534 = urem i32 %531, 256
  %535 = zext i32 %534 to i64
  %536 = add i64 %533, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %537 = inttoptr i64 %536 to i8*
  %538 = load i8, i8* %537, align 1
  %539 = add i64 %535, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %540 = inttoptr i64 %539 to i8*
  %541 = load i8, i8* %540, align 1
  %542 = zext i8 %538 to i32
  %543 = mul i32 %542, 16777216
  %544 = zext i8 %541 to i32
  %545 = mul i32 %544, 65536
  %546 = or i32 %545, %543
  %547 = add i64 %528, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %548 = inttoptr i64 %547 to i8*
  %549 = load i8, i8* %548, align 1
  %550 = zext i8 %549 to i32
  %551 = mul i32 %550, 256
  %552 = or i32 %546, %551
  %553 = add i64 %530, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %554 = inttoptr i64 %553 to i8*
  %555 = load i8, i8* %554, align 1
  %556 = zext i8 %555 to i32
  %557 = or i32 %552, %556
  %558 = udiv i32 %552, 512
  %559 = mul i32 %557, 8388608
  %560 = or i32 %559, %558
  %561 = mul i32 %557, 8192
  %562 = udiv i32 %546, 524288
  %563 = or i32 %561, %562
  %564 = xor i32 %557, %382
  %565 = xor i32 %564, %563
  %566 = xor i32 %565, %560
  %567 = add i64 %arg1, 44
  %568 = inttoptr i64 %567 to i32*
  store i32 %566, i32* %568, align 4
  %569 = xor i32 %520, %474
  %570 = xor i32 %569, 1347903077
  %571 = xor i32 %570, %566
  %572 = udiv i32 %571, 256
  %573 = urem i32 %572, 256
  %574 = zext i32 %573 to i64
  %575 = urem i32 %571, 256
  %576 = zext i32 %575 to i64
  %577 = udiv i32 %571, 65536
  %578 = udiv i32 %571, 16777216
  %579 = zext i32 %578 to i64
  %580 = urem i32 %577, 256
  %581 = zext i32 %580 to i64
  %582 = add i64 %579, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %583 = inttoptr i64 %582 to i8*
  %584 = load i8, i8* %583, align 1
  %585 = add i64 %581, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %586 = inttoptr i64 %585 to i8*
  %587 = load i8, i8* %586, align 1
  %588 = zext i8 %584 to i32
  %589 = mul i32 %588, 16777216
  %590 = zext i8 %587 to i32
  %591 = mul i32 %590, 65536
  %592 = or i32 %591, %589
  %593 = add i64 %574, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %594 = inttoptr i64 %593 to i8*
  %595 = load i8, i8* %594, align 1
  %596 = zext i8 %595 to i32
  %597 = mul i32 %596, 256
  %598 = or i32 %592, %597
  %599 = add i64 %576, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %600 = inttoptr i64 %599 to i8*
  %601 = load i8, i8* %600, align 1
  %602 = zext i8 %601 to i32
  %603 = or i32 %598, %602
  %604 = xor i32 %603, %428
  %605 = mul i32 %603, 8192
  %606 = udiv i32 %592, 524288
  %607 = or i32 %605, %606
  %608 = udiv i32 %598, 512
  %609 = mul i32 %603, 8388608
  %610 = or i32 %609, %608
  %611 = xor i32 %604, %607
  %612 = xor i32 %611, %610
  %613 = add i64 %arg1, 48
  %614 = inttoptr i64 %613 to i32*
  store i32 %612, i32* %614, align 4
  %615 = xor i32 %566, %520
  %616 = xor i32 %615, 1819507329
  %617 = xor i32 %616, %612
  %618 = udiv i32 %617, 256
  %619 = urem i32 %618, 256
  %620 = zext i32 %619 to i64
  %621 = urem i32 %617, 256
  %622 = zext i32 %621 to i64
  %623 = udiv i32 %617, 65536
  %624 = udiv i32 %617, 16777216
  %625 = zext i32 %624 to i64
  %626 = urem i32 %623, 256
  %627 = zext i32 %626 to i64
  %628 = add i64 %625, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %629 = inttoptr i64 %628 to i8*
  %630 = load i8, i8* %629, align 1
  %631 = add i64 %627, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %632 = inttoptr i64 %631 to i8*
  %633 = load i8, i8* %632, align 1
  %634 = zext i8 %630 to i32
  %635 = mul i32 %634, 16777216
  %636 = zext i8 %633 to i32
  %637 = mul i32 %636, 65536
  %638 = or i32 %637, %635
  %639 = add i64 %620, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %640 = inttoptr i64 %639 to i8*
  %641 = load i8, i8* %640, align 1
  %642 = zext i8 %641 to i32
  %643 = mul i32 %642, 256
  %644 = or i32 %638, %643
  %645 = add i64 %622, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %646 = inttoptr i64 %645 to i8*
  %647 = load i8, i8* %646, align 1
  %648 = zext i8 %647 to i32
  %649 = or i32 %644, %648
  %650 = udiv i32 %644, 512
  %651 = mul i32 %649, 8388608
  %652 = or i32 %651, %650
  %653 = mul i32 %649, 8192
  %654 = udiv i32 %638, 524288
  %655 = or i32 %653, %654
  %656 = xor i32 %649, %474
  %657 = xor i32 %656, %655
  %658 = xor i32 %657, %652
  %659 = add i64 %arg1, 52
  %660 = inttoptr i64 %659 to i32*
  store i32 %658, i32* %660, align 4
  %661 = xor i32 %612, %566
  %662 = xor i32 %661, -2003855715
  %663 = xor i32 %662, %658
  %664 = udiv i32 %663, 65536
  %665 = udiv i32 %663, 16777216
  %666 = zext i32 %665 to i64
  %667 = urem i32 %664, 256
  %668 = zext i32 %667 to i64
  %669 = add i64 %666, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %670 = inttoptr i64 %669 to i8*
  %671 = load i8, i8* %670, align 1
  %672 = add i64 %668, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %673 = inttoptr i64 %672 to i8*
  %674 = load i8, i8* %673, align 1
  %675 = zext i8 %671 to i32
  %676 = mul i32 %675, 16777216
  %677 = zext i8 %674 to i32
  %678 = mul i32 %677, 65536
  %679 = or i32 %678, %676
  %680 = udiv i32 %663, 256
  %681 = urem i32 %680, 256
  %682 = zext i32 %681 to i64
  %683 = urem i32 %663, 256
  %684 = zext i32 %683 to i64
  %685 = add i64 %682, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %686 = inttoptr i64 %685 to i8*
  %687 = load i8, i8* %686, align 1
  %688 = zext i8 %687 to i32
  %689 = mul i32 %688, 256
  %690 = or i32 %679, %689
  %691 = add i64 %684, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %692 = inttoptr i64 %691 to i8*
  %693 = load i8, i8* %692, align 1
  %694 = zext i8 %693 to i32
  %695 = or i32 %690, %694
  %696 = xor i32 %695, %520
  %697 = mul i32 %695, 8192
  %698 = udiv i32 %679, 524288
  %699 = or i32 %697, %698
  %700 = udiv i32 %690, 512
  %701 = mul i32 %695, 8388608
  %702 = or i32 %701, %700
  %703 = xor i32 %696, %699
  %704 = xor i32 %703, %702
  %705 = add i64 %arg1, 56
  %706 = inttoptr i64 %705 to i32*
  store i32 %704, i32* %706, align 4
  %707 = xor i32 %658, %612
  %708 = xor i32 %707, -1532251463
  %709 = xor i32 %708, %704
  %710 = udiv i32 %709, 256
  %711 = urem i32 %710, 256
  %712 = zext i32 %711 to i64
  %713 = urem i32 %709, 256
  %714 = zext i32 %713 to i64
  %715 = udiv i32 %709, 65536
  %716 = udiv i32 %709, 16777216
  %717 = zext i32 %716 to i64
  %718 = add i64 %714, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %719 = inttoptr i64 %718 to i8*
  %720 = load i8, i8* %719, align 1
  %721 = urem i32 %715, 256
  %722 = zext i32 %721 to i64
  %723 = add i64 %717, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %724 = inttoptr i64 %723 to i8*
  %725 = load i8, i8* %724, align 1
  %726 = add i64 %722, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %727 = inttoptr i64 %726 to i8*
  %728 = load i8, i8* %727, align 1
  %729 = zext i8 %725 to i32
  %730 = mul i32 %729, 16777216
  %731 = zext i8 %728 to i32
  %732 = mul i32 %731, 65536
  %733 = or i32 %732, %730
  %734 = add i64 %712, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %735 = inttoptr i64 %734 to i8*
  %736 = load i8, i8* %735, align 1
  %737 = zext i8 %736 to i32
  %738 = mul i32 %737, 256
  %739 = or i32 %733, %738
  %740 = zext i8 %720 to i32
  %741 = or i32 %739, %740
  %742 = udiv i32 %739, 512
  %743 = mul i32 %741, 8388608
  %744 = or i32 %743, %742
  %745 = mul i32 %741, 8192
  %746 = udiv i32 %733, 524288
  %747 = or i32 %745, %746
  %748 = xor i32 %741, %566
  %749 = xor i32 %748, %747
  %750 = xor i32 %749, %744
  %751 = add i64 %arg1, 60
  %752 = inttoptr i64 %751 to i32*
  store i32 %750, i32* %752, align 4
  %753 = xor i32 %704, %658
  %754 = xor i32 %753, -1060647211
  %755 = xor i32 %754, %750
  %756 = udiv i32 %755, 256
  %757 = urem i32 %756, 256
  %758 = zext i32 %757 to i64
  %759 = urem i32 %755, 256
  %760 = zext i32 %759 to i64
  %761 = udiv i32 %755, 65536
  %762 = udiv i32 %755, 16777216
  %763 = zext i32 %762 to i64
  %764 = urem i32 %761, 256
  %765 = zext i32 %764 to i64
  %766 = add i64 %763, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %767 = inttoptr i64 %766 to i8*
  %768 = load i8, i8* %767, align 1
  %769 = add i64 %765, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %770 = inttoptr i64 %769 to i8*
  %771 = load i8, i8* %770, align 1
  %772 = zext i8 %768 to i32
  %773 = mul i32 %772, 16777216
  %774 = zext i8 %771 to i32
  %775 = mul i32 %774, 65536
  %776 = or i32 %775, %773
  %777 = add i64 %758, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %778 = inttoptr i64 %777 to i8*
  %779 = load i8, i8* %778, align 1
  %780 = zext i8 %779 to i32
  %781 = mul i32 %780, 256
  %782 = or i32 %776, %781
  %783 = add i64 %760, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %784 = inttoptr i64 %783 to i8*
  %785 = load i8, i8* %784, align 1
  %786 = zext i8 %785 to i32
  %787 = or i32 %782, %786
  %788 = xor i32 %787, %612
  %789 = mul i32 %787, 8192
  %790 = udiv i32 %776, 524288
  %791 = or i32 %789, %790
  %792 = udiv i32 %782, 512
  %793 = mul i32 %787, 8388608
  %794 = or i32 %793, %792
  %795 = xor i32 %788, %791
  %796 = xor i32 %795, %794
  %797 = add i64 %arg1, 64
  %798 = inttoptr i64 %797 to i32*
  store i32 %796, i32* %798, align 4
  %799 = xor i32 %750, %704
  %800 = xor i32 %799, -589042959
  %801 = xor i32 %800, %796
  %802 = udiv i32 %801, 256
  %803 = urem i32 %802, 256
  %804 = zext i32 %803 to i64
  %805 = urem i32 %801, 256
  %806 = zext i32 %805 to i64
  %807 = udiv i32 %801, 65536
  %808 = udiv i32 %801, 16777216
  %809 = zext i32 %808 to i64
  %810 = urem i32 %807, 256
  %811 = zext i32 %810 to i64
  %812 = add i64 %809, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %813 = inttoptr i64 %812 to i8*
  %814 = load i8, i8* %813, align 1
  %815 = add i64 %811, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %816 = inttoptr i64 %815 to i8*
  %817 = load i8, i8* %816, align 1
  %818 = zext i8 %814 to i32
  %819 = mul i32 %818, 16777216
  %820 = zext i8 %817 to i32
  %821 = mul i32 %820, 65536
  %822 = or i32 %821, %819
  %823 = add i64 %804, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %824 = inttoptr i64 %823 to i8*
  %825 = load i8, i8* %824, align 1
  %826 = zext i8 %825 to i32
  %827 = mul i32 %826, 256
  %828 = or i32 %822, %827
  %829 = add i64 %806, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %830 = inttoptr i64 %829 to i8*
  %831 = load i8, i8* %830, align 1
  %832 = zext i8 %831 to i32
  %833 = or i32 %828, %832
  %834 = udiv i32 %828, 512
  %835 = mul i32 %833, 8388608
  %836 = or i32 %835, %834
  %837 = mul i32 %833, 8192
  %838 = udiv i32 %822, 524288
  %839 = or i32 %837, %838
  %840 = xor i32 %833, %658
  %841 = xor i32 %840, %839
  %842 = xor i32 %841, %836
  %843 = add i64 %arg1, 68
  %844 = inttoptr i64 %843 to i32*
  store i32 %842, i32* %844, align 4
  %845 = xor i32 %796, %750
  %846 = xor i32 %845, -117504499
  %847 = xor i32 %846, %842
  %848 = udiv i32 %847, 256
  %849 = urem i32 %848, 256
  %850 = zext i32 %849 to i64
  %851 = urem i32 %847, 256
  %852 = zext i32 %851 to i64
  %853 = udiv i32 %847, 65536
  %854 = udiv i32 %847, 16777216
  %855 = zext i32 %854 to i64
  %856 = urem i32 %853, 256
  %857 = zext i32 %856 to i64
  %858 = add i64 %855, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %859 = inttoptr i64 %858 to i8*
  %860 = load i8, i8* %859, align 1
  %861 = add i64 %857, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %862 = inttoptr i64 %861 to i8*
  %863 = load i8, i8* %862, align 1
  %864 = zext i8 %860 to i32
  %865 = mul i32 %864, 16777216
  %866 = zext i8 %863 to i32
  %867 = mul i32 %866, 65536
  %868 = or i32 %867, %865
  %869 = add i64 %850, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %870 = inttoptr i64 %869 to i8*
  %871 = load i8, i8* %870, align 1
  %872 = zext i8 %871 to i32
  %873 = mul i32 %872, 256
  %874 = or i32 %868, %873
  %875 = add i64 %852, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %876 = inttoptr i64 %875 to i8*
  %877 = load i8, i8* %876, align 1
  %878 = zext i8 %877 to i32
  %879 = or i32 %874, %878
  %880 = xor i32 %879, %704
  %881 = mul i32 %879, 8192
  %882 = udiv i32 %868, 524288
  %883 = or i32 %881, %882
  %884 = udiv i32 %874, 512
  %885 = mul i32 %879, 8388608
  %886 = or i32 %885, %884
  %887 = xor i32 %880, %883
  %888 = xor i32 %887, %886
  %889 = add i64 %arg1, 72
  %890 = inttoptr i64 %889 to i32*
  store i32 %888, i32* %890, align 4
  %891 = xor i32 %842, %796
  %892 = xor i32 %891, 337322537
  %893 = xor i32 %892, %888
  %894 = udiv i32 %893, 65536
  %895 = udiv i32 %893, 16777216
  %896 = zext i32 %895 to i64
  %897 = urem i32 %894, 256
  %898 = zext i32 %897 to i64
  %899 = add i64 %896, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %900 = inttoptr i64 %899 to i8*
  %901 = load i8, i8* %900, align 1
  %902 = add i64 %898, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %903 = inttoptr i64 %902 to i8*
  %904 = load i8, i8* %903, align 1
  %905 = zext i8 %901 to i32
  %906 = mul i32 %905, 16777216
  %907 = zext i8 %904 to i32
  %908 = mul i32 %907, 65536
  %909 = or i32 %908, %906
  %910 = udiv i32 %893, 256
  %911 = urem i32 %910, 256
  %912 = zext i32 %911 to i64
  %913 = urem i32 %893, 256
  %914 = zext i32 %913 to i64
  %915 = add i64 %912, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %916 = inttoptr i64 %915 to i8*
  %917 = load i8, i8* %916, align 1
  %918 = zext i8 %917 to i32
  %919 = mul i32 %918, 256
  %920 = or i32 %909, %919
  %921 = add i64 %914, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %922 = inttoptr i64 %921 to i8*
  %923 = load i8, i8* %922, align 1
  %924 = zext i8 %923 to i32
  %925 = or i32 %920, %924
  %926 = udiv i32 %920, 512
  %927 = mul i32 %925, 8388608
  %928 = or i32 %927, %926
  %929 = mul i32 %925, 8192
  %930 = udiv i32 %909, 524288
  %931 = or i32 %929, %930
  %932 = xor i32 %925, %750
  %933 = xor i32 %932, %931
  %934 = xor i32 %933, %928
  %935 = add i64 %arg1, 76
  %936 = inttoptr i64 %935 to i32*
  store i32 %934, i32* %936, align 4
  %937 = xor i32 %888, %842
  %938 = xor i32 %937, 808926789
  %939 = xor i32 %938, %934
  %940 = udiv i32 %939, 256
  %941 = urem i32 %940, 256
  %942 = zext i32 %941 to i64
  %943 = urem i32 %939, 256
  %944 = zext i32 %943 to i64
  %945 = udiv i32 %939, 65536
  %946 = udiv i32 %939, 16777216
  %947 = zext i32 %946 to i64
  %948 = add i64 %944, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %949 = inttoptr i64 %948 to i8*
  %950 = load i8, i8* %949, align 1
  %951 = urem i32 %945, 256
  %952 = zext i32 %951 to i64
  %953 = add i64 %947, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %954 = inttoptr i64 %953 to i8*
  %955 = load i8, i8* %954, align 1
  %956 = add i64 %952, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %957 = inttoptr i64 %956 to i8*
  %958 = load i8, i8* %957, align 1
  %959 = zext i8 %955 to i32
  %960 = mul i32 %959, 16777216
  %961 = zext i8 %958 to i32
  %962 = mul i32 %961, 65536
  %963 = or i32 %962, %960
  %964 = add i64 %942, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %965 = inttoptr i64 %964 to i8*
  %966 = load i8, i8* %965, align 1
  %967 = zext i8 %966 to i32
  %968 = mul i32 %967, 256
  %969 = or i32 %963, %968
  %970 = zext i8 %950 to i32
  %971 = or i32 %969, %970
  %972 = xor i32 %971, %796
  %973 = mul i32 %971, 8192
  %974 = udiv i32 %963, 524288
  %975 = or i32 %973, %974
  %976 = udiv i32 %969, 512
  %977 = mul i32 %971, 8388608
  %978 = or i32 %977, %976
  %979 = xor i32 %972, %975
  %980 = xor i32 %979, %978
  %981 = add i64 %arg1, 80
  %982 = inttoptr i64 %981 to i32*
  store i32 %980, i32* %982, align 4
  %983 = xor i32 %934, %888
  %984 = xor i32 %983, 1280531041
  %985 = xor i32 %984, %980
  %986 = udiv i32 %985, 256
  %987 = urem i32 %986, 256
  %988 = zext i32 %987 to i64
  %989 = urem i32 %985, 256
  %990 = zext i32 %989 to i64
  %991 = udiv i32 %985, 65536
  %992 = udiv i32 %985, 16777216
  %993 = zext i32 %992 to i64
  %994 = add i64 %990, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %995 = inttoptr i64 %994 to i8*
  %996 = load i8, i8* %995, align 1
  %997 = urem i32 %991, 256
  %998 = zext i32 %997 to i64
  %999 = add i64 %993, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1000 = inttoptr i64 %999 to i8*
  %1001 = load i8, i8* %1000, align 1
  %1002 = add i64 %998, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1003 = inttoptr i64 %1002 to i8*
  %1004 = load i8, i8* %1003, align 1
  %1005 = zext i8 %1001 to i32
  %1006 = mul i32 %1005, 16777216
  %1007 = zext i8 %1004 to i32
  %1008 = mul i32 %1007, 65536
  %1009 = or i32 %1008, %1006
  %1010 = add i64 %988, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1011 = inttoptr i64 %1010 to i8*
  %1012 = load i8, i8* %1011, align 1
  %1013 = zext i8 %1012 to i32
  %1014 = mul i32 %1013, 256
  %1015 = or i32 %1009, %1014
  %1016 = zext i8 %996 to i32
  %1017 = or i32 %1015, %1016
  %1018 = udiv i32 %1015, 512
  %1019 = mul i32 %1017, 8388608
  %1020 = or i32 %1019, %1018
  %1021 = mul i32 %1017, 8192
  %1022 = udiv i32 %1009, 524288
  %1023 = or i32 %1021, %1022
  %1024 = xor i32 %1017, %842
  %1025 = xor i32 %1024, %1023
  %1026 = xor i32 %1025, %1020
  %1027 = add i64 %arg1, 84
  %1028 = inttoptr i64 %1027 to i32*
  store i32 %1026, i32* %1028, align 4
  %1029 = xor i32 %980, %934
  %1030 = xor i32 %1029, 1752135293
  %1031 = xor i32 %1030, %1026
  %1032 = udiv i32 %1031, 256
  %1033 = urem i32 %1032, 256
  %1034 = zext i32 %1033 to i64
  %1035 = udiv i32 %1031, 65536
  %1036 = urem i32 %1035, 256
  %1037 = zext i32 %1036 to i64
  %1038 = add i64 %1037, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1039 = inttoptr i64 %1038 to i8*
  %1040 = load i8, i8* %1039, align 1
  %1041 = urem i32 %1031, 256
  %1042 = zext i32 %1041 to i64
  %1043 = udiv i32 %1031, 16777216
  %1044 = zext i32 %1043 to i64
  %1045 = add i64 %1044, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1046 = inttoptr i64 %1045 to i8*
  %1047 = load i8, i8* %1046, align 1
  %1048 = zext i8 %1040 to i32
  %1049 = mul i32 %1048, 65536
  %1050 = zext i8 %1047 to i32
  %1051 = mul i32 %1050, 16777216
  %1052 = or i32 %1051, %1049
  %1053 = add i64 %1034, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1054 = inttoptr i64 %1053 to i8*
  %1055 = load i8, i8* %1054, align 1
  %1056 = zext i8 %1055 to i32
  %1057 = mul i32 %1056, 256
  %1058 = or i32 %1052, %1057
  %1059 = add i64 %1042, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1060 = inttoptr i64 %1059 to i8*
  %1061 = load i8, i8* %1060, align 1
  %1062 = zext i8 %1061 to i32
  %1063 = or i32 %1058, %1062
  %1064 = xor i32 %1063, %888
  %1065 = mul i32 %1063, 8192
  %1066 = udiv i32 %1052, 524288
  %1067 = or i32 %1065, %1066
  %1068 = udiv i32 %1058, 512
  %1069 = mul i32 %1063, 8388608
  %1070 = or i32 %1069, %1068
  %1071 = xor i32 %1064, %1067
  %1072 = xor i32 %1071, %1070
  %1073 = add i64 %arg1, 88
  %1074 = inttoptr i64 %1073 to i32*
  store i32 %1072, i32* %1074, align 4
  %1075 = xor i32 %1026, %980
  %1076 = xor i32 %1075, -2071227751
  %1077 = xor i32 %1076, %1072
  %1078 = udiv i32 %1077, 256
  %1079 = urem i32 %1078, 256
  %1080 = zext i32 %1079 to i64
  %1081 = urem i32 %1077, 256
  %1082 = zext i32 %1081 to i64
  %1083 = udiv i32 %1077, 65536
  %1084 = udiv i32 %1077, 16777216
  %1085 = zext i32 %1084 to i64
  %1086 = urem i32 %1083, 256
  %1087 = zext i32 %1086 to i64
  %1088 = add i64 %1085, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1089 = inttoptr i64 %1088 to i8*
  %1090 = load i8, i8* %1089, align 1
  %1091 = add i64 %1087, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1092 = inttoptr i64 %1091 to i8*
  %1093 = load i8, i8* %1092, align 1
  %1094 = zext i8 %1090 to i32
  %1095 = mul i32 %1094, 16777216
  %1096 = zext i8 %1093 to i32
  %1097 = mul i32 %1096, 65536
  %1098 = or i32 %1097, %1095
  %1099 = add i64 %1080, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1100 = inttoptr i64 %1099 to i8*
  %1101 = load i8, i8* %1100, align 1
  %1102 = zext i8 %1101 to i32
  %1103 = mul i32 %1102, 256
  %1104 = or i32 %1098, %1103
  %1105 = add i64 %1082, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1106 = inttoptr i64 %1105 to i8*
  %1107 = load i8, i8* %1106, align 1
  %1108 = zext i8 %1107 to i32
  %1109 = or i32 %1104, %1108
  %1110 = udiv i32 %1104, 512
  %1111 = mul i32 %1109, 8388608
  %1112 = or i32 %1111, %1110
  %1113 = xor i32 %1109, %934
  %1114 = mul i32 %1109, 8192
  %1115 = udiv i32 %1098, 524288
  %1116 = or i32 %1114, %1115
  %1117 = xor i32 %1113, %1116
  %1118 = xor i32 %1117, %1112
  %1119 = add i64 %arg1, 92
  %1120 = inttoptr i64 %1119 to i32*
  store i32 %1118, i32* %1120, align 4
  %1121 = xor i32 %1072, %1026
  %1122 = xor i32 %1121, -1599623499
  %1123 = xor i32 %1122, %1118
  %1124 = udiv i32 %1123, 256
  %1125 = urem i32 %1124, 256
  %1126 = zext i32 %1125 to i64
  %1127 = urem i32 %1123, 256
  %1128 = zext i32 %1127 to i64
  %1129 = udiv i32 %1123, 65536
  %1130 = udiv i32 %1123, 16777216
  %1131 = zext i32 %1130 to i64
  %1132 = urem i32 %1129, 256
  %1133 = zext i32 %1132 to i64
  %1134 = add i64 %1131, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1135 = inttoptr i64 %1134 to i8*
  %1136 = load i8, i8* %1135, align 1
  %1137 = add i64 %1133, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1138 = inttoptr i64 %1137 to i8*
  %1139 = load i8, i8* %1138, align 1
  %1140 = zext i8 %1136 to i32
  %1141 = mul i32 %1140, 16777216
  %1142 = zext i8 %1139 to i32
  %1143 = mul i32 %1142, 65536
  %1144 = or i32 %1143, %1141
  %1145 = add i64 %1126, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1146 = inttoptr i64 %1145 to i8*
  %1147 = load i8, i8* %1146, align 1
  %1148 = zext i8 %1147 to i32
  %1149 = mul i32 %1148, 256
  %1150 = or i32 %1144, %1149
  %1151 = add i64 %1128, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1152 = inttoptr i64 %1151 to i8*
  %1153 = load i8, i8* %1152, align 1
  %1154 = zext i8 %1153 to i32
  %1155 = or i32 %1150, %1154
  %1156 = xor i32 %1155, %980
  %1157 = mul i32 %1155, 8192
  %1158 = udiv i32 %1144, 524288
  %1159 = or i32 %1157, %1158
  %1160 = udiv i32 %1150, 512
  %1161 = mul i32 %1155, 8388608
  %1162 = or i32 %1161, %1160
  %1163 = xor i32 %1156, %1159
  %1164 = xor i32 %1163, %1162
  %1165 = add i64 %arg1, 96
  %1166 = inttoptr i64 %1165 to i32*
  store i32 %1164, i32* %1166, align 4
  %1167 = xor i32 %1118, %1072
  %1168 = xor i32 %1167, -1128019247
  %1169 = xor i32 %1168, %1164
  %1170 = udiv i32 %1169, 256
  %1171 = urem i32 %1170, 256
  %1172 = zext i32 %1171 to i64
  %1173 = urem i32 %1169, 256
  %1174 = zext i32 %1173 to i64
  %1175 = udiv i32 %1169, 65536
  %1176 = udiv i32 %1169, 16777216
  %1177 = zext i32 %1176 to i64
  %1178 = urem i32 %1175, 256
  %1179 = zext i32 %1178 to i64
  %1180 = add i64 %1177, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1181 = inttoptr i64 %1180 to i8*
  %1182 = load i8, i8* %1181, align 1
  %1183 = add i64 %1179, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1184 = inttoptr i64 %1183 to i8*
  %1185 = load i8, i8* %1184, align 1
  %1186 = zext i8 %1182 to i32
  %1187 = mul i32 %1186, 16777216
  %1188 = zext i8 %1185 to i32
  %1189 = mul i32 %1188, 65536
  %1190 = or i32 %1189, %1187
  %1191 = add i64 %1172, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1192 = inttoptr i64 %1191 to i8*
  %1193 = load i8, i8* %1192, align 1
  %1194 = zext i8 %1193 to i32
  %1195 = mul i32 %1194, 256
  %1196 = or i32 %1190, %1195
  %1197 = add i64 %1174, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1198 = inttoptr i64 %1197 to i8*
  %1199 = load i8, i8* %1198, align 1
  %1200 = zext i8 %1199 to i32
  %1201 = or i32 %1196, %1200
  %1202 = udiv i32 %1196, 512
  %1203 = mul i32 %1201, 8388608
  %1204 = or i32 %1203, %1202
  %1205 = xor i32 %1201, %1026
  %1206 = mul i32 %1201, 8192
  %1207 = udiv i32 %1190, 524288
  %1208 = or i32 %1206, %1207
  %1209 = xor i32 %1205, %1208
  %1210 = xor i32 %1209, %1204
  %1211 = add i64 %arg1, 100
  %1212 = inttoptr i64 %1211 to i32*
  store i32 %1210, i32* %1212, align 4
  %1213 = xor i32 %1164, %1118
  %1214 = xor i32 %1213, -656414995
  %1215 = xor i32 %1214, %1210
  %1216 = udiv i32 %1215, 256
  %1217 = urem i32 %1216, 256
  %1218 = zext i32 %1217 to i64
  %1219 = urem i32 %1215, 256
  %1220 = zext i32 %1219 to i64
  %1221 = udiv i32 %1215, 65536
  %1222 = udiv i32 %1215, 16777216
  %1223 = zext i32 %1222 to i64
  %1224 = urem i32 %1221, 256
  %1225 = zext i32 %1224 to i64
  %1226 = add i64 %1223, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1227 = inttoptr i64 %1226 to i8*
  %1228 = load i8, i8* %1227, align 1
  %1229 = add i64 %1225, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1230 = inttoptr i64 %1229 to i8*
  %1231 = load i8, i8* %1230, align 1
  %1232 = zext i8 %1228 to i32
  %1233 = mul i32 %1232, 16777216
  %1234 = zext i8 %1231 to i32
  %1235 = mul i32 %1234, 65536
  %1236 = or i32 %1235, %1233
  %1237 = add i64 %1218, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1238 = inttoptr i64 %1237 to i8*
  %1239 = load i8, i8* %1238, align 1
  %1240 = zext i8 %1239 to i32
  %1241 = mul i32 %1240, 256
  %1242 = or i32 %1236, %1241
  %1243 = add i64 %1220, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1244 = inttoptr i64 %1243 to i8*
  %1245 = load i8, i8* %1244, align 1
  %1246 = zext i8 %1245 to i32
  %1247 = or i32 %1242, %1246
  %1248 = xor i32 %1247, %1072
  %1249 = mul i32 %1247, 8192
  %1250 = udiv i32 %1236, 524288
  %1251 = or i32 %1249, %1250
  %1252 = udiv i32 %1242, 512
  %1253 = mul i32 %1247, 8388608
  %1254 = or i32 %1253, %1252
  %1255 = xor i32 %1248, %1251
  %1256 = xor i32 %1255, %1254
  %1257 = add i64 %arg1, 104
  %1258 = inttoptr i64 %1257 to i32*
  store i32 %1256, i32* %1258, align 4
  %1259 = xor i32 %1210, %1164
  %1260 = xor i32 %1259, -184876535
  %1261 = xor i32 %1260, %1256
  %1262 = udiv i32 %1261, 256
  %1263 = urem i32 %1262, 256
  %1264 = zext i32 %1263 to i64
  %1265 = urem i32 %1261, 256
  %1266 = zext i32 %1265 to i64
  %1267 = udiv i32 %1261, 65536
  %1268 = udiv i32 %1261, 16777216
  %1269 = zext i32 %1268 to i64
  %1270 = urem i32 %1267, 256
  %1271 = zext i32 %1270 to i64
  %1272 = add i64 %1269, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1273 = inttoptr i64 %1272 to i8*
  %1274 = load i8, i8* %1273, align 1
  %1275 = add i64 %1271, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1276 = inttoptr i64 %1275 to i8*
  %1277 = load i8, i8* %1276, align 1
  %1278 = zext i8 %1274 to i32
  %1279 = mul i32 %1278, 16777216
  %1280 = zext i8 %1277 to i32
  %1281 = mul i32 %1280, 65536
  %1282 = or i32 %1281, %1279
  %1283 = add i64 %1264, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1284 = inttoptr i64 %1283 to i8*
  %1285 = load i8, i8* %1284, align 1
  %1286 = zext i8 %1285 to i32
  %1287 = mul i32 %1286, 256
  %1288 = or i32 %1282, %1287
  %1289 = add i64 %1266, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1290 = inttoptr i64 %1289 to i8*
  %1291 = load i8, i8* %1290, align 1
  %1292 = zext i8 %1291 to i32
  %1293 = or i32 %1288, %1292
  %1294 = udiv i32 %1288, 512
  %1295 = mul i32 %1293, 8388608
  %1296 = or i32 %1295, %1294
  %1297 = xor i32 %1293, %1118
  %1298 = mul i32 %1293, 8192
  %1299 = udiv i32 %1282, 524288
  %1300 = or i32 %1298, %1299
  %1301 = xor i32 %1297, %1300
  %1302 = xor i32 %1301, %1296
  %1303 = add i64 %arg1, 108
  %1304 = inttoptr i64 %1303 to i32*
  store i32 %1302, i32* %1304, align 4
  %1305 = xor i32 %1256, %1210
  %1306 = xor i32 %1305, 269950501
  %1307 = xor i32 %1306, %1302
  %1308 = udiv i32 %1307, 256
  %1309 = urem i32 %1308, 256
  %1310 = zext i32 %1309 to i64
  %1311 = urem i32 %1307, 256
  %1312 = zext i32 %1311 to i64
  %1313 = udiv i32 %1307, 65536
  %1314 = udiv i32 %1307, 16777216
  %1315 = zext i32 %1314 to i64
  %1316 = urem i32 %1313, 256
  %1317 = zext i32 %1316 to i64
  %1318 = add i64 %1315, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1319 = inttoptr i64 %1318 to i8*
  %1320 = load i8, i8* %1319, align 1
  %1321 = add i64 %1317, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1322 = inttoptr i64 %1321 to i8*
  %1323 = load i8, i8* %1322, align 1
  %1324 = zext i8 %1320 to i32
  %1325 = mul i32 %1324, 16777216
  %1326 = zext i8 %1323 to i32
  %1327 = mul i32 %1326, 65536
  %1328 = or i32 %1327, %1325
  %1329 = add i64 %1310, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1330 = inttoptr i64 %1329 to i8*
  %1331 = load i8, i8* %1330, align 1
  %1332 = zext i8 %1331 to i32
  %1333 = mul i32 %1332, 256
  %1334 = or i32 %1328, %1333
  %1335 = add i64 %1312, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1336 = inttoptr i64 %1335 to i8*
  %1337 = load i8, i8* %1336, align 1
  %1338 = zext i8 %1337 to i32
  %1339 = or i32 %1334, %1338
  %1340 = xor i32 %1339, %1164
  %1341 = mul i32 %1339, 8192
  %1342 = udiv i32 %1328, 524288
  %1343 = or i32 %1341, %1342
  %1344 = udiv i32 %1334, 512
  %1345 = mul i32 %1339, 8388608
  %1346 = or i32 %1345, %1344
  %1347 = xor i32 %1340, %1343
  %1348 = xor i32 %1347, %1346
  %1349 = add i64 %arg1, 112
  %1350 = inttoptr i64 %1349 to i32*
  store i32 %1348, i32* %1350, align 4
  %1351 = xor i32 %1302, %1256
  %1352 = xor i32 %1351, 741554753
  %1353 = xor i32 %1352, %1348
  %1354 = udiv i32 %1353, 256
  %1355 = urem i32 %1354, 256
  %1356 = zext i32 %1355 to i64
  %1357 = urem i32 %1353, 256
  %1358 = zext i32 %1357 to i64
  %1359 = udiv i32 %1353, 65536
  %1360 = udiv i32 %1353, 16777216
  %1361 = zext i32 %1360 to i64
  %1362 = urem i32 %1359, 256
  %1363 = zext i32 %1362 to i64
  %1364 = add i64 %1361, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1365 = inttoptr i64 %1364 to i8*
  %1366 = load i8, i8* %1365, align 1
  %1367 = add i64 %1363, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1368 = inttoptr i64 %1367 to i8*
  %1369 = load i8, i8* %1368, align 1
  %1370 = zext i8 %1366 to i32
  %1371 = mul i32 %1370, 16777216
  %1372 = zext i8 %1369 to i32
  %1373 = mul i32 %1372, 65536
  %1374 = or i32 %1373, %1371
  %1375 = add i64 %1356, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1376 = inttoptr i64 %1375 to i8*
  %1377 = load i8, i8* %1376, align 1
  %1378 = zext i8 %1377 to i32
  %1379 = mul i32 %1378, 256
  %1380 = or i32 %1374, %1379
  %1381 = add i64 %1358, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1382 = inttoptr i64 %1381 to i8*
  %1383 = load i8, i8* %1382, align 1
  %1384 = zext i8 %1383 to i32
  %1385 = or i32 %1380, %1384
  %1386 = udiv i32 %1380, 512
  %1387 = mul i32 %1385, 8388608
  %1388 = or i32 %1387, %1386
  %1389 = xor i32 %1385, %1210
  %1390 = mul i32 %1385, 8192
  %1391 = udiv i32 %1374, 524288
  %1392 = or i32 %1390, %1391
  %1393 = xor i32 %1389, %1392
  %1394 = xor i32 %1393, %1388
  %1395 = add i64 %arg1, 116
  %1396 = inttoptr i64 %1395 to i32*
  store i32 %1394, i32* %1396, align 4
  %1397 = xor i32 %1348, %1302
  %1398 = xor i32 %1397, 1213159005
  %1399 = xor i32 %1398, %1394
  %1400 = udiv i32 %1399, 256
  %1401 = urem i32 %1400, 256
  %1402 = zext i32 %1401 to i64
  %1403 = urem i32 %1399, 256
  %1404 = zext i32 %1403 to i64
  %1405 = udiv i32 %1399, 65536
  %1406 = udiv i32 %1399, 16777216
  %1407 = zext i32 %1406 to i64
  %1408 = urem i32 %1405, 256
  %1409 = zext i32 %1408 to i64
  %1410 = add i64 %1407, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1411 = inttoptr i64 %1410 to i8*
  %1412 = load i8, i8* %1411, align 1
  %1413 = add i64 %1409, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1414 = inttoptr i64 %1413 to i8*
  %1415 = load i8, i8* %1414, align 1
  %1416 = zext i8 %1412 to i32
  %1417 = mul i32 %1416, 16777216
  %1418 = zext i8 %1415 to i32
  %1419 = mul i32 %1418, 65536
  %1420 = or i32 %1419, %1417
  %1421 = add i64 %1402, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1422 = inttoptr i64 %1421 to i8*
  %1423 = load i8, i8* %1422, align 1
  %1424 = zext i8 %1423 to i32
  %1425 = mul i32 %1424, 256
  %1426 = or i32 %1420, %1425
  %1427 = add i64 %1404, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1428 = inttoptr i64 %1427 to i8*
  %1429 = load i8, i8* %1428, align 1
  %1430 = zext i8 %1429 to i32
  %1431 = or i32 %1426, %1430
  %1432 = xor i32 %1431, %1256
  %1433 = mul i32 %1431, 8192
  %1434 = udiv i32 %1420, 524288
  %1435 = or i32 %1433, %1434
  %1436 = udiv i32 %1426, 512
  %1437 = mul i32 %1431, 8388608
  %1438 = or i32 %1437, %1436
  %1439 = xor i32 %1432, %1435
  %1440 = xor i32 %1439, %1438
  %1441 = add i64 %arg1, 120
  %1442 = inttoptr i64 %1441 to i32*
  store i32 %1440, i32* %1442, align 4
  %1443 = xor i32 %1394, %1348
  %1444 = xor i32 %1443, 1684763257
  %1445 = xor i32 %1444, %1440
  %1446 = udiv i32 %1445, 256
  %1447 = urem i32 %1446, 256
  %1448 = zext i32 %1447 to i64
  %1449 = urem i32 %1445, 256
  %1450 = zext i32 %1449 to i64
  %1451 = udiv i32 %1445, 65536
  %1452 = udiv i32 %1445, 16777216
  %1453 = zext i32 %1452 to i64
  %1454 = urem i32 %1451, 256
  %1455 = zext i32 %1454 to i64
  %1456 = add i64 %1453, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1457 = inttoptr i64 %1456 to i8*
  %1458 = load i8, i8* %1457, align 1
  %1459 = add i64 %1455, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1460 = inttoptr i64 %1459 to i8*
  %1461 = load i8, i8* %1460, align 1
  %1462 = zext i8 %1458 to i32
  %1463 = mul i32 %1462, 16777216
  %1464 = zext i8 %1461 to i32
  %1465 = mul i32 %1464, 65536
  %1466 = or i32 %1465, %1463
  %1467 = add i64 %1448, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1468 = inttoptr i64 %1467 to i8*
  %1469 = load i8, i8* %1468, align 1
  %1470 = add i64 %1450, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1471 = inttoptr i64 %1470 to i8*
  %1472 = load i8, i8* %1471, align 1
  %1473 = zext i8 %1469 to i32
  %1474 = mul i32 %1473, 256
  %1475 = or i32 %1466, %1474
  %1476 = zext i8 %1472 to i32
  %1477 = or i32 %1475, %1476
  %1478 = udiv i32 %1475, 512
  %1479 = mul i32 %1477, 8388608
  %1480 = or i32 %1479, %1478
  %1481 = xor i32 %1477, %1302
  %1482 = mul i32 %1477, 8192
  %1483 = udiv i32 %1466, 524288
  %1484 = or i32 %1482, %1483
  %1485 = zext i32 %1484 to i64
  %1486 = xor i32 %1481, %1484
  %1487 = xor i32 %1486, %1480
  %1488 = add i64 %arg1, 124
  %1489 = inttoptr i64 %1488 to i32*
  store i32 %1487, i32* %1489, align 4
  ret i64 %1485

; uselistorder directives
  uselistorder i32 %1477, { 0, 2, 1 }
  uselistorder i32 %1445, { 0, 1, 3, 2 }
  uselistorder i32 %1399, { 0, 1, 3, 2 }
  uselistorder i32 %1385, { 0, 2, 1 }
  uselistorder i32 %1353, { 0, 1, 3, 2 }
  uselistorder i32 %1307, { 0, 1, 3, 2 }
  uselistorder i32 %1293, { 0, 2, 1 }
  uselistorder i32 %1261, { 0, 1, 3, 2 }
  uselistorder i32 %1215, { 0, 1, 3, 2 }
  uselistorder i32 %1201, { 0, 2, 1 }
  uselistorder i32 %1169, { 0, 1, 3, 2 }
  uselistorder i32 %1123, { 0, 1, 3, 2 }
  uselistorder i32 %1109, { 0, 2, 1 }
  uselistorder i32 %1077, { 0, 1, 3, 2 }
  uselistorder i32 %1031, { 0, 3, 1, 2 }
  uselistorder i32 %1017, { 2, 0, 1 }
  uselistorder i32 %985, { 0, 1, 3, 2 }
  uselistorder i32 %939, { 0, 1, 3, 2 }
  uselistorder i32 %925, { 2, 0, 1 }
  uselistorder i32 %893, { 3, 0, 1, 2 }
  uselistorder i32 %847, { 0, 1, 3, 2 }
  uselistorder i32 %833, { 2, 0, 1 }
  uselistorder i32 %801, { 0, 1, 3, 2 }
  uselistorder i32 %755, { 0, 1, 3, 2 }
  uselistorder i32 %741, { 2, 0, 1 }
  uselistorder i32 %709, { 0, 1, 3, 2 }
  uselistorder i32 %663, { 3, 0, 1, 2 }
  uselistorder i32 %649, { 2, 0, 1 }
  uselistorder i32 %617, { 0, 1, 3, 2 }
  uselistorder i32 %571, { 0, 1, 3, 2 }
  uselistorder i32 %557, { 2, 0, 1 }
  uselistorder i32 %525, { 0, 1, 3, 2 }
  uselistorder i32 %479, { 0, 1, 3, 2 }
  uselistorder i32 %465, { 2, 0, 1 }
  uselistorder i32 %433, { 3, 0, 1, 2 }
  uselistorder i32 %387, { 3, 0, 1, 2 }
  uselistorder i32 %373, { 2, 0, 1 }
  uselistorder i32 %341, { 0, 1, 3, 2 }
  uselistorder i32 %295, { 0, 1, 3, 2 }
  uselistorder i32 %281, { 2, 0, 1 }
  uselistorder i32 %249, { 0, 1, 3, 2 }
  uselistorder i32 %203, { 0, 1, 3, 2 }
  uselistorder i32 %189, { 2, 0, 1 }
  uselistorder i32 %157, { 3, 0, 1, 2 }
  uselistorder i32 %112, { 3, 0, 1, 2 }
  uselistorder i32 %98, { 2, 0, 1 }
  uselistorder i32 %66, { 3, 0, 1, 2 }
  uselistorder i32 %52, { 2, 0, 1 }
  uselistorder i32 %20, { 3, 0, 1, 2 }
  uselistorder i32 %18, { 1, 0 }
  uselistorder i32 %15, { 1, 0, 2 }
  uselistorder i64 %arg2, { 2, 1, 0 }
  uselistorder i64 %arg1, { 31, 1, 30, 12, 22, 14, 24, 9, 17, 6, 10, 16, 0, 2, 3, 4, 7, 15, 20, 29, 27, 26, 19, 25, 23, 21, 28, 18, 5, 8, 13, 11 }
}

define i64 @sms4_set_decrypt_key(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_2030:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg2, 4
  %3 = inttoptr i64 %2 to i32*
  %4 = load i32, i32* %3, align 4
  %5 = add i64 %arg2, 12
  %6 = inttoptr i64 %5 to i32*
  %7 = load i32, i32* %6, align 4
  %8 = add i64 %arg2, 8
  %9 = inttoptr i64 %8 to i32*
  %10 = load i32, i32* %9, align 4
  %11 = xor i32 %4, 1345563222
  %12 = call i32 @llvm.bswap.i32(i32 %11)
  %13 = trunc i64 %1 to i32
  %14 = xor i32 %7, -601722702
  %15 = call i32 @llvm.bswap.i32(i32 %14)
  %16 = xor i32 %10, -1752072857
  %17 = call i32 @llvm.bswap.i32(i32 %16)
  %18 = xor i32 %17, %15
  %19 = xor i32 %12, ptrtoint (i32* @global_var_70e15 to i32)
  %20 = xor i32 %19, %18
  %21 = udiv i32 %20, 65536
  %22 = urem i32 %21, 256
  %23 = zext i32 %22 to i64
  %24 = add i64 %23, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %25 = inttoptr i64 %24 to i8*
  %26 = load i8, i8* %25, align 1
  %27 = udiv i32 %20, 16777216
  %28 = zext i32 %27 to i64
  %29 = add i64 %28, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %30 = inttoptr i64 %29 to i8*
  %31 = load i8, i8* %30, align 1
  %32 = zext i8 %26 to i32
  %33 = mul i32 %32, 65536
  %34 = zext i8 %31 to i32
  %35 = mul i32 %34, 16777216
  %36 = or i32 %35, %33
  %37 = udiv i32 %20, 256
  %38 = urem i32 %37, 256
  %39 = zext i32 %38 to i64
  %40 = urem i32 %20, 256
  %41 = zext i32 %40 to i64
  %42 = add i64 %39, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %43 = inttoptr i64 %42 to i8*
  %44 = load i8, i8* %43, align 1
  %45 = zext i8 %44 to i32
  %46 = mul i32 %45, 256
  %47 = or i32 %36, %46
  %48 = add i64 %41, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %49 = inttoptr i64 %48 to i8*
  %50 = load i8, i8* %49, align 1
  %51 = zext i8 %50 to i32
  %52 = or i32 %47, %51
  %53 = udiv i32 %47, 512
  %54 = mul i32 %52, 8388608
  %55 = or i32 %54, %53
  %56 = mul i32 %52, 8192
  %57 = udiv i32 %36, 524288
  %58 = or i32 %56, %57
  %59 = xor i32 %13, -960843357
  %60 = call i32 @llvm.bswap.i32(i32 %59)
  %61 = xor i32 %52, %60
  %62 = xor i32 %61, %55
  %63 = xor i32 %62, %58
  %64 = add i64 %arg1, 124
  %65 = inttoptr i64 %64 to i32*
  store i32 %63, i32* %65, align 4
  %66 = xor i32 %18, 472066609
  %67 = xor i32 %66, %63
  %68 = udiv i32 %67, 65536
  %69 = udiv i32 %67, 16777216
  %70 = zext i32 %69 to i64
  %71 = urem i32 %68, 256
  %72 = zext i32 %71 to i64
  %73 = add i64 %70, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %74 = inttoptr i64 %73 to i8*
  %75 = load i8, i8* %74, align 1
  %76 = add i64 %72, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %77 = inttoptr i64 %76 to i8*
  %78 = load i8, i8* %77, align 1
  %79 = zext i8 %75 to i32
  %80 = mul i32 %79, 16777216
  %81 = zext i8 %78 to i32
  %82 = mul i32 %81, 65536
  %83 = or i32 %82, %80
  %84 = udiv i32 %67, 256
  %85 = urem i32 %84, 256
  %86 = zext i32 %85 to i64
  %87 = urem i32 %67, 256
  %88 = zext i32 %87 to i64
  %89 = add i64 %86, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %90 = inttoptr i64 %89 to i8*
  %91 = load i8, i8* %90, align 1
  %92 = zext i8 %91 to i32
  %93 = mul i32 %92, 256
  %94 = or i32 %83, %93
  %95 = add i64 %88, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %96 = inttoptr i64 %95 to i8*
  %97 = load i8, i8* %96, align 1
  %98 = zext i8 %97 to i32
  %99 = or i32 %94, %98
  %100 = udiv i32 %94, 512
  %101 = mul i32 %99, 8388608
  %102 = or i32 %101, %100
  %103 = mul i32 %99, 8192
  %104 = udiv i32 %83, 524288
  %105 = or i32 %103, %104
  %106 = xor i32 %99, %12
  %107 = xor i32 %106, %105
  %108 = xor i32 %107, %102
  %109 = add i64 %arg1, 120
  %110 = inttoptr i64 %109 to i32*
  store i32 %108, i32* %110, align 4
  %111 = xor i32 %108, %63
  %112 = xor i32 %111, 943670861
  %113 = xor i32 %112, %15
  %114 = udiv i32 %113, 65536
  %115 = udiv i32 %113, 16777216
  %116 = zext i32 %115 to i64
  %117 = urem i32 %114, 256
  %118 = zext i32 %117 to i64
  %119 = add i64 %116, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %120 = inttoptr i64 %119 to i8*
  %121 = load i8, i8* %120, align 1
  %122 = add i64 %118, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %123 = inttoptr i64 %122 to i8*
  %124 = load i8, i8* %123, align 1
  %125 = zext i8 %121 to i32
  %126 = mul i32 %125, 16777216
  %127 = zext i8 %124 to i32
  %128 = mul i32 %127, 65536
  %129 = or i32 %128, %126
  %130 = udiv i32 %113, 256
  %131 = urem i32 %130, 256
  %132 = zext i32 %131 to i64
  %133 = urem i32 %113, 256
  %134 = zext i32 %133 to i64
  %135 = add i64 %132, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %136 = inttoptr i64 %135 to i8*
  %137 = load i8, i8* %136, align 1
  %138 = zext i8 %137 to i32
  %139 = mul i32 %138, 256
  %140 = or i32 %129, %139
  %141 = add i64 %134, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %142 = inttoptr i64 %141 to i8*
  %143 = load i8, i8* %142, align 1
  %144 = zext i8 %143 to i32
  %145 = or i32 %140, %144
  %146 = xor i32 %145, %17
  %147 = mul i32 %145, 8192
  %148 = udiv i32 %129, 524288
  %149 = or i32 %147, %148
  %150 = udiv i32 %140, 512
  %151 = mul i32 %145, 8388608
  %152 = or i32 %151, %150
  %153 = xor i32 %146, %149
  %154 = xor i32 %153, %152
  %155 = add i64 %arg1, 116
  %156 = inttoptr i64 %155 to i32*
  store i32 %154, i32* %156, align 4
  %157 = xor i32 %111, 1415275113
  %158 = xor i32 %157, %154
  %159 = udiv i32 %158, 65536
  %160 = udiv i32 %158, 16777216
  %161 = zext i32 %160 to i64
  %162 = urem i32 %159, 256
  %163 = zext i32 %162 to i64
  %164 = add i64 %161, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %165 = inttoptr i64 %164 to i8*
  %166 = load i8, i8* %165, align 1
  %167 = add i64 %163, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %168 = inttoptr i64 %167 to i8*
  %169 = load i8, i8* %168, align 1
  %170 = zext i8 %166 to i32
  %171 = mul i32 %170, 16777216
  %172 = zext i8 %169 to i32
  %173 = mul i32 %172, 65536
  %174 = or i32 %173, %171
  %175 = udiv i32 %158, 256
  %176 = urem i32 %175, 256
  %177 = zext i32 %176 to i64
  %178 = urem i32 %158, 256
  %179 = zext i32 %178 to i64
  %180 = add i64 %177, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %181 = inttoptr i64 %180 to i8*
  %182 = load i8, i8* %181, align 1
  %183 = zext i8 %182 to i32
  %184 = mul i32 %183, 256
  %185 = or i32 %174, %184
  %186 = add i64 %179, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %187 = inttoptr i64 %186 to i8*
  %188 = load i8, i8* %187, align 1
  %189 = zext i8 %188 to i32
  %190 = or i32 %185, %189
  %191 = udiv i32 %185, 512
  %192 = mul i32 %190, 8388608
  %193 = or i32 %192, %191
  %194 = mul i32 %190, 8192
  %195 = udiv i32 %174, 524288
  %196 = or i32 %194, %195
  %197 = xor i32 %190, %15
  %198 = xor i32 %197, %196
  %199 = xor i32 %198, %193
  %200 = add i64 %arg1, 112
  %201 = inttoptr i64 %200 to i32*
  store i32 %199, i32* %201, align 4
  %202 = xor i32 %154, %108
  %203 = xor i32 %202, 1886879365
  %204 = xor i32 %203, %199
  %205 = udiv i32 %204, 256
  %206 = urem i32 %205, 256
  %207 = zext i32 %206 to i64
  %208 = urem i32 %204, 256
  %209 = zext i32 %208 to i64
  %210 = udiv i32 %204, 65536
  %211 = udiv i32 %204, 16777216
  %212 = zext i32 %211 to i64
  %213 = urem i32 %210, 256
  %214 = zext i32 %213 to i64
  %215 = add i64 %212, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %216 = inttoptr i64 %215 to i8*
  %217 = load i8, i8* %216, align 1
  %218 = add i64 %214, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %219 = inttoptr i64 %218 to i8*
  %220 = load i8, i8* %219, align 1
  %221 = zext i8 %217 to i32
  %222 = mul i32 %221, 16777216
  %223 = zext i8 %220 to i32
  %224 = mul i32 %223, 65536
  %225 = or i32 %224, %222
  %226 = add i64 %207, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %227 = inttoptr i64 %226 to i8*
  %228 = load i8, i8* %227, align 1
  %229 = zext i8 %228 to i32
  %230 = mul i32 %229, 256
  %231 = or i32 %225, %230
  %232 = add i64 %209, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %233 = inttoptr i64 %232 to i8*
  %234 = load i8, i8* %233, align 1
  %235 = zext i8 %234 to i32
  %236 = or i32 %231, %235
  %237 = xor i32 %236, %63
  %238 = mul i32 %236, 8192
  %239 = udiv i32 %225, 524288
  %240 = or i32 %238, %239
  %241 = udiv i32 %231, 512
  %242 = mul i32 %236, 8388608
  %243 = or i32 %242, %241
  %244 = xor i32 %237, %240
  %245 = xor i32 %244, %243
  %246 = add i64 %arg1, 108
  %247 = inttoptr i64 %246 to i32*
  store i32 %245, i32* %247, align 4
  %248 = xor i32 %199, %154
  %249 = xor i32 %248, -1936483679
  %250 = xor i32 %249, %245
  %251 = udiv i32 %250, 256
  %252 = urem i32 %251, 256
  %253 = zext i32 %252 to i64
  %254 = urem i32 %250, 256
  %255 = zext i32 %254 to i64
  %256 = udiv i32 %250, 65536
  %257 = udiv i32 %250, 16777216
  %258 = zext i32 %257 to i64
  %259 = urem i32 %256, 256
  %260 = zext i32 %259 to i64
  %261 = add i64 %258, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %262 = inttoptr i64 %261 to i8*
  %263 = load i8, i8* %262, align 1
  %264 = add i64 %260, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %265 = inttoptr i64 %264 to i8*
  %266 = load i8, i8* %265, align 1
  %267 = zext i8 %263 to i32
  %268 = mul i32 %267, 16777216
  %269 = zext i8 %266 to i32
  %270 = mul i32 %269, 65536
  %271 = or i32 %270, %268
  %272 = add i64 %253, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %273 = inttoptr i64 %272 to i8*
  %274 = load i8, i8* %273, align 1
  %275 = zext i8 %274 to i32
  %276 = mul i32 %275, 256
  %277 = or i32 %271, %276
  %278 = add i64 %255, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %279 = inttoptr i64 %278 to i8*
  %280 = load i8, i8* %279, align 1
  %281 = zext i8 %280 to i32
  %282 = or i32 %277, %281
  %283 = udiv i32 %277, 512
  %284 = mul i32 %282, 8388608
  %285 = or i32 %284, %283
  %286 = mul i32 %282, 8192
  %287 = udiv i32 %271, 524288
  %288 = or i32 %286, %287
  %289 = xor i32 %282, %108
  %290 = xor i32 %289, %288
  %291 = xor i32 %290, %285
  %292 = add i64 %arg1, 104
  %293 = inttoptr i64 %292 to i32*
  store i32 %291, i32* %293, align 4
  %294 = xor i32 %245, %199
  %295 = xor i32 %294, -1464879427
  %296 = xor i32 %295, %291
  %297 = udiv i32 %296, 256
  %298 = urem i32 %297, 256
  %299 = zext i32 %298 to i64
  %300 = urem i32 %296, 256
  %301 = zext i32 %300 to i64
  %302 = udiv i32 %296, 65536
  %303 = udiv i32 %296, 16777216
  %304 = zext i32 %303 to i64
  %305 = urem i32 %302, 256
  %306 = zext i32 %305 to i64
  %307 = add i64 %304, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %308 = inttoptr i64 %307 to i8*
  %309 = load i8, i8* %308, align 1
  %310 = add i64 %306, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %311 = inttoptr i64 %310 to i8*
  %312 = load i8, i8* %311, align 1
  %313 = zext i8 %309 to i32
  %314 = mul i32 %313, 16777216
  %315 = zext i8 %312 to i32
  %316 = mul i32 %315, 65536
  %317 = or i32 %316, %314
  %318 = add i64 %299, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %319 = inttoptr i64 %318 to i8*
  %320 = load i8, i8* %319, align 1
  %321 = zext i8 %320 to i32
  %322 = mul i32 %321, 256
  %323 = or i32 %317, %322
  %324 = add i64 %301, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %325 = inttoptr i64 %324 to i8*
  %326 = load i8, i8* %325, align 1
  %327 = zext i8 %326 to i32
  %328 = or i32 %323, %327
  %329 = xor i32 %328, %154
  %330 = mul i32 %328, 8192
  %331 = udiv i32 %317, 524288
  %332 = or i32 %330, %331
  %333 = udiv i32 %323, 512
  %334 = mul i32 %328, 8388608
  %335 = or i32 %334, %333
  %336 = xor i32 %329, %332
  %337 = xor i32 %336, %335
  %338 = add i64 %arg1, 100
  %339 = inttoptr i64 %338 to i32*
  store i32 %337, i32* %339, align 4
  %340 = xor i32 %291, %245
  %341 = xor i32 %340, -993275175
  %342 = xor i32 %341, %337
  %343 = udiv i32 %342, 256
  %344 = urem i32 %343, 256
  %345 = zext i32 %344 to i64
  %346 = urem i32 %342, 256
  %347 = zext i32 %346 to i64
  %348 = udiv i32 %342, 65536
  %349 = udiv i32 %342, 16777216
  %350 = zext i32 %349 to i64
  %351 = urem i32 %348, 256
  %352 = zext i32 %351 to i64
  %353 = add i64 %350, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %354 = inttoptr i64 %353 to i8*
  %355 = load i8, i8* %354, align 1
  %356 = add i64 %352, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %357 = inttoptr i64 %356 to i8*
  %358 = load i8, i8* %357, align 1
  %359 = zext i8 %355 to i32
  %360 = mul i32 %359, 16777216
  %361 = zext i8 %358 to i32
  %362 = mul i32 %361, 65536
  %363 = or i32 %362, %360
  %364 = add i64 %345, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %365 = inttoptr i64 %364 to i8*
  %366 = load i8, i8* %365, align 1
  %367 = zext i8 %366 to i32
  %368 = mul i32 %367, 256
  %369 = or i32 %363, %368
  %370 = add i64 %347, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %371 = inttoptr i64 %370 to i8*
  %372 = load i8, i8* %371, align 1
  %373 = zext i8 %372 to i32
  %374 = or i32 %369, %373
  %375 = udiv i32 %369, 512
  %376 = mul i32 %374, 8388608
  %377 = or i32 %376, %375
  %378 = mul i32 %374, 8192
  %379 = udiv i32 %363, 524288
  %380 = or i32 %378, %379
  %381 = xor i32 %374, %199
  %382 = xor i32 %381, %380
  %383 = xor i32 %382, %377
  %384 = add i64 %arg1, 96
  %385 = inttoptr i64 %384 to i32*
  store i32 %383, i32* %385, align 4
  %386 = xor i32 %337, %291
  %387 = xor i32 %386, -521670923
  %388 = xor i32 %387, %383
  %389 = udiv i32 %388, 65536
  %390 = udiv i32 %388, 16777216
  %391 = zext i32 %390 to i64
  %392 = urem i32 %389, 256
  %393 = zext i32 %392 to i64
  %394 = add i64 %391, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %395 = inttoptr i64 %394 to i8*
  %396 = load i8, i8* %395, align 1
  %397 = add i64 %393, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %398 = inttoptr i64 %397 to i8*
  %399 = load i8, i8* %398, align 1
  %400 = zext i8 %396 to i32
  %401 = mul i32 %400, 16777216
  %402 = zext i8 %399 to i32
  %403 = mul i32 %402, 65536
  %404 = or i32 %403, %401
  %405 = udiv i32 %388, 256
  %406 = urem i32 %405, 256
  %407 = zext i32 %406 to i64
  %408 = urem i32 %388, 256
  %409 = zext i32 %408 to i64
  %410 = add i64 %407, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %411 = inttoptr i64 %410 to i8*
  %412 = load i8, i8* %411, align 1
  %413 = zext i8 %412 to i32
  %414 = mul i32 %413, 256
  %415 = or i32 %404, %414
  %416 = add i64 %409, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %417 = inttoptr i64 %416 to i8*
  %418 = load i8, i8* %417, align 1
  %419 = zext i8 %418 to i32
  %420 = or i32 %415, %419
  %421 = xor i32 %420, %245
  %422 = mul i32 %420, 8192
  %423 = udiv i32 %404, 524288
  %424 = or i32 %422, %423
  %425 = udiv i32 %415, 512
  %426 = mul i32 %420, 8388608
  %427 = or i32 %426, %425
  %428 = xor i32 %421, %424
  %429 = xor i32 %428, %427
  %430 = add i64 %arg1, 92
  %431 = inttoptr i64 %430 to i32*
  store i32 %429, i32* %431, align 4
  %432 = xor i32 %383, %337
  %433 = xor i32 %432, -66909679
  %434 = xor i32 %433, %429
  %435 = udiv i32 %434, 65536
  %436 = udiv i32 %434, 16777216
  %437 = zext i32 %436 to i64
  %438 = urem i32 %435, 256
  %439 = zext i32 %438 to i64
  %440 = add i64 %437, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %441 = inttoptr i64 %440 to i8*
  %442 = load i8, i8* %441, align 1
  %443 = add i64 %439, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %444 = inttoptr i64 %443 to i8*
  %445 = load i8, i8* %444, align 1
  %446 = zext i8 %442 to i32
  %447 = mul i32 %446, 16777216
  %448 = zext i8 %445 to i32
  %449 = mul i32 %448, 65536
  %450 = or i32 %449, %447
  %451 = udiv i32 %434, 256
  %452 = urem i32 %451, 256
  %453 = zext i32 %452 to i64
  %454 = urem i32 %434, 256
  %455 = zext i32 %454 to i64
  %456 = add i64 %453, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %457 = inttoptr i64 %456 to i8*
  %458 = load i8, i8* %457, align 1
  %459 = add i64 %455, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %460 = inttoptr i64 %459 to i8*
  %461 = load i8, i8* %460, align 1
  %462 = zext i8 %458 to i32
  %463 = mul i32 %462, 256
  %464 = or i32 %450, %463
  %465 = zext i8 %461 to i32
  %466 = or i32 %464, %465
  %467 = udiv i32 %464, 512
  %468 = mul i32 %466, 8388608
  %469 = or i32 %468, %467
  %470 = mul i32 %466, 8192
  %471 = udiv i32 %450, 524288
  %472 = or i32 %470, %471
  %473 = xor i32 %466, %291
  %474 = xor i32 %473, %472
  %475 = xor i32 %474, %469
  %476 = add i64 %arg1, 88
  %477 = inttoptr i64 %476 to i32*
  store i32 %475, i32* %477, align 4
  %478 = xor i32 %429, %383
  %479 = xor i32 %478, 404694573
  %480 = xor i32 %479, %475
  %481 = udiv i32 %480, 256
  %482 = urem i32 %481, 256
  %483 = zext i32 %482 to i64
  %484 = urem i32 %480, 256
  %485 = zext i32 %484 to i64
  %486 = udiv i32 %480, 65536
  %487 = udiv i32 %480, 16777216
  %488 = zext i32 %487 to i64
  %489 = add i64 %485, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %490 = inttoptr i64 %489 to i8*
  %491 = load i8, i8* %490, align 1
  %492 = urem i32 %486, 256
  %493 = zext i32 %492 to i64
  %494 = add i64 %488, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %495 = inttoptr i64 %494 to i8*
  %496 = load i8, i8* %495, align 1
  %497 = add i64 %493, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %498 = inttoptr i64 %497 to i8*
  %499 = load i8, i8* %498, align 1
  %500 = zext i8 %496 to i32
  %501 = mul i32 %500, 16777216
  %502 = zext i8 %499 to i32
  %503 = mul i32 %502, 65536
  %504 = or i32 %503, %501
  %505 = add i64 %483, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %506 = inttoptr i64 %505 to i8*
  %507 = load i8, i8* %506, align 1
  %508 = zext i8 %507 to i32
  %509 = mul i32 %508, 256
  %510 = or i32 %504, %509
  %511 = zext i8 %491 to i32
  %512 = or i32 %510, %511
  %513 = xor i32 %512, %337
  %514 = mul i32 %512, 8192
  %515 = udiv i32 %504, 524288
  %516 = or i32 %514, %515
  %517 = udiv i32 %510, 512
  %518 = mul i32 %512, 8388608
  %519 = or i32 %518, %517
  %520 = xor i32 %513, %516
  %521 = xor i32 %520, %519
  %522 = add i64 %arg1, 84
  %523 = inttoptr i64 %522 to i32*
  store i32 %521, i32* %523, align 4
  %524 = xor i32 %475, %429
  %525 = xor i32 %524, 876298825
  %526 = xor i32 %525, %521
  %527 = udiv i32 %526, 256
  %528 = urem i32 %527, 256
  %529 = zext i32 %528 to i64
  %530 = urem i32 %526, 256
  %531 = zext i32 %530 to i64
  %532 = udiv i32 %526, 65536
  %533 = udiv i32 %526, 16777216
  %534 = zext i32 %533 to i64
  %535 = urem i32 %532, 256
  %536 = zext i32 %535 to i64
  %537 = add i64 %534, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %538 = inttoptr i64 %537 to i8*
  %539 = load i8, i8* %538, align 1
  %540 = add i64 %536, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %541 = inttoptr i64 %540 to i8*
  %542 = load i8, i8* %541, align 1
  %543 = zext i8 %539 to i32
  %544 = mul i32 %543, 16777216
  %545 = zext i8 %542 to i32
  %546 = mul i32 %545, 65536
  %547 = or i32 %546, %544
  %548 = add i64 %529, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %549 = inttoptr i64 %548 to i8*
  %550 = load i8, i8* %549, align 1
  %551 = zext i8 %550 to i32
  %552 = mul i32 %551, 256
  %553 = or i32 %547, %552
  %554 = add i64 %531, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %555 = inttoptr i64 %554 to i8*
  %556 = load i8, i8* %555, align 1
  %557 = zext i8 %556 to i32
  %558 = or i32 %553, %557
  %559 = udiv i32 %553, 512
  %560 = mul i32 %558, 8388608
  %561 = or i32 %560, %559
  %562 = mul i32 %558, 8192
  %563 = udiv i32 %547, 524288
  %564 = or i32 %562, %563
  %565 = xor i32 %558, %383
  %566 = xor i32 %565, %564
  %567 = xor i32 %566, %561
  %568 = add i64 %arg1, 80
  %569 = inttoptr i64 %568 to i32*
  store i32 %567, i32* %569, align 4
  %570 = xor i32 %521, %475
  %571 = xor i32 %570, 1347903077
  %572 = xor i32 %571, %567
  %573 = udiv i32 %572, 256
  %574 = urem i32 %573, 256
  %575 = zext i32 %574 to i64
  %576 = urem i32 %572, 256
  %577 = zext i32 %576 to i64
  %578 = udiv i32 %572, 65536
  %579 = udiv i32 %572, 16777216
  %580 = zext i32 %579 to i64
  %581 = urem i32 %578, 256
  %582 = zext i32 %581 to i64
  %583 = add i64 %580, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %584 = inttoptr i64 %583 to i8*
  %585 = load i8, i8* %584, align 1
  %586 = add i64 %582, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %587 = inttoptr i64 %586 to i8*
  %588 = load i8, i8* %587, align 1
  %589 = zext i8 %585 to i32
  %590 = mul i32 %589, 16777216
  %591 = zext i8 %588 to i32
  %592 = mul i32 %591, 65536
  %593 = or i32 %592, %590
  %594 = add i64 %575, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %595 = inttoptr i64 %594 to i8*
  %596 = load i8, i8* %595, align 1
  %597 = zext i8 %596 to i32
  %598 = mul i32 %597, 256
  %599 = or i32 %593, %598
  %600 = add i64 %577, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %601 = inttoptr i64 %600 to i8*
  %602 = load i8, i8* %601, align 1
  %603 = zext i8 %602 to i32
  %604 = or i32 %599, %603
  %605 = xor i32 %604, %429
  %606 = mul i32 %604, 8192
  %607 = udiv i32 %593, 524288
  %608 = or i32 %606, %607
  %609 = udiv i32 %599, 512
  %610 = mul i32 %604, 8388608
  %611 = or i32 %610, %609
  %612 = xor i32 %605, %608
  %613 = xor i32 %612, %611
  %614 = add i64 %arg1, 76
  %615 = inttoptr i64 %614 to i32*
  store i32 %613, i32* %615, align 4
  %616 = xor i32 %567, %521
  %617 = xor i32 %616, 1819507329
  %618 = xor i32 %617, %613
  %619 = udiv i32 %618, 256
  %620 = urem i32 %619, 256
  %621 = zext i32 %620 to i64
  %622 = urem i32 %618, 256
  %623 = zext i32 %622 to i64
  %624 = udiv i32 %618, 65536
  %625 = udiv i32 %618, 16777216
  %626 = zext i32 %625 to i64
  %627 = urem i32 %624, 256
  %628 = zext i32 %627 to i64
  %629 = add i64 %626, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %630 = inttoptr i64 %629 to i8*
  %631 = load i8, i8* %630, align 1
  %632 = add i64 %628, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %633 = inttoptr i64 %632 to i8*
  %634 = load i8, i8* %633, align 1
  %635 = zext i8 %631 to i32
  %636 = mul i32 %635, 16777216
  %637 = zext i8 %634 to i32
  %638 = mul i32 %637, 65536
  %639 = or i32 %638, %636
  %640 = add i64 %621, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %641 = inttoptr i64 %640 to i8*
  %642 = load i8, i8* %641, align 1
  %643 = zext i8 %642 to i32
  %644 = mul i32 %643, 256
  %645 = or i32 %639, %644
  %646 = add i64 %623, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %647 = inttoptr i64 %646 to i8*
  %648 = load i8, i8* %647, align 1
  %649 = zext i8 %648 to i32
  %650 = or i32 %645, %649
  %651 = udiv i32 %645, 512
  %652 = mul i32 %650, 8388608
  %653 = or i32 %652, %651
  %654 = mul i32 %650, 8192
  %655 = udiv i32 %639, 524288
  %656 = or i32 %654, %655
  %657 = xor i32 %650, %475
  %658 = xor i32 %657, %656
  %659 = xor i32 %658, %653
  %660 = add i64 %arg1, 72
  %661 = inttoptr i64 %660 to i32*
  store i32 %659, i32* %661, align 4
  %662 = xor i32 %613, %567
  %663 = xor i32 %662, -2003855715
  %664 = xor i32 %663, %659
  %665 = udiv i32 %664, 65536
  %666 = udiv i32 %664, 16777216
  %667 = zext i32 %666 to i64
  %668 = urem i32 %665, 256
  %669 = zext i32 %668 to i64
  %670 = add i64 %667, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %671 = inttoptr i64 %670 to i8*
  %672 = load i8, i8* %671, align 1
  %673 = add i64 %669, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %674 = inttoptr i64 %673 to i8*
  %675 = load i8, i8* %674, align 1
  %676 = zext i8 %672 to i32
  %677 = mul i32 %676, 16777216
  %678 = zext i8 %675 to i32
  %679 = mul i32 %678, 65536
  %680 = or i32 %679, %677
  %681 = udiv i32 %664, 256
  %682 = urem i32 %681, 256
  %683 = zext i32 %682 to i64
  %684 = urem i32 %664, 256
  %685 = zext i32 %684 to i64
  %686 = add i64 %683, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %687 = inttoptr i64 %686 to i8*
  %688 = load i8, i8* %687, align 1
  %689 = zext i8 %688 to i32
  %690 = mul i32 %689, 256
  %691 = or i32 %680, %690
  %692 = add i64 %685, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %693 = inttoptr i64 %692 to i8*
  %694 = load i8, i8* %693, align 1
  %695 = zext i8 %694 to i32
  %696 = or i32 %691, %695
  %697 = xor i32 %696, %521
  %698 = mul i32 %696, 8192
  %699 = udiv i32 %680, 524288
  %700 = or i32 %698, %699
  %701 = udiv i32 %691, 512
  %702 = mul i32 %696, 8388608
  %703 = or i32 %702, %701
  %704 = xor i32 %697, %700
  %705 = xor i32 %704, %703
  %706 = add i64 %arg1, 68
  %707 = inttoptr i64 %706 to i32*
  store i32 %705, i32* %707, align 4
  %708 = xor i32 %659, %613
  %709 = xor i32 %708, -1532251463
  %710 = xor i32 %709, %705
  %711 = udiv i32 %710, 256
  %712 = urem i32 %711, 256
  %713 = zext i32 %712 to i64
  %714 = urem i32 %710, 256
  %715 = zext i32 %714 to i64
  %716 = udiv i32 %710, 65536
  %717 = udiv i32 %710, 16777216
  %718 = zext i32 %717 to i64
  %719 = add i64 %715, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %720 = inttoptr i64 %719 to i8*
  %721 = load i8, i8* %720, align 1
  %722 = urem i32 %716, 256
  %723 = zext i32 %722 to i64
  %724 = add i64 %718, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %725 = inttoptr i64 %724 to i8*
  %726 = load i8, i8* %725, align 1
  %727 = add i64 %723, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %728 = inttoptr i64 %727 to i8*
  %729 = load i8, i8* %728, align 1
  %730 = zext i8 %726 to i32
  %731 = mul i32 %730, 16777216
  %732 = zext i8 %729 to i32
  %733 = mul i32 %732, 65536
  %734 = or i32 %733, %731
  %735 = add i64 %713, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %736 = inttoptr i64 %735 to i8*
  %737 = load i8, i8* %736, align 1
  %738 = zext i8 %737 to i32
  %739 = mul i32 %738, 256
  %740 = or i32 %734, %739
  %741 = zext i8 %721 to i32
  %742 = or i32 %740, %741
  %743 = udiv i32 %740, 512
  %744 = mul i32 %742, 8388608
  %745 = or i32 %744, %743
  %746 = mul i32 %742, 8192
  %747 = udiv i32 %734, 524288
  %748 = or i32 %746, %747
  %749 = xor i32 %742, %567
  %750 = xor i32 %749, %748
  %751 = xor i32 %750, %745
  %752 = add i64 %arg1, 64
  %753 = inttoptr i64 %752 to i32*
  store i32 %751, i32* %753, align 4
  %754 = xor i32 %705, %659
  %755 = xor i32 %754, -1060647211
  %756 = xor i32 %755, %751
  %757 = udiv i32 %756, 256
  %758 = urem i32 %757, 256
  %759 = zext i32 %758 to i64
  %760 = urem i32 %756, 256
  %761 = zext i32 %760 to i64
  %762 = udiv i32 %756, 65536
  %763 = udiv i32 %756, 16777216
  %764 = zext i32 %763 to i64
  %765 = urem i32 %762, 256
  %766 = zext i32 %765 to i64
  %767 = add i64 %764, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %768 = inttoptr i64 %767 to i8*
  %769 = load i8, i8* %768, align 1
  %770 = add i64 %766, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %771 = inttoptr i64 %770 to i8*
  %772 = load i8, i8* %771, align 1
  %773 = zext i8 %769 to i32
  %774 = mul i32 %773, 16777216
  %775 = zext i8 %772 to i32
  %776 = mul i32 %775, 65536
  %777 = or i32 %776, %774
  %778 = add i64 %759, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %779 = inttoptr i64 %778 to i8*
  %780 = load i8, i8* %779, align 1
  %781 = zext i8 %780 to i32
  %782 = mul i32 %781, 256
  %783 = or i32 %777, %782
  %784 = add i64 %761, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %785 = inttoptr i64 %784 to i8*
  %786 = load i8, i8* %785, align 1
  %787 = zext i8 %786 to i32
  %788 = or i32 %783, %787
  %789 = xor i32 %788, %613
  %790 = mul i32 %788, 8192
  %791 = udiv i32 %777, 524288
  %792 = or i32 %790, %791
  %793 = udiv i32 %783, 512
  %794 = mul i32 %788, 8388608
  %795 = or i32 %794, %793
  %796 = xor i32 %789, %792
  %797 = xor i32 %796, %795
  %798 = add i64 %arg1, 60
  %799 = inttoptr i64 %798 to i32*
  store i32 %797, i32* %799, align 4
  %800 = xor i32 %751, %705
  %801 = xor i32 %800, -589042959
  %802 = xor i32 %801, %797
  %803 = udiv i32 %802, 256
  %804 = urem i32 %803, 256
  %805 = zext i32 %804 to i64
  %806 = urem i32 %802, 256
  %807 = zext i32 %806 to i64
  %808 = udiv i32 %802, 65536
  %809 = udiv i32 %802, 16777216
  %810 = zext i32 %809 to i64
  %811 = urem i32 %808, 256
  %812 = zext i32 %811 to i64
  %813 = add i64 %810, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %814 = inttoptr i64 %813 to i8*
  %815 = load i8, i8* %814, align 1
  %816 = add i64 %812, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %817 = inttoptr i64 %816 to i8*
  %818 = load i8, i8* %817, align 1
  %819 = zext i8 %815 to i32
  %820 = mul i32 %819, 16777216
  %821 = zext i8 %818 to i32
  %822 = mul i32 %821, 65536
  %823 = or i32 %822, %820
  %824 = add i64 %805, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %825 = inttoptr i64 %824 to i8*
  %826 = load i8, i8* %825, align 1
  %827 = zext i8 %826 to i32
  %828 = mul i32 %827, 256
  %829 = or i32 %823, %828
  %830 = add i64 %807, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %831 = inttoptr i64 %830 to i8*
  %832 = load i8, i8* %831, align 1
  %833 = zext i8 %832 to i32
  %834 = or i32 %829, %833
  %835 = udiv i32 %829, 512
  %836 = mul i32 %834, 8388608
  %837 = or i32 %836, %835
  %838 = mul i32 %834, 8192
  %839 = udiv i32 %823, 524288
  %840 = or i32 %838, %839
  %841 = xor i32 %834, %659
  %842 = xor i32 %841, %840
  %843 = xor i32 %842, %837
  %844 = add i64 %arg1, 56
  %845 = inttoptr i64 %844 to i32*
  store i32 %843, i32* %845, align 4
  %846 = xor i32 %797, %751
  %847 = xor i32 %846, -117504499
  %848 = xor i32 %847, %843
  %849 = udiv i32 %848, 256
  %850 = urem i32 %849, 256
  %851 = zext i32 %850 to i64
  %852 = urem i32 %848, 256
  %853 = zext i32 %852 to i64
  %854 = udiv i32 %848, 65536
  %855 = udiv i32 %848, 16777216
  %856 = zext i32 %855 to i64
  %857 = urem i32 %854, 256
  %858 = zext i32 %857 to i64
  %859 = add i64 %856, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %860 = inttoptr i64 %859 to i8*
  %861 = load i8, i8* %860, align 1
  %862 = add i64 %858, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %863 = inttoptr i64 %862 to i8*
  %864 = load i8, i8* %863, align 1
  %865 = zext i8 %861 to i32
  %866 = mul i32 %865, 16777216
  %867 = zext i8 %864 to i32
  %868 = mul i32 %867, 65536
  %869 = or i32 %868, %866
  %870 = add i64 %851, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %871 = inttoptr i64 %870 to i8*
  %872 = load i8, i8* %871, align 1
  %873 = zext i8 %872 to i32
  %874 = mul i32 %873, 256
  %875 = or i32 %869, %874
  %876 = add i64 %853, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %877 = inttoptr i64 %876 to i8*
  %878 = load i8, i8* %877, align 1
  %879 = zext i8 %878 to i32
  %880 = or i32 %875, %879
  %881 = xor i32 %880, %705
  %882 = mul i32 %880, 8192
  %883 = udiv i32 %869, 524288
  %884 = or i32 %882, %883
  %885 = udiv i32 %875, 512
  %886 = mul i32 %880, 8388608
  %887 = or i32 %886, %885
  %888 = xor i32 %881, %884
  %889 = xor i32 %888, %887
  %890 = add i64 %arg1, 52
  %891 = inttoptr i64 %890 to i32*
  store i32 %889, i32* %891, align 4
  %892 = xor i32 %843, %797
  %893 = xor i32 %892, 337322537
  %894 = xor i32 %893, %889
  %895 = udiv i32 %894, 65536
  %896 = udiv i32 %894, 16777216
  %897 = zext i32 %896 to i64
  %898 = urem i32 %895, 256
  %899 = zext i32 %898 to i64
  %900 = add i64 %897, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %901 = inttoptr i64 %900 to i8*
  %902 = load i8, i8* %901, align 1
  %903 = add i64 %899, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %904 = inttoptr i64 %903 to i8*
  %905 = load i8, i8* %904, align 1
  %906 = zext i8 %902 to i32
  %907 = mul i32 %906, 16777216
  %908 = zext i8 %905 to i32
  %909 = mul i32 %908, 65536
  %910 = or i32 %909, %907
  %911 = udiv i32 %894, 256
  %912 = urem i32 %911, 256
  %913 = zext i32 %912 to i64
  %914 = urem i32 %894, 256
  %915 = zext i32 %914 to i64
  %916 = add i64 %913, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %917 = inttoptr i64 %916 to i8*
  %918 = load i8, i8* %917, align 1
  %919 = zext i8 %918 to i32
  %920 = mul i32 %919, 256
  %921 = or i32 %910, %920
  %922 = add i64 %915, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %923 = inttoptr i64 %922 to i8*
  %924 = load i8, i8* %923, align 1
  %925 = zext i8 %924 to i32
  %926 = or i32 %921, %925
  %927 = udiv i32 %921, 512
  %928 = mul i32 %926, 8388608
  %929 = or i32 %928, %927
  %930 = mul i32 %926, 8192
  %931 = udiv i32 %910, 524288
  %932 = or i32 %930, %931
  %933 = xor i32 %926, %751
  %934 = xor i32 %933, %932
  %935 = xor i32 %934, %929
  %936 = add i64 %arg1, 48
  %937 = inttoptr i64 %936 to i32*
  store i32 %935, i32* %937, align 4
  %938 = xor i32 %889, %843
  %939 = xor i32 %938, 808926789
  %940 = xor i32 %939, %935
  %941 = udiv i32 %940, 256
  %942 = urem i32 %941, 256
  %943 = zext i32 %942 to i64
  %944 = urem i32 %940, 256
  %945 = zext i32 %944 to i64
  %946 = udiv i32 %940, 65536
  %947 = udiv i32 %940, 16777216
  %948 = zext i32 %947 to i64
  %949 = add i64 %945, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %950 = inttoptr i64 %949 to i8*
  %951 = load i8, i8* %950, align 1
  %952 = urem i32 %946, 256
  %953 = zext i32 %952 to i64
  %954 = add i64 %948, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %955 = inttoptr i64 %954 to i8*
  %956 = load i8, i8* %955, align 1
  %957 = add i64 %953, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %958 = inttoptr i64 %957 to i8*
  %959 = load i8, i8* %958, align 1
  %960 = zext i8 %956 to i32
  %961 = mul i32 %960, 16777216
  %962 = zext i8 %959 to i32
  %963 = mul i32 %962, 65536
  %964 = or i32 %963, %961
  %965 = add i64 %943, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %966 = inttoptr i64 %965 to i8*
  %967 = load i8, i8* %966, align 1
  %968 = zext i8 %967 to i32
  %969 = mul i32 %968, 256
  %970 = or i32 %964, %969
  %971 = zext i8 %951 to i32
  %972 = or i32 %970, %971
  %973 = xor i32 %972, %797
  %974 = mul i32 %972, 8192
  %975 = udiv i32 %964, 524288
  %976 = or i32 %974, %975
  %977 = udiv i32 %970, 512
  %978 = mul i32 %972, 8388608
  %979 = or i32 %978, %977
  %980 = xor i32 %973, %976
  %981 = xor i32 %980, %979
  %982 = add i64 %arg1, 44
  %983 = inttoptr i64 %982 to i32*
  store i32 %981, i32* %983, align 4
  %984 = xor i32 %935, %889
  %985 = xor i32 %984, 1280531041
  %986 = xor i32 %985, %981
  %987 = udiv i32 %986, 256
  %988 = urem i32 %987, 256
  %989 = zext i32 %988 to i64
  %990 = urem i32 %986, 256
  %991 = zext i32 %990 to i64
  %992 = udiv i32 %986, 65536
  %993 = udiv i32 %986, 16777216
  %994 = zext i32 %993 to i64
  %995 = add i64 %991, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %996 = inttoptr i64 %995 to i8*
  %997 = load i8, i8* %996, align 1
  %998 = urem i32 %992, 256
  %999 = zext i32 %998 to i64
  %1000 = add i64 %994, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1001 = inttoptr i64 %1000 to i8*
  %1002 = load i8, i8* %1001, align 1
  %1003 = add i64 %999, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1004 = inttoptr i64 %1003 to i8*
  %1005 = load i8, i8* %1004, align 1
  %1006 = zext i8 %1002 to i32
  %1007 = mul i32 %1006, 16777216
  %1008 = zext i8 %1005 to i32
  %1009 = mul i32 %1008, 65536
  %1010 = or i32 %1009, %1007
  %1011 = add i64 %989, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1012 = inttoptr i64 %1011 to i8*
  %1013 = load i8, i8* %1012, align 1
  %1014 = zext i8 %1013 to i32
  %1015 = mul i32 %1014, 256
  %1016 = or i32 %1010, %1015
  %1017 = zext i8 %997 to i32
  %1018 = or i32 %1016, %1017
  %1019 = udiv i32 %1016, 512
  %1020 = mul i32 %1018, 8388608
  %1021 = or i32 %1020, %1019
  %1022 = mul i32 %1018, 8192
  %1023 = udiv i32 %1010, 524288
  %1024 = or i32 %1022, %1023
  %1025 = xor i32 %1018, %843
  %1026 = xor i32 %1025, %1024
  %1027 = xor i32 %1026, %1021
  %1028 = add i64 %arg1, 40
  %1029 = inttoptr i64 %1028 to i32*
  store i32 %1027, i32* %1029, align 4
  %1030 = xor i32 %981, %935
  %1031 = xor i32 %1030, 1752135293
  %1032 = xor i32 %1031, %1027
  %1033 = udiv i32 %1032, 256
  %1034 = urem i32 %1033, 256
  %1035 = zext i32 %1034 to i64
  %1036 = udiv i32 %1032, 65536
  %1037 = urem i32 %1036, 256
  %1038 = zext i32 %1037 to i64
  %1039 = add i64 %1038, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1040 = inttoptr i64 %1039 to i8*
  %1041 = load i8, i8* %1040, align 1
  %1042 = urem i32 %1032, 256
  %1043 = zext i32 %1042 to i64
  %1044 = udiv i32 %1032, 16777216
  %1045 = zext i32 %1044 to i64
  %1046 = add i64 %1045, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1047 = inttoptr i64 %1046 to i8*
  %1048 = load i8, i8* %1047, align 1
  %1049 = zext i8 %1041 to i32
  %1050 = mul i32 %1049, 65536
  %1051 = zext i8 %1048 to i32
  %1052 = mul i32 %1051, 16777216
  %1053 = or i32 %1052, %1050
  %1054 = add i64 %1035, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1055 = inttoptr i64 %1054 to i8*
  %1056 = load i8, i8* %1055, align 1
  %1057 = zext i8 %1056 to i32
  %1058 = mul i32 %1057, 256
  %1059 = or i32 %1053, %1058
  %1060 = add i64 %1043, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1061 = inttoptr i64 %1060 to i8*
  %1062 = load i8, i8* %1061, align 1
  %1063 = zext i8 %1062 to i32
  %1064 = or i32 %1059, %1063
  %1065 = xor i32 %1064, %889
  %1066 = mul i32 %1064, 8192
  %1067 = udiv i32 %1053, 524288
  %1068 = or i32 %1066, %1067
  %1069 = udiv i32 %1059, 512
  %1070 = mul i32 %1064, 8388608
  %1071 = or i32 %1070, %1069
  %1072 = xor i32 %1065, %1068
  %1073 = xor i32 %1072, %1071
  %1074 = add i64 %arg1, 36
  %1075 = inttoptr i64 %1074 to i32*
  store i32 %1073, i32* %1075, align 4
  %1076 = xor i32 %1027, %981
  %1077 = xor i32 %1076, -2071227751
  %1078 = xor i32 %1077, %1073
  %1079 = udiv i32 %1078, 256
  %1080 = urem i32 %1079, 256
  %1081 = zext i32 %1080 to i64
  %1082 = urem i32 %1078, 256
  %1083 = zext i32 %1082 to i64
  %1084 = udiv i32 %1078, 65536
  %1085 = udiv i32 %1078, 16777216
  %1086 = zext i32 %1085 to i64
  %1087 = urem i32 %1084, 256
  %1088 = zext i32 %1087 to i64
  %1089 = add i64 %1086, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1090 = inttoptr i64 %1089 to i8*
  %1091 = load i8, i8* %1090, align 1
  %1092 = add i64 %1088, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1093 = inttoptr i64 %1092 to i8*
  %1094 = load i8, i8* %1093, align 1
  %1095 = zext i8 %1091 to i32
  %1096 = mul i32 %1095, 16777216
  %1097 = zext i8 %1094 to i32
  %1098 = mul i32 %1097, 65536
  %1099 = or i32 %1098, %1096
  %1100 = add i64 %1081, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1101 = inttoptr i64 %1100 to i8*
  %1102 = load i8, i8* %1101, align 1
  %1103 = zext i8 %1102 to i32
  %1104 = mul i32 %1103, 256
  %1105 = or i32 %1099, %1104
  %1106 = add i64 %1083, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1107 = inttoptr i64 %1106 to i8*
  %1108 = load i8, i8* %1107, align 1
  %1109 = zext i8 %1108 to i32
  %1110 = or i32 %1105, %1109
  %1111 = udiv i32 %1105, 512
  %1112 = mul i32 %1110, 8388608
  %1113 = or i32 %1112, %1111
  %1114 = xor i32 %1110, %935
  %1115 = mul i32 %1110, 8192
  %1116 = udiv i32 %1099, 524288
  %1117 = or i32 %1115, %1116
  %1118 = xor i32 %1114, %1117
  %1119 = xor i32 %1118, %1113
  %1120 = add i64 %arg1, 32
  %1121 = inttoptr i64 %1120 to i32*
  store i32 %1119, i32* %1121, align 4
  %1122 = xor i32 %1073, %1027
  %1123 = xor i32 %1122, -1599623499
  %1124 = xor i32 %1123, %1119
  %1125 = udiv i32 %1124, 256
  %1126 = urem i32 %1125, 256
  %1127 = zext i32 %1126 to i64
  %1128 = urem i32 %1124, 256
  %1129 = zext i32 %1128 to i64
  %1130 = udiv i32 %1124, 65536
  %1131 = udiv i32 %1124, 16777216
  %1132 = zext i32 %1131 to i64
  %1133 = urem i32 %1130, 256
  %1134 = zext i32 %1133 to i64
  %1135 = add i64 %1132, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1136 = inttoptr i64 %1135 to i8*
  %1137 = load i8, i8* %1136, align 1
  %1138 = add i64 %1134, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1139 = inttoptr i64 %1138 to i8*
  %1140 = load i8, i8* %1139, align 1
  %1141 = zext i8 %1137 to i32
  %1142 = mul i32 %1141, 16777216
  %1143 = zext i8 %1140 to i32
  %1144 = mul i32 %1143, 65536
  %1145 = or i32 %1144, %1142
  %1146 = add i64 %1127, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1147 = inttoptr i64 %1146 to i8*
  %1148 = load i8, i8* %1147, align 1
  %1149 = zext i8 %1148 to i32
  %1150 = mul i32 %1149, 256
  %1151 = or i32 %1145, %1150
  %1152 = add i64 %1129, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1153 = inttoptr i64 %1152 to i8*
  %1154 = load i8, i8* %1153, align 1
  %1155 = zext i8 %1154 to i32
  %1156 = or i32 %1151, %1155
  %1157 = xor i32 %1156, %981
  %1158 = mul i32 %1156, 8192
  %1159 = udiv i32 %1145, 524288
  %1160 = or i32 %1158, %1159
  %1161 = udiv i32 %1151, 512
  %1162 = mul i32 %1156, 8388608
  %1163 = or i32 %1162, %1161
  %1164 = xor i32 %1157, %1160
  %1165 = xor i32 %1164, %1163
  %1166 = add i64 %arg1, 28
  %1167 = inttoptr i64 %1166 to i32*
  store i32 %1165, i32* %1167, align 4
  %1168 = xor i32 %1119, %1073
  %1169 = xor i32 %1168, -1128019247
  %1170 = xor i32 %1169, %1165
  %1171 = udiv i32 %1170, 256
  %1172 = urem i32 %1171, 256
  %1173 = zext i32 %1172 to i64
  %1174 = urem i32 %1170, 256
  %1175 = zext i32 %1174 to i64
  %1176 = udiv i32 %1170, 65536
  %1177 = udiv i32 %1170, 16777216
  %1178 = zext i32 %1177 to i64
  %1179 = urem i32 %1176, 256
  %1180 = zext i32 %1179 to i64
  %1181 = add i64 %1178, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1182 = inttoptr i64 %1181 to i8*
  %1183 = load i8, i8* %1182, align 1
  %1184 = add i64 %1180, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1185 = inttoptr i64 %1184 to i8*
  %1186 = load i8, i8* %1185, align 1
  %1187 = zext i8 %1183 to i32
  %1188 = mul i32 %1187, 16777216
  %1189 = zext i8 %1186 to i32
  %1190 = mul i32 %1189, 65536
  %1191 = or i32 %1190, %1188
  %1192 = add i64 %1173, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1193 = inttoptr i64 %1192 to i8*
  %1194 = load i8, i8* %1193, align 1
  %1195 = zext i8 %1194 to i32
  %1196 = mul i32 %1195, 256
  %1197 = or i32 %1191, %1196
  %1198 = add i64 %1175, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1199 = inttoptr i64 %1198 to i8*
  %1200 = load i8, i8* %1199, align 1
  %1201 = zext i8 %1200 to i32
  %1202 = or i32 %1197, %1201
  %1203 = udiv i32 %1197, 512
  %1204 = mul i32 %1202, 8388608
  %1205 = or i32 %1204, %1203
  %1206 = xor i32 %1202, %1027
  %1207 = mul i32 %1202, 8192
  %1208 = udiv i32 %1191, 524288
  %1209 = or i32 %1207, %1208
  %1210 = xor i32 %1206, %1209
  %1211 = xor i32 %1210, %1205
  %1212 = add i64 %arg1, 24
  %1213 = inttoptr i64 %1212 to i32*
  store i32 %1211, i32* %1213, align 4
  %1214 = xor i32 %1165, %1119
  %1215 = xor i32 %1214, -656414995
  %1216 = xor i32 %1215, %1211
  %1217 = udiv i32 %1216, 256
  %1218 = urem i32 %1217, 256
  %1219 = zext i32 %1218 to i64
  %1220 = urem i32 %1216, 256
  %1221 = zext i32 %1220 to i64
  %1222 = udiv i32 %1216, 65536
  %1223 = udiv i32 %1216, 16777216
  %1224 = zext i32 %1223 to i64
  %1225 = urem i32 %1222, 256
  %1226 = zext i32 %1225 to i64
  %1227 = add i64 %1224, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1228 = inttoptr i64 %1227 to i8*
  %1229 = load i8, i8* %1228, align 1
  %1230 = add i64 %1226, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1231 = inttoptr i64 %1230 to i8*
  %1232 = load i8, i8* %1231, align 1
  %1233 = zext i8 %1229 to i32
  %1234 = mul i32 %1233, 16777216
  %1235 = zext i8 %1232 to i32
  %1236 = mul i32 %1235, 65536
  %1237 = or i32 %1236, %1234
  %1238 = add i64 %1219, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1239 = inttoptr i64 %1238 to i8*
  %1240 = load i8, i8* %1239, align 1
  %1241 = zext i8 %1240 to i32
  %1242 = mul i32 %1241, 256
  %1243 = or i32 %1237, %1242
  %1244 = add i64 %1221, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1245 = inttoptr i64 %1244 to i8*
  %1246 = load i8, i8* %1245, align 1
  %1247 = zext i8 %1246 to i32
  %1248 = or i32 %1243, %1247
  %1249 = xor i32 %1248, %1073
  %1250 = mul i32 %1248, 8192
  %1251 = udiv i32 %1237, 524288
  %1252 = or i32 %1250, %1251
  %1253 = udiv i32 %1243, 512
  %1254 = mul i32 %1248, 8388608
  %1255 = or i32 %1254, %1253
  %1256 = xor i32 %1249, %1252
  %1257 = xor i32 %1256, %1255
  %1258 = add i64 %arg1, 20
  %1259 = inttoptr i64 %1258 to i32*
  store i32 %1257, i32* %1259, align 4
  %1260 = xor i32 %1211, %1165
  %1261 = xor i32 %1260, -184876535
  %1262 = xor i32 %1261, %1257
  %1263 = udiv i32 %1262, 256
  %1264 = urem i32 %1263, 256
  %1265 = zext i32 %1264 to i64
  %1266 = urem i32 %1262, 256
  %1267 = zext i32 %1266 to i64
  %1268 = udiv i32 %1262, 65536
  %1269 = udiv i32 %1262, 16777216
  %1270 = zext i32 %1269 to i64
  %1271 = urem i32 %1268, 256
  %1272 = zext i32 %1271 to i64
  %1273 = add i64 %1270, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1274 = inttoptr i64 %1273 to i8*
  %1275 = load i8, i8* %1274, align 1
  %1276 = add i64 %1272, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1277 = inttoptr i64 %1276 to i8*
  %1278 = load i8, i8* %1277, align 1
  %1279 = zext i8 %1275 to i32
  %1280 = mul i32 %1279, 16777216
  %1281 = zext i8 %1278 to i32
  %1282 = mul i32 %1281, 65536
  %1283 = or i32 %1282, %1280
  %1284 = add i64 %1265, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1285 = inttoptr i64 %1284 to i8*
  %1286 = load i8, i8* %1285, align 1
  %1287 = zext i8 %1286 to i32
  %1288 = mul i32 %1287, 256
  %1289 = or i32 %1283, %1288
  %1290 = add i64 %1267, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1291 = inttoptr i64 %1290 to i8*
  %1292 = load i8, i8* %1291, align 1
  %1293 = zext i8 %1292 to i32
  %1294 = or i32 %1289, %1293
  %1295 = udiv i32 %1289, 512
  %1296 = mul i32 %1294, 8388608
  %1297 = or i32 %1296, %1295
  %1298 = xor i32 %1294, %1119
  %1299 = mul i32 %1294, 8192
  %1300 = udiv i32 %1283, 524288
  %1301 = or i32 %1299, %1300
  %1302 = xor i32 %1298, %1301
  %1303 = xor i32 %1302, %1297
  %1304 = add i64 %arg1, 16
  %1305 = inttoptr i64 %1304 to i32*
  store i32 %1303, i32* %1305, align 4
  %1306 = xor i32 %1257, %1211
  %1307 = xor i32 %1306, 269950501
  %1308 = xor i32 %1307, %1303
  %1309 = udiv i32 %1308, 256
  %1310 = urem i32 %1309, 256
  %1311 = zext i32 %1310 to i64
  %1312 = urem i32 %1308, 256
  %1313 = zext i32 %1312 to i64
  %1314 = udiv i32 %1308, 65536
  %1315 = udiv i32 %1308, 16777216
  %1316 = zext i32 %1315 to i64
  %1317 = urem i32 %1314, 256
  %1318 = zext i32 %1317 to i64
  %1319 = add i64 %1316, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1320 = inttoptr i64 %1319 to i8*
  %1321 = load i8, i8* %1320, align 1
  %1322 = add i64 %1318, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1323 = inttoptr i64 %1322 to i8*
  %1324 = load i8, i8* %1323, align 1
  %1325 = zext i8 %1321 to i32
  %1326 = mul i32 %1325, 16777216
  %1327 = zext i8 %1324 to i32
  %1328 = mul i32 %1327, 65536
  %1329 = or i32 %1328, %1326
  %1330 = add i64 %1311, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1331 = inttoptr i64 %1330 to i8*
  %1332 = load i8, i8* %1331, align 1
  %1333 = zext i8 %1332 to i32
  %1334 = mul i32 %1333, 256
  %1335 = or i32 %1329, %1334
  %1336 = add i64 %1313, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1337 = inttoptr i64 %1336 to i8*
  %1338 = load i8, i8* %1337, align 1
  %1339 = zext i8 %1338 to i32
  %1340 = or i32 %1335, %1339
  %1341 = xor i32 %1340, %1165
  %1342 = mul i32 %1340, 8192
  %1343 = udiv i32 %1329, 524288
  %1344 = or i32 %1342, %1343
  %1345 = udiv i32 %1335, 512
  %1346 = mul i32 %1340, 8388608
  %1347 = or i32 %1346, %1345
  %1348 = xor i32 %1341, %1344
  %1349 = xor i32 %1348, %1347
  %1350 = add i64 %arg1, 12
  %1351 = inttoptr i64 %1350 to i32*
  store i32 %1349, i32* %1351, align 4
  %1352 = xor i32 %1303, %1257
  %1353 = xor i32 %1352, 741554753
  %1354 = xor i32 %1353, %1349
  %1355 = udiv i32 %1354, 256
  %1356 = urem i32 %1355, 256
  %1357 = zext i32 %1356 to i64
  %1358 = urem i32 %1354, 256
  %1359 = zext i32 %1358 to i64
  %1360 = udiv i32 %1354, 65536
  %1361 = udiv i32 %1354, 16777216
  %1362 = zext i32 %1361 to i64
  %1363 = urem i32 %1360, 256
  %1364 = zext i32 %1363 to i64
  %1365 = add i64 %1362, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1366 = inttoptr i64 %1365 to i8*
  %1367 = load i8, i8* %1366, align 1
  %1368 = add i64 %1364, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1369 = inttoptr i64 %1368 to i8*
  %1370 = load i8, i8* %1369, align 1
  %1371 = zext i8 %1367 to i32
  %1372 = mul i32 %1371, 16777216
  %1373 = zext i8 %1370 to i32
  %1374 = mul i32 %1373, 65536
  %1375 = or i32 %1374, %1372
  %1376 = add i64 %1357, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1377 = inttoptr i64 %1376 to i8*
  %1378 = load i8, i8* %1377, align 1
  %1379 = zext i8 %1378 to i32
  %1380 = mul i32 %1379, 256
  %1381 = or i32 %1375, %1380
  %1382 = add i64 %1359, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1383 = inttoptr i64 %1382 to i8*
  %1384 = load i8, i8* %1383, align 1
  %1385 = zext i8 %1384 to i32
  %1386 = or i32 %1381, %1385
  %1387 = udiv i32 %1381, 512
  %1388 = mul i32 %1386, 8388608
  %1389 = or i32 %1388, %1387
  %1390 = xor i32 %1386, %1211
  %1391 = mul i32 %1386, 8192
  %1392 = udiv i32 %1375, 524288
  %1393 = or i32 %1391, %1392
  %1394 = xor i32 %1390, %1393
  %1395 = xor i32 %1394, %1389
  %1396 = add i64 %arg1, 8
  %1397 = inttoptr i64 %1396 to i32*
  store i32 %1395, i32* %1397, align 4
  %1398 = xor i32 %1349, %1303
  %1399 = xor i32 %1398, 1213159005
  %1400 = xor i32 %1399, %1395
  %1401 = udiv i32 %1400, 256
  %1402 = urem i32 %1401, 256
  %1403 = zext i32 %1402 to i64
  %1404 = urem i32 %1400, 256
  %1405 = zext i32 %1404 to i64
  %1406 = udiv i32 %1400, 65536
  %1407 = udiv i32 %1400, 16777216
  %1408 = zext i32 %1407 to i64
  %1409 = urem i32 %1406, 256
  %1410 = zext i32 %1409 to i64
  %1411 = add i64 %1408, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1412 = inttoptr i64 %1411 to i8*
  %1413 = load i8, i8* %1412, align 1
  %1414 = add i64 %1410, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1415 = inttoptr i64 %1414 to i8*
  %1416 = load i8, i8* %1415, align 1
  %1417 = zext i8 %1413 to i32
  %1418 = mul i32 %1417, 16777216
  %1419 = zext i8 %1416 to i32
  %1420 = mul i32 %1419, 65536
  %1421 = or i32 %1420, %1418
  %1422 = add i64 %1403, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1423 = inttoptr i64 %1422 to i8*
  %1424 = load i8, i8* %1423, align 1
  %1425 = zext i8 %1424 to i32
  %1426 = mul i32 %1425, 256
  %1427 = or i32 %1421, %1426
  %1428 = add i64 %1405, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1429 = inttoptr i64 %1428 to i8*
  %1430 = load i8, i8* %1429, align 1
  %1431 = zext i8 %1430 to i32
  %1432 = or i32 %1427, %1431
  %1433 = xor i32 %1432, %1257
  %1434 = mul i32 %1432, 8192
  %1435 = udiv i32 %1421, 524288
  %1436 = or i32 %1434, %1435
  %1437 = udiv i32 %1427, 512
  %1438 = mul i32 %1432, 8388608
  %1439 = or i32 %1438, %1437
  %1440 = xor i32 %1433, %1436
  %1441 = xor i32 %1440, %1439
  %1442 = add i64 %arg1, 4
  %1443 = inttoptr i64 %1442 to i32*
  store i32 %1441, i32* %1443, align 4
  %1444 = xor i32 %1395, %1349
  %1445 = xor i32 %1444, 1684763257
  %1446 = xor i32 %1445, %1441
  %1447 = udiv i32 %1446, 256
  %1448 = urem i32 %1447, 256
  %1449 = zext i32 %1448 to i64
  %1450 = urem i32 %1446, 256
  %1451 = zext i32 %1450 to i64
  %1452 = udiv i32 %1446, 65536
  %1453 = udiv i32 %1446, 16777216
  %1454 = zext i32 %1453 to i64
  %1455 = urem i32 %1452, 256
  %1456 = zext i32 %1455 to i64
  %1457 = add i64 %1454, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1458 = inttoptr i64 %1457 to i8*
  %1459 = load i8, i8* %1458, align 1
  %1460 = add i64 %1456, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1461 = inttoptr i64 %1460 to i8*
  %1462 = load i8, i8* %1461, align 1
  %1463 = zext i8 %1459 to i32
  %1464 = mul i32 %1463, 16777216
  %1465 = zext i8 %1462 to i32
  %1466 = mul i32 %1465, 65536
  %1467 = or i32 %1466, %1464
  %1468 = add i64 %1449, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1469 = inttoptr i64 %1468 to i8*
  %1470 = load i8, i8* %1469, align 1
  %1471 = add i64 %1451, ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64)
  %1472 = inttoptr i64 %1471 to i8*
  %1473 = load i8, i8* %1472, align 1
  %1474 = zext i8 %1470 to i32
  %1475 = mul i32 %1474, 256
  %1476 = or i32 %1467, %1475
  %1477 = zext i8 %1473 to i32
  %1478 = or i32 %1476, %1477
  %1479 = udiv i32 %1476, 512
  %1480 = mul i32 %1478, 8388608
  %1481 = or i32 %1480, %1479
  %1482 = xor i32 %1478, %1303
  %1483 = mul i32 %1478, 8192
  %1484 = udiv i32 %1467, 524288
  %1485 = or i32 %1483, %1484
  %1486 = zext i32 %1485 to i64
  %1487 = xor i32 %1482, %1485
  %1488 = xor i32 %1487, %1481
  %1489 = inttoptr i64 %arg1 to i32*
  store i32 %1488, i32* %1489, align 4
  ret i64 %1486

; uselistorder directives
  uselistorder i32 %1478, { 0, 2, 1 }
  uselistorder i32 %1446, { 0, 1, 3, 2 }
  uselistorder i32 %1400, { 0, 1, 3, 2 }
  uselistorder i32 %1386, { 0, 2, 1 }
  uselistorder i32 %1354, { 0, 1, 3, 2 }
  uselistorder i32 %1308, { 0, 1, 3, 2 }
  uselistorder i32 %1294, { 0, 2, 1 }
  uselistorder i32 %1262, { 0, 1, 3, 2 }
  uselistorder i32 %1216, { 0, 1, 3, 2 }
  uselistorder i32 %1202, { 0, 2, 1 }
  uselistorder i32 %1170, { 0, 1, 3, 2 }
  uselistorder i32 %1124, { 0, 1, 3, 2 }
  uselistorder i32 %1110, { 0, 2, 1 }
  uselistorder i32 %1078, { 0, 1, 3, 2 }
  uselistorder i32 %1032, { 0, 3, 1, 2 }
  uselistorder i32 %1018, { 2, 0, 1 }
  uselistorder i32 %986, { 0, 1, 3, 2 }
  uselistorder i32 %940, { 0, 1, 3, 2 }
  uselistorder i32 %926, { 2, 0, 1 }
  uselistorder i32 %894, { 3, 0, 1, 2 }
  uselistorder i32 %848, { 0, 1, 3, 2 }
  uselistorder i32 %834, { 2, 0, 1 }
  uselistorder i32 %802, { 0, 1, 3, 2 }
  uselistorder i32 %756, { 0, 1, 3, 2 }
  uselistorder i32 %742, { 2, 0, 1 }
  uselistorder i32 %710, { 0, 1, 3, 2 }
  uselistorder i32 %664, { 3, 0, 1, 2 }
  uselistorder i32 %650, { 2, 0, 1 }
  uselistorder i32 %618, { 0, 1, 3, 2 }
  uselistorder i32 %572, { 0, 1, 3, 2 }
  uselistorder i32 %558, { 2, 0, 1 }
  uselistorder i32 %526, { 0, 1, 3, 2 }
  uselistorder i32 %480, { 0, 1, 3, 2 }
  uselistorder i32 %466, { 2, 0, 1 }
  uselistorder i32 %434, { 3, 0, 1, 2 }
  uselistorder i32 %388, { 3, 0, 1, 2 }
  uselistorder i32 %374, { 2, 0, 1 }
  uselistorder i32 %342, { 0, 1, 3, 2 }
  uselistorder i32 %296, { 0, 1, 3, 2 }
  uselistorder i32 %282, { 2, 0, 1 }
  uselistorder i32 %250, { 0, 1, 3, 2 }
  uselistorder i32 %204, { 0, 1, 3, 2 }
  uselistorder i32 %190, { 2, 0, 1 }
  uselistorder i32 %158, { 3, 0, 1, 2 }
  uselistorder i32 %113, { 3, 0, 1, 2 }
  uselistorder i32 %99, { 2, 0, 1 }
  uselistorder i32 %67, { 3, 0, 1, 2 }
  uselistorder i32 %52, { 2, 0, 1 }
  uselistorder i32 %20, { 3, 0, 1, 2 }
  uselistorder i32 %18, { 1, 0 }
  uselistorder i32 %15, { 1, 0, 2 }
  uselistorder i64 ptrtoint ([256 x i8]* @SMS4_sbox_at_6020 to i64), { 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 1, 0 }
  uselistorder i32 0, { 1, 0 }
  uselistorder i64 %arg2, { 2, 1, 0 }
  uselistorder i64 %arg1, { 31, 1, 30, 12, 22, 14, 24, 9, 17, 6, 10, 16, 0, 2, 3, 4, 7, 15, 20, 29, 27, 26, 19, 25, 23, 21, 28, 18, 5, 8, 13, 11 }
}

define i64 @sms4_encrypt(i64* %arg1, i128* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_2cb0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %rdx = alloca i64, align 8
  %3 = ptrtoint i128* %arg2 to i64
  %4 = ptrtoint i64* %arg1 to i64
  %5 = add i64 %3, 4
  %6 = inttoptr i64 %5 to i32*
  %7 = load i32, i32* %6, align 4
  %8 = add i64 %3, 8
  %9 = inttoptr i64 %8 to i32*
  %10 = load i32, i32* %9, align 4
  %11 = add i64 %3, 12
  %12 = inttoptr i64 %11 to i32*
  %13 = load i32, i32* %12, align 4
  %14 = call i32 @llvm.bswap.i32(i32 %7)
  %15 = trunc i64 %2 to i32
  %16 = call i32 @llvm.bswap.i32(i32 %10)
  %17 = trunc i64 %1 to i32
  %18 = call i32 @llvm.bswap.i32(i32 %13)
  %19 = add i32 %18, %16
  %20 = add i32 %14, %17
  %21 = add i32 %20, %19
  %22 = and i32 %7, %15
  %23 = call i32 @llvm.bswap.i32(i32 %22)
  %24 = udiv i32 %21, 256
  %25 = mul i32 %24, 2
  %narrow = add nuw nsw i32 %24, 7
  %narrow1 = add nuw nsw i32 %narrow, %25
  %26 = mul i32 %21, 2
  %27 = and i32 %26, 254
  %narrow2 = add i32 %21, 7
  %narrow3 = add i32 %narrow2, %27
  %28 = udiv i32 %21, 65536
  %29 = udiv i32 %21, 16777216
  %30 = urem i32 %28, 256
  %31 = mul i32 %29, 2
  %narrow4 = add nuw nsw i32 %29, 7
  %narrow5 = add nuw nsw i32 %narrow4, %31
  %32 = mul i32 %narrow1, 256
  %33 = mul i32 %narrow5, 16777216
  %34 = urem i32 %narrow3, 256
  %35 = or i32 %33, %34
  %36 = mul i32 %30, 2
  %narrow6 = add nuw nsw i32 %30, 7
  %narrow7 = add nuw nsw i32 %narrow6, %36
  %37 = add i64 %4, 4
  %38 = inttoptr i64 %37 to i32*
  %39 = load i32, i32* %38, align 4
  %40 = add i32 %19, %39
  %41 = mul i32 %narrow7, 65536
  %42 = and i32 %41, 16711680
  %43 = or i32 %35, %42
  %44 = and i32 %32, 65280
  %45 = or i32 %43, %44
  %46 = add i32 %45, %23
  %47 = mul i32 %45, 4
  %48 = udiv i32 %narrow5, 64
  %49 = urem i32 %48, 4
  %50 = or i32 %47, %49
  %51 = udiv i32 %45, 256
  %52 = mul i32 %narrow3, 16777216
  %53 = or i32 %51, %52
  %54 = add i32 %46, %50
  %55 = udiv i32 %45, 16384
  %56 = mul i32 %45, 262144
  %57 = or i32 %55, %56
  %58 = mul i32 %45, 1024
  %59 = udiv i32 %43, 4194304
  %60 = or i32 %58, %59
  %61 = add i32 %54, %60
  %62 = add i32 %61, %57
  %63 = add i32 %62, %53
  %64 = add i32 %40, %63
  %65 = udiv i32 %64, 256
  %66 = mul i32 %65, 2
  %narrow8 = add nuw nsw i32 %65, 7
  %narrow9 = add nuw nsw i32 %narrow8, %66
  %67 = mul i32 %64, 2
  %68 = and i32 %67, 254
  %narrow10 = add i32 %64, 7
  %narrow11 = add i32 %narrow10, %68
  %69 = udiv i32 %64, 65536
  %70 = udiv i32 %64, 16777216
  %71 = urem i32 %69, 256
  %72 = mul i32 %70, 2
  %narrow12 = add nuw nsw i32 %70, 7
  %narrow13 = add nuw nsw i32 %narrow12, %72
  %73 = mul i32 %narrow9, 256
  %74 = mul i32 %narrow13, 16777216
  %75 = urem i32 %narrow11, 256
  %76 = or i32 %74, %75
  %77 = mul i32 %71, 2
  %narrow14 = add nuw nsw i32 %71, 7
  %narrow15 = add nuw nsw i32 %narrow14, %77
  %78 = mul i32 %narrow15, 65536
  %79 = and i32 %78, 16711680
  %80 = or i32 %76, %79
  %81 = and i32 %73, 65280
  %82 = or i32 %80, %81
  %83 = udiv i32 %82, 256
  %84 = mul i32 %narrow11, 16777216
  %85 = or i32 %83, %84
  %86 = and i32 %16, %14
  %87 = mul i32 %82, 4
  %88 = udiv i32 %narrow13, 64
  %89 = urem i32 %88, 4
  %90 = or i32 %87, %89
  %91 = and i32 %18, %16
  %92 = add i32 %82, %86
  %93 = add i32 %92, %90
  %94 = udiv i32 %82, 16384
  %95 = mul i32 %82, 262144
  %96 = or i32 %94, %95
  %97 = mul i32 %82, 1024
  %98 = udiv i32 %80, 4194304
  %99 = or i32 %97, %98
  %100 = add i32 %93, %99
  %101 = add i32 %100, %96
  %102 = add i32 %101, %85
  %103 = add i64 %4, 8
  %104 = inttoptr i64 %103 to i32*
  %105 = load i32, i32* %104, align 4
  %106 = add i32 %102, %63
  %107 = add i32 %106, %18
  %108 = add i32 %107, %105
  %109 = udiv i32 %108, 256
  %110 = udiv i32 %108, 65536
  %111 = udiv i32 %108, 16777216
  %112 = mul i32 %108, 2
  %113 = and i32 %112, 254
  %narrow16 = add i32 %108, 7
  %narrow17 = add i32 %narrow16, %113
  %114 = mul i32 %109, 2
  %narrow18 = add nuw nsw i32 %109, 7
  %narrow19 = add nuw nsw i32 %narrow18, %114
  %115 = urem i32 %110, 256
  %116 = mul i32 %111, 2
  %narrow20 = add nuw nsw i32 %111, 7
  %narrow21 = add nuw nsw i32 %narrow20, %116
  %117 = mul i32 %115, 2
  %narrow22 = add nuw nsw i32 %115, 7
  %narrow23 = add nuw nsw i32 %narrow22, %117
  %118 = mul i32 %narrow21, 16777216
  %119 = mul i32 %narrow23, 65536
  %120 = mul i32 %narrow19, 256
  %121 = urem i32 %narrow17, 256
  %122 = or i32 %118, %121
  %123 = and i32 %119, 16711680
  %124 = add i64 %4, 12
  %125 = inttoptr i64 %124 to i32*
  %126 = load i32, i32* %125, align 4
  %127 = or i32 %122, %123
  %128 = and i32 %120, 65280
  %129 = or i32 %127, %128
  %130 = add i32 %129, %91
  %131 = mul i32 %129, 4
  %132 = udiv i32 %narrow21, 64
  %133 = urem i32 %132, 4
  %134 = or i32 %131, %133
  %135 = udiv i32 %129, 256
  %136 = mul i32 %narrow17, 16777216
  %137 = or i32 %135, %136
  %138 = add i32 %130, %134
  %139 = udiv i32 %129, 16384
  %140 = mul i32 %129, 262144
  %141 = or i32 %139, %140
  %142 = mul i32 %129, 1024
  %143 = udiv i32 %127, 4194304
  %144 = or i32 %142, %143
  %145 = add i32 %138, %144
  %146 = add i32 %145, %141
  %147 = add i32 %146, %137
  %148 = and i32 %63, %18
  %149 = add i32 %106, %126
  %150 = add i32 %149, %147
  %151 = udiv i32 %150, 256
  %152 = udiv i32 %150, 65536
  %153 = udiv i32 %150, 16777216
  %154 = mul i32 %150, 2
  %155 = and i32 %154, 254
  %narrow24 = add i32 %150, 7
  %narrow25 = add i32 %narrow24, %155
  %156 = urem i32 %152, 256
  %157 = mul i32 %153, 2
  %narrow26 = add nuw nsw i32 %153, 7
  %narrow27 = add nuw nsw i32 %narrow26, %157
  %158 = mul i32 %151, 2
  %narrow28 = add nuw nsw i32 %151, 7
  %narrow29 = add nuw nsw i32 %narrow28, %158
  %159 = mul i32 %narrow27, 16777216
  %160 = urem i32 %narrow25, 256
  %161 = or i32 %159, %160
  %162 = mul i32 %156, 2
  %narrow30 = add nuw nsw i32 %156, 7
  %narrow31 = add nuw nsw i32 %narrow30, %162
  %163 = mul i32 %narrow29, 256
  %164 = add i64 %4, 16
  %165 = inttoptr i64 %164 to i32*
  %166 = load i32, i32* %165, align 4
  %167 = mul i32 %narrow31, 65536
  %168 = and i32 %167, 16711680
  %169 = or i32 %161, %168
  %170 = and i32 %163, 65280
  %171 = or i32 %169, %170
  %172 = add i32 %171, %148
  %173 = mul i32 %171, 4
  %174 = udiv i32 %narrow27, 64
  %175 = urem i32 %174, 4
  %176 = or i32 %173, %175
  %177 = udiv i32 %171, 256
  %178 = mul i32 %narrow25, 16777216
  %179 = or i32 %177, %178
  %180 = add i32 %172, %176
  %181 = udiv i32 %171, 16384
  %182 = mul i32 %171, 262144
  %183 = or i32 %181, %182
  %184 = mul i32 %171, 1024
  %185 = udiv i32 %169, 4194304
  %186 = or i32 %184, %185
  %187 = add i32 %180, %186
  %188 = add i32 %187, %183
  %189 = add i32 %188, %179
  %190 = add i32 %147, %102
  %191 = add i32 %190, %166
  %192 = add i32 %191, %189
  %193 = udiv i32 %192, 256
  %194 = udiv i32 %192, 65536
  %195 = udiv i32 %192, 16777216
  %196 = mul i32 %192, 2
  %197 = and i32 %196, 254
  %narrow32 = add i32 %192, 7
  %narrow33 = add i32 %narrow32, %197
  %198 = urem i32 %194, 256
  %199 = mul i32 %195, 2
  %narrow34 = add nuw nsw i32 %195, 7
  %narrow35 = add nuw nsw i32 %narrow34, %199
  %200 = mul i32 %193, 2
  %narrow36 = add nuw nsw i32 %193, 7
  %narrow37 = add nuw nsw i32 %narrow36, %200
  %201 = mul i32 %narrow35, 16777216
  %202 = urem i32 %narrow33, 256
  %203 = or i32 %201, %202
  %204 = mul i32 %198, 2
  %narrow38 = add nuw nsw i32 %198, 7
  %narrow39 = add nuw nsw i32 %narrow38, %204
  %205 = mul i32 %narrow37, 256
  %206 = add i64 %4, 20
  %207 = inttoptr i64 %206 to i32*
  %208 = load i32, i32* %207, align 4
  %209 = mul i32 %narrow39, 65536
  %210 = and i32 %209, 16711680
  %211 = or i32 %203, %210
  %212 = and i32 %102, %63
  %213 = and i32 %147, %102
  %214 = and i32 %205, 65280
  %215 = or i32 %211, %214
  %216 = add i32 %215, %212
  %217 = mul i32 %215, 4
  %218 = udiv i32 %narrow35, 64
  %219 = urem i32 %218, 4
  %220 = or i32 %217, %219
  %221 = udiv i32 %215, 256
  %222 = mul i32 %narrow33, 16777216
  %223 = or i32 %221, %222
  %224 = add i32 %216, %220
  %225 = udiv i32 %215, 16384
  %226 = mul i32 %215, 262144
  %227 = or i32 %225, %226
  %228 = mul i32 %215, 1024
  %229 = udiv i32 %211, 4194304
  %230 = or i32 %228, %229
  %231 = add i32 %224, %230
  %232 = add i32 %231, %227
  %233 = add i32 %232, %223
  %234 = add i32 %189, %147
  %235 = add i32 %234, %208
  %236 = add i32 %235, %233
  %237 = udiv i32 %236, 256
  %238 = mul i32 %237, 2
  %narrow40 = add nuw nsw i32 %237, 7
  %narrow41 = add nuw nsw i32 %narrow40, %238
  %239 = mul i32 %236, 2
  %240 = and i32 %239, 254
  %narrow42 = add i32 %236, 7
  %narrow43 = add i32 %narrow42, %240
  %241 = udiv i32 %236, 65536
  %242 = udiv i32 %236, 16777216
  %243 = urem i32 %241, 256
  %244 = mul i32 %242, 2
  %narrow44 = add nuw nsw i32 %242, 7
  %narrow45 = add nuw nsw i32 %narrow44, %244
  %245 = mul i32 %narrow41, 256
  %246 = mul i32 %narrow45, 16777216
  %247 = urem i32 %narrow43, 256
  %248 = or i32 %246, %247
  %249 = mul i32 %243, 2
  %narrow46 = add nuw nsw i32 %243, 7
  %narrow47 = add nuw nsw i32 %narrow46, %249
  %250 = add i64 %4, 24
  %251 = inttoptr i64 %250 to i32*
  %252 = load i32, i32* %251, align 4
  %253 = mul i32 %narrow47, 65536
  %254 = and i32 %253, 16711680
  %255 = or i32 %248, %254
  %256 = and i32 %245, 65280
  %257 = or i32 %255, %256
  %258 = add i32 %257, %213
  %259 = mul i32 %257, 4
  %260 = udiv i32 %narrow45, 64
  %261 = urem i32 %260, 4
  %262 = or i32 %259, %261
  %263 = udiv i32 %257, 256
  %264 = mul i32 %narrow43, 16777216
  %265 = or i32 %263, %264
  %266 = add i32 %258, %262
  %267 = udiv i32 %257, 16384
  %268 = mul i32 %257, 262144
  %269 = or i32 %267, %268
  %270 = mul i32 %257, 1024
  %271 = udiv i32 %255, 4194304
  %272 = or i32 %270, %271
  %273 = add i32 %266, %272
  %274 = add i32 %273, %269
  %275 = and i32 %189, %147
  %276 = add i32 %274, %265
  %277 = add i32 %233, %189
  %278 = add i32 %277, %252
  %279 = add i32 %278, %276
  %280 = udiv i32 %279, 256
  %281 = mul i32 %280, 2
  %narrow48 = add nuw nsw i32 %280, 7
  %narrow49 = add nuw nsw i32 %narrow48, %281
  %282 = mul i32 %279, 2
  %283 = and i32 %282, 254
  %narrow50 = add i32 %279, 7
  %narrow51 = add i32 %narrow50, %283
  %284 = udiv i32 %279, 65536
  %285 = udiv i32 %279, 16777216
  %286 = urem i32 %284, 256
  %287 = mul i32 %285, 2
  %narrow52 = add nuw nsw i32 %285, 7
  %narrow53 = add nuw nsw i32 %narrow52, %287
  %288 = mul i32 %narrow49, 256
  %289 = mul i32 %narrow53, 16777216
  %290 = urem i32 %narrow51, 256
  %291 = or i32 %289, %290
  %292 = mul i32 %286, 2
  %narrow54 = add nuw nsw i32 %286, 7
  %narrow55 = add nuw nsw i32 %narrow54, %292
  %293 = mul i32 %narrow55, 65536
  %294 = and i32 %293, 16711680
  %295 = or i32 %291, %294
  %296 = and i32 %288, 65280
  %297 = or i32 %295, %296
  %298 = add i32 %297, %275
  %299 = mul i32 %297, 4
  %300 = udiv i32 %narrow53, 64
  %301 = urem i32 %300, 4
  %302 = or i32 %299, %301
  %303 = udiv i32 %297, 256
  %304 = mul i32 %narrow51, 16777216
  %305 = or i32 %303, %304
  %306 = add i32 %298, %302
  %307 = udiv i32 %297, 16384
  %308 = mul i32 %297, 262144
  %309 = or i32 %307, %308
  %310 = mul i32 %297, 1024
  %311 = udiv i32 %295, 4194304
  %312 = or i32 %310, %311
  %313 = add i32 %306, %312
  %314 = add i32 %313, %309
  %315 = add i32 %314, %305
  %316 = add i64 %4, 28
  %317 = inttoptr i64 %316 to i32*
  %318 = load i32, i32* %317, align 4
  %319 = add i32 %276, %233
  %320 = add i32 %319, %318
  %321 = add i32 %320, %315
  %322 = udiv i32 %321, 256
  %323 = udiv i32 %321, 65536
  %324 = udiv i32 %321, 16777216
  %325 = mul i32 %321, 2
  %326 = and i32 %325, 254
  %narrow56 = add i32 %321, 7
  %narrow57 = add i32 %narrow56, %326
  %327 = mul i32 %322, 2
  %narrow58 = add nuw nsw i32 %322, 7
  %narrow59 = add nuw nsw i32 %narrow58, %327
  %328 = urem i32 %323, 256
  %329 = mul i32 %324, 2
  %narrow60 = add nuw nsw i32 %324, 7
  %narrow61 = add nuw nsw i32 %narrow60, %329
  %330 = mul i32 %328, 2
  %narrow62 = add nuw nsw i32 %328, 7
  %narrow63 = add nuw nsw i32 %narrow62, %330
  %331 = mul i32 %narrow61, 16777216
  %332 = mul i32 %narrow59, 256
  %333 = urem i32 %narrow57, 256
  %334 = or i32 %331, %333
  %335 = mul i32 %narrow63, 65536
  %336 = and i32 %233, %189
  %337 = add i64 %4, 32
  %338 = inttoptr i64 %337 to i32*
  %339 = load i32, i32* %338, align 4
  %340 = and i32 %335, 16711680
  %341 = and i32 %276, %233
  %342 = or i32 %334, %340
  %343 = and i32 %332, 65280
  %344 = or i32 %342, %343
  %345 = add i32 %344, %336
  %346 = mul i32 %344, 4
  %347 = udiv i32 %narrow61, 64
  %348 = urem i32 %347, 4
  %349 = or i32 %346, %348
  %350 = udiv i32 %344, 256
  %351 = mul i32 %narrow57, 16777216
  %352 = or i32 %350, %351
  %353 = add i32 %345, %349
  %354 = udiv i32 %344, 16384
  %355 = mul i32 %344, 262144
  %356 = or i32 %354, %355
  %357 = mul i32 %344, 1024
  %358 = udiv i32 %342, 4194304
  %359 = or i32 %357, %358
  %360 = add i32 %353, %359
  %361 = add i32 %360, %356
  %362 = add i32 %361, %352
  %363 = add i32 %315, %276
  %364 = add i32 %363, %339
  %365 = add i32 %364, %362
  %366 = udiv i32 %365, 256
  %367 = udiv i32 %365, 65536
  %368 = udiv i32 %365, 16777216
  %369 = mul i32 %365, 2
  %370 = and i32 %369, 254
  %narrow64 = add i32 %365, 7
  %narrow65 = add i32 %narrow64, %370
  %371 = urem i32 %367, 256
  %372 = mul i32 %368, 2
  %narrow66 = add nuw nsw i32 %368, 7
  %narrow67 = add nuw nsw i32 %narrow66, %372
  %373 = mul i32 %366, 2
  %narrow68 = add nuw nsw i32 %366, 7
  %narrow69 = add nuw nsw i32 %narrow68, %373
  %374 = mul i32 %narrow67, 16777216
  %375 = urem i32 %narrow65, 256
  %376 = or i32 %374, %375
  %377 = mul i32 %371, 2
  %narrow70 = add nuw nsw i32 %371, 7
  %narrow71 = add nuw nsw i32 %narrow70, %377
  %378 = mul i32 %narrow69, 256
  %379 = add i64 %4, 36
  %380 = inttoptr i64 %379 to i32*
  %381 = load i32, i32* %380, align 4
  %382 = mul i32 %narrow71, 65536
  %383 = and i32 %382, 16711680
  %384 = or i32 %376, %383
  %385 = and i32 %378, 65280
  %386 = or i32 %384, %385
  %387 = add i32 %386, %341
  %388 = mul i32 %386, 4
  %389 = udiv i32 %narrow67, 64
  %390 = urem i32 %389, 4
  %391 = or i32 %388, %390
  %392 = udiv i32 %386, 256
  %393 = mul i32 %narrow65, 16777216
  %394 = or i32 %392, %393
  %395 = add i32 %387, %391
  %396 = mul i32 %386, 1024
  %397 = udiv i32 %384, 4194304
  %398 = or i32 %396, %397
  %399 = add i32 %395, %398
  %400 = udiv i32 %386, 16384
  %401 = mul i32 %386, 262144
  %402 = or i32 %400, %401
  %403 = and i32 %315, %276
  %404 = add i32 %399, %402
  %405 = add i32 %404, %394
  %406 = add i32 %362, %315
  %407 = add i32 %406, %381
  %408 = add i32 %407, %405
  %409 = udiv i32 %408, 256
  %410 = udiv i32 %408, 65536
  %411 = udiv i32 %408, 16777216
  %412 = mul i32 %408, 2
  %413 = and i32 %412, 254
  %narrow72 = add i32 %408, 7
  %narrow73 = add i32 %narrow72, %413
  %414 = urem i32 %410, 256
  %415 = mul i32 %411, 2
  %narrow74 = add nuw nsw i32 %411, 7
  %narrow75 = add nuw nsw i32 %narrow74, %415
  %416 = mul i32 %409, 2
  %narrow76 = add nuw nsw i32 %409, 7
  %narrow77 = add nuw nsw i32 %narrow76, %416
  %417 = mul i32 %narrow75, 16777216
  %418 = urem i32 %narrow73, 256
  %419 = or i32 %417, %418
  %420 = mul i32 %414, 2
  %narrow78 = add nuw nsw i32 %414, 7
  %narrow79 = add nuw nsw i32 %narrow78, %420
  %421 = mul i32 %narrow77, 256
  %422 = add i64 %4, 40
  %423 = inttoptr i64 %422 to i32*
  %424 = load i32, i32* %423, align 4
  %425 = mul i32 %narrow79, 65536
  %426 = and i32 %425, 16711680
  %427 = or i32 %419, %426
  %428 = and i32 %421, 65280
  %429 = or i32 %427, %428
  %430 = add i32 %429, %403
  %431 = mul i32 %429, 4
  %432 = udiv i32 %narrow75, 64
  %433 = urem i32 %432, 4
  %434 = or i32 %431, %433
  %435 = udiv i32 %429, 256
  %436 = mul i32 %narrow73, 16777216
  %437 = or i32 %435, %436
  %438 = add i32 %430, %434
  %439 = udiv i32 %429, 16384
  %440 = mul i32 %429, 262144
  %441 = or i32 %439, %440
  %442 = mul i32 %429, 1024
  %443 = udiv i32 %427, 4194304
  %444 = or i32 %442, %443
  %445 = add i32 %438, %444
  %446 = add i32 %445, %441
  %447 = add i32 %446, %437
  %448 = add i32 %405, %362
  %449 = add i32 %448, %424
  %450 = add i32 %449, %447
  %451 = udiv i32 %450, 256
  %452 = mul i32 %451, 2
  %narrow80 = add nuw nsw i32 %451, 7
  %narrow81 = add nuw nsw i32 %narrow80, %452
  %453 = mul i32 %450, 2
  %454 = and i32 %453, 254
  %narrow82 = add i32 %450, 7
  %narrow83 = add i32 %narrow82, %454
  %455 = udiv i32 %450, 16777216
  %456 = mul i32 %455, 2
  %narrow84 = add nuw nsw i32 %455, 7
  %narrow85 = add nuw nsw i32 %narrow84, %456
  %457 = mul i32 %narrow81, 256
  %458 = mul i32 %narrow85, 16777216
  %459 = urem i32 %narrow83, 256
  %460 = or i32 %458, %459
  %461 = udiv i32 %450, 65536
  %462 = and i32 %362, %315
  %463 = and i32 %405, %362
  %464 = urem i32 %461, 256
  %465 = mul i32 %464, 2
  %narrow86 = add nuw nsw i32 %464, 7
  %narrow87 = add nuw nsw i32 %narrow86, %465
  %466 = add i64 %4, 44
  %467 = inttoptr i64 %466 to i32*
  %468 = load i32, i32* %467, align 4
  %469 = mul i32 %narrow87, 65536
  %470 = and i32 %469, 16711680
  %471 = or i32 %460, %470
  %472 = and i32 %457, 65280
  %473 = or i32 %471, %472
  %474 = add i32 %473, %462
  %475 = mul i32 %473, 4
  %476 = udiv i32 %narrow85, 64
  %477 = urem i32 %476, 4
  %478 = or i32 %475, %477
  %479 = udiv i32 %473, 256
  %480 = mul i32 %narrow83, 16777216
  %481 = or i32 %479, %480
  %482 = add i32 %474, %478
  %483 = udiv i32 %473, 16384
  %484 = mul i32 %473, 262144
  %485 = or i32 %483, %484
  %486 = mul i32 %473, 1024
  %487 = udiv i32 %471, 4194304
  %488 = or i32 %486, %487
  %489 = add i32 %482, %488
  %490 = add i32 %489, %485
  %491 = add i32 %490, %481
  %492 = add i32 %447, %405
  %493 = add i32 %492, %468
  %494 = add i32 %493, %491
  %495 = udiv i32 %494, 256
  %496 = mul i32 %495, 2
  %narrow88 = add nuw nsw i32 %495, 7
  %narrow89 = add nuw nsw i32 %narrow88, %496
  %497 = mul i32 %494, 2
  %498 = and i32 %497, 254
  %narrow90 = add i32 %494, 7
  %narrow91 = add i32 %narrow90, %498
  %499 = udiv i32 %494, 65536
  %500 = udiv i32 %494, 16777216
  %501 = urem i32 %499, 256
  %502 = mul i32 %500, 2
  %narrow92 = add nuw nsw i32 %500, 7
  %narrow93 = add nuw nsw i32 %narrow92, %502
  %503 = mul i32 %narrow89, 256
  %504 = mul i32 %narrow93, 16777216
  %505 = urem i32 %narrow91, 256
  %506 = or i32 %504, %505
  %507 = mul i32 %501, 2
  %narrow94 = add nuw nsw i32 %501, 7
  %narrow95 = add nuw nsw i32 %narrow94, %507
  %508 = mul i32 %narrow95, 65536
  %509 = and i32 %508, 16711680
  %510 = or i32 %506, %509
  %511 = and i32 %503, 65280
  %512 = or i32 %510, %511
  %513 = add i32 %512, %463
  %514 = mul i32 %512, 4
  %515 = udiv i32 %narrow93, 64
  %516 = urem i32 %515, 4
  %517 = or i32 %514, %516
  %518 = udiv i32 %512, 256
  %519 = mul i32 %narrow91, 16777216
  %520 = or i32 %518, %519
  %521 = add i32 %513, %517
  %522 = udiv i32 %512, 16384
  %523 = mul i32 %512, 262144
  %524 = or i32 %522, %523
  %525 = and i32 %447, %405
  %526 = mul i32 %512, 1024
  %527 = udiv i32 %510, 4194304
  %528 = or i32 %526, %527
  %529 = add i32 %521, %528
  %530 = add i32 %529, %524
  %531 = add i32 %530, %520
  %532 = add i64 %4, 48
  %533 = inttoptr i64 %532 to i32*
  %534 = load i32, i32* %533, align 4
  %535 = add i32 %491, %447
  %536 = add i32 %535, %534
  %537 = add i32 %536, %531
  %538 = udiv i32 %537, 256
  %539 = udiv i32 %537, 65536
  %540 = udiv i32 %537, 16777216
  %541 = mul i32 %537, 2
  %542 = and i32 %541, 254
  %narrow96 = add i32 %537, 7
  %narrow97 = add i32 %narrow96, %542
  %543 = mul i32 %538, 2
  %narrow98 = add nuw nsw i32 %538, 7
  %narrow99 = add nuw nsw i32 %narrow98, %543
  %544 = urem i32 %539, 256
  %545 = mul i32 %540, 2
  %narrow100 = add nuw nsw i32 %540, 7
  %narrow101 = add nuw nsw i32 %narrow100, %545
  %546 = mul i32 %544, 2
  %narrow102 = add nuw nsw i32 %544, 7
  %narrow103 = add nuw nsw i32 %narrow102, %546
  %547 = mul i32 %narrow101, 16777216
  %548 = mul i32 %narrow103, 65536
  %549 = mul i32 %narrow99, 256
  %550 = urem i32 %narrow97, 256
  %551 = or i32 %547, %550
  %552 = and i32 %548, 16711680
  %553 = add i64 %4, 52
  %554 = inttoptr i64 %553 to i32*
  %555 = load i32, i32* %554, align 4
  %556 = or i32 %551, %552
  %557 = and i32 %549, 65280
  %558 = or i32 %556, %557
  %559 = add i32 %558, %525
  %560 = mul i32 %558, 4
  %561 = udiv i32 %narrow101, 64
  %562 = urem i32 %561, 4
  %563 = or i32 %560, %562
  %564 = udiv i32 %558, 256
  %565 = mul i32 %narrow97, 16777216
  %566 = or i32 %564, %565
  %567 = add i32 %559, %563
  %568 = udiv i32 %558, 16384
  %569 = mul i32 %558, 262144
  %570 = or i32 %568, %569
  %571 = mul i32 %558, 1024
  %572 = udiv i32 %556, 4194304
  %573 = or i32 %571, %572
  %574 = add i32 %567, %573
  %575 = add i32 %574, %570
  %576 = add i32 %575, %566
  %577 = add i32 %531, %491
  %578 = add i32 %577, %555
  %579 = add i32 %578, %576
  %580 = udiv i32 %579, 256
  %581 = mul i32 %580, 2
  %narrow104 = add nuw nsw i32 %580, 7
  %narrow105 = add nuw nsw i32 %narrow104, %581
  %582 = mul i32 %579, 2
  %583 = and i32 %582, 254
  %narrow106 = add i32 %579, 7
  %narrow107 = add i32 %narrow106, %583
  %584 = udiv i32 %579, 16777216
  %585 = and i32 %491, %447
  %586 = udiv i32 %579, 65536
  %587 = mul i32 %584, 2
  %narrow108 = add nuw nsw i32 %584, 7
  %narrow109 = add nuw nsw i32 %narrow108, %587
  %588 = mul i32 %narrow105, 256
  %589 = and i32 %531, %491
  %590 = mul i32 %narrow109, 16777216
  %591 = urem i32 %586, 256
  %592 = urem i32 %narrow107, 256
  %593 = or i32 %590, %592
  %594 = mul i32 %591, 2
  %narrow110 = add nuw nsw i32 %591, 7
  %narrow111 = add nuw nsw i32 %narrow110, %594
  %595 = add i64 %4, 56
  %596 = inttoptr i64 %595 to i32*
  %597 = load i32, i32* %596, align 4
  %598 = mul i32 %narrow111, 65536
  %599 = and i32 %598, 16711680
  %600 = or i32 %593, %599
  %601 = and i32 %588, 65280
  %602 = or i32 %600, %601
  %603 = add i32 %602, %585
  %604 = mul i32 %602, 4
  %605 = udiv i32 %narrow109, 64
  %606 = urem i32 %605, 4
  %607 = or i32 %604, %606
  %608 = udiv i32 %602, 256
  %609 = mul i32 %narrow107, 16777216
  %610 = or i32 %608, %609
  %611 = add i32 %603, %607
  %612 = udiv i32 %602, 16384
  %613 = mul i32 %602, 262144
  %614 = or i32 %612, %613
  %615 = mul i32 %602, 1024
  %616 = udiv i32 %600, 4194304
  %617 = or i32 %615, %616
  %618 = add i32 %611, %617
  %619 = add i32 %618, %614
  %620 = add i32 %619, %610
  %621 = add i32 %576, %531
  %622 = add i32 %621, %597
  %623 = add i32 %622, %620
  %624 = udiv i32 %623, 256
  %625 = udiv i32 %623, 65536
  %626 = udiv i32 %623, 16777216
  %627 = mul i32 %623, 2
  %628 = and i32 %627, 254
  %narrow112 = add i32 %623, 7
  %narrow113 = add i32 %narrow112, %628
  %629 = urem i32 %625, 256
  %630 = mul i32 %626, 2
  %narrow114 = add nuw nsw i32 %626, 7
  %narrow115 = add nuw nsw i32 %narrow114, %630
  %631 = mul i32 %624, 2
  %narrow116 = add nuw nsw i32 %624, 7
  %narrow117 = add nuw nsw i32 %narrow116, %631
  %632 = mul i32 %narrow115, 16777216
  %633 = urem i32 %narrow113, 256
  %634 = or i32 %632, %633
  %635 = mul i32 %629, 2
  %narrow118 = add nuw nsw i32 %629, 7
  %narrow119 = add nuw nsw i32 %narrow118, %635
  %636 = mul i32 %narrow117, 256
  %637 = add i64 %4, 60
  %638 = inttoptr i64 %637 to i32*
  %639 = load i32, i32* %638, align 4
  %640 = mul i32 %narrow119, 65536
  %641 = and i32 %640, 16711680
  %642 = or i32 %634, %641
  %643 = and i32 %636, 65280
  %644 = or i32 %642, %643
  %645 = udiv i32 %644, 256
  %646 = mul i32 %narrow113, 16777216
  %647 = or i32 %645, %646
  %648 = add i32 %644, %589
  %649 = mul i32 %644, 4
  %650 = udiv i32 %narrow115, 64
  %651 = urem i32 %650, 4
  %652 = or i32 %649, %651
  %653 = add i32 %648, %652
  %654 = udiv i32 %644, 16384
  %655 = mul i32 %644, 262144
  %656 = or i32 %654, %655
  %657 = mul i32 %644, 1024
  %658 = udiv i32 %642, 4194304
  %659 = or i32 %657, %658
  %660 = and i32 %576, %531
  %661 = add i32 %653, %659
  %662 = add i32 %661, %656
  %663 = add i32 %662, %647
  %664 = add i32 %620, %576
  %665 = add i32 %664, %639
  %666 = add i32 %665, %663
  %667 = udiv i32 %666, 256
  %668 = mul i32 %667, 2
  %narrow120 = add nuw nsw i32 %667, 7
  %narrow121 = add nuw nsw i32 %narrow120, %668
  %669 = mul i32 %666, 2
  %670 = and i32 %669, 254
  %narrow122 = add i32 %666, 7
  %narrow123 = add i32 %narrow122, %670
  %671 = udiv i32 %666, 65536
  %672 = udiv i32 %666, 16777216
  %673 = urem i32 %671, 256
  %674 = mul i32 %672, 2
  %narrow124 = add nuw nsw i32 %672, 7
  %narrow125 = add nuw nsw i32 %narrow124, %674
  %675 = mul i32 %narrow121, 256
  %676 = mul i32 %narrow125, 16777216
  %677 = urem i32 %narrow123, 256
  %678 = or i32 %676, %677
  %679 = mul i32 %673, 2
  %narrow126 = add nuw nsw i32 %673, 7
  %narrow127 = add nuw nsw i32 %narrow126, %679
  %680 = add i64 %4, 64
  %681 = inttoptr i64 %680 to i32*
  %682 = load i32, i32* %681, align 4
  %683 = mul i32 %narrow127, 65536
  %684 = and i32 %683, 16711680
  %685 = or i32 %678, %684
  %686 = and i32 %675, 65280
  %687 = or i32 %685, %686
  %688 = add i32 %687, %660
  %689 = mul i32 %687, 4
  %690 = udiv i32 %narrow125, 64
  %691 = urem i32 %690, 4
  %692 = or i32 %689, %691
  %693 = udiv i32 %687, 256
  %694 = mul i32 %narrow123, 16777216
  %695 = or i32 %693, %694
  %696 = add i32 %688, %692
  %697 = udiv i32 %687, 16384
  %698 = mul i32 %687, 262144
  %699 = or i32 %697, %698
  %700 = mul i32 %687, 1024
  %701 = udiv i32 %685, 4194304
  %702 = or i32 %700, %701
  %703 = add i32 %696, %702
  %704 = add i32 %703, %699
  %705 = add i32 %704, %695
  %706 = add i32 %663, %620
  %707 = add i32 %706, %682
  %708 = add i32 %707, %705
  %709 = and i32 %620, %576
  %710 = udiv i32 %708, 256
  %711 = mul i32 %710, 2
  %narrow128 = add nuw nsw i32 %710, 7
  %narrow129 = add nuw nsw i32 %narrow128, %711
  %712 = mul i32 %708, 2
  %713 = and i32 %712, 254
  %narrow130 = add i32 %708, 7
  %narrow131 = add i32 %narrow130, %713
  %714 = udiv i32 %708, 65536
  %715 = udiv i32 %708, 16777216
  %716 = urem i32 %714, 256
  %717 = mul i32 %715, 2
  %narrow132 = add nuw nsw i32 %715, 7
  %narrow133 = add nuw nsw i32 %narrow132, %717
  %718 = mul i32 %narrow129, 256
  %719 = mul i32 %narrow133, 16777216
  %720 = urem i32 %narrow131, 256
  %721 = or i32 %719, %720
  %722 = mul i32 %716, 2
  %narrow134 = add nuw nsw i32 %716, 7
  %narrow135 = add nuw nsw i32 %narrow134, %722
  %723 = mul i32 %narrow135, 65536
  %724 = and i32 %723, 16711680
  %725 = or i32 %721, %724
  %726 = and i32 %718, 65280
  %727 = or i32 %725, %726
  %728 = add i32 %727, %709
  %729 = mul i32 %727, 4
  %730 = udiv i32 %narrow133, 64
  %731 = urem i32 %730, 4
  %732 = or i32 %729, %731
  %733 = udiv i32 %727, 256
  %734 = mul i32 %narrow131, 16777216
  %735 = or i32 %733, %734
  %736 = add i32 %728, %732
  %737 = udiv i32 %727, 16384
  %738 = mul i32 %727, 262144
  %739 = or i32 %737, %738
  %740 = mul i32 %727, 1024
  %741 = udiv i32 %725, 4194304
  %742 = or i32 %740, %741
  %743 = add i32 %736, %742
  %744 = add i32 %743, %739
  %745 = add i32 %744, %735
  %746 = add i64 %4, 68
  %747 = inttoptr i64 %746 to i32*
  %748 = load i32, i32* %747, align 4
  %749 = add i32 %705, %663
  %750 = add i32 %749, %748
  %751 = add i32 %750, %745
  %752 = udiv i32 %751, 256
  %753 = udiv i32 %751, 65536
  %754 = udiv i32 %751, 16777216
  %755 = mul i32 %751, 2
  %756 = and i32 %755, 254
  %narrow136 = add i32 %751, 7
  %narrow137 = add i32 %narrow136, %756
  %757 = mul i32 %752, 2
  %narrow138 = add nuw nsw i32 %752, 7
  %narrow139 = add nuw nsw i32 %narrow138, %757
  %758 = urem i32 %753, 256
  %759 = mul i32 %754, 2
  %narrow140 = add nuw nsw i32 %754, 7
  %narrow141 = add nuw nsw i32 %narrow140, %759
  %760 = mul i32 %758, 2
  %narrow142 = add nuw nsw i32 %758, 7
  %narrow143 = add nuw nsw i32 %narrow142, %760
  %761 = mul i32 %narrow141, 16777216
  %762 = mul i32 %narrow143, 65536
  %763 = mul i32 %narrow139, 256
  %764 = urem i32 %narrow137, 256
  %765 = or i32 %761, %764
  %766 = and i32 %762, 16711680
  %767 = add i64 %4, 72
  %768 = inttoptr i64 %767 to i32*
  %769 = load i32, i32* %768, align 4
  %770 = or i32 %765, %766
  %771 = and i32 %763, 65280
  %772 = or i32 %770, %771
  %773 = udiv i32 %772, 256
  %774 = mul i32 %narrow137, 16777216
  %775 = or i32 %773, %774
  %776 = and i32 %663, %620
  %777 = mul i32 %772, 4
  %778 = udiv i32 %narrow141, 64
  %779 = urem i32 %778, 4
  %780 = or i32 %777, %779
  %781 = add i32 %772, %776
  %782 = and i32 %705, %663
  %783 = add i32 %781, %780
  %784 = udiv i32 %772, 16384
  %785 = mul i32 %772, 262144
  %786 = or i32 %784, %785
  %787 = mul i32 %772, 1024
  %788 = udiv i32 %770, 4194304
  %789 = or i32 %787, %788
  %790 = add i32 %783, %789
  %791 = add i32 %790, %786
  %792 = add i32 %791, %775
  %793 = add i32 %745, %705
  %794 = add i32 %793, %769
  %795 = add i32 %794, %792
  %796 = udiv i32 %795, 256
  %797 = udiv i32 %795, 65536
  %798 = udiv i32 %795, 16777216
  %799 = mul i32 %795, 2
  %800 = and i32 %799, 254
  %narrow144 = add i32 %795, 7
  %narrow145 = add i32 %narrow144, %800
  %801 = urem i32 %797, 256
  %802 = mul i32 %798, 2
  %narrow146 = add nuw nsw i32 %798, 7
  %narrow147 = add nuw nsw i32 %narrow146, %802
  %803 = mul i32 %796, 2
  %narrow148 = add nuw nsw i32 %796, 7
  %narrow149 = add nuw nsw i32 %narrow148, %803
  %804 = mul i32 %narrow147, 16777216
  %805 = urem i32 %narrow145, 256
  %806 = or i32 %804, %805
  %807 = mul i32 %801, 2
  %narrow150 = add nuw nsw i32 %801, 7
  %narrow151 = add nuw nsw i32 %narrow150, %807
  %808 = mul i32 %narrow149, 256
  %809 = add i64 %4, 76
  %810 = inttoptr i64 %809 to i32*
  %811 = load i32, i32* %810, align 4
  %812 = mul i32 %narrow151, 65536
  %813 = and i32 %812, 16711680
  %814 = or i32 %806, %813
  %815 = and i32 %808, 65280
  %816 = or i32 %814, %815
  %817 = add i32 %816, %782
  %818 = mul i32 %816, 4
  %819 = udiv i32 %narrow147, 64
  %820 = urem i32 %819, 4
  %821 = or i32 %818, %820
  %822 = udiv i32 %816, 256
  %823 = mul i32 %narrow145, 16777216
  %824 = or i32 %822, %823
  %825 = add i32 %817, %821
  %826 = udiv i32 %816, 16384
  %827 = mul i32 %816, 262144
  %828 = or i32 %826, %827
  %829 = mul i32 %816, 1024
  %830 = udiv i32 %814, 4194304
  %831 = or i32 %829, %830
  %832 = add i32 %825, %831
  %833 = add i32 %832, %828
  %834 = add i32 %833, %824
  %835 = and i32 %745, %705
  %836 = add i32 %792, %745
  %837 = add i32 %836, %811
  %838 = add i32 %837, %834
  %839 = udiv i32 %838, 256
  %840 = udiv i32 %838, 65536
  %841 = udiv i32 %838, 16777216
  %842 = mul i32 %838, 2
  %843 = and i32 %842, 254
  %narrow152 = add i32 %838, 7
  %narrow153 = add i32 %narrow152, %843
  %844 = urem i32 %840, 256
  %845 = mul i32 %841, 2
  %narrow154 = add nuw nsw i32 %841, 7
  %narrow155 = add nuw nsw i32 %narrow154, %845
  %846 = mul i32 %839, 2
  %narrow156 = add nuw nsw i32 %839, 7
  %narrow157 = add nuw nsw i32 %narrow156, %846
  %847 = mul i32 %narrow155, 16777216
  %848 = urem i32 %narrow153, 256
  %849 = or i32 %847, %848
  %850 = mul i32 %844, 2
  %narrow158 = add nuw nsw i32 %844, 7
  %narrow159 = add nuw nsw i32 %narrow158, %850
  %851 = mul i32 %narrow157, 256
  %852 = add i64 %4, 80
  %853 = inttoptr i64 %852 to i32*
  %854 = load i32, i32* %853, align 4
  %855 = mul i32 %narrow159, 65536
  %856 = and i32 %855, 16711680
  %857 = or i32 %849, %856
  %858 = and i32 %851, 65280
  %859 = or i32 %857, %858
  %860 = add i32 %859, %835
  %861 = mul i32 %859, 4
  %862 = udiv i32 %narrow155, 64
  %863 = urem i32 %862, 4
  %864 = or i32 %861, %863
  %865 = udiv i32 %859, 256
  %866 = mul i32 %narrow153, 16777216
  %867 = or i32 %865, %866
  %868 = add i32 %860, %864
  %869 = udiv i32 %859, 16384
  %870 = mul i32 %859, 262144
  %871 = or i32 %869, %870
  %872 = mul i32 %859, 1024
  %873 = udiv i32 %857, 4194304
  %874 = or i32 %872, %873
  %875 = add i32 %868, %874
  %876 = add i32 %875, %871
  %877 = add i32 %876, %867
  %878 = add i32 %834, %792
  %879 = add i32 %878, %854
  %880 = add i32 %879, %877
  %881 = udiv i32 %880, 256
  %882 = mul i32 %881, 2
  %narrow160 = add nuw nsw i32 %881, 7
  %narrow161 = add nuw nsw i32 %narrow160, %882
  %883 = mul i32 %880, 2
  %884 = and i32 %883, 254
  %narrow162 = add i32 %880, 7
  %narrow163 = add i32 %narrow162, %884
  %885 = udiv i32 %880, 65536
  %886 = udiv i32 %880, 16777216
  %887 = urem i32 %885, 256
  %888 = mul i32 %886, 2
  %narrow164 = add nuw nsw i32 %886, 7
  %narrow165 = add nuw nsw i32 %narrow164, %888
  %889 = mul i32 %narrow161, 256
  %890 = mul i32 %narrow165, 16777216
  %891 = urem i32 %narrow163, 256
  %892 = or i32 %890, %891
  %893 = mul i32 %887, 2
  %narrow166 = add nuw nsw i32 %887, 7
  %narrow167 = add nuw nsw i32 %narrow166, %893
  %894 = add i64 %4, 84
  %895 = inttoptr i64 %894 to i32*
  %896 = load i32, i32* %895, align 4
  %897 = mul i32 %narrow167, 65536
  %898 = and i32 %897, 16711680
  %899 = or i32 %892, %898
  %900 = and i32 %792, %745
  %901 = and i32 %834, %792
  %902 = and i32 %889, 65280
  %903 = or i32 %899, %902
  %904 = add i32 %903, %900
  %905 = mul i32 %903, 4
  %906 = udiv i32 %narrow165, 64
  %907 = urem i32 %906, 4
  %908 = or i32 %905, %907
  %909 = udiv i32 %903, 256
  %910 = mul i32 %narrow163, 16777216
  %911 = or i32 %909, %910
  %912 = add i32 %904, %908
  %913 = udiv i32 %903, 16384
  %914 = mul i32 %903, 262144
  %915 = or i32 %913, %914
  %916 = mul i32 %903, 1024
  %917 = udiv i32 %899, 4194304
  %918 = or i32 %916, %917
  %919 = add i32 %912, %918
  %920 = add i32 %919, %915
  %921 = add i32 %920, %911
  %922 = add i32 %877, %834
  %923 = add i32 %922, %896
  %924 = add i32 %923, %921
  %925 = udiv i32 %924, 256
  %926 = mul i32 %925, 2
  %narrow168 = add nuw nsw i32 %925, 7
  %narrow169 = add nuw nsw i32 %narrow168, %926
  %927 = mul i32 %924, 2
  %928 = and i32 %927, 254
  %narrow170 = add i32 %924, 7
  %narrow171 = add i32 %narrow170, %928
  %929 = udiv i32 %924, 65536
  %930 = udiv i32 %924, 16777216
  %931 = urem i32 %929, 256
  %932 = mul i32 %930, 2
  %narrow172 = add nuw nsw i32 %930, 7
  %narrow173 = add nuw nsw i32 %narrow172, %932
  %933 = mul i32 %narrow169, 256
  %934 = mul i32 %narrow173, 16777216
  %935 = urem i32 %narrow171, 256
  %936 = or i32 %934, %935
  %937 = mul i32 %931, 2
  %narrow174 = add nuw nsw i32 %931, 7
  %narrow175 = add nuw nsw i32 %narrow174, %937
  %938 = mul i32 %narrow175, 65536
  %939 = and i32 %938, 16711680
  %940 = or i32 %936, %939
  %941 = and i32 %933, 65280
  %942 = or i32 %940, %941
  %943 = add i32 %942, %901
  %944 = mul i32 %942, 4
  %945 = udiv i32 %narrow173, 64
  %946 = urem i32 %945, 4
  %947 = or i32 %944, %946
  %948 = udiv i32 %942, 256
  %949 = mul i32 %narrow171, 16777216
  %950 = or i32 %948, %949
  %951 = add i32 %943, %947
  %952 = udiv i32 %942, 16384
  %953 = mul i32 %942, 262144
  %954 = or i32 %952, %953
  %955 = mul i32 %942, 1024
  %956 = udiv i32 %940, 4194304
  %957 = or i32 %955, %956
  %958 = add i32 %951, %957
  %959 = add i32 %958, %954
  %960 = and i32 %877, %834
  %961 = add i32 %959, %950
  %962 = add i64 %4, 88
  %963 = inttoptr i64 %962 to i32*
  %964 = load i32, i32* %963, align 4
  %965 = add i32 %921, %877
  %966 = add i32 %965, %964
  %967 = add i32 %966, %961
  %968 = udiv i32 %967, 256
  %969 = udiv i32 %967, 65536
  %970 = udiv i32 %967, 16777216
  %971 = mul i32 %967, 2
  %972 = and i32 %971, 254
  %narrow176 = add i32 %967, 7
  %narrow177 = add i32 %narrow176, %972
  %973 = mul i32 %968, 2
  %narrow178 = add nuw nsw i32 %968, 7
  %narrow179 = add nuw nsw i32 %narrow178, %973
  %974 = urem i32 %969, 256
  %975 = mul i32 %970, 2
  %narrow180 = add nuw nsw i32 %970, 7
  %narrow181 = add nuw nsw i32 %narrow180, %975
  %976 = mul i32 %974, 2
  %narrow182 = add nuw nsw i32 %974, 7
  %narrow183 = add nuw nsw i32 %narrow182, %976
  %977 = mul i32 %narrow181, 16777216
  %978 = mul i32 %narrow183, 65536
  %979 = mul i32 %narrow179, 256
  %980 = urem i32 %narrow177, 256
  %981 = or i32 %977, %980
  %982 = and i32 %978, 16711680
  %983 = add i64 %4, 92
  %984 = inttoptr i64 %983 to i32*
  %985 = load i32, i32* %984, align 4
  %986 = or i32 %981, %982
  %987 = and i32 %979, 65280
  %988 = or i32 %986, %987
  %989 = add i32 %988, %960
  %990 = mul i32 %988, 4
  %991 = udiv i32 %narrow181, 64
  %992 = urem i32 %991, 4
  %993 = or i32 %990, %992
  %994 = udiv i32 %988, 256
  %995 = mul i32 %narrow177, 16777216
  %996 = or i32 %994, %995
  %997 = add i32 %989, %993
  %998 = udiv i32 %988, 16384
  %999 = mul i32 %988, 262144
  %1000 = or i32 %998, %999
  %1001 = mul i32 %988, 1024
  %1002 = udiv i32 %986, 4194304
  %1003 = or i32 %1001, %1002
  %1004 = add i32 %997, %1003
  %1005 = add i32 %1004, %1000
  %1006 = add i32 %1005, %996
  %1007 = add i32 %961, %921
  %1008 = add i32 %1007, %985
  %1009 = add i32 %1008, %1006
  %1010 = udiv i32 %1009, 256
  %1011 = udiv i32 %1009, 65536
  %1012 = udiv i32 %1009, 16777216
  %1013 = mul i32 %1009, 2
  %1014 = and i32 %1013, 254
  %narrow184 = add i32 %1009, 7
  %narrow185 = add i32 %narrow184, %1014
  %1015 = urem i32 %1011, 256
  %1016 = mul i32 %1012, 2
  %narrow186 = add nuw nsw i32 %1012, 7
  %narrow187 = add nuw nsw i32 %narrow186, %1016
  %1017 = mul i32 %1010, 2
  %narrow188 = add nuw nsw i32 %1010, 7
  %narrow189 = add nuw nsw i32 %narrow188, %1017
  %1018 = mul i32 %narrow187, 16777216
  %1019 = urem i32 %narrow185, 256
  %1020 = or i32 %1018, %1019
  %1021 = mul i32 %1015, 2
  %narrow190 = add nuw nsw i32 %1015, 7
  %narrow191 = add nuw nsw i32 %narrow190, %1021
  %1022 = mul i32 %narrow189, 256
  %1023 = add i64 %4, 96
  %1024 = inttoptr i64 %1023 to i32*
  %1025 = load i32, i32* %1024, align 4
  %1026 = mul i32 %narrow191, 65536
  %1027 = and i32 %921, %877
  %1028 = and i32 %961, %921
  %1029 = and i32 %1026, 16711680
  %1030 = or i32 %1020, %1029
  %1031 = and i32 %1022, 65280
  %1032 = or i32 %1030, %1031
  %1033 = add i32 %1032, %1027
  %1034 = mul i32 %1032, 4
  %1035 = udiv i32 %narrow187, 64
  %1036 = urem i32 %1035, 4
  %1037 = or i32 %1034, %1036
  %1038 = udiv i32 %1032, 256
  %1039 = mul i32 %narrow185, 16777216
  %1040 = or i32 %1038, %1039
  %1041 = add i32 %1033, %1037
  %1042 = udiv i32 %1032, 16384
  %1043 = mul i32 %1032, 262144
  %1044 = or i32 %1042, %1043
  %1045 = mul i32 %1032, 1024
  %1046 = udiv i32 %1030, 4194304
  %1047 = or i32 %1045, %1046
  %1048 = add i32 %1041, %1047
  %1049 = add i32 %1048, %1044
  %1050 = add i32 %1049, %1040
  %1051 = add i32 %1006, %961
  %1052 = add i32 %1051, %1025
  %1053 = add i32 %1052, %1050
  %1054 = udiv i32 %1053, 256
  %1055 = udiv i32 %1053, 65536
  %1056 = udiv i32 %1053, 16777216
  %1057 = mul i32 %1053, 2
  %1058 = and i32 %1057, 254
  %narrow192 = add i32 %1053, 7
  %narrow193 = add i32 %narrow192, %1058
  %1059 = urem i32 %1055, 256
  %1060 = mul i32 %1056, 2
  %narrow194 = add nuw nsw i32 %1056, 7
  %narrow195 = add nuw nsw i32 %narrow194, %1060
  %1061 = mul i32 %1054, 2
  %narrow196 = add nuw nsw i32 %1054, 7
  %narrow197 = add nuw nsw i32 %narrow196, %1061
  %1062 = mul i32 %narrow195, 16777216
  %1063 = urem i32 %narrow193, 256
  %1064 = or i32 %1062, %1063
  %1065 = mul i32 %1059, 2
  %narrow198 = add nuw nsw i32 %1059, 7
  %narrow199 = add nuw nsw i32 %narrow198, %1065
  %1066 = mul i32 %narrow197, 256
  %1067 = add i64 %4, 100
  %1068 = inttoptr i64 %1067 to i32*
  %1069 = load i32, i32* %1068, align 4
  %1070 = mul i32 %narrow199, 65536
  %1071 = and i32 %1070, 16711680
  %1072 = or i32 %1064, %1071
  %1073 = and i32 %1066, 65280
  %1074 = or i32 %1072, %1073
  %1075 = add i32 %1074, %1028
  %1076 = mul i32 %1074, 4
  %1077 = udiv i32 %narrow195, 64
  %1078 = urem i32 %1077, 4
  %1079 = or i32 %1076, %1078
  %1080 = udiv i32 %1074, 256
  %1081 = mul i32 %narrow193, 16777216
  %1082 = or i32 %1080, %1081
  %1083 = add i32 %1075, %1079
  %1084 = mul i32 %1074, 1024
  %1085 = udiv i32 %1072, 4194304
  %1086 = or i32 %1084, %1085
  %1087 = add i32 %1083, %1086
  %1088 = udiv i32 %1074, 16384
  %1089 = mul i32 %1074, 262144
  %1090 = or i32 %1088, %1089
  %1091 = and i32 %1006, %961
  %1092 = add i32 %1087, %1090
  %1093 = add i32 %1092, %1082
  %1094 = add i32 %1050, %1006
  %1095 = add i32 %1094, %1069
  %1096 = add i32 %1095, %1093
  %1097 = udiv i32 %1096, 256
  %1098 = mul i32 %1097, 2
  %narrow200 = add nuw nsw i32 %1097, 7
  %narrow201 = add nuw nsw i32 %narrow200, %1098
  %1099 = mul i32 %1096, 2
  %1100 = and i32 %1099, 254
  %narrow202 = add i32 %1096, 7
  %narrow203 = add i32 %narrow202, %1100
  %1101 = udiv i32 %1096, 65536
  %1102 = udiv i32 %1096, 16777216
  %1103 = urem i32 %1101, 256
  %1104 = mul i32 %1102, 2
  %narrow204 = add nuw nsw i32 %1102, 7
  %narrow205 = add nuw nsw i32 %narrow204, %1104
  %1105 = mul i32 %narrow201, 256
  %1106 = mul i32 %narrow205, 16777216
  %1107 = urem i32 %narrow203, 256
  %1108 = or i32 %1106, %1107
  %1109 = mul i32 %1103, 2
  %narrow206 = add nuw nsw i32 %1103, 7
  %narrow207 = add nuw nsw i32 %narrow206, %1109
  %1110 = add i64 %4, 104
  %1111 = inttoptr i64 %1110 to i32*
  %1112 = load i32, i32* %1111, align 4
  %1113 = mul i32 %narrow207, 65536
  %1114 = and i32 %1113, 16711680
  %1115 = or i32 %1108, %1114
  %1116 = and i32 %1105, 65280
  %1117 = or i32 %1115, %1116
  %1118 = add i32 %1117, %1091
  %1119 = mul i32 %1117, 4
  %1120 = udiv i32 %narrow205, 64
  %1121 = urem i32 %1120, 4
  %1122 = or i32 %1119, %1121
  %1123 = udiv i32 %1117, 256
  %1124 = mul i32 %narrow203, 16777216
  %1125 = or i32 %1123, %1124
  %1126 = add i32 %1118, %1122
  %1127 = udiv i32 %1117, 16384
  %1128 = mul i32 %1117, 262144
  %1129 = or i32 %1127, %1128
  %1130 = mul i32 %1117, 1024
  %1131 = udiv i32 %1115, 4194304
  %1132 = or i32 %1130, %1131
  %1133 = add i32 %1126, %1132
  %1134 = add i32 %1133, %1129
  %1135 = add i32 %1134, %1125
  %1136 = add i32 %1093, %1050
  %1137 = add i32 %1136, %1112
  %1138 = add i32 %1137, %1135
  %1139 = udiv i32 %1138, 256
  %1140 = mul i32 %1139, 2
  %narrow208 = add nuw nsw i32 %1139, 7
  %narrow209 = add nuw nsw i32 %narrow208, %1140
  %1141 = mul i32 %1138, 2
  %1142 = and i32 %1141, 254
  %narrow210 = add i32 %1138, 7
  %narrow211 = add i32 %narrow210, %1142
  %1143 = udiv i32 %1138, 16777216
  %1144 = mul i32 %1143, 2
  %narrow212 = add nuw nsw i32 %1143, 7
  %narrow213 = add nuw nsw i32 %narrow212, %1144
  %1145 = mul i32 %narrow209, 256
  %1146 = mul i32 %narrow213, 16777216
  %1147 = urem i32 %narrow211, 256
  %1148 = or i32 %1146, %1147
  %1149 = udiv i32 %1138, 65536
  %1150 = and i32 %1050, %1006
  %1151 = and i32 %1093, %1050
  %1152 = urem i32 %1149, 256
  %1153 = mul i32 %1152, 2
  %narrow214 = add nuw nsw i32 %1152, 7
  %narrow215 = add nuw nsw i32 %narrow214, %1153
  %1154 = mul i32 %narrow215, 65536
  %1155 = and i32 %1154, 16711680
  %1156 = or i32 %1148, %1155
  %1157 = and i32 %1145, 65280
  %1158 = or i32 %1156, %1157
  %1159 = add i32 %1158, %1150
  %1160 = mul i32 %1158, 4
  %1161 = udiv i32 %narrow213, 64
  %1162 = urem i32 %1161, 4
  %1163 = or i32 %1160, %1162
  %1164 = udiv i32 %1158, 256
  %1165 = mul i32 %narrow211, 16777216
  %1166 = or i32 %1164, %1165
  %1167 = add i32 %1159, %1163
  %1168 = udiv i32 %1158, 16384
  %1169 = mul i32 %1158, 262144
  %1170 = or i32 %1168, %1169
  %1171 = mul i32 %1158, 1024
  %1172 = udiv i32 %1156, 4194304
  %1173 = or i32 %1171, %1172
  %1174 = add i32 %1167, %1173
  %1175 = add i32 %1174, %1170
  %1176 = add i32 %1175, %1166
  %1177 = add i64 %4, 108
  %1178 = inttoptr i64 %1177 to i32*
  %1179 = load i32, i32* %1178, align 4
  %1180 = add i32 %1135, %1093
  %1181 = add i32 %1180, %1179
  %1182 = add i32 %1181, %1176
  %1183 = udiv i32 %1182, 256
  %1184 = udiv i32 %1182, 65536
  %1185 = udiv i32 %1182, 16777216
  %1186 = mul i32 %1182, 2
  %1187 = and i32 %1186, 254
  %narrow216 = add i32 %1182, 7
  %narrow217 = add i32 %narrow216, %1187
  %1188 = mul i32 %1183, 2
  %narrow218 = add nuw nsw i32 %1183, 7
  %narrow219 = add nuw nsw i32 %narrow218, %1188
  %1189 = urem i32 %1184, 256
  %1190 = mul i32 %1185, 2
  %narrow220 = add nuw nsw i32 %1185, 7
  %narrow221 = add nuw nsw i32 %narrow220, %1190
  %1191 = mul i32 %1189, 2
  %narrow222 = add nuw nsw i32 %1189, 7
  %narrow223 = add nuw nsw i32 %narrow222, %1191
  %1192 = mul i32 %narrow221, 16777216
  %1193 = mul i32 %narrow223, 65536
  %1194 = mul i32 %narrow219, 256
  %1195 = urem i32 %narrow217, 256
  %1196 = or i32 %1192, %1195
  %1197 = and i32 %1193, 16711680
  %1198 = add i64 %4, 112
  %1199 = inttoptr i64 %1198 to i32*
  %1200 = load i32, i32* %1199, align 4
  %1201 = or i32 %1196, %1197
  %1202 = and i32 %1194, 65280
  %1203 = or i32 %1201, %1202
  %1204 = add i32 %1203, %1151
  %1205 = mul i32 %1203, 4
  %1206 = udiv i32 %narrow221, 64
  %1207 = urem i32 %1206, 4
  %1208 = or i32 %1205, %1207
  %1209 = udiv i32 %1203, 256
  %1210 = mul i32 %narrow217, 16777216
  %1211 = or i32 %1209, %1210
  %1212 = add i32 %1204, %1208
  %1213 = udiv i32 %1203, 16384
  %1214 = mul i32 %1203, 262144
  %1215 = or i32 %1213, %1214
  %1216 = mul i32 %1203, 1024
  %1217 = udiv i32 %1201, 4194304
  %1218 = or i32 %1216, %1217
  %1219 = and i32 %1135, %1093
  %1220 = add i32 %1212, %1218
  %1221 = add i32 %1220, %1215
  %1222 = add i32 %1221, %1211
  %1223 = add i32 %1176, %1135
  %1224 = add i32 %1223, %1200
  %1225 = add i32 %1224, %1222
  %1226 = udiv i32 %1225, 256
  %1227 = udiv i32 %1225, 65536
  %1228 = udiv i32 %1225, 16777216
  %1229 = mul i32 %1225, 2
  %1230 = and i32 %1229, 254
  %narrow224 = add i32 %1225, 7
  %narrow225 = add i32 %narrow224, %1230
  %1231 = urem i32 %1227, 256
  %1232 = mul i32 %1228, 2
  %narrow226 = add nuw nsw i32 %1228, 7
  %narrow227 = add nuw nsw i32 %narrow226, %1232
  %1233 = mul i32 %1226, 2
  %narrow228 = add nuw nsw i32 %1226, 7
  %narrow229 = add nuw nsw i32 %narrow228, %1233
  %1234 = mul i32 %narrow227, 16777216
  %1235 = urem i32 %narrow225, 256
  %1236 = or i32 %1234, %1235
  %1237 = mul i32 %1231, 2
  %narrow230 = add nuw nsw i32 %1231, 7
  %narrow231 = add nuw nsw i32 %narrow230, %1237
  %1238 = mul i32 %narrow229, 256
  %1239 = add i64 %4, 116
  %1240 = inttoptr i64 %1239 to i32*
  %1241 = load i32, i32* %1240, align 4
  %1242 = mul i32 %narrow231, 65536
  %1243 = and i32 %1242, 16711680
  %1244 = or i32 %1236, %1243
  %1245 = and i32 %1238, 65280
  %1246 = or i32 %1244, %1245
  %1247 = add i32 %1246, %1219
  %1248 = mul i32 %1246, 4
  %1249 = udiv i32 %narrow227, 64
  %1250 = urem i32 %1249, 4
  %1251 = or i32 %1248, %1250
  %1252 = udiv i32 %1246, 256
  %1253 = mul i32 %narrow225, 16777216
  %1254 = or i32 %1252, %1253
  %1255 = add i32 %1247, %1251
  %1256 = udiv i32 %1246, 16384
  %1257 = mul i32 %1246, 262144
  %1258 = or i32 %1256, %1257
  %1259 = mul i32 %1246, 1024
  %1260 = udiv i32 %1244, 4194304
  %1261 = or i32 %1259, %1260
  %1262 = add i32 %1255, %1261
  %1263 = add i32 %1262, %1258
  %1264 = add i32 %1263, %1254
  %1265 = add i32 %1222, %1176
  %1266 = add i32 %1265, %1241
  %1267 = add i32 %1266, %1264
  %1268 = udiv i32 %1267, 256
  %1269 = mul i32 %1268, 2
  %narrow232 = add nuw nsw i32 %1268, 7
  %narrow233 = add nuw nsw i32 %narrow232, %1269
  %1270 = mul i32 %1267, 2
  %1271 = and i32 %1270, 254
  %narrow234 = add i32 %1267, 7
  %narrow235 = add i32 %narrow234, %1271
  %1272 = udiv i32 %1267, 16777216
  %1273 = and i32 %1176, %1135
  %1274 = udiv i32 %1267, 65536
  %1275 = mul i32 %1272, 2
  %narrow236 = add nuw nsw i32 %1272, 7
  %narrow237 = add nuw nsw i32 %narrow236, %1275
  %1276 = mul i32 %narrow233, 256
  %1277 = and i32 %1222, %1176
  %1278 = mul i32 %narrow237, 16777216
  %1279 = urem i32 %1274, 256
  %1280 = urem i32 %narrow235, 256
  %1281 = or i32 %1278, %1280
  %1282 = mul i32 %1279, 2
  %narrow238 = add nuw nsw i32 %1279, 7
  %narrow239 = add nuw nsw i32 %narrow238, %1282
  %1283 = mul i32 %narrow239, 65536
  %1284 = and i32 %1283, 16711680
  %1285 = or i32 %1281, %1284
  %1286 = and i32 %1276, 65280
  %1287 = or i32 %1285, %1286
  %1288 = add i32 %1287, %1273
  %1289 = mul i32 %1287, 4
  %1290 = udiv i32 %narrow237, 64
  %1291 = urem i32 %1290, 4
  %1292 = or i32 %1289, %1291
  %1293 = udiv i32 %1287, 256
  %1294 = mul i32 %narrow235, 16777216
  %1295 = or i32 %1293, %1294
  %1296 = add i32 %1288, %1292
  %1297 = udiv i32 %1287, 16384
  %1298 = mul i32 %1287, 262144
  %1299 = or i32 %1297, %1298
  %1300 = mul i32 %1287, 1024
  %1301 = udiv i32 %1285, 4194304
  %1302 = or i32 %1300, %1301
  %1303 = add i32 %1296, %1302
  %1304 = add i32 %1303, %1299
  %1305 = add i32 %1304, %1295
  %1306 = add i64 %4, 120
  %1307 = inttoptr i64 %1306 to i32*
  %1308 = load i32, i32* %1307, align 4
  %1309 = add i32 %1264, %1222
  %1310 = add i32 %1309, %1308
  %1311 = add i32 %1310, %1305
  %1312 = udiv i32 %1311, 65536
  %1313 = udiv i32 %1311, 16777216
  %1314 = urem i32 %1312, 256
  %1315 = mul i32 %1311, 2
  %1316 = and i32 %1315, 254
  %narrow240 = add i32 %1311, 7
  %narrow241 = add i32 %narrow240, %1316
  %1317 = udiv i32 %1311, 256
  %1318 = mul i32 %1313, 2
  %narrow242 = add nuw nsw i32 %1313, 7
  %narrow243 = add nuw nsw i32 %narrow242, %1318
  %1319 = mul i32 %1314, 2
  %narrow244 = add nuw nsw i32 %1314, 7
  %narrow245 = add nuw nsw i32 %narrow244, %1319
  %1320 = mul i32 %1317, 2
  %narrow246 = add nuw nsw i32 %1317, 7
  %narrow247 = add nuw nsw i32 %narrow246, %1320
  %1321 = mul i32 %narrow243, 16777216
  %1322 = mul i32 %narrow245, 65536
  %1323 = add i64 %4, 124
  %1324 = inttoptr i64 %1323 to i32*
  %1325 = load i32, i32* %1324, align 4
  %1326 = urem i32 %narrow241, 256
  %1327 = or i32 %1321, %1326
  %1328 = and i32 %1322, 16711680
  %1329 = or i32 %1327, %1328
  %1330 = mul i32 %narrow247, 256
  %1331 = and i32 %1330, 65280
  %1332 = or i32 %1329, %1331
  %1333 = udiv i32 %1332, 256
  %1334 = mul i32 %narrow241, 16777216
  %1335 = or i32 %1333, %1334
  %1336 = add i32 %1332, %1277
  %1337 = mul i32 %1332, 4
  %1338 = udiv i32 %narrow243, 64
  %1339 = urem i32 %1338, 4
  %1340 = or i32 %1337, %1339
  %1341 = add i32 %1336, %1340
  %1342 = udiv i32 %1332, 16384
  %1343 = mul i32 %1332, 262144
  %1344 = or i32 %1342, %1343
  %1345 = mul i32 %1332, 1024
  %1346 = udiv i32 %1329, 4194304
  %1347 = or i32 %1345, %1346
  %1348 = and i32 %1264, %1222
  %1349 = add i32 %1341, %1347
  %1350 = add i32 %1349, %1344
  %1351 = add i32 %1350, %1335
  %1352 = add i32 %1305, %1264
  %1353 = add i32 %1352, %1325
  %1354 = add i32 %1353, %1351
  %1355 = udiv i32 %1354, 256
  %1356 = udiv i32 %1354, 65536
  %1357 = udiv i32 %1354, 16777216
  %1358 = urem i32 %1356, 256
  %1359 = mul i32 %1354, 2
  %1360 = and i32 %1359, 254
  %narrow248 = add i32 %1354, 7
  %narrow249 = add i32 %narrow248, %1360
  %1361 = mul i32 %1357, 2
  %narrow250 = add nuw nsw i32 %1357, 7
  %narrow251 = add nuw nsw i32 %narrow250, %1361
  %1362 = mul i32 %1358, 2
  %narrow252 = add nuw nsw i32 %1358, 7
  %narrow253 = add nuw nsw i32 %narrow252, %1362
  %1363 = mul i32 %narrow251, 16777216
  %1364 = mul i32 %narrow253, 65536
  %1365 = mul i32 %1355, 2
  %narrow254 = add nuw nsw i32 %1355, 7
  %narrow255 = add nuw nsw i32 %narrow254, %1365
  %1366 = urem i32 %narrow249, 256
  %1367 = or i32 %1363, %1366
  %1368 = and i32 %1364, 16711680
  %1369 = or i32 %1367, %1368
  %1370 = mul i32 %narrow255, 256
  %1371 = and i32 %1370, 65280
  %1372 = or i32 %1369, %1371
  %1373 = add i32 %1372, %1348
  %1374 = mul i32 %1372, 4
  %1375 = udiv i32 %narrow251, 64
  %1376 = urem i32 %1375, 4
  %1377 = or i32 %1374, %1376
  %1378 = udiv i32 %1372, 256
  %1379 = mul i32 %narrow249, 16777216
  %1380 = or i32 %1378, %1379
  %1381 = add i32 %1373, %1377
  %1382 = udiv i32 %1372, 16384
  %1383 = mul i32 %1372, 262144
  %1384 = or i32 %1382, %1383
  %1385 = mul i32 %1372, 1024
  %1386 = udiv i32 %1369, 4194304
  %1387 = or i32 %1385, %1386
  %1388 = add i32 %1381, %1387
  %1389 = add i32 %1388, %1384
  %1390 = add i32 %1389, %1380
  %1391 = udiv i32 %1390, 16777216
  %1392 = udiv i32 %1390, 65536
  %1393 = urem i32 %1392, 256
  %1394 = zext i32 %1393 to i64
  %1395 = zext i32 %1391 to i64
  %1396 = udiv i32 %1305, 65536
  %1397 = udiv i32 %1305, 16777216
  %1398 = urem i32 %1396, 256
  %1399 = zext i32 %1398 to i64
  %1400 = zext i32 %1397 to i64
  %1401 = call i32 @llvm.bswap.i32(i32 %1351)
  %1402 = zext i32 %1401 to i64
  %1403 = urem i32 %1390, 256
  %1404 = zext i32 %1403 to i64
  %1405 = udiv i32 %1390, 256
  %1406 = urem i32 %1405, 256
  %1407 = zext i32 %1406 to i64
  %1408 = mul i64 %1402, 256
  %1409 = or i64 %1408, %1404
  %1410 = mul i64 %1409, 256
  %1411 = or i64 %1410, %1407
  %1412 = mul i64 %1411, 256
  %1413 = or i64 %1412, %1394
  %1414 = mul i64 %1413, 256
  %1415 = or i64 %1414, %1395
  %1416 = call i32 @llvm.bswap.i32(i32 %1264)
  %1417 = zext i32 %1416 to i64
  %1418 = urem i32 %1305, 256
  %1419 = zext i32 %1418 to i64
  %1420 = udiv i32 %1305, 256
  %1421 = urem i32 %1420, 256
  %1422 = zext i32 %1421 to i64
  %1423 = mul i64 %1417, 256
  %1424 = or i64 %1423, %1419
  %1425 = mul i64 %1424, 256
  %1426 = or i64 %1425, %1422
  %1427 = mul i64 %1426, 256
  %1428 = or i64 %1427, %1399
  %1429 = mul i64 %1428, 256
  %1430 = or i64 %1429, %1400
  %1431 = sext i64 %1415 to i128
  %1432 = call i128 @__asm_movdqa(i128 %1431)
  %1433 = bitcast i64* %rdx to i128*
  %1434 = load i128, i128* %1433, align 8
  call void @__asm_movups(i128 %1434, i128 %1432)
  ret i64 %1430

; uselistorder directives
  uselistorder i32 %1390, { 0, 3, 1, 2 }
  uselistorder i32 %1372, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow251, { 1, 0 }
  uselistorder i32 %1358, { 1, 0 }
  uselistorder i32 %1357, { 1, 0 }
  uselistorder i32 %1355, { 1, 0 }
  uselistorder i32 %1354, { 4, 0, 1, 2, 3 }
  uselistorder i32 %1332, { 0, 1, 3, 2, 5, 4 }
  uselistorder i32 %narrow243, { 1, 0 }
  uselistorder i32 %1317, { 1, 0 }
  uselistorder i32 %1314, { 1, 0 }
  uselistorder i32 %1313, { 1, 0 }
  uselistorder i32 %1311, { 1, 4, 0, 2, 3 }
  uselistorder i32 %1305, { 0, 3, 1, 2, 4, 5 }
  uselistorder i32 %1287, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1279, { 1, 0 }
  uselistorder i32 %narrow237, { 1, 0 }
  uselistorder i32 %1272, { 1, 0 }
  uselistorder i32 %1268, { 1, 0 }
  uselistorder i32 %1267, { 1, 2, 4, 0, 3 }
  uselistorder i32 %1264, { 3, 0, 1, 2, 4 }
  uselistorder i32 %1246, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow227, { 1, 0 }
  uselistorder i32 %1231, { 1, 0 }
  uselistorder i32 %1228, { 1, 0 }
  uselistorder i32 %1226, { 1, 0 }
  uselistorder i32 %1225, { 4, 0, 1, 2, 3 }
  uselistorder i32 %1203, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow221, { 1, 0 }
  uselistorder i32 %1189, { 1, 0 }
  uselistorder i32 %1185, { 1, 0 }
  uselistorder i32 %1183, { 1, 0 }
  uselistorder i32 %1182, { 4, 0, 1, 2, 3 }
  uselistorder i32 %1158, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1152, { 1, 0 }
  uselistorder i32 %narrow213, { 1, 0 }
  uselistorder i32 %1143, { 1, 0 }
  uselistorder i32 %1139, { 1, 0 }
  uselistorder i32 %1138, { 1, 2, 4, 0, 3 }
  uselistorder i32 %1117, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow205, { 1, 0 }
  uselistorder i32 %1103, { 1, 0 }
  uselistorder i32 %1102, { 1, 0 }
  uselistorder i32 %1097, { 1, 0 }
  uselistorder i32 %1096, { 1, 2, 4, 0, 3 }
  uselistorder i32 %1074, { 0, 3, 1, 4, 2, 5 }
  uselistorder i32 %narrow195, { 1, 0 }
  uselistorder i32 %1059, { 1, 0 }
  uselistorder i32 %1056, { 1, 0 }
  uselistorder i32 %1054, { 1, 0 }
  uselistorder i32 %1053, { 4, 0, 1, 2, 3 }
  uselistorder i32 %1032, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow187, { 1, 0 }
  uselistorder i32 %1015, { 1, 0 }
  uselistorder i32 %1012, { 1, 0 }
  uselistorder i32 %1010, { 1, 0 }
  uselistorder i32 %1009, { 4, 0, 1, 2, 3 }
  uselistorder i32 %988, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow181, { 1, 0 }
  uselistorder i32 %974, { 1, 0 }
  uselistorder i32 %970, { 1, 0 }
  uselistorder i32 %968, { 1, 0 }
  uselistorder i32 %967, { 4, 0, 1, 2, 3 }
  uselistorder i32 %942, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow173, { 1, 0 }
  uselistorder i32 %931, { 1, 0 }
  uselistorder i32 %930, { 1, 0 }
  uselistorder i32 %925, { 1, 0 }
  uselistorder i32 %924, { 1, 2, 4, 0, 3 }
  uselistorder i32 %903, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow165, { 1, 0 }
  uselistorder i32 %887, { 1, 0 }
  uselistorder i32 %886, { 1, 0 }
  uselistorder i32 %881, { 1, 0 }
  uselistorder i32 %880, { 1, 2, 4, 0, 3 }
  uselistorder i32 %859, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow155, { 1, 0 }
  uselistorder i32 %844, { 1, 0 }
  uselistorder i32 %841, { 1, 0 }
  uselistorder i32 %839, { 1, 0 }
  uselistorder i32 %838, { 4, 0, 1, 2, 3 }
  uselistorder i32 %816, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow147, { 1, 0 }
  uselistorder i32 %801, { 1, 0 }
  uselistorder i32 %798, { 1, 0 }
  uselistorder i32 %796, { 1, 0 }
  uselistorder i32 %795, { 4, 0, 1, 2, 3 }
  uselistorder i32 %772, { 0, 1, 3, 5, 2, 4 }
  uselistorder i32 %narrow141, { 1, 0 }
  uselistorder i32 %758, { 1, 0 }
  uselistorder i32 %754, { 1, 0 }
  uselistorder i32 %752, { 1, 0 }
  uselistorder i32 %751, { 4, 0, 1, 2, 3 }
  uselistorder i32 %727, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow133, { 1, 0 }
  uselistorder i32 %716, { 1, 0 }
  uselistorder i32 %715, { 1, 0 }
  uselistorder i32 %710, { 1, 0 }
  uselistorder i32 %708, { 1, 2, 4, 0, 3 }
  uselistorder i32 %687, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow125, { 1, 0 }
  uselistorder i32 %673, { 1, 0 }
  uselistorder i32 %672, { 1, 0 }
  uselistorder i32 %667, { 1, 0 }
  uselistorder i32 %666, { 1, 2, 4, 0, 3 }
  uselistorder i32 %644, { 0, 1, 3, 2, 5, 4 }
  uselistorder i32 %narrow115, { 1, 0 }
  uselistorder i32 %629, { 1, 0 }
  uselistorder i32 %626, { 1, 0 }
  uselistorder i32 %624, { 1, 0 }
  uselistorder i32 %623, { 4, 0, 1, 2, 3 }
  uselistorder i32 %602, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %591, { 1, 0 }
  uselistorder i32 %narrow109, { 1, 0 }
  uselistorder i32 %584, { 1, 0 }
  uselistorder i32 %580, { 1, 0 }
  uselistorder i32 %579, { 1, 2, 4, 0, 3 }
  uselistorder i32 %558, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow101, { 1, 0 }
  uselistorder i32 %544, { 1, 0 }
  uselistorder i32 %540, { 1, 0 }
  uselistorder i32 %538, { 1, 0 }
  uselistorder i32 %537, { 4, 0, 1, 2, 3 }
  uselistorder i32 %512, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow93, { 1, 0 }
  uselistorder i32 %501, { 1, 0 }
  uselistorder i32 %500, { 1, 0 }
  uselistorder i32 %495, { 1, 0 }
  uselistorder i32 %494, { 1, 2, 4, 0, 3 }
  uselistorder i32 %473, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %464, { 1, 0 }
  uselistorder i32 %narrow85, { 1, 0 }
  uselistorder i32 %455, { 1, 0 }
  uselistorder i32 %451, { 1, 0 }
  uselistorder i32 %450, { 1, 2, 4, 0, 3 }
  uselistorder i32 %429, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow75, { 1, 0 }
  uselistorder i32 %414, { 1, 0 }
  uselistorder i32 %411, { 1, 0 }
  uselistorder i32 %409, { 1, 0 }
  uselistorder i32 %408, { 4, 0, 1, 2, 3 }
  uselistorder i32 %386, { 0, 3, 1, 4, 2, 5 }
  uselistorder i32 %narrow67, { 1, 0 }
  uselistorder i32 %371, { 1, 0 }
  uselistorder i32 %368, { 1, 0 }
  uselistorder i32 %366, { 1, 0 }
  uselistorder i32 %365, { 4, 0, 1, 2, 3 }
  uselistorder i32 %344, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow61, { 1, 0 }
  uselistorder i32 %328, { 1, 0 }
  uselistorder i32 %324, { 1, 0 }
  uselistorder i32 %322, { 1, 0 }
  uselistorder i32 %321, { 4, 0, 1, 2, 3 }
  uselistorder i32 %297, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow53, { 1, 0 }
  uselistorder i32 %286, { 1, 0 }
  uselistorder i32 %285, { 1, 0 }
  uselistorder i32 %280, { 1, 0 }
  uselistorder i32 %279, { 1, 2, 4, 0, 3 }
  uselistorder i32 %257, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow45, { 1, 0 }
  uselistorder i32 %243, { 1, 0 }
  uselistorder i32 %242, { 1, 0 }
  uselistorder i32 %237, { 1, 0 }
  uselistorder i32 %236, { 1, 2, 4, 0, 3 }
  uselistorder i32 %215, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow35, { 1, 0 }
  uselistorder i32 %198, { 1, 0 }
  uselistorder i32 %195, { 1, 0 }
  uselistorder i32 %193, { 1, 0 }
  uselistorder i32 %192, { 4, 0, 1, 2, 3 }
  uselistorder i32 %171, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow27, { 1, 0 }
  uselistorder i32 %156, { 1, 0 }
  uselistorder i32 %153, { 1, 0 }
  uselistorder i32 %151, { 1, 0 }
  uselistorder i32 %150, { 4, 0, 1, 2, 3 }
  uselistorder i32 %129, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow21, { 1, 0 }
  uselistorder i32 %115, { 1, 0 }
  uselistorder i32 %111, { 1, 0 }
  uselistorder i32 %109, { 1, 0 }
  uselistorder i32 %108, { 4, 0, 1, 2, 3 }
  uselistorder i32 %82, { 0, 1, 3, 5, 2, 4 }
  uselistorder i32 %narrow13, { 1, 0 }
  uselistorder i32 %71, { 1, 0 }
  uselistorder i32 %70, { 1, 0 }
  uselistorder i32 %65, { 1, 0 }
  uselistorder i32 %64, { 1, 2, 4, 0, 3 }
  uselistorder i32 %45, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %narrow5, { 1, 0 }
  uselistorder i32 %30, { 1, 0 }
  uselistorder i32 %29, { 1, 0 }
  uselistorder i32 %24, { 1, 0 }
  uselistorder i32 %21, { 1, 2, 4, 0, 3 }
  uselistorder i32 %19, { 1, 0 }
  uselistorder i32 %18, { 1, 0, 2, 3 }
  uselistorder i64 %4, { 30, 29, 0, 1, 2, 13, 3, 20, 4, 5, 6, 7, 8, 17, 9, 10, 11, 12, 26, 28, 24, 27, 19, 18, 14, 25, 23, 22, 21, 16, 15 }
  uselistorder i64 %3, { 2, 1, 0 }
  uselistorder i64* %0, { 1, 0 }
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
  uselistorder i64 36, { 1, 0, 2 }
  uselistorder i64 32, { 3, 2, 4, 0, 1 }
  uselistorder i64 28, { 1, 0, 2 }
  uselistorder i64 24, { 1, 0, 2 }
  uselistorder i64 20, { 1, 0, 2 }
  uselistorder i64 16, { 4, 2, 5, 3, 0, 1 }
  uselistorder i32 4, { 32, 0, 33, 1, 34, 2, 35, 3, 36, 4, 37, 5, 38, 6, 39, 7, 40, 8, 41, 9, 42, 10, 43, 11, 44, 12, 45, 13, 46, 14, 47, 15, 48, 16, 49, 17, 50, 18, 51, 19, 52, 20, 53, 21, 54, 22, 55, 23, 56, 24, 57, 25, 58, 26, 59, 27, 60, 28, 61, 29, 62, 30, 63, 31 }
  uselistorder i32 16777216, { 128, 129, 0, 1, 130, 2, 3, 131, 4, 5, 132, 6, 7, 133, 8, 9, 134, 10, 11, 135, 12, 13, 136, 14, 15, 137, 16, 17, 138, 18, 19, 139, 20, 21, 140, 22, 23, 141, 24, 25, 142, 26, 27, 143, 28, 29, 144, 30, 31, 145, 32, 33, 146, 34, 35, 147, 36, 37, 148, 38, 39, 149, 40, 41, 150, 42, 43, 151, 44, 45, 152, 46, 47, 153, 48, 49, 154, 50, 51, 155, 52, 53, 156, 54, 55, 157, 56, 57, 158, 58, 59, 159, 60, 61, 160, 62, 63, 161, 64, 162, 65, 163, 66, 164, 67, 165, 68, 166, 69, 167, 70, 168, 71, 169, 72, 170, 73, 171, 74, 172, 75, 173, 76, 174, 77, 175, 78, 176, 79, 177, 80, 178, 81, 179, 82, 180, 83, 181, 84, 182, 85, 183, 86, 184, 87, 185, 88, 186, 89, 187, 90, 188, 91, 189, 92, 190, 93, 191, 94, 192, 95, 193, 96, 194, 97, 195, 98, 196, 99, 197, 100, 198, 101, 199, 102, 200, 103, 201, 104, 202, 105, 203, 106, 204, 107, 205, 108, 206, 109, 207, 110, 208, 111, 209, 112, 210, 113, 211, 114, 212, 115, 213, 116, 214, 117, 215, 118, 216, 119, 217, 120, 218, 121, 219, 122, 220, 123, 221, 124, 222, 125, 223, 126, 224, 127, 225 }
  uselistorder i32 65536, { 96, 97, 0, 98, 1, 99, 2, 100, 3, 101, 4, 102, 5, 103, 6, 104, 7, 105, 8, 106, 9, 107, 10, 108, 11, 109, 12, 110, 13, 111, 14, 112, 15, 113, 16, 114, 17, 115, 18, 116, 19, 117, 20, 118, 21, 119, 22, 120, 23, 121, 24, 122, 25, 123, 26, 124, 27, 125, 28, 126, 29, 127, 30, 128, 31, 129, 32, 130, 33, 131, 34, 132, 35, 133, 36, 134, 37, 135, 38, 136, 39, 137, 40, 138, 41, 139, 42, 140, 43, 141, 44, 142, 45, 143, 46, 144, 47, 145, 48, 146, 49, 147, 50, 148, 51, 149, 52, 150, 53, 151, 54, 152, 55, 153, 56, 154, 57, 155, 58, 156, 59, 157, 60, 158, 61, 159, 62, 160, 63, 161, 64, 162, 65, 163, 66, 164, 67, 165, 68, 166, 69, 167, 70, 168, 71, 169, 72, 170, 73, 171, 74, 172, 75, 173, 76, 174, 77, 175, 78, 176, 79, 177, 80, 178, 81, 179, 82, 180, 83, 181, 84, 182, 85, 183, 86, 184, 87, 185, 88, 186, 89, 187, 90, 188, 91, 189, 92, 190, 93, 191, 94, 192, 95, 193 }
  uselistorder i32 256, { 163, 97, 164, 165, 98, 166, 167, 168, 99, 0, 169, 170, 100, 101, 1, 171, 102, 172, 103, 173, 174, 2, 104, 105, 3, 175, 176, 106, 107, 177, 4, 178, 108, 109, 179, 180, 5, 110, 111, 181, 6, 182, 112, 113, 7, 183, 184, 114, 115, 8, 185, 186, 116, 117, 187, 9, 188, 118, 119, 189, 10, 190, 120, 121, 191, 11, 192, 122, 123, 12, 193, 194, 124, 125, 13, 195, 196, 126, 127, 197, 14, 198, 128, 129, 199, 15, 200, 130, 131, 201, 16, 202, 132, 133, 17, 203, 204, 134, 135, 205, 206, 18, 136, 137, 207, 19, 208, 138, 139, 209, 20, 210, 140, 141, 211, 212, 21, 142, 143, 22, 213, 214, 144, 145, 23, 215, 216, 146, 147, 217, 24, 218, 148, 149, 219, 25, 220, 150, 151, 221, 26, 222, 152, 153, 27, 223, 224, 154, 155, 28, 225, 226, 156, 157, 227, 29, 228, 158, 159, 229, 30, 230, 160, 161, 231, 31, 232, 162, 32, 265, 266, 267, 233, 33, 268, 269, 270, 234, 34, 271, 272, 273, 235, 35, 274, 275, 276, 236, 36, 277, 278, 279, 237, 37, 280, 281, 282, 238, 38, 283, 284, 285, 239, 39, 286, 287, 288, 240, 40, 289, 290, 291, 241, 41, 292, 293, 294, 242, 42, 295, 296, 297, 243, 43, 298, 299, 300, 244, 44, 301, 302, 245, 303, 45, 304, 305, 306, 246, 46, 307, 308, 309, 247, 47, 310, 311, 312, 248, 48, 313, 314, 315, 249, 49, 316, 317, 250, 318, 50, 319, 320, 321, 251, 51, 322, 323, 324, 252, 52, 325, 326, 327, 253, 53, 328, 329, 330, 254, 54, 331, 332, 255, 333, 55, 334, 335, 256, 336, 56, 337, 338, 339, 257, 57, 340, 341, 342, 258, 58, 343, 344, 345, 259, 59, 346, 347, 348, 260, 60, 349, 350, 261, 351, 61, 352, 353, 262, 354, 62, 355, 356, 263, 357, 63, 358, 359, 264, 360, 64, 393, 394, 395, 361, 65, 396, 397, 398, 362, 66, 399, 400, 401, 363, 67, 402, 403, 404, 364, 68, 405, 406, 407, 365, 69, 408, 409, 410, 366, 70, 411, 412, 413, 367, 71, 414, 415, 416, 368, 72, 417, 418, 419, 369, 73, 420, 421, 422, 370, 74, 423, 424, 425, 371, 75, 426, 427, 428, 372, 76, 429, 430, 373, 431, 77, 432, 433, 434, 374, 78, 435, 436, 437, 375, 79, 438, 439, 440, 376, 80, 441, 442, 443, 377, 81, 444, 445, 378, 446, 82, 447, 448, 449, 379, 83, 450, 451, 452, 380, 84, 453, 454, 455, 381, 85, 456, 457, 458, 382, 86, 459, 460, 383, 461, 87, 462, 463, 384, 464, 88, 465, 466, 467, 385, 89, 468, 469, 470, 386, 90, 471, 472, 473, 387, 91, 474, 475, 476, 388, 92, 477, 478, 389, 479, 93, 480, 481, 390, 482, 94, 483, 484, 391, 485, 95, 486, 487, 392, 488, 96 }
  uselistorder i32 (i32)* @llvm.bswap.i32, { 2, 3, 4, 11, 12, 13, 0, 5, 6, 7, 1, 8, 9, 10 }
  uselistorder i64 12, { 2, 3, 0, 1, 4, 5 }
  uselistorder i64 8, { 2, 3, 0, 1, 4, 5 }
  uselistorder i64 4, { 3, 4, 1, 2, 5, 6, 0 }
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

declare i64 @__readfsqword(i64) local_unnamed_addr

attributes #0 = { nounwind readnone speculatable }

