source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@Lucifer__outerbridge__DFLTKY_at_5090 = local_unnamed_addr constant [16 x i8] c"\01#Eg\89\AB\CD\EF\FE\DC\BA\98vT2\10"
@global_var_7120 = global i64 0
@global_var_47140 = global i64 0
@global_var_7140 = global i64 0
@global_var_400 = global i64 0
@SMS4_sbox_at_7020 = constant [256 x i8] c"\D6\90\E9\FE\CC\E1=\B7\16\B6\14\C2(\FB,\05+g\9Av*\BE\04\C3\AAD\13&I\86\06\99\9CBP\F4\91\EF\98z3T\0BC\ED\CF\ACb\E4\B3\1C\A9\C9\08\E8\95\80\DF\94\FAu\8F?\A6G\07\A7\FC\F3s\17\BA\83Y<\19\E6\85O\A8hk\81\B2qd\DA\8B\F8\EB\0FKpV\9D5\1E$\0E^cX\D1\A2%\22|;\01!x\87\D4\00FW\9F\D3'RL6\02\E7\A0\C4\C8\9E\EA\BF\8A\D2@\C78\B5\A3\F7\F2\CE\F9a\15\A1\E0\AE]\A4\9B4\1AU\AD\9320\F5\8C\B1\E3\1D\F6\E2.\82f\CA`\C0)#\AB\0DSNo\D5\DB7E\DE\FD\8E/\03\FFjrml[Q\8D\1B\AF\92\BB\DD\BC\7F\11\D9\5CA\1F\10Z\D8\0A\C11\88\A5\CD{\BD-t\D0\12\B8\E5\B4\B0\89i\97J\0C\96w~e\B9\F1\09\C5n\C6\84\18\F0}\EC:\DCM y\EE_>\D7\CB9H"
@global_var_8000 = local_unnamed_addr global i64 0
@0 = external global i32
@global_var_5010 = external local_unnamed_addr constant i128
@global_var_5020 = external local_unnamed_addr constant i128
@global_var_5030 = external local_unnamed_addr constant i128
@global_var_50a0 = external local_unnamed_addr constant i128
@global_var_5040 = external local_unnamed_addr constant i128
@global_var_5050 = external local_unnamed_addr constant i128
@global_var_5060 = external local_unnamed_addr constant i128
@global_var_5070 = external local_unnamed_addr constant i128
@global_var_5080 = external local_unnamed_addr constant i128
@global_var_87240 = local_unnamed_addr global i32 0
@global_var_87140 = external global i8*
@global_var_70e15 = global i32 0
@global_var_a44f = global i32 0
@global_var_5c6be = global i32 0






define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = alloca i64
  %storemerge.reg2mem = alloca i64
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-56 = alloca i128, align 8
  %stack_var_-72 = alloca i128, align 8
  %stack_var_-216 = alloca i128, align 8
  %stack_var_-344 = alloca i64, align 8
  %3 = load i128, i128* @global_var_5010, align 8
  %4 = call i128 @__asm_movdqa(i128 %3)
  %5 = call i128 @__asm_movdqa(i128 21528975894082904090066538856997790465)
  %6 = call i64 @__readfsqword(i64 40)
  %7 = call i64 @__asm_movaps(i128 %4)
  %8 = sext i64 %7 to i128
  store i128 %8, i128* %stack_var_-216, align 8
  %9 = load i128, i128* @global_var_5020, align 8
  %10 = call i128 @__asm_movdqa(i128 %9)
  %11 = call i64 @__asm_movaps(i128 %5)
  %12 = sext i64 %11 to i128
  store i128 %12, i128* %stack_var_-72, align 8
  %13 = call i64 @__asm_movaps(i128 %10)
  %14 = load i128, i128* @global_var_5030, align 8
  %15 = call i128 @__asm_movdqa(i128 %14)
  %16 = call i64 @__asm_movaps(i128 %5)
  %17 = sext i64 %16 to i128
  store i128 %17, i128* %stack_var_-56, align 8
  %18 = load i128, i128* @global_var_50a0, align 8
  %19 = call i128 @__asm_movdqa(i128 %18)
  %20 = call i64 @__asm_movaps(i128 %15)
  %21 = load i128, i128* @global_var_5040, align 8
  %22 = call i128 @__asm_movdqa(i128 %21)
  %23 = call i64 @__asm_movaps(i128 %19)
  %24 = call i64 @__asm_movaps(i128 %22)
  %25 = load i128, i128* @global_var_5050, align 8
  %26 = call i128 @__asm_movdqa(i128 %25)
  %27 = call i64 @__asm_movaps(i128 %26)
  %28 = load i128, i128* @global_var_5060, align 8
  %29 = call i128 @__asm_movdqa(i128 %28)
  %30 = call i64 @__asm_movaps(i128 %29)
  %31 = load i128, i128* @global_var_5070, align 8
  %32 = call i128 @__asm_movdqa(i128 %31)
  %33 = call i64 @__asm_movaps(i128 %32)
  %34 = load i128, i128* @global_var_5080, align 8
  %35 = call i128 @__asm_movdqa(i128 %34)
  %36 = call i64 @__asm_movaps(i128 %35)
  %37 = trunc i64 %argc to i32
  %38 = icmp slt i32 %37, 2
  br i1 %38, label %dec_label_pc_1182, label %dec_label_pc_116c

dec_label_pc_116c:                                ; preds = %dec_label_pc_10a0
  %39 = ptrtoint i8** %argv to i64
  %40 = add i64 %39, 8
  %41 = inttoptr i64 %40 to i64*
  %42 = load i64, i64* %41, align 8
  %43 = inttoptr i64 %42 to i8*
  %44 = call i32 @strtol(i8* %43, i8** null, i32 10)
  store i32 %44, i32* @global_var_87240, align 4
  br label %dec_label_pc_1182

dec_label_pc_1182:                                ; preds = %dec_label_pc_116c, %dec_label_pc_10a0
  %45 = call i64 @sms4_set_encrypt_key(i64* nonnull %stack_var_-344, i128* nonnull %stack_var_-72)
  %46 = bitcast i128* %stack_var_-216 to i64*
  %47 = call i32 @memcmp(i64* nonnull %stack_var_-344, i64* nonnull %46, i32 128)
  %48 = icmp eq i32 %47, 0
  %49 = icmp eq i1 %48, false
  store i64 4294967295, i64* %storemerge.reg2mem
  br i1 %49, label %dec_label_pc_11f1, label %dec_label_pc_11ae

dec_label_pc_11ae:                                ; preds = %dec_label_pc_1182
  %50 = call i64 @sms4_encrypt(i64* nonnull %stack_var_-344, i128* nonnull %stack_var_-56, i64* nonnull %stack_var_-88)
  %51 = load i64, i64* %stack_var_-88, align 8
  %52 = icmp eq i64 %51, %23
  %53 = icmp eq i64 %2, %1
  %54 = icmp eq i1 %53, %52
  %55 = icmp eq i1 %54, false
  %56 = select i1 %55, i64 4294967295, i64 0
  store i64 %56, i64* %storemerge.reg2mem
  br label %dec_label_pc_11f1

dec_label_pc_11f1:                                ; preds = %dec_label_pc_1182, %dec_label_pc_11ae
  %57 = call i64 @__readfsqword(i64 40)
  %58 = icmp eq i64 %6, %57
  %59 = icmp eq i1 %58, false
  br i1 %59, label %dec_label_pc_1212, label %dec_label_pc_1204

dec_label_pc_1204:                                ; preds = %dec_label_pc_11f1
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload

dec_label_pc_1212:                                ; preds = %dec_label_pc_11f1
  call void @__stack_chk_fail()
  ret i64 ptrtoint (i32* @0 to i64)

; uselistorder directives
  uselistorder i128 %5, { 1, 0 }
  uselistorder i64* %stack_var_-88, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
  uselistorder label %dec_label_pc_11f1, { 1, 0 }
}






define i64 @sms4_init_sbox32() local_unnamed_addr {
dec_label_pc_1310:
  %0 = alloca i128
  %rax.0.reg2mem = alloca i64
  %rdi.0.reg2mem = alloca i64
  %rdx.0.reg2mem = alloca i64
  %rcx.0.reg2mem = alloca i64
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i128 @__asm_pxor(i128 %1, i128 %1)
  %4 = call i128 @__asm_pxor(i128 %2, i128 %2)
  store i64 ptrtoint (i64* @global_var_7140 to i64), i64* %rcx.0.reg2mem
  store i64 ptrtoint (i64* @global_var_47140 to i64), i64* %rdx.0.reg2mem
  store i64 ptrtoint (i8** @global_var_87140 to i64), i64* %rdi.0.reg2mem
  br label %dec_label_pc_1340

dec_label_pc_1340:                                ; preds = %dec_label_pc_13cf, %dec_label_pc_1310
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
  br label %dec_label_pc_1358

dec_label_pc_1358:                                ; preds = %dec_label_pc_1358, %dec_label_pc_1340
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %12 = add i64 %rax.0.reload, ptrtoint (i8** @global_var_87140 to i64)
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
  br i1 %66, label %dec_label_pc_1358, label %dec_label_pc_13cf

dec_label_pc_13cf:                                ; preds = %dec_label_pc_1358
  %67 = add i64 %rdx.0.reload, ptrtoint (i64* @global_var_400 to i64)
  %68 = add i64 %rdi.0.reload, 1
  %69 = add i64 %rcx.0.reload, ptrtoint (i64* @global_var_400 to i64)
  %70 = icmp eq i64 %67, ptrtoint (i8** @global_var_87140 to i64)
  %71 = icmp eq i1 %70, false
  store i64 %69, i64* %rcx.0.reg2mem
  store i64 %67, i64* %rdx.0.reg2mem
  store i64 %68, i64* %rdi.0.reg2mem
  br i1 %71, label %dec_label_pc_1340, label %dec_label_pc_13ea

dec_label_pc_13ea:                                ; preds = %dec_label_pc_13cf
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
  uselistorder i64 ptrtoint (i8** @global_var_87140 to i64), { 2, 1, 0 }
  uselistorder i64 0, { 0, 9, 2, 3, 1, 10, 4, 5, 6, 7, 8 }
}

define i64 @sms4_set_encrypt_key(i64* %arg1, i128* %arg2) local_unnamed_addr {
dec_label_pc_13f0:
  %0 = alloca i64
  %r8.1.reg2mem = alloca i64
  %rdi.1.reg2mem = alloca i64
  %rcx.1.reg2mem = alloca i64
  %.reg2mem = alloca i64
  %r8.0.reg2mem = alloca i64
  %rdi.0.reg2mem = alloca i64
  %rcx.0.reg2mem = alloca i64
  %rsi.0.reg2mem = alloca i64
  %1 = load i64, i64* %0
  %2 = ptrtoint i128* %arg2 to i64
  %3 = ptrtoint i64* %arg1 to i64
  %4 = load i32, i32* @global_var_87240, align 4
  %5 = icmp eq i32 %4, 0
  %6 = add i64 %2, 4
  %7 = add i64 %2, 8
  %8 = add i64 %2, 12
  %9 = add i64 %2, 14
  %10 = inttoptr i64 %9 to i8*
  %11 = load i8, i8* %10, align 1
  br i1 %5, label %dec_label_pc_21a8, label %dec_label_pc_1464

dec_label_pc_1464:                                ; preds = %dec_label_pc_13f0
  %12 = zext i8 %11 to i32
  %13 = inttoptr i64 %6 to i32*
  %14 = load i32, i32* %13, align 4
  %15 = inttoptr i64 %8 to i32*
  %16 = load i32, i32* %15, align 4
  %17 = inttoptr i64 %7 to i32*
  %18 = load i32, i32* %17, align 4
  %19 = xor i32 %14, 1345563222
  %20 = call i32 @llvm.bswap.i32(i32 %19)
  %21 = zext i32 %20 to i64
  %22 = xor i32 %16, -601722702
  %23 = call i32 @llvm.bswap.i32(i32 %22)
  %24 = zext i32 %23 to i64
  %25 = xor i32 %18, -1752072857
  %26 = call i32 @llvm.bswap.i32(i32 %25)
  %27 = zext i32 %26 to i64
  %28 = xor i32 %23, %20
  %29 = xor i32 %28, %26
  %30 = udiv i32 %29, 16777216
  %31 = zext i32 %30 to i64
  %32 = xor i32 %29, ptrtoint (i32* @global_var_70e15 to i32)
  %33 = add i64 %31, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %34 = inttoptr i64 %33 to i8*
  %35 = load i8, i8* %34, align 1
  %36 = urem i32 %32, 256
  %37 = zext i32 %36 to i64
  %38 = add i64 %37, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %39 = inttoptr i64 %38 to i8*
  %40 = load i8, i8* %39, align 1
  %41 = zext i8 %35 to i32
  %42 = mul i32 %41, 16777216
  %43 = zext i8 %40 to i32
  %44 = or i32 %42, %43
  %45 = udiv i32 %32, 256
  %46 = urem i32 %45, 256
  %47 = zext i32 %46 to i64
  %48 = udiv i32 %32, 65536
  %49 = urem i32 %48, 256
  %50 = zext i32 %49 to i64
  %51 = add i64 %50, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %52 = inttoptr i64 %51 to i8*
  %53 = load i8, i8* %52, align 1
  %54 = add i64 %47, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %55 = inttoptr i64 %54 to i8*
  %56 = load i8, i8* %55, align 1
  %57 = zext i8 %53 to i32
  %58 = mul i32 %57, 65536
  %59 = zext i8 %56 to i32
  %60 = mul i32 %59, 256
  %61 = or i32 %44, %58
  %62 = or i32 %61, %60
  %63 = udiv i32 %62, 512
  %64 = mul i32 %62, 8388608
  %65 = or i32 %63, %64
  %66 = mul i32 %62, 8192
  %67 = udiv i32 %61, 524288
  %68 = or i32 %66, %67
  %69 = xor i32 %12, -960843357
  %70 = call i32 @llvm.bswap.i32(i32 %69)
  %71 = xor i32 %62, %70
  %72 = xor i32 %71, %65
  %73 = xor i32 %72, %68
  %74 = zext i32 %73 to i64
  %75 = bitcast i64* %arg1 to i32*
  store i32 %73, i32* %75, align 4
  %76 = load i32, i32* @global_var_87240, align 4
  %77 = icmp eq i32 %76, 0
  store i64 %24, i64* %rsi.0.reg2mem
  store i64 %21, i64* %rcx.0.reg2mem
  store i64 %74, i64* %rdi.0.reg2mem
  store i64 %27, i64* %r8.0.reg2mem
  store i64 %24, i64* %.reg2mem
  store i64 %21, i64* %rcx.1.reg2mem
  store i64 %74, i64* %rdi.1.reg2mem
  store i64 %27, i64* %r8.1.reg2mem
  br i1 %77, label %dec_label_pc_2225, label %dec_label_pc_1502

dec_label_pc_1502:                                ; preds = %dec_label_pc_21a8, %dec_label_pc_1464
  %r8.0.reload = load i64, i64* %r8.0.reg2mem
  %rdi.0.reload = load i64, i64* %rdi.0.reg2mem
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %rsi.0.reload = load i64, i64* %rsi.0.reg2mem
  %78 = xor i64 %rdi.0.reload, %rsi.0.reload
  %79 = trunc i64 %78 to i32
  %80 = xor i64 %r8.0.reload, 472066609
  %81 = xor i64 %80, %78
  %82 = urem i64 %81, 256
  %83 = udiv i64 %81, 16777216
  %84 = add i64 %82, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %85 = inttoptr i64 %84 to i8*
  %86 = load i8, i8* %85, align 1
  %87 = udiv i64 %81, 256
  %88 = urem i64 %87, 256
  %89 = add i64 %83, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %90 = inttoptr i64 %89 to i8*
  %91 = load i8, i8* %90, align 1
  %92 = zext i8 %91 to i64
  %93 = mul i64 %92, 16777216
  %94 = zext i8 %86 to i64
  %95 = or i64 %93, %94
  %96 = add i64 %88, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %97 = inttoptr i64 %96 to i8*
  %98 = load i8, i8* %97, align 1
  %99 = udiv i64 %81, 65536
  %100 = urem i64 %99, 256
  %101 = zext i8 %98 to i64
  %102 = mul i64 %101, 256
  %103 = add i64 %100, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %104 = inttoptr i64 %103 to i8*
  %105 = load i8, i8* %104, align 1
  %106 = zext i8 %105 to i64
  %107 = mul i64 %106, 65536
  %108 = or i64 %95, %102
  %109 = or i64 %108, %107
  %110 = trunc i64 %109 to i32
  %111 = xor i64 %109, %rcx.0.reload
  %112 = trunc i64 %111 to i32
  %113 = mul i32 %110, 8192
  %114 = udiv i32 %110, 524288
  %115 = or i32 %114, %113
  %116 = udiv i32 %110, 512
  %117 = mul i32 %110, 8388608
  %118 = or i32 %116, %117
  %119 = xor i32 %115, %112
  %120 = xor i32 %119, %118
  %121 = add i64 %3, 4
  %122 = inttoptr i64 %121 to i32*
  store i32 %120, i32* %122, align 4
  %123 = xor i32 %79, 943670861
  %124 = xor i32 %123, %120
  %125 = urem i32 %124, 256
  %126 = zext i32 %125 to i64
  %127 = udiv i32 %124, 16777216
  %128 = zext i32 %127 to i64
  %129 = add i64 %126, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %130 = inttoptr i64 %129 to i8*
  %131 = load i8, i8* %130, align 1
  %132 = add i64 %128, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %133 = inttoptr i64 %132 to i8*
  %134 = load i8, i8* %133, align 1
  %135 = zext i8 %134 to i64
  %136 = mul i64 %135, 16777216
  %137 = zext i8 %131 to i64
  %138 = or i64 %136, %137
  %139 = udiv i32 %124, 256
  %140 = urem i32 %139, 256
  %141 = zext i32 %140 to i64
  %142 = udiv i32 %124, 65536
  %143 = urem i32 %142, 256
  %144 = zext i32 %143 to i64
  %145 = add i64 %144, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %146 = inttoptr i64 %145 to i8*
  %147 = load i8, i8* %146, align 1
  %148 = zext i8 %147 to i64
  %149 = mul i64 %148, 65536
  %150 = or i64 %138, %149
  %151 = add i64 %141, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %152 = inttoptr i64 %151 to i8*
  %153 = load i8, i8* %152, align 1
  %154 = zext i8 %153 to i64
  %155 = mul i64 %154, 256
  %156 = or i64 %150, %155
  %157 = trunc i64 %156 to i32
  %158 = xor i64 %156, %r8.0.reload
  %159 = trunc i64 %158 to i32
  %160 = mul i32 %157, 8192
  %161 = udiv i32 %157, 524288
  %162 = or i32 %161, %160
  %163 = udiv i32 %157, 512
  %164 = mul i32 %157, 8388608
  %165 = or i32 %163, %164
  %166 = xor i32 %162, %159
  %167 = trunc i64 %rdi.0.reload to i32
  %168 = xor i32 %166, %165
  %169 = add i64 %3, 8
  %170 = inttoptr i64 %169 to i32*
  store i32 %168, i32* %170, align 4
  %171 = xor i32 %168, %120
  %172 = xor i32 %167, 1415275113
  %173 = xor i32 %172, %171
  %174 = urem i32 %173, 256
  %175 = zext i32 %174 to i64
  %176 = udiv i32 %173, 16777216
  %177 = zext i32 %176 to i64
  %178 = add i64 %175, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %179 = inttoptr i64 %178 to i8*
  %180 = load i8, i8* %179, align 1
  %181 = add i64 %177, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %182 = inttoptr i64 %181 to i8*
  %183 = load i8, i8* %182, align 1
  %184 = zext i8 %183 to i64
  %185 = mul i64 %184, 16777216
  %186 = zext i8 %180 to i64
  %187 = or i64 %185, %186
  %188 = udiv i32 %173, 256
  %189 = urem i32 %188, 256
  %190 = zext i32 %189 to i64
  %191 = udiv i32 %173, 65536
  %192 = urem i32 %191, 256
  %193 = zext i32 %192 to i64
  %194 = add i64 %193, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %195 = inttoptr i64 %194 to i8*
  %196 = load i8, i8* %195, align 1
  %197 = zext i8 %196 to i64
  %198 = mul i64 %197, 65536
  %199 = or i64 %187, %198
  %200 = add i64 %190, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %201 = inttoptr i64 %200 to i8*
  %202 = load i8, i8* %201, align 1
  %203 = zext i8 %202 to i64
  %204 = mul i64 %203, 256
  %205 = or i64 %199, %204
  %206 = trunc i64 %205 to i32
  %207 = xor i64 %205, %rsi.0.reload
  %208 = trunc i64 %207 to i32
  %209 = udiv i32 %206, 512
  %210 = mul i32 %206, 8388608
  %211 = or i32 %209, %210
  %212 = mul i32 %206, 8192
  %213 = udiv i32 %206, 524288
  %214 = or i32 %213, %212
  %215 = xor i32 %214, %208
  %216 = xor i32 %215, %211
  %217 = add i64 %3, 12
  %218 = inttoptr i64 %217 to i32*
  store i32 %216, i32* %218, align 4
  %219 = xor i32 %171, 1886879365
  %220 = xor i32 %219, %216
  %221 = urem i32 %220, 256
  %222 = zext i32 %221 to i64
  %223 = udiv i32 %220, 16777216
  %224 = zext i32 %223 to i64
  %225 = add i64 %222, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %226 = inttoptr i64 %225 to i8*
  %227 = load i8, i8* %226, align 1
  %228 = add i64 %224, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %229 = inttoptr i64 %228 to i8*
  %230 = load i8, i8* %229, align 1
  %231 = zext i8 %230 to i64
  %232 = mul i64 %231, 16777216
  %233 = zext i8 %227 to i64
  %234 = or i64 %232, %233
  %235 = udiv i32 %220, 256
  %236 = urem i32 %235, 256
  %237 = zext i32 %236 to i64
  %238 = udiv i32 %220, 65536
  %239 = urem i32 %238, 256
  %240 = zext i32 %239 to i64
  %241 = add i64 %240, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %242 = inttoptr i64 %241 to i8*
  %243 = load i8, i8* %242, align 1
  %244 = zext i8 %243 to i64
  %245 = mul i64 %244, 65536
  %246 = or i64 %234, %245
  %247 = add i64 %237, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %248 = inttoptr i64 %247 to i8*
  %249 = load i8, i8* %248, align 1
  %250 = zext i8 %249 to i64
  %251 = mul i64 %250, 256
  %252 = or i64 %246, %251
  %253 = trunc i64 %252 to i32
  %254 = xor i64 %252, %rdi.0.reload
  %255 = trunc i64 %254 to i32
  %256 = udiv i32 %253, 512
  %257 = mul i32 %253, 8388608
  %258 = or i32 %256, %257
  %259 = mul i32 %253, 8192
  %260 = udiv i32 %253, 524288
  %261 = or i32 %260, %259
  %262 = xor i32 %261, %255
  %263 = xor i32 %262, %258
  %264 = add i64 %3, 16
  %265 = inttoptr i64 %264 to i32*
  store i32 %263, i32* %265, align 4
  %266 = xor i32 %263, %216
  %267 = xor i32 %266, -1936483679
  %268 = xor i32 %267, %168
  %269 = urem i32 %268, 256
  %270 = zext i32 %269 to i64
  %271 = udiv i32 %268, 16777216
  %272 = zext i32 %271 to i64
  %273 = add i64 %270, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %274 = inttoptr i64 %273 to i8*
  %275 = load i8, i8* %274, align 1
  %276 = add i64 %272, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %277 = inttoptr i64 %276 to i8*
  %278 = load i8, i8* %277, align 1
  %279 = zext i8 %278 to i32
  %280 = mul i32 %279, 16777216
  %281 = zext i8 %275 to i32
  %282 = or i32 %280, %281
  %283 = udiv i32 %268, 256
  %284 = urem i32 %283, 256
  %285 = zext i32 %284 to i64
  %286 = udiv i32 %268, 65536
  %287 = urem i32 %286, 256
  %288 = zext i32 %287 to i64
  %289 = add i64 %288, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %290 = inttoptr i64 %289 to i8*
  %291 = load i8, i8* %290, align 1
  %292 = zext i8 %291 to i32
  %293 = mul i32 %292, 65536
  %294 = or i32 %282, %293
  %295 = add i64 %285, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %296 = inttoptr i64 %295 to i8*
  %297 = load i8, i8* %296, align 1
  %298 = zext i8 %297 to i32
  %299 = mul i32 %298, 256
  %300 = or i32 %294, %299
  %301 = xor i32 %300, %120
  %302 = mul i32 %300, 8192
  %303 = udiv i32 %294, 524288
  %304 = or i32 %302, %303
  %305 = udiv i32 %300, 512
  %306 = mul i32 %300, 8388608
  %307 = or i32 %305, %306
  %308 = xor i32 %301, %304
  %309 = xor i32 %308, %307
  %310 = add i64 %3, 20
  %311 = inttoptr i64 %310 to i32*
  store i32 %309, i32* %311, align 4
  %312 = xor i32 %266, -1464879427
  %313 = xor i32 %312, %309
  %314 = urem i32 %313, 256
  %315 = zext i32 %314 to i64
  %316 = udiv i32 %313, 16777216
  %317 = zext i32 %316 to i64
  %318 = add i64 %315, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %319 = inttoptr i64 %318 to i8*
  %320 = load i8, i8* %319, align 1
  %321 = add i64 %317, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %322 = inttoptr i64 %321 to i8*
  %323 = load i8, i8* %322, align 1
  %324 = zext i8 %323 to i32
  %325 = mul i32 %324, 16777216
  %326 = zext i8 %320 to i32
  %327 = or i32 %325, %326
  %328 = udiv i32 %313, 256
  %329 = urem i32 %328, 256
  %330 = zext i32 %329 to i64
  %331 = udiv i32 %313, 65536
  %332 = urem i32 %331, 256
  %333 = zext i32 %332 to i64
  %334 = add i64 %333, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %335 = inttoptr i64 %334 to i8*
  %336 = load i8, i8* %335, align 1
  %337 = zext i8 %336 to i32
  %338 = mul i32 %337, 65536
  %339 = or i32 %327, %338
  %340 = add i64 %330, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %341 = inttoptr i64 %340 to i8*
  %342 = load i8, i8* %341, align 1
  %343 = zext i8 %342 to i32
  %344 = mul i32 %343, 256
  %345 = or i32 %339, %344
  %346 = xor i32 %345, %168
  %347 = mul i32 %345, 8192
  %348 = udiv i32 %339, 524288
  %349 = or i32 %347, %348
  %350 = udiv i32 %345, 512
  %351 = mul i32 %345, 8388608
  %352 = or i32 %350, %351
  %353 = xor i32 %346, %349
  %354 = xor i32 %353, %352
  %355 = add i64 %3, 24
  %356 = inttoptr i64 %355 to i32*
  store i32 %354, i32* %356, align 4
  %357 = xor i32 %309, %263
  %358 = xor i32 %357, -993275175
  %359 = xor i32 %358, %354
  %360 = urem i32 %359, 256
  %361 = zext i32 %360 to i64
  %362 = udiv i32 %359, 16777216
  %363 = zext i32 %362 to i64
  %364 = add i64 %361, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %365 = inttoptr i64 %364 to i8*
  %366 = load i8, i8* %365, align 1
  %367 = add i64 %363, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %368 = inttoptr i64 %367 to i8*
  %369 = load i8, i8* %368, align 1
  %370 = zext i8 %369 to i32
  %371 = mul i32 %370, 16777216
  %372 = zext i8 %366 to i32
  %373 = or i32 %371, %372
  %374 = udiv i32 %359, 256
  %375 = urem i32 %374, 256
  %376 = zext i32 %375 to i64
  %377 = udiv i32 %359, 65536
  %378 = urem i32 %377, 256
  %379 = zext i32 %378 to i64
  %380 = add i64 %379, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %381 = inttoptr i64 %380 to i8*
  %382 = load i8, i8* %381, align 1
  %383 = zext i8 %382 to i32
  %384 = mul i32 %383, 65536
  %385 = or i32 %373, %384
  %386 = add i64 %376, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %387 = inttoptr i64 %386 to i8*
  %388 = load i8, i8* %387, align 1
  %389 = zext i8 %388 to i32
  %390 = mul i32 %389, 256
  %391 = or i32 %385, %390
  %392 = xor i32 %391, %216
  %393 = mul i32 %391, 8192
  %394 = udiv i32 %385, 524288
  %395 = or i32 %393, %394
  %396 = udiv i32 %391, 512
  %397 = mul i32 %391, 8388608
  %398 = or i32 %396, %397
  %399 = xor i32 %392, %395
  %400 = xor i32 %399, %398
  %401 = add i64 %3, 28
  %402 = inttoptr i64 %401 to i32*
  store i32 %400, i32* %402, align 4
  %403 = xor i32 %354, %309
  %404 = xor i32 %403, -521670923
  %405 = xor i32 %404, %400
  %406 = urem i32 %405, 256
  %407 = zext i32 %406 to i64
  %408 = udiv i32 %405, 16777216
  %409 = zext i32 %408 to i64
  %410 = add i64 %407, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %411 = inttoptr i64 %410 to i8*
  %412 = load i8, i8* %411, align 1
  %413 = add i64 %409, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %414 = inttoptr i64 %413 to i8*
  %415 = load i8, i8* %414, align 1
  %416 = zext i8 %415 to i32
  %417 = mul i32 %416, 16777216
  %418 = zext i8 %412 to i32
  %419 = or i32 %417, %418
  %420 = udiv i32 %405, 65536
  %421 = urem i32 %420, 256
  %422 = zext i32 %421 to i64
  %423 = add i64 %422, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %424 = inttoptr i64 %423 to i8*
  %425 = load i8, i8* %424, align 1
  %426 = zext i8 %425 to i32
  %427 = mul i32 %426, 65536
  %428 = or i32 %419, %427
  %429 = udiv i32 %405, 256
  %430 = urem i32 %429, 256
  %431 = zext i32 %430 to i64
  %432 = add i64 %431, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %433 = inttoptr i64 %432 to i8*
  %434 = load i8, i8* %433, align 1
  %435 = zext i8 %434 to i32
  %436 = mul i32 %435, 256
  %437 = or i32 %428, %436
  %438 = xor i32 %437, %263
  %439 = mul i32 %437, 8192
  %440 = udiv i32 %428, 524288
  %441 = or i32 %439, %440
  %442 = udiv i32 %437, 512
  %443 = mul i32 %437, 8388608
  %444 = or i32 %442, %443
  %445 = xor i32 %438, %441
  %446 = xor i32 %445, %444
  %447 = add i64 %3, 32
  %448 = inttoptr i64 %447 to i32*
  store i32 %446, i32* %448, align 4
  %449 = xor i32 %400, %354
  %450 = xor i32 %449, -66909679
  %451 = xor i32 %450, %446
  %452 = urem i32 %451, 256
  %453 = zext i32 %452 to i64
  %454 = udiv i32 %451, 16777216
  %455 = zext i32 %454 to i64
  %456 = add i64 %453, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %457 = inttoptr i64 %456 to i8*
  %458 = load i8, i8* %457, align 1
  %459 = add i64 %455, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %460 = inttoptr i64 %459 to i8*
  %461 = load i8, i8* %460, align 1
  %462 = zext i8 %461 to i32
  %463 = mul i32 %462, 16777216
  %464 = zext i8 %458 to i32
  %465 = or i32 %463, %464
  %466 = udiv i32 %451, 256
  %467 = urem i32 %466, 256
  %468 = zext i32 %467 to i64
  %469 = udiv i32 %451, 65536
  %470 = add i64 %468, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %471 = inttoptr i64 %470 to i8*
  %472 = load i8, i8* %471, align 1
  %473 = urem i32 %469, 256
  %474 = zext i32 %473 to i64
  %475 = add i64 %474, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %476 = inttoptr i64 %475 to i8*
  %477 = load i8, i8* %476, align 1
  %478 = zext i8 %472 to i32
  %479 = mul i32 %478, 256
  %480 = zext i8 %477 to i32
  %481 = mul i32 %480, 65536
  %482 = or i32 %465, %481
  %483 = or i32 %482, %479
  %484 = xor i32 %483, %309
  %485 = mul i32 %483, 8192
  %486 = udiv i32 %482, 524288
  %487 = or i32 %485, %486
  %488 = udiv i32 %483, 512
  %489 = mul i32 %483, 8388608
  %490 = or i32 %488, %489
  %491 = xor i32 %484, %487
  %492 = xor i32 %491, %490
  %493 = add i64 %3, 36
  %494 = inttoptr i64 %493 to i32*
  store i32 %492, i32* %494, align 4
  %495 = xor i32 %446, %400
  %496 = xor i32 %495, 404694573
  %497 = xor i32 %496, %492
  %498 = udiv i32 %497, 16777216
  %499 = zext i32 %498 to i64
  %500 = add i64 %499, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %501 = inttoptr i64 %500 to i8*
  %502 = load i8, i8* %501, align 1
  %503 = urem i32 %497, 256
  %504 = zext i32 %503 to i64
  %505 = add i64 %504, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %506 = inttoptr i64 %505 to i8*
  %507 = load i8, i8* %506, align 1
  %508 = zext i8 %502 to i32
  %509 = mul i32 %508, 16777216
  %510 = zext i8 %507 to i32
  %511 = or i32 %509, %510
  %512 = udiv i32 %497, 65536
  %513 = urem i32 %512, 256
  %514 = zext i32 %513 to i64
  %515 = add i64 %514, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %516 = inttoptr i64 %515 to i8*
  %517 = load i8, i8* %516, align 1
  %518 = zext i8 %517 to i32
  %519 = mul i32 %518, 65536
  %520 = or i32 %511, %519
  %521 = udiv i32 %497, 256
  %522 = urem i32 %521, 256
  %523 = zext i32 %522 to i64
  %524 = add i64 %523, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %525 = inttoptr i64 %524 to i8*
  %526 = load i8, i8* %525, align 1
  %527 = zext i8 %526 to i32
  %528 = mul i32 %527, 256
  %529 = or i32 %520, %528
  %530 = xor i32 %529, %354
  %531 = mul i32 %529, 8192
  %532 = udiv i32 %520, 524288
  %533 = or i32 %531, %532
  %534 = udiv i32 %529, 512
  %535 = mul i32 %529, 8388608
  %536 = or i32 %534, %535
  %537 = xor i32 %530, %533
  %538 = xor i32 %537, %536
  %539 = add i64 %3, 40
  %540 = inttoptr i64 %539 to i32*
  store i32 %538, i32* %540, align 4
  %541 = xor i32 %492, %446
  %542 = xor i32 %541, 876298825
  %543 = xor i32 %542, %538
  %544 = urem i32 %543, 256
  %545 = zext i32 %544 to i64
  %546 = udiv i32 %543, 16777216
  %547 = zext i32 %546 to i64
  %548 = add i64 %545, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %549 = inttoptr i64 %548 to i8*
  %550 = load i8, i8* %549, align 1
  %551 = add i64 %547, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %552 = inttoptr i64 %551 to i8*
  %553 = load i8, i8* %552, align 1
  %554 = zext i8 %553 to i32
  %555 = mul i32 %554, 16777216
  %556 = zext i8 %550 to i32
  %557 = or i32 %555, %556
  %558 = udiv i32 %543, 256
  %559 = urem i32 %558, 256
  %560 = zext i32 %559 to i64
  %561 = udiv i32 %543, 65536
  %562 = urem i32 %561, 256
  %563 = zext i32 %562 to i64
  %564 = add i64 %563, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %565 = inttoptr i64 %564 to i8*
  %566 = load i8, i8* %565, align 1
  %567 = zext i8 %566 to i32
  %568 = mul i32 %567, 65536
  %569 = or i32 %557, %568
  %570 = add i64 %560, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %571 = inttoptr i64 %570 to i8*
  %572 = load i8, i8* %571, align 1
  %573 = zext i8 %572 to i32
  %574 = mul i32 %573, 256
  %575 = or i32 %569, %574
  %576 = xor i32 %575, %400
  %577 = mul i32 %575, 8192
  %578 = udiv i32 %569, 524288
  %579 = or i32 %577, %578
  %580 = udiv i32 %575, 512
  %581 = mul i32 %575, 8388608
  %582 = or i32 %580, %581
  %583 = xor i32 %576, %579
  %584 = xor i32 %583, %582
  %585 = add i64 %3, 44
  %586 = inttoptr i64 %585 to i32*
  store i32 %584, i32* %586, align 4
  %587 = xor i32 %538, %492
  %588 = xor i32 %587, 1347903077
  %589 = xor i32 %588, %584
  %590 = urem i32 %589, 256
  %591 = zext i32 %590 to i64
  %592 = udiv i32 %589, 16777216
  %593 = zext i32 %592 to i64
  %594 = add i64 %591, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %595 = inttoptr i64 %594 to i8*
  %596 = load i8, i8* %595, align 1
  %597 = add i64 %593, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %598 = inttoptr i64 %597 to i8*
  %599 = load i8, i8* %598, align 1
  %600 = zext i8 %599 to i32
  %601 = mul i32 %600, 16777216
  %602 = zext i8 %596 to i32
  %603 = or i32 %601, %602
  %604 = udiv i32 %589, 256
  %605 = urem i32 %604, 256
  %606 = zext i32 %605 to i64
  %607 = udiv i32 %589, 65536
  %608 = urem i32 %607, 256
  %609 = zext i32 %608 to i64
  %610 = add i64 %609, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %611 = inttoptr i64 %610 to i8*
  %612 = load i8, i8* %611, align 1
  %613 = zext i8 %612 to i32
  %614 = mul i32 %613, 65536
  %615 = or i32 %603, %614
  %616 = add i64 %606, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %617 = inttoptr i64 %616 to i8*
  %618 = load i8, i8* %617, align 1
  %619 = zext i8 %618 to i32
  %620 = mul i32 %619, 256
  %621 = or i32 %615, %620
  %622 = xor i32 %621, %446
  %623 = mul i32 %621, 8192
  %624 = udiv i32 %615, 524288
  %625 = or i32 %623, %624
  %626 = udiv i32 %621, 512
  %627 = mul i32 %621, 8388608
  %628 = or i32 %626, %627
  %629 = xor i32 %622, %625
  %630 = xor i32 %629, %628
  %631 = add i64 %3, 48
  %632 = inttoptr i64 %631 to i32*
  store i32 %630, i32* %632, align 4
  %633 = xor i32 %584, %538
  %634 = xor i32 %633, 1819507329
  %635 = xor i32 %634, %630
  %636 = urem i32 %635, 256
  %637 = zext i32 %636 to i64
  %638 = udiv i32 %635, 16777216
  %639 = zext i32 %638 to i64
  %640 = add i64 %637, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %641 = inttoptr i64 %640 to i8*
  %642 = load i8, i8* %641, align 1
  %643 = add i64 %639, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %644 = inttoptr i64 %643 to i8*
  %645 = load i8, i8* %644, align 1
  %646 = zext i8 %645 to i32
  %647 = mul i32 %646, 16777216
  %648 = zext i8 %642 to i32
  %649 = or i32 %647, %648
  %650 = udiv i32 %635, 256
  %651 = urem i32 %650, 256
  %652 = zext i32 %651 to i64
  %653 = udiv i32 %635, 65536
  %654 = urem i32 %653, 256
  %655 = zext i32 %654 to i64
  %656 = add i64 %655, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %657 = inttoptr i64 %656 to i8*
  %658 = load i8, i8* %657, align 1
  %659 = zext i8 %658 to i32
  %660 = mul i32 %659, 65536
  %661 = or i32 %649, %660
  %662 = add i64 %652, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %663 = inttoptr i64 %662 to i8*
  %664 = load i8, i8* %663, align 1
  %665 = zext i8 %664 to i32
  %666 = mul i32 %665, 256
  %667 = or i32 %661, %666
  %668 = xor i32 %667, %492
  %669 = mul i32 %667, 8192
  %670 = udiv i32 %661, 524288
  %671 = or i32 %669, %670
  %672 = udiv i32 %667, 512
  %673 = mul i32 %667, 8388608
  %674 = or i32 %672, %673
  %675 = xor i32 %668, %671
  %676 = xor i32 %675, %674
  %677 = add i64 %3, 52
  %678 = inttoptr i64 %677 to i32*
  store i32 %676, i32* %678, align 4
  %679 = xor i32 %630, %584
  %680 = xor i32 %679, -2003855715
  %681 = xor i32 %680, %676
  %682 = urem i32 %681, 256
  %683 = zext i32 %682 to i64
  %684 = udiv i32 %681, 16777216
  %685 = zext i32 %684 to i64
  %686 = add i64 %683, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %687 = inttoptr i64 %686 to i8*
  %688 = load i8, i8* %687, align 1
  %689 = add i64 %685, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %690 = inttoptr i64 %689 to i8*
  %691 = load i8, i8* %690, align 1
  %692 = zext i8 %691 to i32
  %693 = mul i32 %692, 16777216
  %694 = zext i8 %688 to i32
  %695 = or i32 %693, %694
  %696 = udiv i32 %681, 256
  %697 = urem i32 %696, 256
  %698 = zext i32 %697 to i64
  %699 = udiv i32 %681, 65536
  %700 = urem i32 %699, 256
  %701 = zext i32 %700 to i64
  %702 = add i64 %701, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %703 = inttoptr i64 %702 to i8*
  %704 = load i8, i8* %703, align 1
  %705 = zext i8 %704 to i32
  %706 = mul i32 %705, 65536
  %707 = or i32 %695, %706
  %708 = add i64 %698, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %709 = inttoptr i64 %708 to i8*
  %710 = load i8, i8* %709, align 1
  %711 = zext i8 %710 to i32
  %712 = mul i32 %711, 256
  %713 = or i32 %707, %712
  %714 = xor i32 %713, %538
  %715 = mul i32 %713, 8192
  %716 = udiv i32 %707, 524288
  %717 = or i32 %715, %716
  %718 = udiv i32 %713, 512
  %719 = mul i32 %713, 8388608
  %720 = or i32 %718, %719
  %721 = xor i32 %714, %717
  %722 = xor i32 %721, %720
  %723 = add i64 %3, 56
  %724 = inttoptr i64 %723 to i32*
  store i32 %722, i32* %724, align 4
  %725 = xor i32 %676, %630
  %726 = xor i32 %725, -1532251463
  %727 = xor i32 %726, %722
  %728 = urem i32 %727, 256
  %729 = zext i32 %728 to i64
  %730 = udiv i32 %727, 16777216
  %731 = zext i32 %730 to i64
  %732 = add i64 %729, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %733 = inttoptr i64 %732 to i8*
  %734 = load i8, i8* %733, align 1
  %735 = add i64 %731, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %736 = inttoptr i64 %735 to i8*
  %737 = load i8, i8* %736, align 1
  %738 = zext i8 %737 to i32
  %739 = mul i32 %738, 16777216
  %740 = zext i8 %734 to i32
  %741 = or i32 %739, %740
  %742 = udiv i32 %727, 256
  %743 = urem i32 %742, 256
  %744 = zext i32 %743 to i64
  %745 = udiv i32 %727, 65536
  %746 = urem i32 %745, 256
  %747 = zext i32 %746 to i64
  %748 = add i64 %747, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %749 = inttoptr i64 %748 to i8*
  %750 = load i8, i8* %749, align 1
  %751 = zext i8 %750 to i32
  %752 = mul i32 %751, 65536
  %753 = or i32 %741, %752
  %754 = add i64 %744, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %755 = inttoptr i64 %754 to i8*
  %756 = load i8, i8* %755, align 1
  %757 = zext i8 %756 to i32
  %758 = mul i32 %757, 256
  %759 = or i32 %753, %758
  %760 = xor i32 %759, %584
  %761 = mul i32 %759, 8192
  %762 = udiv i32 %753, 524288
  %763 = or i32 %761, %762
  %764 = udiv i32 %759, 512
  %765 = mul i32 %759, 8388608
  %766 = or i32 %764, %765
  %767 = xor i32 %760, %763
  %768 = xor i32 %767, %766
  %769 = add i64 %3, 60
  %770 = inttoptr i64 %769 to i32*
  store i32 %768, i32* %770, align 4
  %771 = xor i32 %722, %676
  %772 = xor i32 %771, -1060647211
  %773 = xor i32 %772, %768
  %774 = urem i32 %773, 256
  %775 = zext i32 %774 to i64
  %776 = udiv i32 %773, 16777216
  %777 = zext i32 %776 to i64
  %778 = add i64 %775, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %779 = inttoptr i64 %778 to i8*
  %780 = load i8, i8* %779, align 1
  %781 = add i64 %777, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %782 = inttoptr i64 %781 to i8*
  %783 = load i8, i8* %782, align 1
  %784 = zext i8 %783 to i32
  %785 = mul i32 %784, 16777216
  %786 = zext i8 %780 to i32
  %787 = or i32 %785, %786
  %788 = udiv i32 %773, 256
  %789 = urem i32 %788, 256
  %790 = zext i32 %789 to i64
  %791 = udiv i32 %773, 65536
  %792 = urem i32 %791, 256
  %793 = zext i32 %792 to i64
  %794 = add i64 %793, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %795 = inttoptr i64 %794 to i8*
  %796 = load i8, i8* %795, align 1
  %797 = zext i8 %796 to i32
  %798 = mul i32 %797, 65536
  %799 = or i32 %787, %798
  %800 = add i64 %790, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %801 = inttoptr i64 %800 to i8*
  %802 = load i8, i8* %801, align 1
  %803 = zext i8 %802 to i32
  %804 = mul i32 %803, 256
  %805 = or i32 %799, %804
  %806 = xor i32 %805, %630
  %807 = mul i32 %805, 8192
  %808 = udiv i32 %799, 524288
  %809 = or i32 %807, %808
  %810 = udiv i32 %805, 512
  %811 = mul i32 %805, 8388608
  %812 = or i32 %810, %811
  %813 = xor i32 %806, %809
  %814 = xor i32 %813, %812
  %815 = add i64 %3, 64
  %816 = inttoptr i64 %815 to i32*
  store i32 %814, i32* %816, align 4
  %817 = xor i32 %768, %722
  %818 = xor i32 %817, -589042959
  %819 = xor i32 %818, %814
  %820 = urem i32 %819, 256
  %821 = zext i32 %820 to i64
  %822 = udiv i32 %819, 16777216
  %823 = zext i32 %822 to i64
  %824 = add i64 %821, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %825 = inttoptr i64 %824 to i8*
  %826 = load i8, i8* %825, align 1
  %827 = add i64 %823, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %828 = inttoptr i64 %827 to i8*
  %829 = load i8, i8* %828, align 1
  %830 = zext i8 %829 to i32
  %831 = mul i32 %830, 16777216
  %832 = zext i8 %826 to i32
  %833 = or i32 %831, %832
  %834 = udiv i32 %819, 256
  %835 = urem i32 %834, 256
  %836 = zext i32 %835 to i64
  %837 = udiv i32 %819, 65536
  %838 = urem i32 %837, 256
  %839 = zext i32 %838 to i64
  %840 = add i64 %839, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %841 = inttoptr i64 %840 to i8*
  %842 = load i8, i8* %841, align 1
  %843 = zext i8 %842 to i32
  %844 = mul i32 %843, 65536
  %845 = or i32 %833, %844
  %846 = add i64 %836, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %847 = inttoptr i64 %846 to i8*
  %848 = load i8, i8* %847, align 1
  %849 = zext i8 %848 to i32
  %850 = mul i32 %849, 256
  %851 = or i32 %845, %850
  %852 = xor i32 %851, %676
  %853 = mul i32 %851, 8192
  %854 = udiv i32 %845, 524288
  %855 = or i32 %853, %854
  %856 = udiv i32 %851, 512
  %857 = mul i32 %851, 8388608
  %858 = or i32 %856, %857
  %859 = xor i32 %852, %855
  %860 = xor i32 %859, %858
  %861 = add i64 %3, 68
  %862 = inttoptr i64 %861 to i32*
  store i32 %860, i32* %862, align 4
  %863 = xor i32 %814, %768
  %864 = xor i32 %863, -117504499
  %865 = xor i32 %864, %860
  %866 = urem i32 %865, 256
  %867 = zext i32 %866 to i64
  %868 = udiv i32 %865, 16777216
  %869 = zext i32 %868 to i64
  %870 = add i64 %867, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %871 = inttoptr i64 %870 to i8*
  %872 = load i8, i8* %871, align 1
  %873 = add i64 %869, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %874 = inttoptr i64 %873 to i8*
  %875 = load i8, i8* %874, align 1
  %876 = zext i8 %875 to i32
  %877 = mul i32 %876, 16777216
  %878 = zext i8 %872 to i32
  %879 = or i32 %877, %878
  %880 = udiv i32 %865, 256
  %881 = urem i32 %880, 256
  %882 = zext i32 %881 to i64
  %883 = udiv i32 %865, 65536
  %884 = urem i32 %883, 256
  %885 = zext i32 %884 to i64
  %886 = add i64 %885, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %887 = inttoptr i64 %886 to i8*
  %888 = load i8, i8* %887, align 1
  %889 = zext i8 %888 to i32
  %890 = mul i32 %889, 65536
  %891 = or i32 %879, %890
  %892 = add i64 %882, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %893 = inttoptr i64 %892 to i8*
  %894 = load i8, i8* %893, align 1
  %895 = zext i8 %894 to i32
  %896 = mul i32 %895, 256
  %897 = or i32 %891, %896
  %898 = xor i32 %897, %722
  %899 = mul i32 %897, 8192
  %900 = udiv i32 %891, 524288
  %901 = or i32 %899, %900
  %902 = udiv i32 %897, 512
  %903 = mul i32 %897, 8388608
  %904 = or i32 %902, %903
  %905 = xor i32 %898, %901
  %906 = xor i32 %905, %904
  %907 = add i64 %3, 72
  %908 = inttoptr i64 %907 to i32*
  store i32 %906, i32* %908, align 4
  %909 = xor i32 %860, %814
  %910 = xor i32 %909, 337322537
  %911 = xor i32 %910, %906
  %912 = urem i32 %911, 256
  %913 = zext i32 %912 to i64
  %914 = udiv i32 %911, 16777216
  %915 = zext i32 %914 to i64
  %916 = add i64 %913, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %917 = inttoptr i64 %916 to i8*
  %918 = load i8, i8* %917, align 1
  %919 = add i64 %915, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %920 = inttoptr i64 %919 to i8*
  %921 = load i8, i8* %920, align 1
  %922 = zext i8 %921 to i32
  %923 = mul i32 %922, 16777216
  %924 = zext i8 %918 to i32
  %925 = or i32 %923, %924
  %926 = udiv i32 %911, 256
  %927 = urem i32 %926, 256
  %928 = zext i32 %927 to i64
  %929 = udiv i32 %911, 65536
  %930 = urem i32 %929, 256
  %931 = zext i32 %930 to i64
  %932 = add i64 %931, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %933 = inttoptr i64 %932 to i8*
  %934 = load i8, i8* %933, align 1
  %935 = zext i8 %934 to i32
  %936 = mul i32 %935, 65536
  %937 = or i32 %925, %936
  %938 = add i64 %928, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %939 = inttoptr i64 %938 to i8*
  %940 = load i8, i8* %939, align 1
  %941 = zext i8 %940 to i32
  %942 = mul i32 %941, 256
  %943 = or i32 %937, %942
  %944 = xor i32 %943, %768
  %945 = mul i32 %943, 8192
  %946 = udiv i32 %937, 524288
  %947 = or i32 %945, %946
  %948 = udiv i32 %943, 512
  %949 = mul i32 %943, 8388608
  %950 = or i32 %948, %949
  %951 = xor i32 %944, %947
  %952 = xor i32 %951, %950
  %953 = add i64 %3, 76
  %954 = inttoptr i64 %953 to i32*
  store i32 %952, i32* %954, align 4
  %955 = xor i32 %906, %860
  %956 = xor i32 %955, 808926789
  %957 = xor i32 %956, %952
  %958 = urem i32 %957, 256
  %959 = zext i32 %958 to i64
  %960 = udiv i32 %957, 16777216
  %961 = zext i32 %960 to i64
  %962 = add i64 %959, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %963 = inttoptr i64 %962 to i8*
  %964 = load i8, i8* %963, align 1
  %965 = add i64 %961, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %966 = inttoptr i64 %965 to i8*
  %967 = load i8, i8* %966, align 1
  %968 = zext i8 %967 to i32
  %969 = mul i32 %968, 16777216
  %970 = zext i8 %964 to i32
  %971 = or i32 %969, %970
  %972 = udiv i32 %957, 256
  %973 = urem i32 %972, 256
  %974 = zext i32 %973 to i64
  %975 = udiv i32 %957, 65536
  %976 = urem i32 %975, 256
  %977 = zext i32 %976 to i64
  %978 = add i64 %977, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %979 = inttoptr i64 %978 to i8*
  %980 = load i8, i8* %979, align 1
  %981 = zext i8 %980 to i32
  %982 = mul i32 %981, 65536
  %983 = or i32 %971, %982
  %984 = add i64 %974, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %985 = inttoptr i64 %984 to i8*
  %986 = load i8, i8* %985, align 1
  %987 = zext i8 %986 to i32
  %988 = mul i32 %987, 256
  %989 = or i32 %983, %988
  %990 = xor i32 %989, %814
  %991 = mul i32 %989, 8192
  %992 = udiv i32 %983, 524288
  %993 = or i32 %991, %992
  %994 = udiv i32 %989, 512
  %995 = mul i32 %989, 8388608
  %996 = or i32 %994, %995
  %997 = xor i32 %990, %993
  %998 = xor i32 %997, %996
  %999 = add i64 %3, 80
  %1000 = inttoptr i64 %999 to i32*
  store i32 %998, i32* %1000, align 4
  %1001 = xor i32 %952, %906
  %1002 = xor i32 %1001, 1280531041
  %1003 = xor i32 %1002, %998
  %1004 = urem i32 %1003, 256
  %1005 = zext i32 %1004 to i64
  %1006 = udiv i32 %1003, 16777216
  %1007 = zext i32 %1006 to i64
  %1008 = add i64 %1005, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1009 = inttoptr i64 %1008 to i8*
  %1010 = load i8, i8* %1009, align 1
  %1011 = add i64 %1007, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1012 = inttoptr i64 %1011 to i8*
  %1013 = load i8, i8* %1012, align 1
  %1014 = zext i8 %1013 to i32
  %1015 = mul i32 %1014, 16777216
  %1016 = zext i8 %1010 to i32
  %1017 = or i32 %1015, %1016
  %1018 = udiv i32 %1003, 256
  %1019 = urem i32 %1018, 256
  %1020 = zext i32 %1019 to i64
  %1021 = udiv i32 %1003, 65536
  %1022 = urem i32 %1021, 256
  %1023 = zext i32 %1022 to i64
  %1024 = add i64 %1023, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1025 = inttoptr i64 %1024 to i8*
  %1026 = load i8, i8* %1025, align 1
  %1027 = zext i8 %1026 to i32
  %1028 = mul i32 %1027, 65536
  %1029 = or i32 %1017, %1028
  %1030 = add i64 %1020, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1031 = inttoptr i64 %1030 to i8*
  %1032 = load i8, i8* %1031, align 1
  %1033 = zext i8 %1032 to i32
  %1034 = mul i32 %1033, 256
  %1035 = or i32 %1029, %1034
  %1036 = xor i32 %1035, %860
  %1037 = mul i32 %1035, 8192
  %1038 = udiv i32 %1029, 524288
  %1039 = or i32 %1037, %1038
  %1040 = udiv i32 %1035, 512
  %1041 = mul i32 %1035, 8388608
  %1042 = or i32 %1040, %1041
  %1043 = xor i32 %1036, %1039
  %1044 = xor i32 %1043, %1042
  %1045 = add i64 %3, 84
  %1046 = inttoptr i64 %1045 to i32*
  store i32 %1044, i32* %1046, align 4
  %1047 = xor i32 %998, %952
  %1048 = xor i32 %1047, 1752135293
  %1049 = xor i32 %1048, %1044
  %1050 = urem i32 %1049, 256
  %1051 = zext i32 %1050 to i64
  %1052 = udiv i32 %1049, 16777216
  %1053 = zext i32 %1052 to i64
  %1054 = add i64 %1051, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1055 = inttoptr i64 %1054 to i8*
  %1056 = load i8, i8* %1055, align 1
  %1057 = add i64 %1053, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1058 = inttoptr i64 %1057 to i8*
  %1059 = load i8, i8* %1058, align 1
  %1060 = zext i8 %1059 to i32
  %1061 = mul i32 %1060, 16777216
  %1062 = zext i8 %1056 to i32
  %1063 = or i32 %1061, %1062
  %1064 = udiv i32 %1049, 65536
  %1065 = urem i32 %1064, 256
  %1066 = zext i32 %1065 to i64
  %1067 = add i64 %1066, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1068 = inttoptr i64 %1067 to i8*
  %1069 = load i8, i8* %1068, align 1
  %1070 = zext i8 %1069 to i32
  %1071 = mul i32 %1070, 65536
  %1072 = or i32 %1063, %1071
  %1073 = udiv i32 %1049, 256
  %1074 = urem i32 %1073, 256
  %1075 = zext i32 %1074 to i64
  %1076 = add i64 %1075, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1077 = inttoptr i64 %1076 to i8*
  %1078 = load i8, i8* %1077, align 1
  %1079 = zext i8 %1078 to i32
  %1080 = mul i32 %1079, 256
  %1081 = or i32 %1072, %1080
  %1082 = xor i32 %1081, %906
  %1083 = mul i32 %1081, 8192
  %1084 = udiv i32 %1072, 524288
  %1085 = or i32 %1083, %1084
  %1086 = udiv i32 %1081, 512
  %1087 = mul i32 %1081, 8388608
  %1088 = or i32 %1086, %1087
  %1089 = xor i32 %1082, %1085
  %1090 = xor i32 %1089, %1088
  %1091 = add i64 %3, 88
  %1092 = inttoptr i64 %1091 to i32*
  store i32 %1090, i32* %1092, align 4
  %1093 = xor i32 %1044, %998
  %1094 = xor i32 %1093, -2071227751
  %1095 = xor i32 %1094, %1090
  %1096 = urem i32 %1095, 256
  %1097 = zext i32 %1096 to i64
  %1098 = udiv i32 %1095, 16777216
  %1099 = zext i32 %1098 to i64
  %1100 = add i64 %1097, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1101 = inttoptr i64 %1100 to i8*
  %1102 = load i8, i8* %1101, align 1
  %1103 = add i64 %1099, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1104 = inttoptr i64 %1103 to i8*
  %1105 = load i8, i8* %1104, align 1
  %1106 = zext i8 %1105 to i32
  %1107 = mul i32 %1106, 16777216
  %1108 = zext i8 %1102 to i32
  %1109 = or i32 %1107, %1108
  %1110 = udiv i32 %1095, 65536
  %1111 = urem i32 %1110, 256
  %1112 = zext i32 %1111 to i64
  %1113 = add i64 %1112, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1114 = inttoptr i64 %1113 to i8*
  %1115 = load i8, i8* %1114, align 1
  %1116 = zext i8 %1115 to i32
  %1117 = mul i32 %1116, 65536
  %1118 = or i32 %1109, %1117
  %1119 = udiv i32 %1095, 256
  %1120 = urem i32 %1119, 256
  %1121 = zext i32 %1120 to i64
  %1122 = add i64 %1121, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1123 = inttoptr i64 %1122 to i8*
  %1124 = load i8, i8* %1123, align 1
  %1125 = zext i8 %1124 to i32
  %1126 = mul i32 %1125, 256
  %1127 = or i32 %1118, %1126
  %1128 = xor i32 %1127, %952
  %1129 = mul i32 %1127, 8192
  %1130 = udiv i32 %1118, 524288
  %1131 = or i32 %1129, %1130
  %1132 = udiv i32 %1127, 512
  %1133 = mul i32 %1127, 8388608
  %1134 = or i32 %1132, %1133
  %1135 = xor i32 %1128, %1131
  %1136 = xor i32 %1135, %1134
  %1137 = add i64 %3, 92
  %1138 = inttoptr i64 %1137 to i32*
  store i32 %1136, i32* %1138, align 4
  %1139 = xor i32 %1090, %1044
  %1140 = xor i32 %1139, -1599623499
  %1141 = xor i32 %1140, %1136
  %1142 = urem i32 %1141, 256
  %1143 = zext i32 %1142 to i64
  %1144 = udiv i32 %1141, 16777216
  %1145 = zext i32 %1144 to i64
  %1146 = add i64 %1143, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1147 = inttoptr i64 %1146 to i8*
  %1148 = load i8, i8* %1147, align 1
  %1149 = add i64 %1145, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1150 = inttoptr i64 %1149 to i8*
  %1151 = load i8, i8* %1150, align 1
  %1152 = zext i8 %1151 to i32
  %1153 = mul i32 %1152, 16777216
  %1154 = zext i8 %1148 to i32
  %1155 = or i32 %1153, %1154
  %1156 = udiv i32 %1141, 256
  %1157 = urem i32 %1156, 256
  %1158 = zext i32 %1157 to i64
  %1159 = udiv i32 %1141, 65536
  %1160 = urem i32 %1159, 256
  %1161 = zext i32 %1160 to i64
  %1162 = add i64 %1161, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1163 = inttoptr i64 %1162 to i8*
  %1164 = load i8, i8* %1163, align 1
  %1165 = zext i8 %1164 to i32
  %1166 = mul i32 %1165, 65536
  %1167 = or i32 %1155, %1166
  %1168 = add i64 %1158, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1169 = inttoptr i64 %1168 to i8*
  %1170 = load i8, i8* %1169, align 1
  %1171 = zext i8 %1170 to i32
  %1172 = mul i32 %1171, 256
  %1173 = or i32 %1167, %1172
  %1174 = xor i32 %1173, %998
  %1175 = mul i32 %1173, 8192
  %1176 = udiv i32 %1167, 524288
  %1177 = or i32 %1175, %1176
  %1178 = udiv i32 %1173, 512
  %1179 = mul i32 %1173, 8388608
  %1180 = or i32 %1178, %1179
  %1181 = xor i32 %1174, %1177
  %1182 = xor i32 %1181, %1180
  %1183 = add i64 %3, 96
  %1184 = inttoptr i64 %1183 to i32*
  store i32 %1182, i32* %1184, align 4
  %1185 = xor i32 %1136, %1090
  %1186 = xor i32 %1185, -1128019247
  %1187 = xor i32 %1186, %1182
  %1188 = urem i32 %1187, 256
  %1189 = zext i32 %1188 to i64
  %1190 = udiv i32 %1187, 16777216
  %1191 = zext i32 %1190 to i64
  %1192 = add i64 %1189, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1193 = inttoptr i64 %1192 to i8*
  %1194 = load i8, i8* %1193, align 1
  %1195 = add i64 %1191, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1196 = inttoptr i64 %1195 to i8*
  %1197 = load i8, i8* %1196, align 1
  %1198 = zext i8 %1197 to i32
  %1199 = mul i32 %1198, 16777216
  %1200 = zext i8 %1194 to i32
  %1201 = or i32 %1199, %1200
  %1202 = udiv i32 %1187, 256
  %1203 = urem i32 %1202, 256
  %1204 = zext i32 %1203 to i64
  %1205 = udiv i32 %1187, 65536
  %1206 = urem i32 %1205, 256
  %1207 = zext i32 %1206 to i64
  %1208 = add i64 %1207, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1209 = inttoptr i64 %1208 to i8*
  %1210 = load i8, i8* %1209, align 1
  %1211 = zext i8 %1210 to i32
  %1212 = mul i32 %1211, 65536
  %1213 = or i32 %1201, %1212
  %1214 = add i64 %1204, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1215 = inttoptr i64 %1214 to i8*
  %1216 = load i8, i8* %1215, align 1
  %1217 = zext i8 %1216 to i32
  %1218 = mul i32 %1217, 256
  %1219 = or i32 %1213, %1218
  %1220 = xor i32 %1219, %1044
  %1221 = mul i32 %1219, 8192
  %1222 = udiv i32 %1213, 524288
  %1223 = or i32 %1221, %1222
  %1224 = udiv i32 %1219, 512
  %1225 = mul i32 %1219, 8388608
  %1226 = or i32 %1224, %1225
  %1227 = xor i32 %1220, %1223
  %1228 = xor i32 %1227, %1226
  %1229 = add i64 %3, 100
  %1230 = inttoptr i64 %1229 to i32*
  store i32 %1228, i32* %1230, align 4
  %1231 = xor i32 %1182, %1136
  %1232 = xor i32 %1231, -656414995
  %1233 = xor i32 %1232, %1228
  %1234 = urem i32 %1233, 256
  %1235 = zext i32 %1234 to i64
  %1236 = udiv i32 %1233, 16777216
  %1237 = zext i32 %1236 to i64
  %1238 = add i64 %1235, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1239 = inttoptr i64 %1238 to i8*
  %1240 = load i8, i8* %1239, align 1
  %1241 = add i64 %1237, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1242 = inttoptr i64 %1241 to i8*
  %1243 = load i8, i8* %1242, align 1
  %1244 = zext i8 %1243 to i32
  %1245 = mul i32 %1244, 16777216
  %1246 = zext i8 %1240 to i32
  %1247 = or i32 %1245, %1246
  %1248 = udiv i32 %1233, 256
  %1249 = urem i32 %1248, 256
  %1250 = zext i32 %1249 to i64
  %1251 = udiv i32 %1233, 65536
  %1252 = urem i32 %1251, 256
  %1253 = zext i32 %1252 to i64
  %1254 = add i64 %1253, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1255 = inttoptr i64 %1254 to i8*
  %1256 = load i8, i8* %1255, align 1
  %1257 = zext i8 %1256 to i32
  %1258 = mul i32 %1257, 65536
  %1259 = or i32 %1247, %1258
  %1260 = add i64 %1250, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1261 = inttoptr i64 %1260 to i8*
  %1262 = load i8, i8* %1261, align 1
  %1263 = zext i8 %1262 to i32
  %1264 = mul i32 %1263, 256
  %1265 = or i32 %1259, %1264
  %1266 = xor i32 %1265, %1090
  %1267 = mul i32 %1265, 8192
  %1268 = udiv i32 %1259, 524288
  %1269 = or i32 %1267, %1268
  %1270 = udiv i32 %1265, 512
  %1271 = mul i32 %1265, 8388608
  %1272 = or i32 %1270, %1271
  %1273 = xor i32 %1266, %1269
  %1274 = xor i32 %1273, %1272
  %1275 = add i64 %3, 104
  %1276 = inttoptr i64 %1275 to i32*
  store i32 %1274, i32* %1276, align 4
  %1277 = xor i32 %1228, %1182
  %1278 = xor i32 %1277, -184876535
  %1279 = xor i32 %1278, %1274
  %1280 = urem i32 %1279, 256
  %1281 = zext i32 %1280 to i64
  %1282 = udiv i32 %1279, 16777216
  %1283 = zext i32 %1282 to i64
  %1284 = add i64 %1281, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1285 = inttoptr i64 %1284 to i8*
  %1286 = load i8, i8* %1285, align 1
  %1287 = add i64 %1283, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1288 = inttoptr i64 %1287 to i8*
  %1289 = load i8, i8* %1288, align 1
  %1290 = zext i8 %1289 to i32
  %1291 = mul i32 %1290, 16777216
  %1292 = zext i8 %1286 to i32
  %1293 = or i32 %1291, %1292
  %1294 = udiv i32 %1279, 65536
  %1295 = urem i32 %1294, 256
  %1296 = zext i32 %1295 to i64
  %1297 = add i64 %1296, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1298 = inttoptr i64 %1297 to i8*
  %1299 = load i8, i8* %1298, align 1
  %1300 = zext i8 %1299 to i32
  %1301 = mul i32 %1300, 65536
  %1302 = or i32 %1293, %1301
  %1303 = udiv i32 %1279, 256
  %1304 = urem i32 %1303, 256
  %1305 = zext i32 %1304 to i64
  %1306 = add i64 %1305, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1307 = inttoptr i64 %1306 to i8*
  %1308 = load i8, i8* %1307, align 1
  %1309 = zext i8 %1308 to i32
  %1310 = mul i32 %1309, 256
  %1311 = or i32 %1302, %1310
  %1312 = xor i32 %1311, %1136
  %1313 = mul i32 %1311, 8192
  %1314 = udiv i32 %1302, 524288
  %1315 = or i32 %1313, %1314
  %1316 = udiv i32 %1311, 512
  %1317 = mul i32 %1311, 8388608
  %1318 = or i32 %1316, %1317
  %1319 = xor i32 %1312, %1315
  %1320 = xor i32 %1319, %1318
  %1321 = add i64 %3, 108
  %1322 = inttoptr i64 %1321 to i32*
  store i32 %1320, i32* %1322, align 4
  %1323 = xor i32 %1274, %1228
  %1324 = xor i32 %1323, 269950501
  %1325 = xor i32 %1324, %1320
  %1326 = udiv i32 %1325, 16777216
  %1327 = zext i32 %1326 to i64
  %1328 = add i64 %1327, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1329 = inttoptr i64 %1328 to i8*
  %1330 = load i8, i8* %1329, align 1
  %1331 = urem i32 %1325, 256
  %1332 = zext i32 %1331 to i64
  %1333 = add i64 %1332, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1334 = inttoptr i64 %1333 to i8*
  %1335 = load i8, i8* %1334, align 1
  %1336 = zext i8 %1330 to i32
  %1337 = mul i32 %1336, 16777216
  %1338 = zext i8 %1335 to i32
  %1339 = or i32 %1337, %1338
  %1340 = udiv i32 %1325, 256
  %1341 = urem i32 %1340, 256
  %1342 = zext i32 %1341 to i64
  %1343 = udiv i32 %1325, 65536
  %1344 = add i64 %1342, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1345 = inttoptr i64 %1344 to i8*
  %1346 = load i8, i8* %1345, align 1
  %1347 = urem i32 %1343, 256
  %1348 = zext i32 %1347 to i64
  %1349 = add i64 %1348, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1350 = inttoptr i64 %1349 to i8*
  %1351 = load i8, i8* %1350, align 1
  %1352 = zext i8 %1346 to i32
  %1353 = mul i32 %1352, 256
  %1354 = zext i8 %1351 to i32
  %1355 = mul i32 %1354, 65536
  %1356 = or i32 %1339, %1355
  %1357 = or i32 %1356, %1353
  %1358 = xor i32 %1357, %1182
  %1359 = mul i32 %1357, 8192
  %1360 = udiv i32 %1356, 524288
  %1361 = or i32 %1359, %1360
  %1362 = udiv i32 %1357, 512
  %1363 = mul i32 %1357, 8388608
  %1364 = or i32 %1362, %1363
  %1365 = xor i32 %1358, %1361
  %1366 = xor i32 %1365, %1364
  %1367 = add i64 %3, 112
  %1368 = inttoptr i64 %1367 to i32*
  store i32 %1366, i32* %1368, align 4
  %1369 = xor i32 %1320, %1274
  %1370 = xor i32 %1369, 741554753
  %1371 = xor i32 %1370, %1366
  %1372 = urem i32 %1371, 256
  %1373 = zext i32 %1372 to i64
  %1374 = udiv i32 %1371, 16777216
  %1375 = zext i32 %1374 to i64
  %1376 = add i64 %1373, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1377 = inttoptr i64 %1376 to i8*
  %1378 = load i8, i8* %1377, align 1
  %1379 = add i64 %1375, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1380 = inttoptr i64 %1379 to i8*
  %1381 = load i8, i8* %1380, align 1
  %1382 = zext i8 %1381 to i32
  %1383 = mul i32 %1382, 16777216
  %1384 = zext i8 %1378 to i32
  %1385 = or i32 %1383, %1384
  %1386 = udiv i32 %1371, 256
  %1387 = urem i32 %1386, 256
  %1388 = zext i32 %1387 to i64
  %1389 = udiv i32 %1371, 65536
  %1390 = add i64 %1388, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1391 = inttoptr i64 %1390 to i8*
  %1392 = load i8, i8* %1391, align 1
  %1393 = urem i32 %1389, 256
  %1394 = zext i32 %1393 to i64
  %1395 = add i64 %1394, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1396 = inttoptr i64 %1395 to i8*
  %1397 = load i8, i8* %1396, align 1
  %1398 = zext i8 %1392 to i32
  %1399 = mul i32 %1398, 256
  %1400 = zext i8 %1397 to i32
  %1401 = mul i32 %1400, 65536
  %1402 = or i32 %1385, %1401
  %1403 = or i32 %1402, %1399
  %1404 = xor i32 %1403, %1228
  %1405 = mul i32 %1403, 8192
  %1406 = udiv i32 %1402, 524288
  %1407 = or i32 %1405, %1406
  %1408 = udiv i32 %1403, 512
  %1409 = mul i32 %1403, 8388608
  %1410 = or i32 %1408, %1409
  %1411 = xor i32 %1404, %1407
  %1412 = xor i32 %1411, %1410
  %1413 = add i64 %3, 116
  %1414 = inttoptr i64 %1413 to i32*
  store i32 %1412, i32* %1414, align 4
  %1415 = xor i32 %1366, %1320
  %1416 = xor i32 %1415, 1213159005
  %1417 = xor i32 %1416, %1412
  %1418 = urem i32 %1417, 256
  %1419 = zext i32 %1418 to i64
  %1420 = udiv i32 %1417, 16777216
  %1421 = zext i32 %1420 to i64
  %1422 = add i64 %1419, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1423 = inttoptr i64 %1422 to i8*
  %1424 = load i8, i8* %1423, align 1
  %1425 = add i64 %1421, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1426 = inttoptr i64 %1425 to i8*
  %1427 = load i8, i8* %1426, align 1
  %1428 = zext i8 %1427 to i32
  %1429 = mul i32 %1428, 16777216
  %1430 = zext i8 %1424 to i32
  %1431 = or i32 %1429, %1430
  %1432 = udiv i32 %1417, 256
  %1433 = urem i32 %1432, 256
  %1434 = zext i32 %1433 to i64
  %1435 = udiv i32 %1417, 65536
  %1436 = add i64 %1434, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1437 = inttoptr i64 %1436 to i8*
  %1438 = load i8, i8* %1437, align 1
  %1439 = urem i32 %1435, 256
  %1440 = zext i32 %1439 to i64
  %1441 = add i64 %1440, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1442 = inttoptr i64 %1441 to i8*
  %1443 = load i8, i8* %1442, align 1
  %1444 = zext i8 %1438 to i32
  %1445 = mul i32 %1444, 256
  %1446 = zext i8 %1443 to i32
  %1447 = mul i32 %1446, 65536
  %1448 = or i32 %1431, %1447
  %1449 = or i32 %1448, %1445
  %1450 = xor i32 %1449, %1274
  %1451 = mul i32 %1449, 8192
  %1452 = udiv i32 %1448, 524288
  %1453 = or i32 %1451, %1452
  %1454 = udiv i32 %1449, 512
  %1455 = mul i32 %1449, 8388608
  %1456 = or i32 %1454, %1455
  %1457 = xor i32 %1450, %1453
  %1458 = xor i32 %1457, %1456
  %1459 = add i64 %3, 120
  %1460 = inttoptr i64 %1459 to i32*
  store i32 %1458, i32* %1460, align 4
  %1461 = xor i32 %1412, %1366
  %1462 = xor i32 %1461, 1684763257
  %1463 = xor i32 %1462, %1458
  %1464 = urem i32 %1463, 256
  %1465 = zext i32 %1464 to i64
  %1466 = udiv i32 %1463, 16777216
  %1467 = zext i32 %1466 to i64
  %1468 = add i64 %1465, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1469 = inttoptr i64 %1468 to i8*
  %1470 = load i8, i8* %1469, align 1
  %1471 = add i64 %1467, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1472 = inttoptr i64 %1471 to i8*
  %1473 = load i8, i8* %1472, align 1
  %1474 = zext i8 %1473 to i32
  %1475 = mul i32 %1474, 16777216
  %1476 = zext i8 %1470 to i32
  %1477 = or i32 %1475, %1476
  %1478 = udiv i32 %1463, 256
  %1479 = urem i32 %1478, 256
  %1480 = zext i32 %1479 to i64
  %1481 = udiv i32 %1463, 65536
  %1482 = urem i32 %1481, 256
  %1483 = zext i32 %1482 to i64
  %1484 = add i64 %1483, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1485 = inttoptr i64 %1484 to i8*
  %1486 = load i8, i8* %1485, align 1
  %1487 = add i64 %1480, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1488 = inttoptr i64 %1487 to i8*
  %1489 = load i8, i8* %1488, align 1
  %1490 = zext i8 %1486 to i32
  %1491 = mul i32 %1490, 65536
  %1492 = zext i8 %1489 to i32
  %1493 = mul i32 %1492, 256
  %1494 = or i32 %1477, %1491
  %1495 = or i32 %1493, %1494
  %1496 = xor i32 %1495, %1320
  %1497 = mul i32 %1495, 8192
  %1498 = udiv i32 %1494, 524288
  %1499 = or i32 %1497, %1498
  %1500 = udiv i32 %1495, 512
  %1501 = mul i32 %1495, 8388608
  %1502 = or i32 %1500, %1501
  %1503 = xor i32 %1496, %1499
  %1504 = xor i32 %1503, %1502
  %1505 = add i64 %3, 124
  %1506 = inttoptr i64 %1505 to i32*
  store i32 %1504, i32* %1506, align 4
  ret i64 %3

dec_label_pc_21a8:                                ; preds = %dec_label_pc_13f0
  %1507 = zext i8 %11 to i64
  %1508 = add i64 %2, 3
  %1509 = inttoptr i64 %1508 to i8*
  %1510 = load i8, i8* %1509, align 1
  %1511 = add i64 %2, 13
  %1512 = inttoptr i64 %1511 to i8*
  %1513 = load i8, i8* %1512, align 1
  %1514 = inttoptr i64 %8 to i8*
  %1515 = load i8, i8* %1514, align 1
  %1516 = add i64 %2, 11
  %1517 = inttoptr i64 %1516 to i8*
  %1518 = load i8, i8* %1517, align 1
  %1519 = add i64 %2, 10
  %1520 = inttoptr i64 %1519 to i8*
  %1521 = load i8, i8* %1520, align 1
  %1522 = add i64 %2, 9
  %1523 = inttoptr i64 %1522 to i8*
  %1524 = load i8, i8* %1523, align 1
  %1525 = add i64 %2, 2
  %1526 = inttoptr i64 %1525 to i8*
  %1527 = load i8, i8* %1526, align 1
  %1528 = inttoptr i64 %7 to i8*
  %1529 = load i8, i8* %1528, align 1
  %1530 = add i64 %2, 7
  %1531 = inttoptr i64 %1530 to i8*
  %1532 = load i8, i8* %1531, align 1
  %1533 = add i64 %2, 6
  %1534 = inttoptr i64 %1533 to i8*
  %1535 = load i8, i8* %1534, align 1
  %1536 = add i64 %2, 5
  %1537 = inttoptr i64 %1536 to i8*
  %1538 = load i8, i8* %1537, align 1
  %1539 = inttoptr i64 %6 to i8*
  %1540 = load i8, i8* %1539, align 1
  %1541 = add i64 %2, 1
  %1542 = inttoptr i64 %1541 to i8*
  %1543 = load i8, i8* %1542, align 1
  %1544 = trunc i64 %1 to i32
  %1545 = add i64 %2, 15
  %1546 = inttoptr i64 %1545 to i8*
  %1547 = load i8, i8* %1546, align 1
  %1548 = zext i8 %1547 to i64
  %1549 = sext i8 %1527 to i32
  %1550 = zext i8 %1513 to i64
  %1551 = zext i8 %1515 to i64
  %1552 = zext i8 %1518 to i64
  %1553 = zext i8 %1521 to i64
  %1554 = zext i8 %1524 to i64
  %1555 = sext i8 %1543 to i32
  %1556 = zext i8 %1529 to i64
  %1557 = zext i8 %1532 to i64
  %1558 = zext i8 %1535 to i64
  %1559 = zext i8 %1538 to i64
  %1560 = zext i8 %1540 to i64
  %1561 = mul i64 %1560, 16777216
  %1562 = mul i64 %1559, 65536
  %1563 = mul i64 %1556, 16777216
  %1564 = mul i64 %1554, 65536
  %1565 = mul i64 %1553, 256
  %1566 = mul i64 %1551, 16777216
  %1567 = mul i64 %1550, 65536
  %1568 = mul i64 %1507, 256
  %1569 = mul i32 %1544, 16777216
  %1570 = add nuw nsw i64 %1552, 2562383102
  %1571 = add nuw nsw i64 %1570, %1565
  %1572 = add nuw nsw i64 %1571, %1564
  %1573 = add nuw nsw i64 %1572, %1563
  %1574 = and i64 %1573, 4294967295
  %1575 = mul i64 %1558, 256
  %1576 = add nuw nsw i64 %1557, 4023233417
  %1577 = add nuw nsw i64 %1576, %1575
  %1578 = add nuw nsw i64 %1577, %1562
  %1579 = add nuw nsw i64 %1578, %1561
  %1580 = and i64 %1579, 4294967295
  %1581 = add nuw nsw i64 %1568, 271733878
  %1582 = add nuw nsw i64 %1581, %1567
  %1583 = add nuw nsw i64 %1582, %1566
  %1584 = add nuw nsw i64 %1583, %1548
  %1585 = and i64 %1584, 4294967295
  %1586 = zext i8 %1510 to i32
  %1587 = add i32 %1569, 1343019607
  %1588 = mul i32 %1555, 65536
  %1589 = and i32 %1588, 16711680
  %1590 = mul i32 %1549, 256
  %1591 = and i32 %1590, 65280
  %1592 = trunc i64 %1579 to i32
  %1593 = add nsw i32 %1587, %1586
  %1594 = add nsw i32 %1593, %1591
  %1595 = add i32 %1594, %1589
  %1596 = add i32 %1595, %1592
  %1597 = zext i32 %1596 to i64
  %1598 = bitcast i64* %arg1 to i32*
  store i32 %1596, i32* %1598, align 4
  %1599 = load i32, i32* @global_var_87240, align 4
  %1600 = icmp eq i32 %1599, 0
  %1601 = icmp eq i1 %1600, false
  store i64 %1585, i64* %rsi.0.reg2mem
  store i64 %1580, i64* %rcx.0.reg2mem
  store i64 %1597, i64* %rdi.0.reg2mem
  store i64 %1574, i64* %r8.0.reg2mem
  store i64 %1585, i64* %.reg2mem
  store i64 %1580, i64* %rcx.1.reg2mem
  store i64 %1597, i64* %rdi.1.reg2mem
  store i64 %1574, i64* %r8.1.reg2mem
  br i1 %1601, label %dec_label_pc_1502, label %dec_label_pc_2225

dec_label_pc_2225:                                ; preds = %dec_label_pc_21a8, %dec_label_pc_1464
  %r8.1.reload = load i64, i64* %r8.1.reg2mem
  %rdi.1.reload = load i64, i64* %rdi.1.reg2mem
  %rcx.1.reload = load i64, i64* %rcx.1.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %1602 = add nuw nsw i64 %rcx.1.reload, 3250441966
  %1603 = add nuw nsw i64 %1602, %r8.1.reload
  %1604 = add nuw nsw i64 %.reload, 1200080426
  %1605 = add nuw nsw i64 %1604, %r8.1.reload
  %1606 = add nuw nsw i64 %rdi.1.reload, %.reload
  %1607 = add nuw nsw i64 %1606, 4249261313
  %1608 = add nuw nsw i64 %rdi.1.reload, 2336552879
  %1609 = add nuw nsw i64 %1608, %1603
  %1610 = trunc i64 %1603 to i32
  %1611 = add i64 %3, 4
  %1612 = inttoptr i64 %1611 to i32*
  store i32 %1610, i32* %1612, align 4
  %1613 = add nuw nsw i64 %1605, %1607
  %1614 = add nuw nsw i64 %1603, 2304563134
  %1615 = add nuw nsw i64 %1614, %1605
  %1616 = trunc i64 %1605 to i32
  %1617 = add i64 %3, 8
  %1618 = inttoptr i64 %1617 to i32*
  store i32 %1616, i32* %1618, align 4
  %1619 = add nuw nsw i64 %1613, 4254626195
  %1620 = add nuw nsw i64 %1609, 3225465664
  %1621 = add nuw nsw i64 %1620, %1615
  %1622 = trunc i64 %1607 to i32
  %1623 = add i64 %3, 12
  %1624 = inttoptr i64 %1623 to i32*
  store i32 %1622, i32* %1624, align 4
  %1625 = trunc i64 %1609 to i32
  %1626 = add i64 %3, 16
  %1627 = inttoptr i64 %1626 to i32*
  store i32 %1625, i32* %1627, align 4
  %1628 = add nuw nsw i64 %1606, 1190829346
  %1629 = add nuw nsw i64 %1628, %1609
  %1630 = add nuw nsw i64 %1619, %1615
  %1631 = trunc i64 %1619 to i32
  %1632 = add i64 %3, 24
  %1633 = inttoptr i64 %1632 to i32*
  store i32 %1631, i32* %1633, align 4
  %1634 = add i64 %1630, 3921069994
  %1635 = add nuw nsw i64 %1613, 4292642278
  %1636 = add nuw nsw i64 %1635, %1629
  %1637 = add i64 %1634, %1621
  %1638 = add i64 %1630, %1636
  %1639 = trunc i64 %1615 to i32
  %1640 = add i64 %3, 20
  %1641 = inttoptr i64 %1640 to i32*
  store i32 %1639, i32* %1641, align 4
  %1642 = add nuw nsw i64 %1629, 3889429448
  %1643 = add i64 %1642, %1621
  %1644 = trunc i64 %1634 to i32
  %1645 = add i64 %3, 36
  %1646 = inttoptr i64 %1645 to i32*
  store i32 %1644, i32* %1646, align 4
  %1647 = add i64 %1637, 3275163606
  %1648 = trunc i64 %1629 to i32
  %1649 = add i64 %3, 28
  %1650 = inttoptr i64 %1649 to i32*
  store i32 %1648, i32* %1650, align 4
  %1651 = add i64 %1638, 789634199
  %1652 = trunc i64 %1621 to i32
  %1653 = add i64 %3, 32
  %1654 = inttoptr i64 %1653 to i32*
  store i32 %1652, i32* %1654, align 4
  %1655 = add i64 %1636, 4243563512
  %1656 = add i64 %1655, %1643
  %1657 = add i64 %1637, %1651
  %1658 = trunc i64 %1636 to i32
  %1659 = add i64 %3, 40
  %1660 = inttoptr i64 %1659 to i32*
  store i32 %1658, i32* %1660, align 4
  %1661 = add i64 %1647, %1643
  %1662 = trunc i64 %1647 to i32
  %1663 = add i64 %3, 48
  %1664 = inttoptr i64 %1663 to i32*
  store i32 %1662, i32* %1664, align 4
  %1665 = add i64 %1661, 2368359562
  %1666 = trunc i64 %1643 to i32
  %1667 = add i64 %3, 44
  %1668 = inttoptr i64 %1667 to i32*
  store i32 %1666, i32* %1668, align 4
  %1669 = add i64 %1638, 754324643
  %1670 = add i64 %1669, %1656
  %1671 = trunc i64 %1651 to i32
  %1672 = add i64 %3, 52
  %1673 = inttoptr i64 %1672 to i32*
  store i32 %1671, i32* %1673, align 4
  %1674 = add i64 %1657, 1252589143
  %1675 = add i64 %1657, 894051921
  %1676 = add i64 %1675, %1670
  %1677 = trunc i64 %1656 to i32
  %1678 = add i64 %3, 56
  %1679 = inttoptr i64 %1678 to i32*
  store i32 %1677, i32* %1679, align 4
  %1680 = add i64 %1665, %1656
  %1681 = add i64 %1661, %1674
  %1682 = add i64 %1680, 1272893353
  %1683 = trunc i64 %1674 to i32
  %1684 = add i64 %3, 64
  %1685 = inttoptr i64 %1684 to i32*
  store i32 %1683, i32* %1685, align 4
  %1686 = add i64 %1681, 1273628922
  %1687 = trunc i64 %1670 to i32
  %1688 = add i64 %3, 68
  %1689 = inttoptr i64 %1688 to i32*
  store i32 %1687, i32* %1689, align 4
  %1690 = add i64 %1682, %1670
  %1691 = add i64 %1680, %1686
  %1692 = add i64 %1681, 278290271
  %1693 = add i64 %1692, %1676
  %1694 = trunc i64 %1682 to i32
  %1695 = add i64 %3, 72
  %1696 = inttoptr i64 %1695 to i32*
  store i32 %1694, i32* %1696, align 4
  %1697 = add i64 %1690, 76029189
  %1698 = trunc i64 %1686 to i32
  %1699 = add i64 %3, 76
  %1700 = inttoptr i64 %1699 to i32*
  store i32 %1698, i32* %1700, align 4
  %1701 = add i64 %1691, 851077518
  %1702 = add i64 %1691, 3251058208
  %1703 = add i64 %1702, %1693
  %1704 = trunc i64 %1676 to i32
  %1705 = add i64 %3, 80
  %1706 = inttoptr i64 %1705 to i32*
  store i32 %1704, i32* %1706, align 4
  %1707 = add i64 %1697, %1676
  %1708 = add i64 %1690, %1701
  %1709 = trunc i64 %1697 to i32
  %1710 = add i64 %3, 84
  %1711 = inttoptr i64 %1710 to i32*
  store i32 %1709, i32* %1711, align 4
  %1712 = add i64 %1707, 1126891415
  %1713 = trunc i64 %1701 to i32
  %1714 = add i64 %3, 88
  %1715 = inttoptr i64 %1714 to i32*
  store i32 %1713, i32* %1715, align 4
  %1716 = add i64 %1708, 18595134
  %1717 = add i64 %1708, 1327746783
  %1718 = add i64 %1717, %1703
  %1719 = trunc i64 %1718 to i32
  %1720 = trunc i64 %1693 to i32
  %1721 = add i64 %3, 92
  %1722 = inttoptr i64 %1721 to i32*
  store i32 %1720, i32* %1722, align 4
  %1723 = add i64 %1712, %1693
  %1724 = add i64 %1707, 1096279671
  %1725 = add i64 %1724, %1716
  %1726 = trunc i64 %1712 to i32
  %1727 = add i64 %3, 96
  %1728 = inttoptr i64 %1727 to i32*
  store i32 %1726, i32* %1728, align 4
  %1729 = add i64 %1723, 2240044497
  %1730 = trunc i64 %1725 to i32
  %1731 = add i64 %3, 112
  %1732 = inttoptr i64 %1731 to i32*
  store i32 %1730, i32* %1732, align 4
  %1733 = add i64 %1723, 1896558946
  %1734 = add i64 %1733, %1725
  %1735 = trunc i64 %1734 to i32
  %1736 = add i64 %3, 116
  %1737 = inttoptr i64 %1736 to i32*
  store i32 %1719, i32* %1737, align 4
  %1738 = add i64 %1703, 3174756917
  %1739 = add i64 %1738, %1729
  %1740 = trunc i64 %1739 to i32
  %1741 = trunc i64 %1665 to i32
  %1742 = add i64 %3, 60
  %1743 = inttoptr i64 %1742 to i32*
  store i32 %1741, i32* %1743, align 4
  %1744 = trunc i64 %1716 to i32
  %1745 = add i64 %3, 100
  %1746 = inttoptr i64 %1745 to i32*
  store i32 %1744, i32* %1746, align 4
  %1747 = trunc i64 %1703 to i32
  %1748 = add i64 %3, 104
  %1749 = inttoptr i64 %1748 to i32*
  store i32 %1747, i32* %1749, align 4
  %1750 = trunc i64 %1729 to i32
  %1751 = add i64 %3, 108
  %1752 = inttoptr i64 %1751 to i32*
  store i32 %1750, i32* %1752, align 4
  %1753 = add i64 %3, 120
  %1754 = inttoptr i64 %1753 to i32*
  store i32 %1740, i32* %1754, align 4
  %1755 = add i64 %3, 124
  %1756 = inttoptr i64 %1755 to i32*
  store i32 %1735, i32* %1756, align 4
  ret i64 %3

; uselistorder directives
  uselistorder i64 %1716, { 1, 0 }
  uselistorder i64 %1712, { 1, 0 }
  uselistorder i64 %1703, { 1, 2, 0 }
  uselistorder i64 %1697, { 1, 0 }
  uselistorder i64 %1693, { 1, 2, 0 }
  uselistorder i64 %1682, { 1, 0 }
  uselistorder i64 %1676, { 1, 2, 0 }
  uselistorder i64 %1670, { 1, 2, 0 }
  uselistorder i64 %1665, { 1, 0 }
  uselistorder i64 %1656, { 0, 2, 1 }
  uselistorder i64 %1647, { 1, 0 }
  uselistorder i64 %1643, { 2, 1, 0 }
  uselistorder i64 %1634, { 1, 0 }
  uselistorder i64 %1629, { 1, 2, 0 }
  uselistorder i64 %1621, { 2, 1, 0 }
  uselistorder i64 %1619, { 1, 0 }
  uselistorder i64 %1615, { 1, 0, 2 }
  uselistorder i64 %1607, { 1, 0 }
  uselistorder i64 %1605, { 1, 2, 0 }
  uselistorder i64 %.reload, { 1, 0 }
  uselistorder i64 %r8.1.reload, { 1, 0 }
  uselistorder i32 %1495, { 0, 2, 1, 3 }
  uselistorder i32 %1449, { 0, 2, 1, 3 }
  uselistorder i32 %1403, { 0, 2, 1, 3 }
  uselistorder i32 %1357, { 0, 2, 1, 3 }
  uselistorder i32 %1325, { 0, 1, 3, 2 }
  uselistorder i32 %1311, { 0, 2, 1, 3 }
  uselistorder i32 %1265, { 0, 2, 1, 3 }
  uselistorder i32 %1219, { 0, 2, 1, 3 }
  uselistorder i32 %1173, { 0, 2, 1, 3 }
  uselistorder i32 %1127, { 0, 2, 1, 3 }
  uselistorder i32 %1081, { 0, 2, 1, 3 }
  uselistorder i32 %1035, { 0, 2, 1, 3 }
  uselistorder i32 %989, { 0, 2, 1, 3 }
  uselistorder i32 %943, { 0, 2, 1, 3 }
  uselistorder i32 %897, { 0, 2, 1, 3 }
  uselistorder i32 %851, { 0, 2, 1, 3 }
  uselistorder i32 %805, { 0, 2, 1, 3 }
  uselistorder i32 %759, { 0, 2, 1, 3 }
  uselistorder i32 %713, { 0, 2, 1, 3 }
  uselistorder i32 %667, { 0, 2, 1, 3 }
  uselistorder i32 %621, { 0, 2, 1, 3 }
  uselistorder i32 %575, { 0, 2, 1, 3 }
  uselistorder i32 %529, { 0, 2, 1, 3 }
  uselistorder i32 %497, { 0, 1, 3, 2 }
  uselistorder i32 %483, { 0, 2, 1, 3 }
  uselistorder i32 %437, { 0, 2, 1, 3 }
  uselistorder i32 %391, { 0, 2, 1, 3 }
  uselistorder i32 %345, { 0, 2, 1, 3 }
  uselistorder i32 %300, { 0, 2, 1, 3 }
  uselistorder i32 %253, { 2, 0, 1, 3 }
  uselistorder i32 %206, { 2, 0, 1, 3 }
  uselistorder i32 %171, { 1, 0 }
  uselistorder i32 %168, { 1, 0, 2, 3 }
  uselistorder i32 %157, { 0, 2, 3, 1 }
  uselistorder i32 %110, { 0, 2, 3, 1 }
  uselistorder i64 %rsi.0.reload, { 1, 0 }
  uselistorder i64 %rdi.0.reload, { 2, 0, 1 }
  uselistorder i64 %r8.0.reload, { 1, 0 }
  uselistorder i32 %62, { 3, 0, 1, 2 }
  uselistorder i32 %29, { 1, 0 }
  uselistorder i8 %11, { 1, 0 }
  uselistorder i64 %8, { 1, 0 }
  uselistorder i64 %7, { 1, 0 }
  uselistorder i64 %6, { 1, 0 }
  uselistorder i64 %2, { 0, 11, 10, 9, 8, 6, 5, 4, 3, 1, 13, 14, 2, 7, 12 }
  uselistorder i64* %rsi.0.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rcx.0.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.0.reg2mem, { 2, 0, 1 }
  uselistorder i64* %r8.0.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rcx.1.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rdi.1.reg2mem, { 0, 2, 1 }
  uselistorder i64* %r8.1.reg2mem, { 0, 2, 1 }
  uselistorder i1 false, { 3, 0, 1, 2, 4, 5, 6 }
  uselistorder i64 4294967295, { 1, 2, 3, 4, 0 }
}

define i64 @sms4_set_decrypt_key(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_23b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i32, i32* @global_var_87240, align 4
  %3 = icmp eq i32 %2, 0
  %4 = add i64 %arg2, 4
  %5 = add i64 %arg2, 8
  %6 = add i64 %arg2, 12
  %7 = add i64 %arg2, 14
  %8 = inttoptr i64 %7 to i8*
  %9 = load i8, i8* %8, align 1
  br i1 %3, label %dec_label_pc_30e0, label %dec_label_pc_2424

dec_label_pc_2424:                                ; preds = %dec_label_pc_23b0
  %10 = zext i8 %9 to i32
  %11 = inttoptr i64 %4 to i32*
  %12 = load i32, i32* %11, align 4
  %13 = inttoptr i64 %6 to i32*
  %14 = load i32, i32* %13, align 4
  %15 = inttoptr i64 %5 to i32*
  %16 = load i32, i32* %15, align 4
  %17 = xor i32 %12, 1345563222
  %18 = call i32 @llvm.bswap.i32(i32 %17)
  %19 = xor i32 %14, -601722702
  %20 = call i32 @llvm.bswap.i32(i32 %19)
  %21 = xor i32 %16, -1752072857
  %22 = call i32 @llvm.bswap.i32(i32 %21)
  %23 = xor i32 %22, %20
  %24 = xor i32 %23, %18
  %25 = udiv i32 %24, 16777216
  %26 = zext i32 %25 to i64
  %27 = xor i32 %24, ptrtoint (i32* @global_var_70e15 to i32)
  %28 = add i64 %26, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %29 = inttoptr i64 %28 to i8*
  %30 = load i8, i8* %29, align 1
  %31 = urem i32 %27, 256
  %32 = zext i32 %31 to i64
  %33 = add i64 %32, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %34 = inttoptr i64 %33 to i8*
  %35 = load i8, i8* %34, align 1
  %36 = zext i8 %30 to i32
  %37 = mul i32 %36, 16777216
  %38 = zext i8 %35 to i32
  %39 = or i32 %37, %38
  %40 = udiv i32 %27, 256
  %41 = urem i32 %40, 256
  %42 = zext i32 %41 to i64
  %43 = udiv i32 %27, 65536
  %44 = add i64 %42, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %45 = inttoptr i64 %44 to i8*
  %46 = load i8, i8* %45, align 1
  %47 = urem i32 %43, 256
  %48 = zext i32 %47 to i64
  %49 = add i64 %48, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %50 = inttoptr i64 %49 to i8*
  %51 = load i8, i8* %50, align 1
  %52 = zext i8 %46 to i32
  %53 = mul i32 %52, 256
  %54 = zext i8 %51 to i32
  %55 = mul i32 %54, 65536
  %56 = or i32 %39, %55
  %57 = or i32 %56, %53
  %58 = udiv i32 %57, 512
  %59 = mul i32 %57, 8388608
  %60 = or i32 %58, %59
  %61 = mul i32 %57, 8192
  %62 = udiv i32 %56, 524288
  %63 = or i32 %61, %62
  %64 = xor i32 %10, -960843357
  %65 = call i32 @llvm.bswap.i32(i32 %64)
  %66 = xor i32 %57, %65
  %67 = xor i32 %66, %60
  %68 = xor i32 %67, %63
  %69 = add i64 %arg1, 124
  %70 = inttoptr i64 %69 to i32*
  store i32 %68, i32* %70, align 4
  %71 = xor i32 %23, 472066609
  %72 = xor i32 %71, %68
  %73 = urem i32 %72, 256
  %74 = zext i32 %73 to i64
  %75 = udiv i32 %72, 16777216
  %76 = zext i32 %75 to i64
  %77 = add i64 %74, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %78 = inttoptr i64 %77 to i8*
  %79 = load i8, i8* %78, align 1
  %80 = add i64 %76, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %81 = inttoptr i64 %80 to i8*
  %82 = load i8, i8* %81, align 1
  %83 = zext i8 %82 to i32
  %84 = mul i32 %83, 16777216
  %85 = zext i8 %79 to i32
  %86 = or i32 %84, %85
  %87 = udiv i32 %72, 256
  %88 = urem i32 %87, 256
  %89 = zext i32 %88 to i64
  %90 = udiv i32 %72, 65536
  %91 = urem i32 %90, 256
  %92 = zext i32 %91 to i64
  %93 = add i64 %92, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %94 = inttoptr i64 %93 to i8*
  %95 = load i8, i8* %94, align 1
  %96 = zext i8 %95 to i32
  %97 = mul i32 %96, 65536
  %98 = or i32 %86, %97
  %99 = add i64 %89, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %100 = inttoptr i64 %99 to i8*
  %101 = load i8, i8* %100, align 1
  %102 = zext i8 %101 to i32
  %103 = mul i32 %102, 256
  %104 = or i32 %98, %103
  %105 = udiv i32 %104, 512
  %106 = mul i32 %104, 8388608
  %107 = or i32 %105, %106
  %108 = mul i32 %104, 8192
  %109 = udiv i32 %98, 524288
  %110 = or i32 %108, %109
  %111 = xor i32 %104, %18
  %112 = xor i32 %111, %110
  %113 = xor i32 %112, %107
  %114 = add i64 %arg1, 120
  %115 = inttoptr i64 %114 to i32*
  store i32 %113, i32* %115, align 4
  %116 = xor i32 %113, %68
  %117 = xor i32 %116, 943670861
  %118 = xor i32 %117, %20
  %119 = urem i32 %118, 256
  %120 = zext i32 %119 to i64
  %121 = udiv i32 %118, 16777216
  %122 = zext i32 %121 to i64
  %123 = add i64 %120, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %124 = inttoptr i64 %123 to i8*
  %125 = load i8, i8* %124, align 1
  %126 = add i64 %122, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %127 = inttoptr i64 %126 to i8*
  %128 = load i8, i8* %127, align 1
  %129 = zext i8 %128 to i32
  %130 = mul i32 %129, 16777216
  %131 = zext i8 %125 to i32
  %132 = or i32 %130, %131
  %133 = udiv i32 %118, 256
  %134 = urem i32 %133, 256
  %135 = zext i32 %134 to i64
  %136 = udiv i32 %118, 65536
  %137 = urem i32 %136, 256
  %138 = zext i32 %137 to i64
  %139 = add i64 %138, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %140 = inttoptr i64 %139 to i8*
  %141 = load i8, i8* %140, align 1
  %142 = zext i8 %141 to i32
  %143 = mul i32 %142, 65536
  %144 = or i32 %132, %143
  %145 = add i64 %135, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %146 = inttoptr i64 %145 to i8*
  %147 = load i8, i8* %146, align 1
  %148 = zext i8 %147 to i32
  %149 = mul i32 %148, 256
  %150 = or i32 %144, %149
  %151 = xor i32 %150, %22
  %152 = mul i32 %150, 8192
  %153 = udiv i32 %144, 524288
  %154 = or i32 %152, %153
  %155 = udiv i32 %150, 512
  %156 = mul i32 %150, 8388608
  %157 = or i32 %155, %156
  %158 = xor i32 %151, %154
  %159 = xor i32 %158, %157
  %160 = add i64 %arg1, 116
  %161 = inttoptr i64 %160 to i32*
  store i32 %159, i32* %161, align 4
  %162 = xor i32 %116, 1415275113
  %163 = xor i32 %162, %159
  %164 = urem i32 %163, 256
  %165 = zext i32 %164 to i64
  %166 = udiv i32 %163, 16777216
  %167 = zext i32 %166 to i64
  %168 = add i64 %165, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %169 = inttoptr i64 %168 to i8*
  %170 = load i8, i8* %169, align 1
  %171 = add i64 %167, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %172 = inttoptr i64 %171 to i8*
  %173 = load i8, i8* %172, align 1
  %174 = zext i8 %173 to i32
  %175 = mul i32 %174, 16777216
  %176 = zext i8 %170 to i32
  %177 = or i32 %175, %176
  %178 = udiv i32 %163, 256
  %179 = urem i32 %178, 256
  %180 = zext i32 %179 to i64
  %181 = udiv i32 %163, 65536
  %182 = urem i32 %181, 256
  %183 = zext i32 %182 to i64
  %184 = add i64 %183, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %185 = inttoptr i64 %184 to i8*
  %186 = load i8, i8* %185, align 1
  %187 = zext i8 %186 to i32
  %188 = mul i32 %187, 65536
  %189 = or i32 %177, %188
  %190 = add i64 %180, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %191 = inttoptr i64 %190 to i8*
  %192 = load i8, i8* %191, align 1
  %193 = zext i8 %192 to i32
  %194 = mul i32 %193, 256
  %195 = or i32 %189, %194
  %196 = udiv i32 %195, 512
  %197 = mul i32 %195, 8388608
  %198 = or i32 %196, %197
  %199 = mul i32 %195, 8192
  %200 = udiv i32 %189, 524288
  %201 = or i32 %199, %200
  %202 = xor i32 %195, %20
  %203 = xor i32 %202, %201
  %204 = xor i32 %203, %198
  %205 = add i64 %arg1, 112
  %206 = inttoptr i64 %205 to i32*
  store i32 %204, i32* %206, align 4
  %207 = xor i32 %159, %113
  %208 = xor i32 %207, 1886879365
  %209 = xor i32 %208, %204
  %210 = urem i32 %209, 256
  %211 = zext i32 %210 to i64
  %212 = udiv i32 %209, 16777216
  %213 = zext i32 %212 to i64
  %214 = add i64 %211, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %215 = inttoptr i64 %214 to i8*
  %216 = load i8, i8* %215, align 1
  %217 = add i64 %213, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %218 = inttoptr i64 %217 to i8*
  %219 = load i8, i8* %218, align 1
  %220 = zext i8 %219 to i32
  %221 = mul i32 %220, 16777216
  %222 = zext i8 %216 to i32
  %223 = or i32 %221, %222
  %224 = udiv i32 %209, 256
  %225 = urem i32 %224, 256
  %226 = zext i32 %225 to i64
  %227 = udiv i32 %209, 65536
  %228 = urem i32 %227, 256
  %229 = zext i32 %228 to i64
  %230 = add i64 %229, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %231 = inttoptr i64 %230 to i8*
  %232 = load i8, i8* %231, align 1
  %233 = zext i8 %232 to i32
  %234 = mul i32 %233, 65536
  %235 = or i32 %223, %234
  %236 = add i64 %226, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %237 = inttoptr i64 %236 to i8*
  %238 = load i8, i8* %237, align 1
  %239 = zext i8 %238 to i32
  %240 = mul i32 %239, 256
  %241 = or i32 %235, %240
  %242 = xor i32 %241, %68
  %243 = mul i32 %241, 8192
  %244 = udiv i32 %235, 524288
  %245 = or i32 %243, %244
  %246 = udiv i32 %241, 512
  %247 = mul i32 %241, 8388608
  %248 = or i32 %246, %247
  %249 = xor i32 %242, %245
  %250 = xor i32 %249, %248
  %251 = add i64 %arg1, 108
  %252 = inttoptr i64 %251 to i32*
  store i32 %250, i32* %252, align 4
  %253 = xor i32 %204, %159
  %254 = xor i32 %253, -1936483679
  %255 = xor i32 %254, %250
  %256 = urem i32 %255, 256
  %257 = zext i32 %256 to i64
  %258 = udiv i32 %255, 16777216
  %259 = zext i32 %258 to i64
  %260 = add i64 %257, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %261 = inttoptr i64 %260 to i8*
  %262 = load i8, i8* %261, align 1
  %263 = add i64 %259, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %264 = inttoptr i64 %263 to i8*
  %265 = load i8, i8* %264, align 1
  %266 = zext i8 %265 to i32
  %267 = mul i32 %266, 16777216
  %268 = zext i8 %262 to i32
  %269 = or i32 %267, %268
  %270 = udiv i32 %255, 256
  %271 = urem i32 %270, 256
  %272 = zext i32 %271 to i64
  %273 = udiv i32 %255, 65536
  %274 = urem i32 %273, 256
  %275 = zext i32 %274 to i64
  %276 = add i64 %275, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %277 = inttoptr i64 %276 to i8*
  %278 = load i8, i8* %277, align 1
  %279 = zext i8 %278 to i32
  %280 = mul i32 %279, 65536
  %281 = or i32 %269, %280
  %282 = add i64 %272, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %283 = inttoptr i64 %282 to i8*
  %284 = load i8, i8* %283, align 1
  %285 = zext i8 %284 to i32
  %286 = mul i32 %285, 256
  %287 = or i32 %281, %286
  %288 = udiv i32 %287, 512
  %289 = mul i32 %287, 8388608
  %290 = or i32 %288, %289
  %291 = mul i32 %287, 8192
  %292 = udiv i32 %281, 524288
  %293 = or i32 %291, %292
  %294 = xor i32 %287, %113
  %295 = xor i32 %294, %293
  %296 = xor i32 %295, %290
  %297 = add i64 %arg1, 104
  %298 = inttoptr i64 %297 to i32*
  store i32 %296, i32* %298, align 4
  %299 = xor i32 %250, %204
  %300 = xor i32 %299, -1464879427
  %301 = xor i32 %300, %296
  %302 = udiv i32 %301, 16777216
  %303 = zext i32 %302 to i64
  %304 = add i64 %303, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %305 = inttoptr i64 %304 to i8*
  %306 = load i8, i8* %305, align 1
  %307 = urem i32 %301, 256
  %308 = zext i32 %307 to i64
  %309 = add i64 %308, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %310 = inttoptr i64 %309 to i8*
  %311 = load i8, i8* %310, align 1
  %312 = zext i8 %306 to i32
  %313 = mul i32 %312, 16777216
  %314 = zext i8 %311 to i32
  %315 = or i32 %313, %314
  %316 = udiv i32 %301, 256
  %317 = urem i32 %316, 256
  %318 = zext i32 %317 to i64
  %319 = udiv i32 %301, 65536
  %320 = urem i32 %319, 256
  %321 = zext i32 %320 to i64
  %322 = add i64 %321, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %323 = inttoptr i64 %322 to i8*
  %324 = load i8, i8* %323, align 1
  %325 = zext i8 %324 to i32
  %326 = mul i32 %325, 65536
  %327 = or i32 %315, %326
  %328 = add i64 %318, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %329 = inttoptr i64 %328 to i8*
  %330 = load i8, i8* %329, align 1
  %331 = zext i8 %330 to i32
  %332 = mul i32 %331, 256
  %333 = or i32 %327, %332
  %334 = xor i32 %333, %159
  %335 = mul i32 %333, 8192
  %336 = udiv i32 %327, 524288
  %337 = or i32 %335, %336
  %338 = udiv i32 %333, 512
  %339 = mul i32 %333, 8388608
  %340 = or i32 %338, %339
  %341 = xor i32 %334, %337
  %342 = xor i32 %341, %340
  %343 = add i64 %arg1, 100
  %344 = inttoptr i64 %343 to i32*
  store i32 %342, i32* %344, align 4
  %345 = xor i32 %296, %250
  %346 = xor i32 %345, -993275175
  %347 = xor i32 %346, %342
  %348 = udiv i32 %347, 16777216
  %349 = zext i32 %348 to i64
  %350 = add i64 %349, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %351 = inttoptr i64 %350 to i8*
  %352 = load i8, i8* %351, align 1
  %353 = urem i32 %347, 256
  %354 = zext i32 %353 to i64
  %355 = add i64 %354, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %356 = inttoptr i64 %355 to i8*
  %357 = load i8, i8* %356, align 1
  %358 = zext i8 %352 to i32
  %359 = mul i32 %358, 16777216
  %360 = zext i8 %357 to i32
  %361 = or i32 %359, %360
  %362 = udiv i32 %347, 256
  %363 = urem i32 %362, 256
  %364 = zext i32 %363 to i64
  %365 = udiv i32 %347, 65536
  %366 = urem i32 %365, 256
  %367 = zext i32 %366 to i64
  %368 = add i64 %367, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %369 = inttoptr i64 %368 to i8*
  %370 = load i8, i8* %369, align 1
  %371 = zext i8 %370 to i32
  %372 = mul i32 %371, 65536
  %373 = or i32 %361, %372
  %374 = add i64 %364, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %375 = inttoptr i64 %374 to i8*
  %376 = load i8, i8* %375, align 1
  %377 = zext i8 %376 to i32
  %378 = mul i32 %377, 256
  %379 = or i32 %373, %378
  %380 = udiv i32 %379, 512
  %381 = mul i32 %379, 8388608
  %382 = or i32 %380, %381
  %383 = mul i32 %379, 8192
  %384 = udiv i32 %373, 524288
  %385 = or i32 %383, %384
  %386 = xor i32 %379, %204
  %387 = xor i32 %386, %385
  %388 = xor i32 %387, %382
  %389 = add i64 %arg1, 96
  %390 = inttoptr i64 %389 to i32*
  store i32 %388, i32* %390, align 4
  %391 = xor i32 %342, %296
  %392 = xor i32 %391, -521670923
  %393 = xor i32 %392, %388
  %394 = urem i32 %393, 256
  %395 = zext i32 %394 to i64
  %396 = udiv i32 %393, 16777216
  %397 = zext i32 %396 to i64
  %398 = add i64 %395, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %399 = inttoptr i64 %398 to i8*
  %400 = load i8, i8* %399, align 1
  %401 = add i64 %397, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %402 = inttoptr i64 %401 to i8*
  %403 = load i8, i8* %402, align 1
  %404 = zext i8 %403 to i32
  %405 = mul i32 %404, 16777216
  %406 = zext i8 %400 to i32
  %407 = or i32 %405, %406
  %408 = udiv i32 %393, 256
  %409 = urem i32 %408, 256
  %410 = zext i32 %409 to i64
  %411 = udiv i32 %393, 65536
  %412 = urem i32 %411, 256
  %413 = zext i32 %412 to i64
  %414 = add i64 %413, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %415 = inttoptr i64 %414 to i8*
  %416 = load i8, i8* %415, align 1
  %417 = zext i8 %416 to i32
  %418 = mul i32 %417, 65536
  %419 = or i32 %407, %418
  %420 = add i64 %410, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %421 = inttoptr i64 %420 to i8*
  %422 = load i8, i8* %421, align 1
  %423 = zext i8 %422 to i32
  %424 = mul i32 %423, 256
  %425 = or i32 %419, %424
  %426 = xor i32 %425, %250
  %427 = mul i32 %425, 8192
  %428 = udiv i32 %419, 524288
  %429 = or i32 %427, %428
  %430 = udiv i32 %425, 512
  %431 = mul i32 %425, 8388608
  %432 = or i32 %430, %431
  %433 = xor i32 %426, %429
  %434 = xor i32 %433, %432
  %435 = add i64 %arg1, 92
  %436 = inttoptr i64 %435 to i32*
  store i32 %434, i32* %436, align 4
  %437 = xor i32 %388, %342
  %438 = xor i32 %437, -66909679
  %439 = xor i32 %438, %434
  %440 = urem i32 %439, 256
  %441 = zext i32 %440 to i64
  %442 = udiv i32 %439, 16777216
  %443 = zext i32 %442 to i64
  %444 = add i64 %441, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %445 = inttoptr i64 %444 to i8*
  %446 = load i8, i8* %445, align 1
  %447 = add i64 %443, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %448 = inttoptr i64 %447 to i8*
  %449 = load i8, i8* %448, align 1
  %450 = zext i8 %449 to i32
  %451 = mul i32 %450, 16777216
  %452 = zext i8 %446 to i32
  %453 = or i32 %451, %452
  %454 = udiv i32 %439, 256
  %455 = urem i32 %454, 256
  %456 = zext i32 %455 to i64
  %457 = udiv i32 %439, 65536
  %458 = urem i32 %457, 256
  %459 = zext i32 %458 to i64
  %460 = add i64 %459, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %461 = inttoptr i64 %460 to i8*
  %462 = load i8, i8* %461, align 1
  %463 = zext i8 %462 to i32
  %464 = mul i32 %463, 65536
  %465 = or i32 %453, %464
  %466 = add i64 %456, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %467 = inttoptr i64 %466 to i8*
  %468 = load i8, i8* %467, align 1
  %469 = zext i8 %468 to i32
  %470 = mul i32 %469, 256
  %471 = or i32 %465, %470
  %472 = udiv i32 %471, 512
  %473 = mul i32 %471, 8388608
  %474 = or i32 %472, %473
  %475 = mul i32 %471, 8192
  %476 = udiv i32 %465, 524288
  %477 = or i32 %475, %476
  %478 = xor i32 %471, %296
  %479 = xor i32 %478, %477
  %480 = xor i32 %479, %474
  %481 = add i64 %arg1, 88
  %482 = inttoptr i64 %481 to i32*
  store i32 %480, i32* %482, align 4
  %483 = xor i32 %434, %388
  %484 = xor i32 %483, 404694573
  %485 = xor i32 %484, %480
  %486 = urem i32 %485, 256
  %487 = zext i32 %486 to i64
  %488 = udiv i32 %485, 16777216
  %489 = zext i32 %488 to i64
  %490 = add i64 %487, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %491 = inttoptr i64 %490 to i8*
  %492 = load i8, i8* %491, align 1
  %493 = add i64 %489, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %494 = inttoptr i64 %493 to i8*
  %495 = load i8, i8* %494, align 1
  %496 = zext i8 %495 to i32
  %497 = mul i32 %496, 16777216
  %498 = zext i8 %492 to i32
  %499 = or i32 %497, %498
  %500 = udiv i32 %485, 256
  %501 = urem i32 %500, 256
  %502 = zext i32 %501 to i64
  %503 = udiv i32 %485, 65536
  %504 = urem i32 %503, 256
  %505 = zext i32 %504 to i64
  %506 = add i64 %505, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %507 = inttoptr i64 %506 to i8*
  %508 = load i8, i8* %507, align 1
  %509 = zext i8 %508 to i32
  %510 = mul i32 %509, 65536
  %511 = or i32 %499, %510
  %512 = add i64 %502, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %513 = inttoptr i64 %512 to i8*
  %514 = load i8, i8* %513, align 1
  %515 = zext i8 %514 to i32
  %516 = mul i32 %515, 256
  %517 = or i32 %511, %516
  %518 = xor i32 %517, %342
  %519 = mul i32 %517, 8192
  %520 = udiv i32 %511, 524288
  %521 = or i32 %519, %520
  %522 = udiv i32 %517, 512
  %523 = mul i32 %517, 8388608
  %524 = or i32 %522, %523
  %525 = xor i32 %518, %521
  %526 = xor i32 %525, %524
  %527 = add i64 %arg1, 84
  %528 = inttoptr i64 %527 to i32*
  store i32 %526, i32* %528, align 4
  %529 = xor i32 %480, %434
  %530 = xor i32 %529, 876298825
  %531 = xor i32 %530, %526
  %532 = urem i32 %531, 256
  %533 = zext i32 %532 to i64
  %534 = udiv i32 %531, 16777216
  %535 = zext i32 %534 to i64
  %536 = add i64 %533, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %537 = inttoptr i64 %536 to i8*
  %538 = load i8, i8* %537, align 1
  %539 = add i64 %535, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %540 = inttoptr i64 %539 to i8*
  %541 = load i8, i8* %540, align 1
  %542 = zext i8 %541 to i32
  %543 = mul i32 %542, 16777216
  %544 = zext i8 %538 to i32
  %545 = or i32 %543, %544
  %546 = udiv i32 %531, 256
  %547 = urem i32 %546, 256
  %548 = zext i32 %547 to i64
  %549 = udiv i32 %531, 65536
  %550 = add i64 %548, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %551 = inttoptr i64 %550 to i8*
  %552 = load i8, i8* %551, align 1
  %553 = urem i32 %549, 256
  %554 = zext i32 %553 to i64
  %555 = add i64 %554, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %556 = inttoptr i64 %555 to i8*
  %557 = load i8, i8* %556, align 1
  %558 = zext i8 %552 to i32
  %559 = mul i32 %558, 256
  %560 = zext i8 %557 to i32
  %561 = mul i32 %560, 65536
  %562 = or i32 %545, %561
  %563 = or i32 %562, %559
  %564 = udiv i32 %563, 512
  %565 = mul i32 %563, 8388608
  %566 = or i32 %564, %565
  %567 = mul i32 %563, 8192
  %568 = udiv i32 %562, 524288
  %569 = or i32 %567, %568
  %570 = xor i32 %563, %388
  %571 = xor i32 %570, %569
  %572 = xor i32 %571, %566
  %573 = add i64 %arg1, 80
  %574 = inttoptr i64 %573 to i32*
  store i32 %572, i32* %574, align 4
  %575 = xor i32 %526, %480
  %576 = xor i32 %575, 1347903077
  %577 = xor i32 %576, %572
  %578 = udiv i32 %577, 16777216
  %579 = zext i32 %578 to i64
  %580 = add i64 %579, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %581 = inttoptr i64 %580 to i8*
  %582 = load i8, i8* %581, align 1
  %583 = urem i32 %577, 256
  %584 = zext i32 %583 to i64
  %585 = add i64 %584, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %586 = inttoptr i64 %585 to i8*
  %587 = load i8, i8* %586, align 1
  %588 = zext i8 %582 to i32
  %589 = mul i32 %588, 16777216
  %590 = zext i8 %587 to i32
  %591 = or i32 %589, %590
  %592 = udiv i32 %577, 256
  %593 = urem i32 %592, 256
  %594 = zext i32 %593 to i64
  %595 = udiv i32 %577, 65536
  %596 = urem i32 %595, 256
  %597 = zext i32 %596 to i64
  %598 = add i64 %597, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %599 = inttoptr i64 %598 to i8*
  %600 = load i8, i8* %599, align 1
  %601 = zext i8 %600 to i32
  %602 = mul i32 %601, 65536
  %603 = or i32 %591, %602
  %604 = add i64 %594, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %605 = inttoptr i64 %604 to i8*
  %606 = load i8, i8* %605, align 1
  %607 = zext i8 %606 to i32
  %608 = mul i32 %607, 256
  %609 = or i32 %603, %608
  %610 = xor i32 %609, %434
  %611 = mul i32 %609, 8192
  %612 = udiv i32 %603, 524288
  %613 = or i32 %611, %612
  %614 = udiv i32 %609, 512
  %615 = mul i32 %609, 8388608
  %616 = or i32 %614, %615
  %617 = xor i32 %610, %613
  %618 = xor i32 %617, %616
  %619 = add i64 %arg1, 76
  %620 = inttoptr i64 %619 to i32*
  store i32 %618, i32* %620, align 4
  %621 = xor i32 %572, %526
  %622 = xor i32 %621, 1819507329
  %623 = xor i32 %622, %618
  %624 = urem i32 %623, 256
  %625 = zext i32 %624 to i64
  %626 = udiv i32 %623, 16777216
  %627 = zext i32 %626 to i64
  %628 = add i64 %625, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %629 = inttoptr i64 %628 to i8*
  %630 = load i8, i8* %629, align 1
  %631 = add i64 %627, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %632 = inttoptr i64 %631 to i8*
  %633 = load i8, i8* %632, align 1
  %634 = zext i8 %633 to i32
  %635 = mul i32 %634, 16777216
  %636 = zext i8 %630 to i32
  %637 = or i32 %635, %636
  %638 = udiv i32 %623, 256
  %639 = urem i32 %638, 256
  %640 = zext i32 %639 to i64
  %641 = udiv i32 %623, 65536
  %642 = urem i32 %641, 256
  %643 = zext i32 %642 to i64
  %644 = add i64 %643, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %645 = inttoptr i64 %644 to i8*
  %646 = load i8, i8* %645, align 1
  %647 = zext i8 %646 to i32
  %648 = mul i32 %647, 65536
  %649 = or i32 %637, %648
  %650 = add i64 %640, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %651 = inttoptr i64 %650 to i8*
  %652 = load i8, i8* %651, align 1
  %653 = zext i8 %652 to i32
  %654 = mul i32 %653, 256
  %655 = or i32 %649, %654
  %656 = udiv i32 %655, 512
  %657 = mul i32 %655, 8388608
  %658 = or i32 %656, %657
  %659 = mul i32 %655, 8192
  %660 = udiv i32 %649, 524288
  %661 = or i32 %659, %660
  %662 = xor i32 %655, %480
  %663 = xor i32 %662, %661
  %664 = xor i32 %663, %658
  %665 = add i64 %arg1, 72
  %666 = inttoptr i64 %665 to i32*
  store i32 %664, i32* %666, align 4
  %667 = xor i32 %618, %572
  %668 = xor i32 %667, -2003855715
  %669 = xor i32 %668, %664
  %670 = urem i32 %669, 256
  %671 = zext i32 %670 to i64
  %672 = udiv i32 %669, 16777216
  %673 = zext i32 %672 to i64
  %674 = add i64 %671, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %675 = inttoptr i64 %674 to i8*
  %676 = load i8, i8* %675, align 1
  %677 = add i64 %673, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %678 = inttoptr i64 %677 to i8*
  %679 = load i8, i8* %678, align 1
  %680 = zext i8 %679 to i32
  %681 = mul i32 %680, 16777216
  %682 = zext i8 %676 to i32
  %683 = or i32 %681, %682
  %684 = udiv i32 %669, 256
  %685 = urem i32 %684, 256
  %686 = zext i32 %685 to i64
  %687 = udiv i32 %669, 65536
  %688 = urem i32 %687, 256
  %689 = zext i32 %688 to i64
  %690 = add i64 %689, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %691 = inttoptr i64 %690 to i8*
  %692 = load i8, i8* %691, align 1
  %693 = zext i8 %692 to i32
  %694 = mul i32 %693, 65536
  %695 = or i32 %683, %694
  %696 = add i64 %686, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %697 = inttoptr i64 %696 to i8*
  %698 = load i8, i8* %697, align 1
  %699 = zext i8 %698 to i32
  %700 = mul i32 %699, 256
  %701 = or i32 %695, %700
  %702 = xor i32 %701, %526
  %703 = mul i32 %701, 8192
  %704 = udiv i32 %695, 524288
  %705 = or i32 %703, %704
  %706 = udiv i32 %701, 512
  %707 = mul i32 %701, 8388608
  %708 = or i32 %706, %707
  %709 = xor i32 %702, %705
  %710 = xor i32 %709, %708
  %711 = add i64 %arg1, 68
  %712 = inttoptr i64 %711 to i32*
  store i32 %710, i32* %712, align 4
  %713 = xor i32 %664, %618
  %714 = xor i32 %713, -1532251463
  %715 = xor i32 %714, %710
  %716 = urem i32 %715, 256
  %717 = zext i32 %716 to i64
  %718 = udiv i32 %715, 16777216
  %719 = zext i32 %718 to i64
  %720 = add i64 %717, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %721 = inttoptr i64 %720 to i8*
  %722 = load i8, i8* %721, align 1
  %723 = add i64 %719, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %724 = inttoptr i64 %723 to i8*
  %725 = load i8, i8* %724, align 1
  %726 = zext i8 %725 to i32
  %727 = mul i32 %726, 16777216
  %728 = zext i8 %722 to i32
  %729 = or i32 %727, %728
  %730 = udiv i32 %715, 256
  %731 = urem i32 %730, 256
  %732 = zext i32 %731 to i64
  %733 = udiv i32 %715, 65536
  %734 = urem i32 %733, 256
  %735 = zext i32 %734 to i64
  %736 = add i64 %735, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %737 = inttoptr i64 %736 to i8*
  %738 = load i8, i8* %737, align 1
  %739 = zext i8 %738 to i32
  %740 = mul i32 %739, 65536
  %741 = or i32 %729, %740
  %742 = add i64 %732, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %743 = inttoptr i64 %742 to i8*
  %744 = load i8, i8* %743, align 1
  %745 = zext i8 %744 to i32
  %746 = mul i32 %745, 256
  %747 = or i32 %741, %746
  %748 = udiv i32 %747, 512
  %749 = mul i32 %747, 8388608
  %750 = or i32 %748, %749
  %751 = xor i32 %747, %572
  %752 = mul i32 %747, 8192
  %753 = udiv i32 %741, 524288
  %754 = or i32 %752, %753
  %755 = xor i32 %751, %754
  %756 = xor i32 %755, %750
  %757 = add i64 %arg1, 64
  %758 = inttoptr i64 %757 to i32*
  store i32 %756, i32* %758, align 4
  %759 = xor i32 %710, %664
  %760 = xor i32 %759, -1060647211
  %761 = xor i32 %760, %756
  %762 = urem i32 %761, 256
  %763 = zext i32 %762 to i64
  %764 = udiv i32 %761, 16777216
  %765 = zext i32 %764 to i64
  %766 = add i64 %763, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %767 = inttoptr i64 %766 to i8*
  %768 = load i8, i8* %767, align 1
  %769 = add i64 %765, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %770 = inttoptr i64 %769 to i8*
  %771 = load i8, i8* %770, align 1
  %772 = zext i8 %771 to i32
  %773 = mul i32 %772, 16777216
  %774 = zext i8 %768 to i32
  %775 = or i32 %773, %774
  %776 = udiv i32 %761, 256
  %777 = urem i32 %776, 256
  %778 = zext i32 %777 to i64
  %779 = udiv i32 %761, 65536
  %780 = urem i32 %779, 256
  %781 = zext i32 %780 to i64
  %782 = add i64 %781, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %783 = inttoptr i64 %782 to i8*
  %784 = load i8, i8* %783, align 1
  %785 = zext i8 %784 to i32
  %786 = mul i32 %785, 65536
  %787 = or i32 %775, %786
  %788 = add i64 %778, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %789 = inttoptr i64 %788 to i8*
  %790 = load i8, i8* %789, align 1
  %791 = zext i8 %790 to i32
  %792 = mul i32 %791, 256
  %793 = or i32 %787, %792
  %794 = xor i32 %793, %618
  %795 = mul i32 %793, 8192
  %796 = udiv i32 %787, 524288
  %797 = or i32 %795, %796
  %798 = udiv i32 %793, 512
  %799 = mul i32 %793, 8388608
  %800 = or i32 %798, %799
  %801 = xor i32 %794, %797
  %802 = xor i32 %801, %800
  %803 = add i64 %arg1, 60
  %804 = inttoptr i64 %803 to i32*
  store i32 %802, i32* %804, align 4
  %805 = xor i32 %756, %710
  %806 = xor i32 %805, -589042959
  %807 = xor i32 %806, %802
  %808 = urem i32 %807, 256
  %809 = zext i32 %808 to i64
  %810 = udiv i32 %807, 16777216
  %811 = zext i32 %810 to i64
  %812 = add i64 %809, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %813 = inttoptr i64 %812 to i8*
  %814 = load i8, i8* %813, align 1
  %815 = add i64 %811, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %816 = inttoptr i64 %815 to i8*
  %817 = load i8, i8* %816, align 1
  %818 = zext i8 %817 to i32
  %819 = mul i32 %818, 16777216
  %820 = zext i8 %814 to i32
  %821 = or i32 %819, %820
  %822 = udiv i32 %807, 256
  %823 = urem i32 %822, 256
  %824 = zext i32 %823 to i64
  %825 = udiv i32 %807, 65536
  %826 = urem i32 %825, 256
  %827 = zext i32 %826 to i64
  %828 = add i64 %827, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %829 = inttoptr i64 %828 to i8*
  %830 = load i8, i8* %829, align 1
  %831 = zext i8 %830 to i32
  %832 = mul i32 %831, 65536
  %833 = or i32 %821, %832
  %834 = add i64 %824, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %835 = inttoptr i64 %834 to i8*
  %836 = load i8, i8* %835, align 1
  %837 = zext i8 %836 to i32
  %838 = mul i32 %837, 256
  %839 = or i32 %833, %838
  %840 = udiv i32 %839, 512
  %841 = mul i32 %839, 8388608
  %842 = or i32 %840, %841
  %843 = mul i32 %839, 8192
  %844 = udiv i32 %833, 524288
  %845 = or i32 %843, %844
  %846 = xor i32 %839, %664
  %847 = xor i32 %846, %845
  %848 = xor i32 %847, %842
  %849 = add i64 %arg1, 56
  %850 = inttoptr i64 %849 to i32*
  store i32 %848, i32* %850, align 4
  %851 = xor i32 %802, %756
  %852 = xor i32 %851, -117504499
  %853 = xor i32 %852, %848
  %854 = urem i32 %853, 256
  %855 = zext i32 %854 to i64
  %856 = udiv i32 %853, 16777216
  %857 = zext i32 %856 to i64
  %858 = add i64 %855, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %859 = inttoptr i64 %858 to i8*
  %860 = load i8, i8* %859, align 1
  %861 = add i64 %857, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %862 = inttoptr i64 %861 to i8*
  %863 = load i8, i8* %862, align 1
  %864 = zext i8 %863 to i32
  %865 = mul i32 %864, 16777216
  %866 = zext i8 %860 to i32
  %867 = or i32 %865, %866
  %868 = udiv i32 %853, 256
  %869 = urem i32 %868, 256
  %870 = zext i32 %869 to i64
  %871 = udiv i32 %853, 65536
  %872 = urem i32 %871, 256
  %873 = zext i32 %872 to i64
  %874 = add i64 %873, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %875 = inttoptr i64 %874 to i8*
  %876 = load i8, i8* %875, align 1
  %877 = zext i8 %876 to i32
  %878 = mul i32 %877, 65536
  %879 = or i32 %867, %878
  %880 = add i64 %870, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %881 = inttoptr i64 %880 to i8*
  %882 = load i8, i8* %881, align 1
  %883 = zext i8 %882 to i32
  %884 = mul i32 %883, 256
  %885 = or i32 %879, %884
  %886 = xor i32 %885, %710
  %887 = mul i32 %885, 8192
  %888 = udiv i32 %879, 524288
  %889 = or i32 %887, %888
  %890 = udiv i32 %885, 512
  %891 = mul i32 %885, 8388608
  %892 = or i32 %890, %891
  %893 = xor i32 %886, %889
  %894 = xor i32 %893, %892
  %895 = add i64 %arg1, 52
  %896 = inttoptr i64 %895 to i32*
  store i32 %894, i32* %896, align 4
  %897 = xor i32 %848, %802
  %898 = xor i32 %897, 337322537
  %899 = xor i32 %898, %894
  %900 = urem i32 %899, 256
  %901 = zext i32 %900 to i64
  %902 = udiv i32 %899, 16777216
  %903 = zext i32 %902 to i64
  %904 = add i64 %901, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %905 = inttoptr i64 %904 to i8*
  %906 = load i8, i8* %905, align 1
  %907 = add i64 %903, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %908 = inttoptr i64 %907 to i8*
  %909 = load i8, i8* %908, align 1
  %910 = zext i8 %909 to i32
  %911 = mul i32 %910, 16777216
  %912 = zext i8 %906 to i32
  %913 = or i32 %911, %912
  %914 = udiv i32 %899, 256
  %915 = urem i32 %914, 256
  %916 = zext i32 %915 to i64
  %917 = udiv i32 %899, 65536
  %918 = urem i32 %917, 256
  %919 = zext i32 %918 to i64
  %920 = add i64 %919, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %921 = inttoptr i64 %920 to i8*
  %922 = load i8, i8* %921, align 1
  %923 = zext i8 %922 to i32
  %924 = mul i32 %923, 65536
  %925 = or i32 %913, %924
  %926 = add i64 %916, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %927 = inttoptr i64 %926 to i8*
  %928 = load i8, i8* %927, align 1
  %929 = zext i8 %928 to i32
  %930 = mul i32 %929, 256
  %931 = or i32 %925, %930
  %932 = udiv i32 %931, 512
  %933 = mul i32 %931, 8388608
  %934 = or i32 %932, %933
  %935 = mul i32 %931, 8192
  %936 = udiv i32 %925, 524288
  %937 = or i32 %935, %936
  %938 = xor i32 %931, %756
  %939 = xor i32 %938, %937
  %940 = xor i32 %939, %934
  %941 = add i64 %arg1, 48
  %942 = inttoptr i64 %941 to i32*
  store i32 %940, i32* %942, align 4
  %943 = xor i32 %894, %848
  %944 = xor i32 %943, 808926789
  %945 = xor i32 %944, %940
  %946 = urem i32 %945, 256
  %947 = zext i32 %946 to i64
  %948 = udiv i32 %945, 16777216
  %949 = zext i32 %948 to i64
  %950 = add i64 %947, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %951 = inttoptr i64 %950 to i8*
  %952 = load i8, i8* %951, align 1
  %953 = add i64 %949, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %954 = inttoptr i64 %953 to i8*
  %955 = load i8, i8* %954, align 1
  %956 = zext i8 %955 to i32
  %957 = mul i32 %956, 16777216
  %958 = zext i8 %952 to i32
  %959 = or i32 %957, %958
  %960 = udiv i32 %945, 256
  %961 = urem i32 %960, 256
  %962 = zext i32 %961 to i64
  %963 = udiv i32 %945, 65536
  %964 = urem i32 %963, 256
  %965 = zext i32 %964 to i64
  %966 = add i64 %965, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %967 = inttoptr i64 %966 to i8*
  %968 = load i8, i8* %967, align 1
  %969 = zext i8 %968 to i32
  %970 = mul i32 %969, 65536
  %971 = or i32 %959, %970
  %972 = add i64 %962, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %973 = inttoptr i64 %972 to i8*
  %974 = load i8, i8* %973, align 1
  %975 = zext i8 %974 to i32
  %976 = mul i32 %975, 256
  %977 = or i32 %971, %976
  %978 = xor i32 %977, %802
  %979 = mul i32 %977, 8192
  %980 = udiv i32 %971, 524288
  %981 = or i32 %979, %980
  %982 = udiv i32 %977, 512
  %983 = mul i32 %977, 8388608
  %984 = or i32 %982, %983
  %985 = xor i32 %978, %981
  %986 = xor i32 %985, %984
  %987 = add i64 %arg1, 44
  %988 = inttoptr i64 %987 to i32*
  store i32 %986, i32* %988, align 4
  %989 = xor i32 %940, %894
  %990 = xor i32 %989, 1280531041
  %991 = xor i32 %990, %986
  %992 = urem i32 %991, 256
  %993 = zext i32 %992 to i64
  %994 = udiv i32 %991, 16777216
  %995 = zext i32 %994 to i64
  %996 = add i64 %993, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %997 = inttoptr i64 %996 to i8*
  %998 = load i8, i8* %997, align 1
  %999 = add i64 %995, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1000 = inttoptr i64 %999 to i8*
  %1001 = load i8, i8* %1000, align 1
  %1002 = zext i8 %1001 to i32
  %1003 = mul i32 %1002, 16777216
  %1004 = zext i8 %998 to i32
  %1005 = or i32 %1003, %1004
  %1006 = udiv i32 %991, 256
  %1007 = urem i32 %1006, 256
  %1008 = zext i32 %1007 to i64
  %1009 = udiv i32 %991, 65536
  %1010 = urem i32 %1009, 256
  %1011 = zext i32 %1010 to i64
  %1012 = add i64 %1011, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1013 = inttoptr i64 %1012 to i8*
  %1014 = load i8, i8* %1013, align 1
  %1015 = zext i8 %1014 to i32
  %1016 = mul i32 %1015, 65536
  %1017 = or i32 %1005, %1016
  %1018 = add i64 %1008, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1019 = inttoptr i64 %1018 to i8*
  %1020 = load i8, i8* %1019, align 1
  %1021 = zext i8 %1020 to i32
  %1022 = mul i32 %1021, 256
  %1023 = or i32 %1017, %1022
  %1024 = udiv i32 %1023, 512
  %1025 = mul i32 %1023, 8388608
  %1026 = or i32 %1024, %1025
  %1027 = mul i32 %1023, 8192
  %1028 = udiv i32 %1017, 524288
  %1029 = or i32 %1027, %1028
  %1030 = xor i32 %1023, %848
  %1031 = xor i32 %1030, %1029
  %1032 = xor i32 %1031, %1026
  %1033 = add i64 %arg1, 40
  %1034 = inttoptr i64 %1033 to i32*
  store i32 %1032, i32* %1034, align 4
  %1035 = xor i32 %986, %940
  %1036 = xor i32 %1035, 1752135293
  %1037 = xor i32 %1036, %1032
  %1038 = udiv i32 %1037, 16777216
  %1039 = zext i32 %1038 to i64
  %1040 = add i64 %1039, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1041 = inttoptr i64 %1040 to i8*
  %1042 = load i8, i8* %1041, align 1
  %1043 = urem i32 %1037, 256
  %1044 = zext i32 %1043 to i64
  %1045 = add i64 %1044, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1046 = inttoptr i64 %1045 to i8*
  %1047 = load i8, i8* %1046, align 1
  %1048 = zext i8 %1042 to i32
  %1049 = mul i32 %1048, 16777216
  %1050 = zext i8 %1047 to i32
  %1051 = or i32 %1049, %1050
  %1052 = udiv i32 %1037, 256
  %1053 = urem i32 %1052, 256
  %1054 = zext i32 %1053 to i64
  %1055 = udiv i32 %1037, 65536
  %1056 = urem i32 %1055, 256
  %1057 = zext i32 %1056 to i64
  %1058 = add i64 %1057, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1059 = inttoptr i64 %1058 to i8*
  %1060 = load i8, i8* %1059, align 1
  %1061 = zext i8 %1060 to i32
  %1062 = mul i32 %1061, 65536
  %1063 = or i32 %1051, %1062
  %1064 = add i64 %1054, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1065 = inttoptr i64 %1064 to i8*
  %1066 = load i8, i8* %1065, align 1
  %1067 = zext i8 %1066 to i32
  %1068 = mul i32 %1067, 256
  %1069 = or i32 %1063, %1068
  %1070 = xor i32 %1069, %894
  %1071 = mul i32 %1069, 8192
  %1072 = udiv i32 %1063, 524288
  %1073 = or i32 %1071, %1072
  %1074 = udiv i32 %1069, 512
  %1075 = mul i32 %1069, 8388608
  %1076 = or i32 %1074, %1075
  %1077 = xor i32 %1070, %1073
  %1078 = xor i32 %1077, %1076
  %1079 = add i64 %arg1, 36
  %1080 = inttoptr i64 %1079 to i32*
  store i32 %1078, i32* %1080, align 4
  %1081 = xor i32 %1032, %986
  %1082 = xor i32 %1081, -2071227751
  %1083 = xor i32 %1082, %1078
  %1084 = udiv i32 %1083, 16777216
  %1085 = zext i32 %1084 to i64
  %1086 = add i64 %1085, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1087 = inttoptr i64 %1086 to i8*
  %1088 = load i8, i8* %1087, align 1
  %1089 = urem i32 %1083, 256
  %1090 = zext i32 %1089 to i64
  %1091 = add i64 %1090, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1092 = inttoptr i64 %1091 to i8*
  %1093 = load i8, i8* %1092, align 1
  %1094 = zext i8 %1088 to i32
  %1095 = mul i32 %1094, 16777216
  %1096 = zext i8 %1093 to i32
  %1097 = or i32 %1095, %1096
  %1098 = udiv i32 %1083, 256
  %1099 = urem i32 %1098, 256
  %1100 = zext i32 %1099 to i64
  %1101 = udiv i32 %1083, 65536
  %1102 = urem i32 %1101, 256
  %1103 = zext i32 %1102 to i64
  %1104 = add i64 %1103, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1105 = inttoptr i64 %1104 to i8*
  %1106 = load i8, i8* %1105, align 1
  %1107 = zext i8 %1106 to i32
  %1108 = mul i32 %1107, 65536
  %1109 = or i32 %1097, %1108
  %1110 = add i64 %1100, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1111 = inttoptr i64 %1110 to i8*
  %1112 = load i8, i8* %1111, align 1
  %1113 = zext i8 %1112 to i32
  %1114 = mul i32 %1113, 256
  %1115 = or i32 %1109, %1114
  %1116 = udiv i32 %1115, 512
  %1117 = mul i32 %1115, 8388608
  %1118 = or i32 %1116, %1117
  %1119 = mul i32 %1115, 8192
  %1120 = udiv i32 %1109, 524288
  %1121 = or i32 %1119, %1120
  %1122 = xor i32 %1115, %940
  %1123 = xor i32 %1122, %1121
  %1124 = xor i32 %1123, %1118
  %1125 = add i64 %arg1, 32
  %1126 = inttoptr i64 %1125 to i32*
  store i32 %1124, i32* %1126, align 4
  %1127 = xor i32 %1078, %1032
  %1128 = xor i32 %1127, -1599623499
  %1129 = xor i32 %1128, %1124
  %1130 = urem i32 %1129, 256
  %1131 = zext i32 %1130 to i64
  %1132 = udiv i32 %1129, 16777216
  %1133 = zext i32 %1132 to i64
  %1134 = add i64 %1131, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1135 = inttoptr i64 %1134 to i8*
  %1136 = load i8, i8* %1135, align 1
  %1137 = add i64 %1133, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1138 = inttoptr i64 %1137 to i8*
  %1139 = load i8, i8* %1138, align 1
  %1140 = zext i8 %1139 to i32
  %1141 = mul i32 %1140, 16777216
  %1142 = zext i8 %1136 to i32
  %1143 = or i32 %1141, %1142
  %1144 = udiv i32 %1129, 256
  %1145 = urem i32 %1144, 256
  %1146 = zext i32 %1145 to i64
  %1147 = udiv i32 %1129, 65536
  %1148 = urem i32 %1147, 256
  %1149 = zext i32 %1148 to i64
  %1150 = add i64 %1149, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1151 = inttoptr i64 %1150 to i8*
  %1152 = load i8, i8* %1151, align 1
  %1153 = zext i8 %1152 to i32
  %1154 = mul i32 %1153, 65536
  %1155 = or i32 %1143, %1154
  %1156 = add i64 %1146, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1157 = inttoptr i64 %1156 to i8*
  %1158 = load i8, i8* %1157, align 1
  %1159 = zext i8 %1158 to i32
  %1160 = mul i32 %1159, 256
  %1161 = or i32 %1155, %1160
  %1162 = xor i32 %1161, %986
  %1163 = mul i32 %1161, 8192
  %1164 = udiv i32 %1155, 524288
  %1165 = or i32 %1163, %1164
  %1166 = udiv i32 %1161, 512
  %1167 = mul i32 %1161, 8388608
  %1168 = or i32 %1166, %1167
  %1169 = xor i32 %1162, %1165
  %1170 = xor i32 %1169, %1168
  %1171 = add i64 %arg1, 28
  %1172 = inttoptr i64 %1171 to i32*
  store i32 %1170, i32* %1172, align 4
  %1173 = xor i32 %1124, %1078
  %1174 = xor i32 %1173, -1128019247
  %1175 = xor i32 %1174, %1170
  %1176 = urem i32 %1175, 256
  %1177 = zext i32 %1176 to i64
  %1178 = udiv i32 %1175, 16777216
  %1179 = zext i32 %1178 to i64
  %1180 = add i64 %1177, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1181 = inttoptr i64 %1180 to i8*
  %1182 = load i8, i8* %1181, align 1
  %1183 = add i64 %1179, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1184 = inttoptr i64 %1183 to i8*
  %1185 = load i8, i8* %1184, align 1
  %1186 = zext i8 %1185 to i32
  %1187 = mul i32 %1186, 16777216
  %1188 = zext i8 %1182 to i32
  %1189 = or i32 %1187, %1188
  %1190 = udiv i32 %1175, 256
  %1191 = urem i32 %1190, 256
  %1192 = zext i32 %1191 to i64
  %1193 = udiv i32 %1175, 65536
  %1194 = urem i32 %1193, 256
  %1195 = zext i32 %1194 to i64
  %1196 = add i64 %1195, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1197 = inttoptr i64 %1196 to i8*
  %1198 = load i8, i8* %1197, align 1
  %1199 = zext i8 %1198 to i32
  %1200 = mul i32 %1199, 65536
  %1201 = or i32 %1189, %1200
  %1202 = add i64 %1192, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1203 = inttoptr i64 %1202 to i8*
  %1204 = load i8, i8* %1203, align 1
  %1205 = zext i8 %1204 to i32
  %1206 = mul i32 %1205, 256
  %1207 = or i32 %1201, %1206
  %1208 = udiv i32 %1207, 512
  %1209 = mul i32 %1207, 8388608
  %1210 = or i32 %1208, %1209
  %1211 = mul i32 %1207, 8192
  %1212 = udiv i32 %1201, 524288
  %1213 = or i32 %1211, %1212
  %1214 = xor i32 %1207, %1032
  %1215 = xor i32 %1214, %1213
  %1216 = xor i32 %1215, %1210
  %1217 = add i64 %arg1, 24
  %1218 = inttoptr i64 %1217 to i32*
  store i32 %1216, i32* %1218, align 4
  %1219 = xor i32 %1170, %1124
  %1220 = xor i32 %1219, -656414995
  %1221 = xor i32 %1220, %1216
  %1222 = urem i32 %1221, 256
  %1223 = zext i32 %1222 to i64
  %1224 = udiv i32 %1221, 16777216
  %1225 = zext i32 %1224 to i64
  %1226 = add i64 %1223, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1227 = inttoptr i64 %1226 to i8*
  %1228 = load i8, i8* %1227, align 1
  %1229 = add i64 %1225, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1230 = inttoptr i64 %1229 to i8*
  %1231 = load i8, i8* %1230, align 1
  %1232 = zext i8 %1231 to i32
  %1233 = mul i32 %1232, 16777216
  %1234 = zext i8 %1228 to i32
  %1235 = or i32 %1233, %1234
  %1236 = udiv i32 %1221, 256
  %1237 = urem i32 %1236, 256
  %1238 = zext i32 %1237 to i64
  %1239 = udiv i32 %1221, 65536
  %1240 = urem i32 %1239, 256
  %1241 = zext i32 %1240 to i64
  %1242 = add i64 %1241, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1243 = inttoptr i64 %1242 to i8*
  %1244 = load i8, i8* %1243, align 1
  %1245 = zext i8 %1244 to i32
  %1246 = mul i32 %1245, 65536
  %1247 = or i32 %1235, %1246
  %1248 = add i64 %1238, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1249 = inttoptr i64 %1248 to i8*
  %1250 = load i8, i8* %1249, align 1
  %1251 = zext i8 %1250 to i32
  %1252 = mul i32 %1251, 256
  %1253 = or i32 %1247, %1252
  %1254 = xor i32 %1253, %1078
  %1255 = mul i32 %1253, 8192
  %1256 = udiv i32 %1247, 524288
  %1257 = or i32 %1255, %1256
  %1258 = udiv i32 %1253, 512
  %1259 = mul i32 %1253, 8388608
  %1260 = or i32 %1258, %1259
  %1261 = xor i32 %1254, %1257
  %1262 = xor i32 %1261, %1260
  %1263 = add i64 %arg1, 20
  %1264 = inttoptr i64 %1263 to i32*
  store i32 %1262, i32* %1264, align 4
  %1265 = xor i32 %1216, %1170
  %1266 = xor i32 %1265, -184876535
  %1267 = xor i32 %1266, %1262
  %1268 = urem i32 %1267, 256
  %1269 = zext i32 %1268 to i64
  %1270 = udiv i32 %1267, 16777216
  %1271 = zext i32 %1270 to i64
  %1272 = add i64 %1269, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1273 = inttoptr i64 %1272 to i8*
  %1274 = load i8, i8* %1273, align 1
  %1275 = add i64 %1271, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1276 = inttoptr i64 %1275 to i8*
  %1277 = load i8, i8* %1276, align 1
  %1278 = zext i8 %1277 to i32
  %1279 = mul i32 %1278, 16777216
  %1280 = zext i8 %1274 to i32
  %1281 = or i32 %1279, %1280
  %1282 = udiv i32 %1267, 256
  %1283 = urem i32 %1282, 256
  %1284 = zext i32 %1283 to i64
  %1285 = udiv i32 %1267, 65536
  %1286 = urem i32 %1285, 256
  %1287 = zext i32 %1286 to i64
  %1288 = add i64 %1287, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1289 = inttoptr i64 %1288 to i8*
  %1290 = load i8, i8* %1289, align 1
  %1291 = zext i8 %1290 to i32
  %1292 = mul i32 %1291, 65536
  %1293 = or i32 %1281, %1292
  %1294 = add i64 %1284, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1295 = inttoptr i64 %1294 to i8*
  %1296 = load i8, i8* %1295, align 1
  %1297 = zext i8 %1296 to i32
  %1298 = mul i32 %1297, 256
  %1299 = or i32 %1293, %1298
  %1300 = udiv i32 %1299, 512
  %1301 = mul i32 %1299, 8388608
  %1302 = or i32 %1300, %1301
  %1303 = mul i32 %1299, 8192
  %1304 = udiv i32 %1293, 524288
  %1305 = or i32 %1303, %1304
  %1306 = xor i32 %1299, %1124
  %1307 = xor i32 %1306, %1305
  %1308 = xor i32 %1307, %1302
  %1309 = add i64 %arg1, 16
  %1310 = inttoptr i64 %1309 to i32*
  store i32 %1308, i32* %1310, align 4
  %1311 = xor i32 %1262, %1216
  %1312 = xor i32 %1311, 269950501
  %1313 = xor i32 %1312, %1308
  %1314 = udiv i32 %1313, 16777216
  %1315 = zext i32 %1314 to i64
  %1316 = add i64 %1315, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1317 = inttoptr i64 %1316 to i8*
  %1318 = load i8, i8* %1317, align 1
  %1319 = urem i32 %1313, 256
  %1320 = zext i32 %1319 to i64
  %1321 = add i64 %1320, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1322 = inttoptr i64 %1321 to i8*
  %1323 = load i8, i8* %1322, align 1
  %1324 = zext i8 %1318 to i32
  %1325 = mul i32 %1324, 16777216
  %1326 = zext i8 %1323 to i32
  %1327 = or i32 %1325, %1326
  %1328 = udiv i32 %1313, 256
  %1329 = urem i32 %1328, 256
  %1330 = zext i32 %1329 to i64
  %1331 = udiv i32 %1313, 65536
  %1332 = add i64 %1330, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1333 = inttoptr i64 %1332 to i8*
  %1334 = load i8, i8* %1333, align 1
  %1335 = urem i32 %1331, 256
  %1336 = zext i32 %1335 to i64
  %1337 = add i64 %1336, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1338 = inttoptr i64 %1337 to i8*
  %1339 = load i8, i8* %1338, align 1
  %1340 = zext i8 %1334 to i32
  %1341 = mul i32 %1340, 256
  %1342 = zext i8 %1339 to i32
  %1343 = mul i32 %1342, 65536
  %1344 = or i32 %1327, %1343
  %1345 = or i32 %1344, %1341
  %1346 = xor i32 %1345, %1170
  %1347 = mul i32 %1345, 8192
  %1348 = udiv i32 %1344, 524288
  %1349 = or i32 %1347, %1348
  %1350 = udiv i32 %1345, 512
  %1351 = mul i32 %1345, 8388608
  %1352 = or i32 %1350, %1351
  %1353 = xor i32 %1346, %1349
  %1354 = xor i32 %1353, %1352
  %1355 = add i64 %arg1, 12
  %1356 = inttoptr i64 %1355 to i32*
  store i32 %1354, i32* %1356, align 4
  %1357 = xor i32 %1308, %1262
  %1358 = xor i32 %1357, 741554753
  %1359 = xor i32 %1358, %1354
  %1360 = urem i32 %1359, 256
  %1361 = zext i32 %1360 to i64
  %1362 = udiv i32 %1359, 16777216
  %1363 = zext i32 %1362 to i64
  %1364 = add i64 %1361, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1365 = inttoptr i64 %1364 to i8*
  %1366 = load i8, i8* %1365, align 1
  %1367 = add i64 %1363, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1368 = inttoptr i64 %1367 to i8*
  %1369 = load i8, i8* %1368, align 1
  %1370 = zext i8 %1369 to i32
  %1371 = mul i32 %1370, 16777216
  %1372 = zext i8 %1366 to i32
  %1373 = or i32 %1371, %1372
  %1374 = udiv i32 %1359, 256
  %1375 = urem i32 %1374, 256
  %1376 = zext i32 %1375 to i64
  %1377 = udiv i32 %1359, 65536
  %1378 = add i64 %1376, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1379 = inttoptr i64 %1378 to i8*
  %1380 = load i8, i8* %1379, align 1
  %1381 = urem i32 %1377, 256
  %1382 = zext i32 %1381 to i64
  %1383 = add i64 %1382, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1384 = inttoptr i64 %1383 to i8*
  %1385 = load i8, i8* %1384, align 1
  %1386 = zext i8 %1380 to i32
  %1387 = mul i32 %1386, 256
  %1388 = zext i8 %1385 to i32
  %1389 = mul i32 %1388, 65536
  %1390 = or i32 %1373, %1389
  %1391 = or i32 %1390, %1387
  %1392 = udiv i32 %1391, 512
  %1393 = mul i32 %1391, 8388608
  %1394 = or i32 %1392, %1393
  %1395 = mul i32 %1391, 8192
  %1396 = udiv i32 %1390, 524288
  %1397 = or i32 %1395, %1396
  %1398 = xor i32 %1391, %1216
  %1399 = xor i32 %1398, %1397
  %1400 = xor i32 %1399, %1394
  %1401 = add i64 %arg1, 8
  %1402 = inttoptr i64 %1401 to i32*
  store i32 %1400, i32* %1402, align 4
  %1403 = xor i32 %1354, %1308
  %1404 = xor i32 %1403, 1213159005
  %1405 = xor i32 %1404, %1400
  %1406 = urem i32 %1405, 256
  %1407 = zext i32 %1406 to i64
  %1408 = udiv i32 %1405, 16777216
  %1409 = zext i32 %1408 to i64
  %1410 = add i64 %1407, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1411 = inttoptr i64 %1410 to i8*
  %1412 = load i8, i8* %1411, align 1
  %1413 = add i64 %1409, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1414 = inttoptr i64 %1413 to i8*
  %1415 = load i8, i8* %1414, align 1
  %1416 = zext i8 %1415 to i32
  %1417 = mul i32 %1416, 16777216
  %1418 = zext i8 %1412 to i32
  %1419 = or i32 %1417, %1418
  %1420 = udiv i32 %1405, 256
  %1421 = urem i32 %1420, 256
  %1422 = zext i32 %1421 to i64
  %1423 = udiv i32 %1405, 65536
  %1424 = add i64 %1422, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1425 = inttoptr i64 %1424 to i8*
  %1426 = load i8, i8* %1425, align 1
  %1427 = urem i32 %1423, 256
  %1428 = zext i32 %1427 to i64
  %1429 = add i64 %1428, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1430 = inttoptr i64 %1429 to i8*
  %1431 = load i8, i8* %1430, align 1
  %1432 = zext i8 %1426 to i32
  %1433 = mul i32 %1432, 256
  %1434 = zext i8 %1431 to i32
  %1435 = mul i32 %1434, 65536
  %1436 = or i32 %1419, %1435
  %1437 = or i32 %1436, %1433
  %1438 = xor i32 %1437, %1262
  %1439 = mul i32 %1437, 8192
  %1440 = udiv i32 %1436, 524288
  %1441 = or i32 %1439, %1440
  %1442 = udiv i32 %1437, 512
  %1443 = mul i32 %1437, 8388608
  %1444 = or i32 %1442, %1443
  %1445 = xor i32 %1438, %1441
  %1446 = xor i32 %1445, %1444
  %1447 = add i64 %arg1, 4
  %1448 = inttoptr i64 %1447 to i32*
  store i32 %1446, i32* %1448, align 4
  %1449 = xor i32 %1400, %1354
  %1450 = xor i32 %1449, 1684763257
  %1451 = xor i32 %1450, %1446
  %1452 = urem i32 %1451, 256
  %1453 = zext i32 %1452 to i64
  %1454 = udiv i32 %1451, 16777216
  %1455 = zext i32 %1454 to i64
  %1456 = add i64 %1453, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1457 = inttoptr i64 %1456 to i8*
  %1458 = load i8, i8* %1457, align 1
  %1459 = add i64 %1455, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1460 = inttoptr i64 %1459 to i8*
  %1461 = load i8, i8* %1460, align 1
  %1462 = zext i8 %1461 to i32
  %1463 = mul i32 %1462, 16777216
  %1464 = zext i8 %1458 to i32
  %1465 = or i32 %1463, %1464
  %1466 = udiv i32 %1451, 256
  %1467 = urem i32 %1466, 256
  %1468 = zext i32 %1467 to i64
  %1469 = udiv i32 %1451, 65536
  %1470 = urem i32 %1469, 256
  %1471 = zext i32 %1470 to i64
  %1472 = add i64 %1471, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1473 = inttoptr i64 %1472 to i8*
  %1474 = load i8, i8* %1473, align 1
  %1475 = add i64 %1468, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1476 = inttoptr i64 %1475 to i8*
  %1477 = load i8, i8* %1476, align 1
  %1478 = zext i8 %1474 to i32
  %1479 = mul i32 %1478, 65536
  %1480 = zext i8 %1477 to i32
  %1481 = mul i32 %1480, 256
  %1482 = or i32 %1465, %1479
  %1483 = or i32 %1481, %1482
  %1484 = udiv i32 %1483, 512
  %1485 = mul i32 %1483, 8388608
  %1486 = or i32 %1484, %1485
  %1487 = xor i32 %1483, %1308
  %1488 = mul i32 %1483, 8192
  %1489 = udiv i32 %1482, 524288
  %1490 = or i32 %1488, %1489
  %1491 = xor i32 %1487, %1490
  %1492 = xor i32 %1491, %1486
  %1493 = inttoptr i64 %arg1 to i32*
  store i32 %1492, i32* %1493, align 4
  ret i64 %arg1

dec_label_pc_30e0:                                ; preds = %dec_label_pc_23b0
  %1494 = zext i8 %9 to i64
  %1495 = add i64 %arg2, 5
  %1496 = inttoptr i64 %1495 to i8*
  %1497 = load i8, i8* %1496, align 1
  %1498 = add i64 %arg2, 15
  %1499 = inttoptr i64 %1498 to i8*
  %1500 = load i8, i8* %1499, align 1
  %1501 = add i64 %arg2, 13
  %1502 = inttoptr i64 %1501 to i8*
  %1503 = load i8, i8* %1502, align 1
  %1504 = inttoptr i64 %6 to i8*
  %1505 = load i8, i8* %1504, align 1
  %1506 = add i64 %arg2, 11
  %1507 = inttoptr i64 %1506 to i8*
  %1508 = load i8, i8* %1507, align 1
  %1509 = add i64 %arg2, 10
  %1510 = inttoptr i64 %1509 to i8*
  %1511 = load i8, i8* %1510, align 1
  %1512 = add i64 %arg2, 9
  %1513 = inttoptr i64 %1512 to i8*
  %1514 = load i8, i8* %1513, align 1
  %1515 = add i64 %arg2, 2
  %1516 = inttoptr i64 %1515 to i8*
  %1517 = load i8, i8* %1516, align 1
  %1518 = inttoptr i64 %5 to i8*
  %1519 = load i8, i8* %1518, align 1
  %1520 = add i64 %arg2, 7
  %1521 = inttoptr i64 %1520 to i8*
  %1522 = load i8, i8* %1521, align 1
  %1523 = add i64 %arg2, 6
  %1524 = inttoptr i64 %1523 to i8*
  %1525 = load i8, i8* %1524, align 1
  %1526 = inttoptr i64 %4 to i8*
  %1527 = load i8, i8* %1526, align 1
  %1528 = trunc i64 %1 to i32
  %1529 = add i64 %arg2, 3
  %1530 = inttoptr i64 %1529 to i8*
  %1531 = load i8, i8* %1530, align 1
  %1532 = add i64 %arg2, 1
  %1533 = inttoptr i64 %1532 to i8*
  %1534 = load i8, i8* %1533, align 1
  %1535 = zext i8 %1497 to i64
  %1536 = zext i8 %1500 to i64
  %1537 = sext i8 %1517 to i32
  %1538 = zext i8 %1503 to i64
  %1539 = zext i8 %1505 to i64
  %1540 = zext i8 %1508 to i64
  %1541 = zext i8 %1511 to i64
  %1542 = zext i8 %1514 to i64
  %1543 = sext i8 %1534 to i32
  %1544 = zext i8 %1519 to i64
  %1545 = zext i8 %1522 to i64
  %1546 = zext i8 %1525 to i64
  %1547 = zext i8 %1527 to i64
  %1548 = mul i64 %1547, 16777216
  %1549 = mul i64 %1544, 16777216
  %1550 = mul i64 %1535, 65536
  %1551 = mul i64 %1542, 65536
  %1552 = mul i64 %1539, 16777216
  %1553 = mul i64 %1541, 256
  %1554 = mul i64 %1538, 65536
  %1555 = mul i64 %1494, 256
  %1556 = mul i32 %1528, 16777216
  %1557 = add nuw nsw i64 %1540, 2562383102
  %1558 = add nuw nsw i64 %1557, %1553
  %1559 = add nuw nsw i64 %1558, %1551
  %1560 = add nuw nsw i64 %1559, %1549
  %1561 = mul i64 %1546, 256
  %1562 = add nuw nsw i64 %1550, 4023233417
  %1563 = add nuw nsw i64 %1562, %1545
  %1564 = add nuw nsw i64 %1563, %1561
  %1565 = add nuw nsw i64 %1564, %1548
  %1566 = add nuw nsw i64 %1555, 271733878
  %1567 = add nuw nsw i64 %1566, %1536
  %1568 = add nuw nsw i64 %1567, %1554
  %1569 = add nuw nsw i64 %1568, %1552
  %1570 = zext i8 %1531 to i32
  %1571 = mul i32 %1543, 65536
  %1572 = and i32 %1571, 16711680
  %1573 = mul i32 %1537, 256
  %1574 = and i32 %1573, 65280
  %1575 = add nuw nsw i64 %1560, 3250441966
  %1576 = add nuw nsw i64 %1575, %1565
  %1577 = add nuw nsw i64 %1560, %1569
  %1578 = trunc i64 %1565 to i32
  %1579 = add i32 %1556, 1343019607
  %1580 = add nsw i32 %1579, %1574
  %1581 = add nsw i32 %1580, %1570
  %1582 = add i32 %1581, %1572
  %1583 = add i32 %1582, %1578
  %1584 = zext i32 %1583 to i64
  %1585 = add i64 %1577, 1200080426
  %1586 = trunc i64 %1576 to i32
  %1587 = add i64 %arg1, 120
  %1588 = inttoptr i64 %1587 to i32*
  store i32 %1586, i32* %1588, align 4
  %1589 = trunc i64 %1569 to i32
  %1590 = add i32 %1589, -45705983
  %1591 = add i32 %1590, %1583
  %1592 = zext i32 %1591 to i64
  %1593 = add i64 %1576, 2336552879
  %1594 = add i64 %1593, %1584
  %1595 = add i64 %arg1, 124
  %1596 = inttoptr i64 %1595 to i32*
  store i32 %1583, i32* %1596, align 4
  %1597 = add i64 %1576, %1585
  %1598 = trunc i64 %1585 to i32
  %1599 = add i64 %arg1, 116
  %1600 = inttoptr i64 %1599 to i32*
  store i32 %1598, i32* %1600, align 4
  %1601 = trunc i64 %1577 to i32
  %1602 = add i32 %1601, 1159739325
  %1603 = add i32 %1602, %1591
  %1604 = zext i32 %1603 to i64
  %1605 = add i64 %1597, 2304563134
  %1606 = add nuw nsw i64 %1592, 1236535329
  %1607 = add i64 %1606, %1594
  %1608 = add i64 %arg1, 112
  %1609 = inttoptr i64 %1608 to i32*
  store i32 %1591, i32* %1609, align 4
  %1610 = trunc i64 %1597 to i32
  %1611 = add i32 %1603, %1610
  %1612 = zext i32 %1611 to i64
  %1613 = add i64 %1594, %1605
  %1614 = trunc i64 %1594 to i32
  %1615 = add i64 %arg1, 108
  %1616 = inttoptr i64 %1615 to i32*
  store i32 %1614, i32* %1616, align 4
  %1617 = add nuw nsw i64 %1604, 38016083
  %1618 = add i64 %1617, %1607
  %1619 = add i64 %1613, 3225465664
  %1620 = trunc i64 %1605 to i32
  %1621 = add i64 %arg1, 104
  %1622 = inttoptr i64 %1621 to i32*
  store i32 %1620, i32* %1622, align 4
  %1623 = add i32 %1611, 1930665832
  %1624 = add i64 %arg1, 100
  %1625 = inttoptr i64 %1624 to i32*
  store i32 %1603, i32* %1625, align 4
  %1626 = add i64 %1619, %1607
  %1627 = trunc i64 %1613 to i32
  %1628 = add i32 %1623, %1627
  %1629 = zext i32 %1628 to i64
  %1630 = trunc i64 %1619 to i32
  %1631 = add i64 %arg1, 92
  %1632 = inttoptr i64 %1631 to i32*
  store i32 %1630, i32* %1632, align 4
  %1633 = add i64 %1626, 3889429448
  %1634 = trunc i64 %1607 to i32
  %1635 = add i64 %arg1, 96
  %1636 = inttoptr i64 %1635 to i32*
  store i32 %1634, i32* %1636, align 4
  %1637 = add nuw nsw i64 %1612, 3094197333
  %1638 = add i64 %1637, %1618
  %1639 = add i64 %1633, %1618
  %1640 = add i64 %arg1, 88
  %1641 = inttoptr i64 %1640 to i32*
  store i32 %1623, i32* %1641, align 4
  %1642 = add i32 %1628, -2089305322
  %1643 = trunc i64 %1626 to i32
  %1644 = add i32 %1642, %1643
  %1645 = zext i32 %1644 to i64
  %1646 = trunc i64 %1633 to i32
  %1647 = add i64 %arg1, 80
  %1648 = inttoptr i64 %1647 to i32*
  store i32 %1646, i32* %1648, align 4
  %1649 = add i64 %1639, 4243563512
  %1650 = trunc i64 %1618 to i32
  %1651 = add i64 %arg1, 84
  %1652 = inttoptr i64 %1651 to i32*
  store i32 %1650, i32* %1652, align 4
  %1653 = add i64 %1638, 183087511
  %1654 = add i64 %1653, %1629
  %1655 = add i64 %1649, %1638
  %1656 = add i64 %arg1, 76
  %1657 = inttoptr i64 %1656 to i32*
  store i32 %1642, i32* %1657, align 4
  %1658 = add i32 %1644, 1962821714
  %1659 = trunc i64 %1649 to i32
  %1660 = add i64 %arg1, 68
  %1661 = inttoptr i64 %1660 to i32*
  store i32 %1659, i32* %1661, align 4
  %1662 = trunc i64 %1639 to i32
  %1663 = add i32 %1658, %1662
  %1664 = zext i32 %1663 to i64
  %1665 = add i64 %1655, 4259657740
  %1666 = trunc i64 %1638 to i32
  %1667 = add i64 %arg1, 72
  %1668 = inttoptr i64 %1667 to i32*
  store i32 %1666, i32* %1668, align 4
  %1669 = add nuw nsw i64 %1645, 868091074
  %1670 = add i64 %1669, %1654
  %1671 = add i64 %arg1, 64
  %1672 = inttoptr i64 %1671 to i32*
  store i32 %1658, i32* %1672, align 4
  %1673 = add i32 %1663, 1221489569
  %1674 = add nuw nsw i64 %1664, 799673734
  %1675 = add i64 %1674, %1670
  %1676 = trunc i64 %1654 to i32
  %1677 = add i64 %arg1, 60
  %1678 = inttoptr i64 %1677 to i32*
  store i32 %1676, i32* %1678, align 4
  %1679 = add i64 %1665, %1654
  %1680 = trunc i64 %1655 to i32
  %1681 = add i32 %1673, %1680
  %1682 = zext i32 %1681 to i64
  %1683 = add i64 %1679, 3936430074
  %1684 = add i64 %arg1, 52
  %1685 = inttoptr i64 %1684 to i32*
  store i32 %1673, i32* %1685, align 4
  %1686 = add i32 %1681, 40719633
  %1687 = trunc i64 %1670 to i32
  %1688 = add i64 %arg1, 48
  %1689 = inttoptr i64 %1688 to i32*
  store i32 %1687, i32* %1689, align 4
  %1690 = add i64 %1683, %1670
  %1691 = trunc i64 %1679 to i32
  %1692 = add i32 %1686, %1691
  %1693 = zext i32 %1692 to i64
  %1694 = add nuw nsw i64 %1682, 4278252874
  %1695 = add i64 %1694, %1675
  %1696 = trunc i64 %1683 to i32
  %1697 = add i64 %arg1, 44
  %1698 = inttoptr i64 %1697 to i32*
  store i32 %1696, i32* %1698, align 4
  %1699 = add i64 %1690, 3299628645
  %1700 = add i64 %arg1, 40
  %1701 = inttoptr i64 %1700 to i32*
  store i32 %1686, i32* %1701, align 4
  %1702 = add i32 %1692, 768354193
  %1703 = add nuw nsw i64 %1693, 737742449
  %1704 = add i64 %1703, %1695
  %1705 = trunc i64 %1675 to i32
  %1706 = add i64 %arg1, 36
  %1707 = inttoptr i64 %1706 to i32*
  store i32 %1705, i32* %1707, align 4
  %1708 = add i64 %1699, %1675
  %1709 = trunc i64 %1690 to i32
  %1710 = add i32 %1702, %1709
  %1711 = zext i32 %1710 to i64
  %1712 = trunc i64 %1704 to i32
  %1713 = call i128 @__asm_movd(i32 %1712)
  %1714 = trunc i64 %1699 to i32
  %1715 = add i64 %arg1, 32
  %1716 = inttoptr i64 %1715 to i32*
  store i32 %1714, i32* %1716, align 4
  %1717 = add i64 %1708, 2399980690
  %1718 = trunc i64 %1708 to i32
  %1719 = add i32 %1710, -1770491139
  %1720 = add i32 %1719, %1718
  %1721 = add i64 %arg1, 28
  %1722 = inttoptr i64 %1721 to i32*
  store i32 %1702, i32* %1722, align 4
  %1723 = add i32 %1710, 1244705846
  %1724 = call i128 @__asm_movd(i32 %1720)
  %1725 = add nuw nsw i64 %1711, 901220295
  %1726 = add i64 %1725, %1704
  %1727 = trunc i64 %1726 to i32
  %1728 = trunc i64 %1695 to i32
  %1729 = add i64 %arg1, 24
  %1730 = inttoptr i64 %1729 to i32*
  store i32 %1728, i32* %1730, align 4
  %1731 = add i64 %1695, 1309151649
  %1732 = add i64 %1731, %1717
  %1733 = trunc i64 %1732 to i32
  %1734 = call i128 @__asm_movd(i32 %1723)
  %1735 = call i128 @__asm_movd(i32 %1733)
  %1736 = call i128 @__asm_punpckldq(i128 %1713, i128 %1734)
  %1737 = trunc i64 %1665 to i32
  %1738 = add i64 %arg1, 56
  %1739 = inttoptr i64 %1738 to i32*
  store i32 %1737, i32* %1739, align 4
  %1740 = call i128 @__asm_punpckldq(i128 %1724, i128 %1735)
  %1741 = trunc i64 %1717 to i32
  %1742 = add i64 %arg1, 20
  %1743 = inttoptr i64 %1742 to i32*
  store i32 %1741, i32* %1743, align 4
  %1744 = call i128 @__asm_punpcklqdq(i128 %1740, i128 %1736)
  %1745 = inttoptr i64 %arg1 to i32*
  store i32 %1727, i32* %1745, align 4
  %1746 = add i64 %arg1, 4
  %1747 = inttoptr i64 %1746 to i128*
  %1748 = load i128, i128* %1747, align 8
  call void @__asm_movups(i128 %1748, i128 %1744)
  ret i64 %arg1

; uselistorder directives
  uselistorder i32 %1710, { 1, 0, 2 }
  uselistorder i64 %1699, { 1, 0 }
  uselistorder i64 %1695, { 1, 2, 0 }
  uselistorder i64 %1683, { 1, 0 }
  uselistorder i64 %1675, { 1, 2, 0 }
  uselistorder i64 %1670, { 1, 2, 0 }
  uselistorder i64 %1665, { 1, 0 }
  uselistorder i64 %1654, { 1, 2, 0 }
  uselistorder i64 %1649, { 1, 0 }
  uselistorder i64 %1638, { 2, 0, 1 }
  uselistorder i64 %1633, { 1, 0 }
  uselistorder i32 %1623, { 1, 0 }
  uselistorder i64 %1619, { 1, 0 }
  uselistorder i64 %1618, { 1, 0, 2 }
  uselistorder i64 %1607, { 1, 0, 2 }
  uselistorder i64 %1605, { 1, 0 }
  uselistorder i32 %1603, { 1, 0, 2 }
  uselistorder i64 %1594, { 2, 1, 0 }
  uselistorder i32 %1591, { 1, 0, 2 }
  uselistorder i64 %1585, { 1, 0 }
  uselistorder i32 %1583, { 1, 0, 2 }
  uselistorder i64 %1569, { 1, 0 }
  uselistorder i64 %1565, { 1, 0 }
  uselistorder i32 %1483, { 0, 3, 1, 2 }
  uselistorder i32 %1437, { 0, 2, 1, 3 }
  uselistorder i32 %1391, { 3, 0, 1, 2 }
  uselistorder i32 %1345, { 0, 2, 1, 3 }
  uselistorder i32 %1313, { 0, 1, 3, 2 }
  uselistorder i32 %1299, { 3, 0, 1, 2 }
  uselistorder i32 %1253, { 0, 2, 1, 3 }
  uselistorder i32 %1207, { 3, 0, 1, 2 }
  uselistorder i32 %1161, { 0, 2, 1, 3 }
  uselistorder i32 %1115, { 3, 0, 1, 2 }
  uselistorder i32 %1083, { 0, 1, 3, 2 }
  uselistorder i32 %1069, { 0, 2, 1, 3 }
  uselistorder i32 %1037, { 0, 1, 3, 2 }
  uselistorder i32 %1023, { 3, 0, 1, 2 }
  uselistorder i32 %977, { 0, 2, 1, 3 }
  uselistorder i32 %931, { 3, 0, 1, 2 }
  uselistorder i32 %885, { 0, 2, 1, 3 }
  uselistorder i32 %839, { 3, 0, 1, 2 }
  uselistorder i32 %793, { 0, 2, 1, 3 }
  uselistorder i32 %747, { 0, 3, 1, 2 }
  uselistorder i32 %701, { 0, 2, 1, 3 }
  uselistorder i32 %655, { 3, 0, 1, 2 }
  uselistorder i32 %609, { 0, 2, 1, 3 }
  uselistorder i32 %577, { 0, 1, 3, 2 }
  uselistorder i32 %563, { 3, 0, 1, 2 }
  uselistorder i32 %517, { 0, 2, 1, 3 }
  uselistorder i32 %471, { 3, 0, 1, 2 }
  uselistorder i32 %425, { 0, 2, 1, 3 }
  uselistorder i32 %379, { 3, 0, 1, 2 }
  uselistorder i32 %347, { 0, 1, 3, 2 }
  uselistorder i32 %333, { 0, 2, 1, 3 }
  uselistorder i32 %301, { 0, 1, 3, 2 }
  uselistorder i32 %287, { 3, 0, 1, 2 }
  uselistorder i32 %241, { 0, 2, 1, 3 }
  uselistorder i32 %195, { 3, 0, 1, 2 }
  uselistorder i32 %150, { 0, 2, 1, 3 }
  uselistorder i32 %104, { 3, 0, 1, 2 }
  uselistorder i32 %57, { 3, 0, 1, 2 }
  uselistorder i32 %24, { 1, 0 }
  uselistorder i32 %23, { 1, 0 }
  uselistorder i32 %20, { 1, 0, 2 }
  uselistorder i8 %9, { 1, 0 }
  uselistorder i64 %6, { 1, 0 }
  uselistorder i64 %5, { 1, 0 }
  uselistorder i64 %4, { 1, 0 }
  uselistorder i64 1, { 0, 2, 1 }
  uselistorder i32 ptrtoint (i32* @global_var_70e15 to i32), { 1, 0 }
  uselistorder i64 %arg2, { 11, 12, 8, 7, 5, 4, 3, 2, 10, 0, 14, 13, 1, 6, 9 }
  uselistorder i64 %arg1, { 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32 }
}

define i64 @sms4_encrypt(i64* %arg1, i128* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_32f0:
  %0 = alloca i64
  %storemerge.in.reg2mem = alloca i32
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %rdx = alloca i64, align 8
  %3 = ptrtoint i128* %arg2 to i64
  %4 = ptrtoint i64* %arg1 to i64
  %5 = add i64 %4, 36
  %6 = inttoptr i64 %5 to i32*
  %7 = load i32, i32* %6, align 4
  %8 = trunc i64 %2 to i32
  %9 = add i64 %3, 4
  %10 = inttoptr i64 %9 to i32*
  %11 = load i32, i32* %10, align 4
  %12 = add i64 %3, 8
  %13 = inttoptr i64 %12 to i32*
  %14 = load i32, i32* %13, align 4
  %15 = add i64 %4, 20
  %16 = inttoptr i64 %15 to i32*
  %17 = load i32, i32* %16, align 4
  %18 = add i64 %3, 12
  %19 = inttoptr i64 %18 to i32*
  %20 = load i32, i32* %19, align 4
  %21 = call i32 @llvm.bswap.i32(i32 %8)
  %22 = trunc i64 %1 to i32
  %23 = add i64 %4, 4
  %24 = inttoptr i64 %23 to i32*
  %25 = load i32, i32* %24, align 4
  %26 = call i32 @llvm.bswap.i32(i32 %11)
  %27 = call i32 @llvm.bswap.i32(i32 %14)
  %28 = add i64 %4, 8
  %29 = inttoptr i64 %28 to i32*
  %30 = load i32, i32* %29, align 4
  %31 = add i64 %4, 12
  %32 = inttoptr i64 %31 to i32*
  %33 = load i32, i32* %32, align 4
  %34 = call i32 @llvm.bswap.i32(i32 %20)
  %35 = add i64 %4, 32
  %36 = inttoptr i64 %35 to i32*
  %37 = load i32, i32* %36, align 4
  %38 = add i64 %4, 16
  %39 = inttoptr i64 %38 to i32*
  %40 = load i32, i32* %39, align 4
  %41 = add i64 %4, 28
  %42 = inttoptr i64 %41 to i32*
  %43 = load i32, i32* %42, align 4
  %44 = add i64 %4, 24
  %45 = inttoptr i64 %44 to i32*
  %46 = load i32, i32* %45, align 4
  %47 = add i64 %4, 40
  %48 = inttoptr i64 %47 to i32*
  %49 = load i32, i32* %48, align 4
  %50 = add i64 %4, 44
  %51 = inttoptr i64 %50 to i32*
  %52 = load i32, i32* %51, align 4
  %53 = add i64 %4, 52
  %54 = inttoptr i64 %53 to i32*
  %55 = load i32, i32* %54, align 4
  %56 = add i64 %4, 48
  %57 = inttoptr i64 %56 to i32*
  %58 = load i32, i32* %57, align 4
  %59 = add i64 %4, 56
  %60 = inttoptr i64 %59 to i32*
  %61 = load i32, i32* %60, align 4
  %62 = add i64 %4, 60
  %63 = inttoptr i64 %62 to i32*
  %64 = load i32, i32* %63, align 4
  %65 = add i64 %4, 68
  %66 = inttoptr i64 %65 to i32*
  %67 = load i32, i32* %66, align 4
  %68 = add i64 %4, 64
  %69 = inttoptr i64 %68 to i32*
  %70 = load i32, i32* %69, align 4
  %71 = add i64 %4, 72
  %72 = inttoptr i64 %71 to i32*
  %73 = load i32, i32* %72, align 4
  %74 = add i64 %4, 80
  %75 = inttoptr i64 %74 to i32*
  %76 = load i32, i32* %75, align 4
  %77 = add i64 %4, 76
  %78 = inttoptr i64 %77 to i32*
  %79 = load i32, i32* %78, align 4
  %80 = add i64 %4, 84
  %81 = inttoptr i64 %80 to i32*
  %82 = load i32, i32* %81, align 4
  %83 = add i64 %4, 88
  %84 = inttoptr i64 %83 to i32*
  %85 = load i32, i32* %84, align 4
  %86 = add i64 %4, 96
  %87 = inttoptr i64 %86 to i32*
  %88 = load i32, i32* %87, align 4
  %89 = add i64 %4, 92
  %90 = inttoptr i64 %89 to i32*
  %91 = load i32, i32* %90, align 4
  %92 = add i64 %4, 100
  %93 = inttoptr i64 %92 to i32*
  %94 = load i32, i32* %93, align 4
  %95 = add i64 %4, 104
  %96 = inttoptr i64 %95 to i32*
  %97 = load i32, i32* %96, align 4
  %98 = add i64 %4, 108
  %99 = inttoptr i64 %98 to i32*
  %100 = load i32, i32* %99, align 4
  %101 = add i64 %4, 116
  %102 = inttoptr i64 %101 to i32*
  %103 = load i32, i32* %102, align 4
  %104 = add i64 %4, 112
  %105 = inttoptr i64 %104 to i32*
  %106 = load i32, i32* %105, align 4
  %107 = add i64 %4, 120
  %108 = inttoptr i64 %107 to i32*
  %109 = load i32, i32* %108, align 4
  %110 = add i64 %4, 124
  %111 = inttoptr i64 %110 to i32*
  %112 = load i32, i32* %111, align 4
  %113 = load i32, i32* @global_var_87240, align 4
  %114 = icmp eq i32 %113, 0
  br i1 %114, label %dec_label_pc_42b0, label %dec_label_pc_3417

dec_label_pc_3417:                                ; preds = %dec_label_pc_32f0
  %115 = xor i32 %34, %27
  %116 = xor i32 %26, %22
  %117 = xor i32 %116, %115
  %118 = zext i32 %117 to i64
  %119 = udiv i64 %118, 16777216
  %120 = udiv i64 %118, 256
  %121 = urem i64 %120, 256
  %122 = add i64 %119, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %123 = inttoptr i64 %122 to i8*
  %124 = load i8, i8* %123, align 1
  %125 = urem i64 %118, 256
  %126 = add i64 %125, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %127 = inttoptr i64 %126 to i8*
  %128 = load i8, i8* %127, align 1
  %129 = zext i8 %124 to i32
  %130 = mul i32 %129, 16777216
  %131 = zext i8 %128 to i32
  %132 = or i32 %130, %131
  %133 = add i64 %121, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %134 = inttoptr i64 %133 to i8*
  %135 = load i8, i8* %134, align 1
  %136 = udiv i64 %118, 65536
  %137 = urem i64 %136, 256
  %138 = zext i8 %135 to i32
  %139 = mul i32 %138, 256
  %140 = add i64 %137, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %141 = inttoptr i64 %140 to i8*
  %142 = load i8, i8* %141, align 1
  %143 = zext i8 %142 to i32
  %144 = mul i32 %143, 65536
  %145 = or i32 %132, %144
  %146 = or i32 %145, %139
  %147 = xor i32 %146, %21
  %148 = udiv i32 %146, 256
  %149 = mul i32 %131, 16777216
  %150 = or i32 %148, %149
  %151 = mul i32 %146, 4
  %152 = udiv i32 %129, 64
  %153 = or i32 %151, %152
  %154 = xor i32 %147, %153
  %155 = udiv i32 %146, 16384
  %156 = mul i32 %146, 262144
  %157 = or i32 %155, %156
  %158 = mul i32 %146, 1024
  %159 = udiv i32 %145, 4194304
  %160 = or i32 %158, %159
  %161 = xor i32 %154, %160
  %162 = xor i32 %161, %157
  %163 = xor i32 %162, %150
  %164 = xor i32 %115, %25
  %165 = xor i32 %164, %163
  %166 = urem i32 %165, 256
  %167 = zext i32 %166 to i64
  %168 = udiv i32 %165, 16777216
  %169 = zext i32 %168 to i64
  %170 = add i64 %167, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %171 = inttoptr i64 %170 to i8*
  %172 = load i8, i8* %171, align 1
  %173 = udiv i32 %165, 256
  %174 = urem i32 %173, 256
  %175 = zext i32 %174 to i64
  %176 = add i64 %169, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %177 = inttoptr i64 %176 to i8*
  %178 = load i8, i8* %177, align 1
  %179 = zext i8 %178 to i32
  %180 = mul i32 %179, 16777216
  %181 = zext i8 %172 to i32
  %182 = or i32 %180, %181
  %183 = add i64 %175, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %184 = inttoptr i64 %183 to i8*
  %185 = load i8, i8* %184, align 1
  %186 = udiv i32 %165, 65536
  %187 = urem i32 %186, 256
  %188 = zext i32 %187 to i64
  %189 = zext i8 %185 to i32
  %190 = mul i32 %189, 256
  %191 = add i64 %188, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %192 = inttoptr i64 %191 to i8*
  %193 = load i8, i8* %192, align 1
  %194 = zext i8 %193 to i32
  %195 = mul i32 %194, 65536
  %196 = or i32 %182, %195
  %197 = or i32 %196, %190
  %198 = udiv i32 %197, 256
  %199 = mul i32 %181, 16777216
  %200 = or i32 %198, %199
  %201 = mul i32 %197, 4
  %202 = udiv i32 %179, 64
  %203 = or i32 %201, %202
  %204 = xor i32 %197, %26
  %205 = xor i32 %204, %203
  %206 = udiv i32 %197, 16384
  %207 = mul i32 %197, 262144
  %208 = or i32 %206, %207
  %209 = mul i32 %197, 1024
  %210 = udiv i32 %196, 4194304
  %211 = or i32 %209, %210
  %212 = xor i32 %205, %211
  %213 = xor i32 %212, %208
  %214 = xor i32 %213, %200
  %215 = xor i32 %214, %163
  %216 = xor i32 %215, %34
  %217 = xor i32 %216, %30
  %218 = udiv i32 %217, 16777216
  %219 = zext i32 %218 to i64
  %220 = add i64 %219, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %221 = inttoptr i64 %220 to i8*
  %222 = load i8, i8* %221, align 1
  %223 = urem i32 %217, 256
  %224 = zext i32 %223 to i64
  %225 = add i64 %224, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %226 = inttoptr i64 %225 to i8*
  %227 = load i8, i8* %226, align 1
  %228 = zext i8 %222 to i32
  %229 = mul i32 %228, 16777216
  %230 = zext i8 %227 to i32
  %231 = or i32 %229, %230
  %232 = udiv i32 %217, 256
  %233 = urem i32 %232, 256
  %234 = zext i32 %233 to i64
  %235 = udiv i32 %217, 65536
  %236 = add i64 %234, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %237 = inttoptr i64 %236 to i8*
  %238 = load i8, i8* %237, align 1
  %239 = urem i32 %235, 256
  %240 = zext i32 %239 to i64
  %241 = add i64 %240, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %242 = inttoptr i64 %241 to i8*
  %243 = load i8, i8* %242, align 1
  %244 = zext i8 %238 to i32
  %245 = mul i32 %244, 256
  %246 = zext i8 %243 to i32
  %247 = mul i32 %246, 65536
  %248 = or i32 %231, %247
  %249 = or i32 %248, %245
  %250 = xor i32 %249, %27
  %251 = mul i32 %249, 4
  %252 = udiv i32 %228, 64
  %253 = or i32 %251, %252
  %254 = udiv i32 %249, 256
  %255 = mul i32 %230, 16777216
  %256 = or i32 %254, %255
  %257 = xor i32 %250, %253
  %258 = udiv i32 %249, 16384
  %259 = mul i32 %249, 262144
  %260 = or i32 %258, %259
  %261 = mul i32 %249, 1024
  %262 = udiv i32 %248, 4194304
  %263 = or i32 %261, %262
  %264 = xor i32 %257, %263
  %265 = xor i32 %264, %260
  %266 = xor i32 %265, %256
  %267 = xor i32 %215, %33
  %268 = xor i32 %267, %266
  %269 = udiv i32 %268, 16777216
  %270 = udiv i32 %268, 256
  %271 = urem i32 %270, 256
  %272 = zext i32 %271 to i64
  %273 = zext i32 %269 to i64
  %274 = add i64 %273, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %275 = inttoptr i64 %274 to i8*
  %276 = load i8, i8* %275, align 1
  %277 = urem i32 %268, 256
  %278 = zext i32 %277 to i64
  %279 = add i64 %272, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %280 = inttoptr i64 %279 to i8*
  %281 = load i8, i8* %280, align 1
  %282 = add i64 %278, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %283 = inttoptr i64 %282 to i8*
  %284 = load i8, i8* %283, align 1
  %285 = zext i8 %276 to i32
  %286 = mul i32 %285, 16777216
  %287 = udiv i32 %268, 65536
  %288 = zext i8 %284 to i32
  %289 = or i32 %286, %288
  %290 = urem i32 %287, 256
  %291 = zext i32 %290 to i64
  %292 = zext i8 %281 to i32
  %293 = mul i32 %292, 256
  %294 = add i64 %291, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %295 = inttoptr i64 %294 to i8*
  %296 = load i8, i8* %295, align 1
  %297 = zext i8 %296 to i32
  %298 = mul i32 %297, 65536
  %299 = or i32 %289, %298
  %300 = or i32 %299, %293
  %301 = xor i32 %300, %34
  %302 = mul i32 %300, 4
  %303 = udiv i32 %285, 64
  %304 = or i32 %302, %303
  %305 = udiv i32 %300, 256
  %306 = mul i32 %288, 16777216
  %307 = or i32 %305, %306
  %308 = xor i32 %301, %304
  %309 = udiv i32 %300, 16384
  %310 = mul i32 %300, 262144
  %311 = or i32 %309, %310
  %312 = mul i32 %300, 1024
  %313 = udiv i32 %299, 4194304
  %314 = or i32 %312, %313
  %315 = xor i32 %308, %314
  %316 = xor i32 %315, %311
  %317 = xor i32 %316, %307
  %318 = xor i32 %266, %214
  %319 = xor i32 %318, %40
  %320 = xor i32 %319, %317
  %321 = urem i32 %320, 256
  %322 = zext i32 %321 to i64
  %323 = udiv i32 %320, 16777216
  %324 = zext i32 %323 to i64
  %325 = add i64 %322, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %326 = inttoptr i64 %325 to i8*
  %327 = load i8, i8* %326, align 1
  %328 = add i64 %324, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %329 = inttoptr i64 %328 to i8*
  %330 = load i8, i8* %329, align 1
  %331 = zext i8 %330 to i32
  %332 = mul i32 %331, 16777216
  %333 = zext i8 %327 to i32
  %334 = or i32 %332, %333
  %335 = udiv i32 %320, 256
  %336 = urem i32 %335, 256
  %337 = zext i32 %336 to i64
  %338 = udiv i32 %320, 65536
  %339 = urem i32 %338, 256
  %340 = zext i32 %339 to i64
  %341 = add i64 %340, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %342 = inttoptr i64 %341 to i8*
  %343 = load i8, i8* %342, align 1
  %344 = zext i8 %343 to i32
  %345 = mul i32 %344, 65536
  %346 = or i32 %334, %345
  %347 = add i64 %337, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %348 = inttoptr i64 %347 to i8*
  %349 = load i8, i8* %348, align 1
  %350 = zext i8 %349 to i32
  %351 = mul i32 %350, 256
  %352 = or i32 %346, %351
  %353 = xor i32 %352, %163
  %354 = mul i32 %352, 4
  %355 = udiv i32 %331, 64
  %356 = or i32 %354, %355
  %357 = udiv i32 %352, 256
  %358 = mul i32 %333, 16777216
  %359 = or i32 %357, %358
  %360 = xor i32 %353, %356
  %361 = mul i32 %352, 1024
  %362 = udiv i32 %346, 4194304
  %363 = or i32 %361, %362
  %364 = xor i32 %360, %363
  %365 = udiv i32 %352, 16384
  %366 = mul i32 %352, 262144
  %367 = or i32 %365, %366
  %368 = xor i32 %364, %367
  %369 = xor i32 %368, %359
  %370 = xor i32 %317, %266
  %371 = xor i32 %370, %17
  %372 = xor i32 %371, %369
  %373 = urem i32 %372, 256
  %374 = zext i32 %373 to i64
  %375 = udiv i32 %372, 256
  %376 = urem i32 %375, 256
  %377 = zext i32 %376 to i64
  %378 = udiv i32 %372, 16777216
  %379 = zext i32 %378 to i64
  %380 = add i64 %374, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %381 = inttoptr i64 %380 to i8*
  %382 = load i8, i8* %381, align 1
  %383 = udiv i32 %372, 65536
  %384 = add i64 %377, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %385 = inttoptr i64 %384 to i8*
  %386 = load i8, i8* %385, align 1
  %387 = add i64 %379, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %388 = inttoptr i64 %387 to i8*
  %389 = load i8, i8* %388, align 1
  %390 = zext i8 %386 to i32
  %391 = mul i32 %390, 256
  %392 = zext i8 %389 to i32
  %393 = mul i32 %392, 16777216
  %394 = zext i8 %382 to i32
  %395 = or i32 %393, %394
  %396 = urem i32 %383, 256
  %397 = zext i32 %396 to i64
  %398 = add i64 %397, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %399 = inttoptr i64 %398 to i8*
  %400 = load i8, i8* %399, align 1
  %401 = zext i8 %400 to i32
  %402 = mul i32 %401, 65536
  %403 = or i32 %395, %402
  %404 = or i32 %403, %391
  %405 = xor i32 %404, %214
  %406 = mul i32 %404, 4
  %407 = udiv i32 %392, 64
  %408 = or i32 %406, %407
  %409 = udiv i32 %404, 256
  %410 = mul i32 %394, 16777216
  %411 = or i32 %409, %410
  %412 = xor i32 %405, %408
  %413 = udiv i32 %404, 16384
  %414 = mul i32 %404, 262144
  %415 = or i32 %413, %414
  %416 = mul i32 %404, 1024
  %417 = udiv i32 %403, 4194304
  %418 = or i32 %416, %417
  %419 = xor i32 %412, %418
  %420 = xor i32 %419, %415
  %421 = xor i32 %420, %411
  %422 = xor i32 %369, %317
  %423 = xor i32 %422, %46
  %424 = xor i32 %423, %421
  %425 = urem i32 %424, 256
  %426 = zext i32 %425 to i64
  %427 = udiv i32 %424, 16777216
  %428 = zext i32 %427 to i64
  %429 = add i64 %426, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %430 = inttoptr i64 %429 to i8*
  %431 = load i8, i8* %430, align 1
  %432 = add i64 %428, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %433 = inttoptr i64 %432 to i8*
  %434 = load i8, i8* %433, align 1
  %435 = zext i8 %434 to i32
  %436 = mul i32 %435, 16777216
  %437 = zext i8 %431 to i32
  %438 = or i32 %436, %437
  %439 = udiv i32 %424, 256
  %440 = urem i32 %439, 256
  %441 = zext i32 %440 to i64
  %442 = udiv i32 %424, 65536
  %443 = urem i32 %442, 256
  %444 = zext i32 %443 to i64
  %445 = add i64 %444, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %446 = inttoptr i64 %445 to i8*
  %447 = load i8, i8* %446, align 1
  %448 = zext i8 %447 to i32
  %449 = mul i32 %448, 65536
  %450 = or i32 %438, %449
  %451 = add i64 %441, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %452 = inttoptr i64 %451 to i8*
  %453 = load i8, i8* %452, align 1
  %454 = zext i8 %453 to i32
  %455 = mul i32 %454, 256
  %456 = or i32 %450, %455
  %457 = xor i32 %456, %266
  %458 = mul i32 %456, 4
  %459 = udiv i32 %435, 64
  %460 = or i32 %458, %459
  %461 = udiv i32 %456, 256
  %462 = mul i32 %437, 16777216
  %463 = or i32 %461, %462
  %464 = xor i32 %457, %460
  %465 = udiv i32 %456, 16384
  %466 = mul i32 %456, 262144
  %467 = or i32 %465, %466
  %468 = mul i32 %456, 1024
  %469 = udiv i32 %450, 4194304
  %470 = or i32 %468, %469
  %471 = xor i32 %464, %470
  %472 = xor i32 %471, %467
  %473 = xor i32 %472, %463
  %474 = xor i32 %421, %369
  %475 = xor i32 %474, %43
  %476 = xor i32 %475, %473
  %477 = udiv i32 %476, 16777216
  %478 = zext i32 %477 to i64
  %479 = add i64 %478, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %480 = inttoptr i64 %479 to i8*
  %481 = load i8, i8* %480, align 1
  %482 = urem i32 %476, 256
  %483 = zext i32 %482 to i64
  %484 = add i64 %483, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %485 = inttoptr i64 %484 to i8*
  %486 = load i8, i8* %485, align 1
  %487 = zext i8 %481 to i32
  %488 = mul i32 %487, 16777216
  %489 = zext i8 %486 to i32
  %490 = or i32 %488, %489
  %491 = udiv i32 %476, 256
  %492 = urem i32 %491, 256
  %493 = zext i32 %492 to i64
  %494 = udiv i32 %476, 65536
  %495 = urem i32 %494, 256
  %496 = zext i32 %495 to i64
  %497 = add i64 %496, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %498 = inttoptr i64 %497 to i8*
  %499 = load i8, i8* %498, align 1
  %500 = add i64 %493, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %501 = inttoptr i64 %500 to i8*
  %502 = load i8, i8* %501, align 1
  %503 = zext i8 %499 to i32
  %504 = mul i32 %503, 65536
  %505 = zext i8 %502 to i32
  %506 = mul i32 %505, 256
  %507 = or i32 %490, %504
  %508 = or i32 %507, %506
  %509 = xor i32 %508, %317
  %510 = mul i32 %508, 4
  %511 = udiv i32 %487, 64
  %512 = or i32 %510, %511
  %513 = udiv i32 %508, 256
  %514 = mul i32 %489, 16777216
  %515 = or i32 %513, %514
  %516 = xor i32 %509, %512
  %517 = udiv i32 %508, 16384
  %518 = mul i32 %508, 262144
  %519 = or i32 %517, %518
  %520 = mul i32 %508, 1024
  %521 = udiv i32 %507, 4194304
  %522 = or i32 %520, %521
  %523 = xor i32 %516, %522
  %524 = xor i32 %523, %519
  %525 = xor i32 %524, %515
  %526 = xor i32 %473, %421
  %527 = xor i32 %526, %37
  %528 = xor i32 %527, %525
  %529 = urem i32 %528, 256
  %530 = zext i32 %529 to i64
  %531 = udiv i32 %528, 16777216
  %532 = zext i32 %531 to i64
  %533 = add i64 %530, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %534 = inttoptr i64 %533 to i8*
  %535 = load i8, i8* %534, align 1
  %536 = add i64 %532, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %537 = inttoptr i64 %536 to i8*
  %538 = load i8, i8* %537, align 1
  %539 = zext i8 %538 to i32
  %540 = mul i32 %539, 16777216
  %541 = zext i8 %535 to i32
  %542 = or i32 %540, %541
  %543 = udiv i32 %528, 256
  %544 = urem i32 %543, 256
  %545 = zext i32 %544 to i64
  %546 = udiv i32 %528, 65536
  %547 = urem i32 %546, 256
  %548 = zext i32 %547 to i64
  %549 = add i64 %548, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %550 = inttoptr i64 %549 to i8*
  %551 = load i8, i8* %550, align 1
  %552 = zext i8 %551 to i32
  %553 = mul i32 %552, 65536
  %554 = or i32 %542, %553
  %555 = add i64 %545, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %556 = inttoptr i64 %555 to i8*
  %557 = load i8, i8* %556, align 1
  %558 = zext i8 %557 to i32
  %559 = mul i32 %558, 256
  %560 = or i32 %554, %559
  %561 = xor i32 %560, %369
  %562 = mul i32 %560, 4
  %563 = udiv i32 %539, 64
  %564 = or i32 %562, %563
  %565 = udiv i32 %560, 256
  %566 = mul i32 %541, 16777216
  %567 = or i32 %565, %566
  %568 = xor i32 %561, %564
  %569 = udiv i32 %560, 16384
  %570 = mul i32 %560, 262144
  %571 = or i32 %569, %570
  %572 = mul i32 %560, 1024
  %573 = udiv i32 %554, 4194304
  %574 = or i32 %572, %573
  %575 = xor i32 %568, %574
  %576 = xor i32 %575, %571
  %577 = xor i32 %576, %567
  %578 = xor i32 %525, %473
  %579 = xor i32 %578, %7
  %580 = xor i32 %579, %577
  %581 = urem i32 %580, 256
  %582 = zext i32 %581 to i64
  %583 = udiv i32 %580, 16777216
  %584 = zext i32 %583 to i64
  %585 = add i64 %582, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %586 = inttoptr i64 %585 to i8*
  %587 = load i8, i8* %586, align 1
  %588 = add i64 %584, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %589 = inttoptr i64 %588 to i8*
  %590 = load i8, i8* %589, align 1
  %591 = zext i8 %590 to i32
  %592 = mul i32 %591, 16777216
  %593 = zext i8 %587 to i32
  %594 = or i32 %592, %593
  %595 = udiv i32 %580, 256
  %596 = urem i32 %595, 256
  %597 = zext i32 %596 to i64
  %598 = udiv i32 %580, 65536
  %599 = urem i32 %598, 256
  %600 = zext i32 %599 to i64
  %601 = add i64 %600, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %602 = inttoptr i64 %601 to i8*
  %603 = load i8, i8* %602, align 1
  %604 = zext i8 %603 to i32
  %605 = mul i32 %604, 65536
  %606 = or i32 %594, %605
  %607 = add i64 %597, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %608 = inttoptr i64 %607 to i8*
  %609 = load i8, i8* %608, align 1
  %610 = zext i8 %609 to i32
  %611 = mul i32 %610, 256
  %612 = or i32 %606, %611
  %613 = udiv i32 %612, 256
  %614 = mul i32 %593, 16777216
  %615 = or i32 %613, %614
  %616 = mul i32 %612, 4
  %617 = udiv i32 %591, 64
  %618 = or i32 %616, %617
  %619 = xor i32 %612, %421
  %620 = xor i32 %619, %618
  %621 = udiv i32 %612, 16384
  %622 = mul i32 %612, 262144
  %623 = or i32 %621, %622
  %624 = mul i32 %612, 1024
  %625 = udiv i32 %606, 4194304
  %626 = or i32 %624, %625
  %627 = xor i32 %620, %626
  %628 = xor i32 %627, %623
  %629 = xor i32 %628, %615
  %630 = xor i32 %577, %525
  %631 = xor i32 %630, %49
  %632 = xor i32 %631, %629
  %633 = urem i32 %632, 256
  %634 = zext i32 %633 to i64
  %635 = udiv i32 %632, 16777216
  %636 = zext i32 %635 to i64
  %637 = add i64 %634, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %638 = inttoptr i64 %637 to i8*
  %639 = load i8, i8* %638, align 1
  %640 = add i64 %636, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %641 = inttoptr i64 %640 to i8*
  %642 = load i8, i8* %641, align 1
  %643 = zext i8 %642 to i32
  %644 = mul i32 %643, 16777216
  %645 = zext i8 %639 to i32
  %646 = or i32 %644, %645
  %647 = udiv i32 %632, 256
  %648 = urem i32 %647, 256
  %649 = zext i32 %648 to i64
  %650 = udiv i32 %632, 65536
  %651 = add i64 %649, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %652 = inttoptr i64 %651 to i8*
  %653 = load i8, i8* %652, align 1
  %654 = urem i32 %650, 256
  %655 = zext i32 %654 to i64
  %656 = add i64 %655, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %657 = inttoptr i64 %656 to i8*
  %658 = load i8, i8* %657, align 1
  %659 = zext i8 %653 to i32
  %660 = mul i32 %659, 256
  %661 = zext i8 %658 to i32
  %662 = mul i32 %661, 65536
  %663 = or i32 %646, %662
  %664 = or i32 %663, %660
  %665 = xor i32 %664, %473
  %666 = mul i32 %664, 4
  %667 = udiv i32 %643, 64
  %668 = or i32 %666, %667
  %669 = udiv i32 %664, 256
  %670 = mul i32 %645, 16777216
  %671 = or i32 %669, %670
  %672 = xor i32 %665, %668
  %673 = udiv i32 %664, 16384
  %674 = mul i32 %664, 262144
  %675 = or i32 %673, %674
  %676 = mul i32 %664, 1024
  %677 = udiv i32 %663, 4194304
  %678 = or i32 %676, %677
  %679 = xor i32 %672, %678
  %680 = xor i32 %679, %675
  %681 = xor i32 %680, %671
  %682 = xor i32 %629, %577
  %683 = xor i32 %682, %52
  %684 = xor i32 %683, %681
  %685 = urem i32 %684, 256
  %686 = zext i32 %685 to i64
  %687 = udiv i32 %684, 16777216
  %688 = zext i32 %687 to i64
  %689 = add i64 %686, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %690 = inttoptr i64 %689 to i8*
  %691 = load i8, i8* %690, align 1
  %692 = add i64 %688, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %693 = inttoptr i64 %692 to i8*
  %694 = load i8, i8* %693, align 1
  %695 = zext i8 %694 to i32
  %696 = mul i32 %695, 16777216
  %697 = zext i8 %691 to i32
  %698 = or i32 %696, %697
  %699 = udiv i32 %684, 256
  %700 = urem i32 %699, 256
  %701 = zext i32 %700 to i64
  %702 = udiv i32 %684, 65536
  %703 = urem i32 %702, 256
  %704 = zext i32 %703 to i64
  %705 = add i64 %704, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %706 = inttoptr i64 %705 to i8*
  %707 = load i8, i8* %706, align 1
  %708 = zext i8 %707 to i32
  %709 = mul i32 %708, 65536
  %710 = or i32 %698, %709
  %711 = add i64 %701, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %712 = inttoptr i64 %711 to i8*
  %713 = load i8, i8* %712, align 1
  %714 = zext i8 %713 to i32
  %715 = mul i32 %714, 256
  %716 = or i32 %710, %715
  %717 = xor i32 %716, %525
  %718 = mul i32 %716, 4
  %719 = udiv i32 %695, 64
  %720 = or i32 %718, %719
  %721 = udiv i32 %716, 256
  %722 = mul i32 %697, 16777216
  %723 = or i32 %721, %722
  %724 = xor i32 %717, %720
  %725 = udiv i32 %716, 16384
  %726 = mul i32 %716, 262144
  %727 = or i32 %725, %726
  %728 = mul i32 %716, 1024
  %729 = udiv i32 %710, 4194304
  %730 = or i32 %728, %729
  %731 = xor i32 %724, %730
  %732 = xor i32 %731, %727
  %733 = xor i32 %732, %723
  %734 = xor i32 %681, %629
  %735 = xor i32 %734, %58
  %736 = xor i32 %735, %733
  %737 = urem i32 %736, 256
  %738 = zext i32 %737 to i64
  %739 = udiv i32 %736, 16777216
  %740 = zext i32 %739 to i64
  %741 = add i64 %738, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %742 = inttoptr i64 %741 to i8*
  %743 = load i8, i8* %742, align 1
  %744 = add i64 %740, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %745 = inttoptr i64 %744 to i8*
  %746 = load i8, i8* %745, align 1
  %747 = zext i8 %746 to i32
  %748 = mul i32 %747, 16777216
  %749 = zext i8 %743 to i32
  %750 = or i32 %748, %749
  %751 = udiv i32 %736, 256
  %752 = urem i32 %751, 256
  %753 = zext i32 %752 to i64
  %754 = udiv i32 %736, 65536
  %755 = add i64 %753, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %756 = inttoptr i64 %755 to i8*
  %757 = load i8, i8* %756, align 1
  %758 = urem i32 %754, 256
  %759 = zext i32 %758 to i64
  %760 = add i64 %759, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %761 = inttoptr i64 %760 to i8*
  %762 = load i8, i8* %761, align 1
  %763 = zext i8 %757 to i32
  %764 = mul i32 %763, 256
  %765 = zext i8 %762 to i32
  %766 = mul i32 %765, 65536
  %767 = or i32 %750, %766
  %768 = or i32 %767, %764
  %769 = xor i32 %768, %577
  %770 = mul i32 %768, 4
  %771 = udiv i32 %747, 64
  %772 = or i32 %770, %771
  %773 = udiv i32 %768, 256
  %774 = mul i32 %749, 16777216
  %775 = or i32 %773, %774
  %776 = xor i32 %769, %772
  %777 = mul i32 %768, 1024
  %778 = udiv i32 %767, 4194304
  %779 = or i32 %777, %778
  %780 = xor i32 %776, %779
  %781 = udiv i32 %768, 16384
  %782 = mul i32 %768, 262144
  %783 = or i32 %781, %782
  %784 = xor i32 %780, %783
  %785 = xor i32 %784, %775
  %786 = xor i32 %733, %681
  %787 = xor i32 %786, %55
  %788 = xor i32 %787, %785
  %789 = urem i32 %788, 256
  %790 = zext i32 %789 to i64
  %791 = udiv i32 %788, 16777216
  %792 = zext i32 %791 to i64
  %793 = add i64 %790, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %794 = inttoptr i64 %793 to i8*
  %795 = load i8, i8* %794, align 1
  %796 = add i64 %792, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %797 = inttoptr i64 %796 to i8*
  %798 = load i8, i8* %797, align 1
  %799 = zext i8 %798 to i32
  %800 = mul i32 %799, 16777216
  %801 = zext i8 %795 to i32
  %802 = or i32 %800, %801
  %803 = udiv i32 %788, 256
  %804 = urem i32 %803, 256
  %805 = zext i32 %804 to i64
  %806 = udiv i32 %788, 65536
  %807 = urem i32 %806, 256
  %808 = zext i32 %807 to i64
  %809 = add i64 %808, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %810 = inttoptr i64 %809 to i8*
  %811 = load i8, i8* %810, align 1
  %812 = zext i8 %811 to i32
  %813 = mul i32 %812, 65536
  %814 = or i32 %802, %813
  %815 = add i64 %805, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %816 = inttoptr i64 %815 to i8*
  %817 = load i8, i8* %816, align 1
  %818 = zext i8 %817 to i32
  %819 = mul i32 %818, 256
  %820 = or i32 %814, %819
  %821 = xor i32 %820, %629
  %822 = mul i32 %820, 4
  %823 = udiv i32 %799, 64
  %824 = or i32 %822, %823
  %825 = udiv i32 %820, 256
  %826 = mul i32 %801, 16777216
  %827 = or i32 %825, %826
  %828 = xor i32 %821, %824
  %829 = udiv i32 %820, 16384
  %830 = mul i32 %820, 262144
  %831 = or i32 %829, %830
  %832 = mul i32 %820, 1024
  %833 = udiv i32 %814, 4194304
  %834 = or i32 %832, %833
  %835 = xor i32 %828, %834
  %836 = xor i32 %835, %831
  %837 = xor i32 %836, %827
  %838 = xor i32 %785, %733
  %839 = xor i32 %838, %61
  %840 = xor i32 %839, %837
  %841 = urem i32 %840, 256
  %842 = zext i32 %841 to i64
  %843 = udiv i32 %840, 16777216
  %844 = zext i32 %843 to i64
  %845 = add i64 %844, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %846 = inttoptr i64 %845 to i8*
  %847 = load i8, i8* %846, align 1
  %848 = add i64 %842, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %849 = inttoptr i64 %848 to i8*
  %850 = load i8, i8* %849, align 1
  %851 = zext i8 %847 to i32
  %852 = mul i32 %851, 16777216
  %853 = zext i8 %850 to i32
  %854 = or i32 %852, %853
  %855 = udiv i32 %840, 256
  %856 = urem i32 %855, 256
  %857 = zext i32 %856 to i64
  %858 = udiv i32 %840, 65536
  %859 = urem i32 %858, 256
  %860 = zext i32 %859 to i64
  %861 = add i64 %860, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %862 = inttoptr i64 %861 to i8*
  %863 = load i8, i8* %862, align 1
  %864 = zext i8 %863 to i32
  %865 = mul i32 %864, 65536
  %866 = or i32 %854, %865
  %867 = add i64 %857, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %868 = inttoptr i64 %867 to i8*
  %869 = load i8, i8* %868, align 1
  %870 = zext i8 %869 to i32
  %871 = mul i32 %870, 256
  %872 = or i32 %866, %871
  %873 = xor i32 %872, %681
  %874 = mul i32 %872, 4
  %875 = udiv i32 %851, 64
  %876 = or i32 %874, %875
  %877 = udiv i32 %872, 256
  %878 = mul i32 %853, 16777216
  %879 = or i32 %877, %878
  %880 = xor i32 %873, %876
  %881 = udiv i32 %872, 16384
  %882 = mul i32 %872, 262144
  %883 = or i32 %881, %882
  %884 = mul i32 %872, 1024
  %885 = udiv i32 %866, 4194304
  %886 = or i32 %884, %885
  %887 = xor i32 %880, %886
  %888 = xor i32 %887, %883
  %889 = xor i32 %888, %879
  %890 = xor i32 %837, %785
  %891 = xor i32 %890, %64
  %892 = xor i32 %891, %889
  %893 = udiv i32 %892, 16777216
  %894 = zext i32 %893 to i64
  %895 = add i64 %894, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %896 = inttoptr i64 %895 to i8*
  %897 = load i8, i8* %896, align 1
  %898 = urem i32 %892, 256
  %899 = zext i32 %898 to i64
  %900 = add i64 %899, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %901 = inttoptr i64 %900 to i8*
  %902 = load i8, i8* %901, align 1
  %903 = zext i8 %897 to i32
  %904 = mul i32 %903, 16777216
  %905 = zext i8 %902 to i32
  %906 = or i32 %904, %905
  %907 = udiv i32 %892, 256
  %908 = urem i32 %907, 256
  %909 = zext i32 %908 to i64
  %910 = udiv i32 %892, 65536
  %911 = add i64 %909, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %912 = inttoptr i64 %911 to i8*
  %913 = load i8, i8* %912, align 1
  %914 = urem i32 %910, 256
  %915 = zext i32 %914 to i64
  %916 = add i64 %915, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %917 = inttoptr i64 %916 to i8*
  %918 = load i8, i8* %917, align 1
  %919 = zext i8 %913 to i32
  %920 = mul i32 %919, 256
  %921 = zext i8 %918 to i32
  %922 = mul i32 %921, 65536
  %923 = or i32 %906, %922
  %924 = or i32 %923, %920
  %925 = xor i32 %924, %733
  %926 = mul i32 %924, 4
  %927 = udiv i32 %903, 64
  %928 = or i32 %926, %927
  %929 = udiv i32 %924, 256
  %930 = mul i32 %905, 16777216
  %931 = or i32 %929, %930
  %932 = xor i32 %925, %928
  %933 = udiv i32 %924, 16384
  %934 = mul i32 %924, 262144
  %935 = or i32 %933, %934
  %936 = mul i32 %924, 1024
  %937 = udiv i32 %923, 4194304
  %938 = or i32 %936, %937
  %939 = xor i32 %932, %938
  %940 = xor i32 %939, %935
  %941 = xor i32 %940, %931
  %942 = xor i32 %889, %837
  %943 = xor i32 %942, %70
  %944 = xor i32 %943, %941
  %945 = urem i32 %944, 256
  %946 = zext i32 %945 to i64
  %947 = udiv i32 %944, 16777216
  %948 = zext i32 %947 to i64
  %949 = add i64 %946, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %950 = inttoptr i64 %949 to i8*
  %951 = load i8, i8* %950, align 1
  %952 = add i64 %948, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %953 = inttoptr i64 %952 to i8*
  %954 = load i8, i8* %953, align 1
  %955 = zext i8 %954 to i32
  %956 = mul i32 %955, 16777216
  %957 = zext i8 %951 to i32
  %958 = or i32 %956, %957
  %959 = udiv i32 %944, 256
  %960 = urem i32 %959, 256
  %961 = zext i32 %960 to i64
  %962 = udiv i32 %944, 65536
  %963 = urem i32 %962, 256
  %964 = zext i32 %963 to i64
  %965 = add i64 %964, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %966 = inttoptr i64 %965 to i8*
  %967 = load i8, i8* %966, align 1
  %968 = zext i8 %967 to i32
  %969 = mul i32 %968, 65536
  %970 = or i32 %958, %969
  %971 = add i64 %961, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %972 = inttoptr i64 %971 to i8*
  %973 = load i8, i8* %972, align 1
  %974 = zext i8 %973 to i32
  %975 = mul i32 %974, 256
  %976 = or i32 %970, %975
  %977 = xor i32 %976, %785
  %978 = mul i32 %976, 4
  %979 = udiv i32 %955, 64
  %980 = or i32 %978, %979
  %981 = udiv i32 %976, 256
  %982 = mul i32 %957, 16777216
  %983 = or i32 %981, %982
  %984 = xor i32 %977, %980
  %985 = udiv i32 %976, 16384
  %986 = mul i32 %976, 262144
  %987 = or i32 %985, %986
  %988 = mul i32 %976, 1024
  %989 = udiv i32 %970, 4194304
  %990 = or i32 %988, %989
  %991 = xor i32 %984, %990
  %992 = xor i32 %991, %987
  %993 = xor i32 %992, %983
  %994 = xor i32 %941, %889
  %995 = xor i32 %994, %67
  %996 = xor i32 %995, %993
  %997 = udiv i32 %996, 16777216
  %998 = zext i32 %997 to i64
  %999 = add i64 %998, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1000 = inttoptr i64 %999 to i8*
  %1001 = load i8, i8* %1000, align 1
  %1002 = urem i32 %996, 256
  %1003 = zext i32 %1002 to i64
  %1004 = add i64 %1003, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1005 = inttoptr i64 %1004 to i8*
  %1006 = load i8, i8* %1005, align 1
  %1007 = zext i8 %1001 to i32
  %1008 = mul i32 %1007, 16777216
  %1009 = zext i8 %1006 to i32
  %1010 = or i32 %1008, %1009
  %1011 = udiv i32 %996, 256
  %1012 = urem i32 %1011, 256
  %1013 = zext i32 %1012 to i64
  %1014 = udiv i32 %996, 65536
  %1015 = add i64 %1013, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1016 = inttoptr i64 %1015 to i8*
  %1017 = load i8, i8* %1016, align 1
  %1018 = urem i32 %1014, 256
  %1019 = zext i32 %1018 to i64
  %1020 = add i64 %1019, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1021 = inttoptr i64 %1020 to i8*
  %1022 = load i8, i8* %1021, align 1
  %1023 = zext i8 %1017 to i32
  %1024 = mul i32 %1023, 256
  %1025 = zext i8 %1022 to i32
  %1026 = mul i32 %1025, 65536
  %1027 = or i32 %1010, %1026
  %1028 = or i32 %1027, %1024
  %1029 = udiv i32 %1028, 256
  %1030 = mul i32 %1009, 16777216
  %1031 = or i32 %1029, %1030
  %1032 = mul i32 %1028, 4
  %1033 = udiv i32 %1007, 64
  %1034 = or i32 %1032, %1033
  %1035 = xor i32 %1028, %837
  %1036 = xor i32 %1035, %1034
  %1037 = udiv i32 %1028, 16384
  %1038 = mul i32 %1028, 262144
  %1039 = or i32 %1037, %1038
  %1040 = mul i32 %1028, 1024
  %1041 = udiv i32 %1027, 4194304
  %1042 = or i32 %1040, %1041
  %1043 = xor i32 %1036, %1042
  %1044 = xor i32 %1043, %1039
  %1045 = xor i32 %1044, %1031
  %1046 = xor i32 %993, %941
  %1047 = xor i32 %1046, %73
  %1048 = xor i32 %1047, %1045
  %1049 = urem i32 %1048, 256
  %1050 = zext i32 %1049 to i64
  %1051 = udiv i32 %1048, 16777216
  %1052 = zext i32 %1051 to i64
  %1053 = add i64 %1050, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1054 = inttoptr i64 %1053 to i8*
  %1055 = load i8, i8* %1054, align 1
  %1056 = add i64 %1052, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1057 = inttoptr i64 %1056 to i8*
  %1058 = load i8, i8* %1057, align 1
  %1059 = zext i8 %1058 to i32
  %1060 = mul i32 %1059, 16777216
  %1061 = zext i8 %1055 to i32
  %1062 = or i32 %1060, %1061
  %1063 = udiv i32 %1048, 256
  %1064 = urem i32 %1063, 256
  %1065 = zext i32 %1064 to i64
  %1066 = udiv i32 %1048, 65536
  %1067 = urem i32 %1066, 256
  %1068 = zext i32 %1067 to i64
  %1069 = add i64 %1068, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1070 = inttoptr i64 %1069 to i8*
  %1071 = load i8, i8* %1070, align 1
  %1072 = zext i8 %1071 to i32
  %1073 = mul i32 %1072, 65536
  %1074 = or i32 %1062, %1073
  %1075 = add i64 %1065, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1076 = inttoptr i64 %1075 to i8*
  %1077 = load i8, i8* %1076, align 1
  %1078 = zext i8 %1077 to i32
  %1079 = mul i32 %1078, 256
  %1080 = or i32 %1074, %1079
  %1081 = xor i32 %1080, %889
  %1082 = mul i32 %1080, 4
  %1083 = udiv i32 %1059, 64
  %1084 = or i32 %1082, %1083
  %1085 = udiv i32 %1080, 256
  %1086 = mul i32 %1061, 16777216
  %1087 = or i32 %1085, %1086
  %1088 = xor i32 %1081, %1084
  %1089 = udiv i32 %1080, 16384
  %1090 = mul i32 %1080, 262144
  %1091 = or i32 %1089, %1090
  %1092 = mul i32 %1080, 1024
  %1093 = udiv i32 %1074, 4194304
  %1094 = or i32 %1092, %1093
  %1095 = xor i32 %1088, %1094
  %1096 = xor i32 %1095, %1091
  %1097 = xor i32 %1096, %1087
  %1098 = xor i32 %1045, %993
  %1099 = xor i32 %1098, %79
  %1100 = xor i32 %1099, %1097
  %1101 = urem i32 %1100, 256
  %1102 = zext i32 %1101 to i64
  %1103 = udiv i32 %1100, 16777216
  %1104 = zext i32 %1103 to i64
  %1105 = add i64 %1102, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1106 = inttoptr i64 %1105 to i8*
  %1107 = load i8, i8* %1106, align 1
  %1108 = add i64 %1104, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1109 = inttoptr i64 %1108 to i8*
  %1110 = load i8, i8* %1109, align 1
  %1111 = zext i8 %1110 to i32
  %1112 = mul i32 %1111, 16777216
  %1113 = zext i8 %1107 to i32
  %1114 = or i32 %1112, %1113
  %1115 = udiv i32 %1100, 256
  %1116 = urem i32 %1115, 256
  %1117 = zext i32 %1116 to i64
  %1118 = udiv i32 %1100, 65536
  %1119 = urem i32 %1118, 256
  %1120 = zext i32 %1119 to i64
  %1121 = add i64 %1120, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1122 = inttoptr i64 %1121 to i8*
  %1123 = load i8, i8* %1122, align 1
  %1124 = zext i8 %1123 to i32
  %1125 = mul i32 %1124, 65536
  %1126 = or i32 %1114, %1125
  %1127 = add i64 %1117, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1128 = inttoptr i64 %1127 to i8*
  %1129 = load i8, i8* %1128, align 1
  %1130 = zext i8 %1129 to i32
  %1131 = mul i32 %1130, 256
  %1132 = or i32 %1126, %1131
  %1133 = xor i32 %1132, %941
  %1134 = mul i32 %1132, 4
  %1135 = udiv i32 %1111, 64
  %1136 = or i32 %1134, %1135
  %1137 = udiv i32 %1132, 256
  %1138 = mul i32 %1113, 16777216
  %1139 = or i32 %1137, %1138
  %1140 = xor i32 %1133, %1136
  %1141 = udiv i32 %1132, 16384
  %1142 = mul i32 %1132, 262144
  %1143 = or i32 %1141, %1142
  %1144 = mul i32 %1132, 1024
  %1145 = udiv i32 %1126, 4194304
  %1146 = or i32 %1144, %1145
  %1147 = xor i32 %1140, %1146
  %1148 = xor i32 %1147, %1143
  %1149 = xor i32 %1148, %1139
  %1150 = xor i32 %1097, %1045
  %1151 = xor i32 %1150, %76
  %1152 = xor i32 %1151, %1149
  %1153 = urem i32 %1152, 256
  %1154 = zext i32 %1153 to i64
  %1155 = udiv i32 %1152, 16777216
  %1156 = zext i32 %1155 to i64
  %1157 = add i64 %1154, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1158 = inttoptr i64 %1157 to i8*
  %1159 = load i8, i8* %1158, align 1
  %1160 = add i64 %1156, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1161 = inttoptr i64 %1160 to i8*
  %1162 = load i8, i8* %1161, align 1
  %1163 = zext i8 %1162 to i32
  %1164 = mul i32 %1163, 16777216
  %1165 = zext i8 %1159 to i32
  %1166 = or i32 %1164, %1165
  %1167 = udiv i32 %1152, 256
  %1168 = urem i32 %1167, 256
  %1169 = zext i32 %1168 to i64
  %1170 = udiv i32 %1152, 65536
  %1171 = urem i32 %1170, 256
  %1172 = zext i32 %1171 to i64
  %1173 = add i64 %1172, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1174 = inttoptr i64 %1173 to i8*
  %1175 = load i8, i8* %1174, align 1
  %1176 = add i64 %1169, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1177 = inttoptr i64 %1176 to i8*
  %1178 = load i8, i8* %1177, align 1
  %1179 = zext i8 %1175 to i32
  %1180 = mul i32 %1179, 65536
  %1181 = zext i8 %1178 to i32
  %1182 = mul i32 %1181, 256
  %1183 = or i32 %1166, %1180
  %1184 = or i32 %1183, %1182
  %1185 = xor i32 %1184, %993
  %1186 = mul i32 %1184, 4
  %1187 = udiv i32 %1163, 64
  %1188 = or i32 %1186, %1187
  %1189 = udiv i32 %1184, 256
  %1190 = mul i32 %1165, 16777216
  %1191 = or i32 %1189, %1190
  %1192 = xor i32 %1185, %1188
  %1193 = mul i32 %1184, 1024
  %1194 = udiv i32 %1183, 4194304
  %1195 = or i32 %1193, %1194
  %1196 = xor i32 %1192, %1195
  %1197 = udiv i32 %1184, 16384
  %1198 = mul i32 %1184, 262144
  %1199 = or i32 %1197, %1198
  %1200 = xor i32 %1196, %1199
  %1201 = xor i32 %1200, %1191
  %1202 = xor i32 %1149, %1097
  %1203 = xor i32 %1202, %82
  %1204 = xor i32 %1203, %1201
  %1205 = udiv i32 %1204, 16777216
  %1206 = zext i32 %1205 to i64
  %1207 = add i64 %1206, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1208 = inttoptr i64 %1207 to i8*
  %1209 = load i8, i8* %1208, align 1
  %1210 = urem i32 %1204, 256
  %1211 = zext i32 %1210 to i64
  %1212 = add i64 %1211, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1213 = inttoptr i64 %1212 to i8*
  %1214 = load i8, i8* %1213, align 1
  %1215 = zext i8 %1209 to i32
  %1216 = mul i32 %1215, 16777216
  %1217 = zext i8 %1214 to i32
  %1218 = or i32 %1216, %1217
  %1219 = udiv i32 %1204, 256
  %1220 = urem i32 %1219, 256
  %1221 = zext i32 %1220 to i64
  %1222 = udiv i32 %1204, 65536
  %1223 = urem i32 %1222, 256
  %1224 = zext i32 %1223 to i64
  %1225 = add i64 %1224, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1226 = inttoptr i64 %1225 to i8*
  %1227 = load i8, i8* %1226, align 1
  %1228 = zext i8 %1227 to i32
  %1229 = mul i32 %1228, 65536
  %1230 = or i32 %1218, %1229
  %1231 = add i64 %1221, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1232 = inttoptr i64 %1231 to i8*
  %1233 = load i8, i8* %1232, align 1
  %1234 = zext i8 %1233 to i32
  %1235 = mul i32 %1234, 256
  %1236 = or i32 %1230, %1235
  %1237 = xor i32 %1236, %1045
  %1238 = mul i32 %1236, 4
  %1239 = udiv i32 %1215, 64
  %1240 = or i32 %1238, %1239
  %1241 = udiv i32 %1236, 256
  %1242 = mul i32 %1217, 16777216
  %1243 = or i32 %1241, %1242
  %1244 = xor i32 %1237, %1240
  %1245 = udiv i32 %1236, 16384
  %1246 = mul i32 %1236, 262144
  %1247 = or i32 %1245, %1246
  %1248 = mul i32 %1236, 1024
  %1249 = udiv i32 %1230, 4194304
  %1250 = or i32 %1248, %1249
  %1251 = xor i32 %1244, %1250
  %1252 = xor i32 %1251, %1247
  %1253 = xor i32 %1252, %1243
  %1254 = xor i32 %1201, %1149
  %1255 = xor i32 %1254, %85
  %1256 = xor i32 %1255, %1253
  %1257 = udiv i32 %1256, 16777216
  %1258 = udiv i32 %1256, 65536
  %1259 = zext i32 %1257 to i64
  %1260 = add i64 %1259, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1261 = inttoptr i64 %1260 to i8*
  %1262 = load i8, i8* %1261, align 1
  %1263 = urem i32 %1256, 256
  %1264 = zext i32 %1263 to i64
  %1265 = udiv i32 %1256, 256
  %1266 = urem i32 %1265, 256
  %1267 = zext i32 %1266 to i64
  %1268 = add i64 %1264, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1269 = inttoptr i64 %1268 to i8*
  %1270 = load i8, i8* %1269, align 1
  %1271 = zext i8 %1262 to i32
  %1272 = mul i32 %1271, 16777216
  %1273 = zext i8 %1270 to i32
  %1274 = or i32 %1272, %1273
  %1275 = urem i32 %1258, 256
  %1276 = zext i32 %1275 to i64
  %1277 = add i64 %1276, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1278 = inttoptr i64 %1277 to i8*
  %1279 = load i8, i8* %1278, align 1
  %1280 = zext i8 %1279 to i32
  %1281 = mul i32 %1280, 65536
  %1282 = or i32 %1274, %1281
  %1283 = add i64 %1267, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1284 = inttoptr i64 %1283 to i8*
  %1285 = load i8, i8* %1284, align 1
  %1286 = zext i8 %1285 to i32
  %1287 = mul i32 %1286, 256
  %1288 = or i32 %1282, %1287
  %1289 = xor i32 %1288, %1097
  %1290 = mul i32 %1288, 4
  %1291 = udiv i32 %1271, 64
  %1292 = or i32 %1290, %1291
  %1293 = udiv i32 %1288, 256
  %1294 = mul i32 %1273, 16777216
  %1295 = or i32 %1293, %1294
  %1296 = xor i32 %1289, %1292
  %1297 = udiv i32 %1288, 16384
  %1298 = mul i32 %1288, 262144
  %1299 = or i32 %1297, %1298
  %1300 = mul i32 %1288, 1024
  %1301 = udiv i32 %1282, 4194304
  %1302 = or i32 %1300, %1301
  %1303 = xor i32 %1296, %1302
  %1304 = xor i32 %1303, %1299
  %1305 = xor i32 %1304, %1295
  %1306 = xor i32 %1253, %1201
  %1307 = xor i32 %1306, %91
  %1308 = xor i32 %1307, %1305
  %1309 = udiv i32 %1308, 16777216
  %1310 = zext i32 %1309 to i64
  %1311 = add i64 %1310, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1312 = inttoptr i64 %1311 to i8*
  %1313 = load i8, i8* %1312, align 1
  %1314 = urem i32 %1308, 256
  %1315 = zext i32 %1314 to i64
  %1316 = add i64 %1315, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1317 = inttoptr i64 %1316 to i8*
  %1318 = load i8, i8* %1317, align 1
  %1319 = zext i8 %1313 to i32
  %1320 = mul i32 %1319, 16777216
  %1321 = zext i8 %1318 to i32
  %1322 = or i32 %1320, %1321
  %1323 = udiv i32 %1308, 256
  %1324 = urem i32 %1323, 256
  %1325 = zext i32 %1324 to i64
  %1326 = udiv i32 %1308, 65536
  %1327 = add i64 %1325, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1328 = inttoptr i64 %1327 to i8*
  %1329 = load i8, i8* %1328, align 1
  %1330 = urem i32 %1326, 256
  %1331 = zext i32 %1330 to i64
  %1332 = add i64 %1331, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1333 = inttoptr i64 %1332 to i8*
  %1334 = load i8, i8* %1333, align 1
  %1335 = zext i8 %1329 to i32
  %1336 = mul i32 %1335, 256
  %1337 = zext i8 %1334 to i32
  %1338 = mul i32 %1337, 65536
  %1339 = or i32 %1322, %1338
  %1340 = or i32 %1339, %1336
  %1341 = xor i32 %1340, %1149
  %1342 = mul i32 %1340, 4
  %1343 = udiv i32 %1319, 64
  %1344 = or i32 %1342, %1343
  %1345 = udiv i32 %1340, 256
  %1346 = mul i32 %1321, 16777216
  %1347 = or i32 %1345, %1346
  %1348 = xor i32 %1341, %1344
  %1349 = udiv i32 %1340, 16384
  %1350 = mul i32 %1340, 262144
  %1351 = or i32 %1349, %1350
  %1352 = mul i32 %1340, 1024
  %1353 = udiv i32 %1339, 4194304
  %1354 = or i32 %1352, %1353
  %1355 = xor i32 %1348, %1354
  %1356 = xor i32 %1355, %1351
  %1357 = xor i32 %1356, %1347
  %1358 = xor i32 %1305, %1253
  %1359 = xor i32 %1358, %88
  %1360 = xor i32 %1359, %1357
  %1361 = udiv i32 %1360, 16777216
  %1362 = udiv i32 %1360, 65536
  %1363 = zext i32 %1361 to i64
  %1364 = add i64 %1363, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1365 = inttoptr i64 %1364 to i8*
  %1366 = load i8, i8* %1365, align 1
  %1367 = urem i32 %1360, 256
  %1368 = zext i32 %1367 to i64
  %1369 = udiv i32 %1360, 256
  %1370 = urem i32 %1369, 256
  %1371 = zext i32 %1370 to i64
  %1372 = add i64 %1368, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1373 = inttoptr i64 %1372 to i8*
  %1374 = load i8, i8* %1373, align 1
  %1375 = zext i8 %1366 to i32
  %1376 = mul i32 %1375, 16777216
  %1377 = zext i8 %1374 to i32
  %1378 = or i32 %1376, %1377
  %1379 = urem i32 %1362, 256
  %1380 = zext i32 %1379 to i64
  %1381 = add i64 %1380, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1382 = inttoptr i64 %1381 to i8*
  %1383 = load i8, i8* %1382, align 1
  %1384 = zext i8 %1383 to i32
  %1385 = mul i32 %1384, 65536
  %1386 = or i32 %1378, %1385
  %1387 = add i64 %1371, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1388 = inttoptr i64 %1387 to i8*
  %1389 = load i8, i8* %1388, align 1
  %1390 = zext i8 %1389 to i32
  %1391 = mul i32 %1390, 256
  %1392 = or i32 %1386, %1391
  %1393 = xor i32 %1392, %1201
  %1394 = mul i32 %1392, 4
  %1395 = udiv i32 %1375, 64
  %1396 = or i32 %1394, %1395
  %1397 = udiv i32 %1392, 256
  %1398 = mul i32 %1377, 16777216
  %1399 = or i32 %1397, %1398
  %1400 = xor i32 %1393, %1396
  %1401 = udiv i32 %1392, 16384
  %1402 = mul i32 %1392, 262144
  %1403 = or i32 %1401, %1402
  %1404 = mul i32 %1392, 1024
  %1405 = udiv i32 %1386, 4194304
  %1406 = or i32 %1404, %1405
  %1407 = xor i32 %1400, %1406
  %1408 = xor i32 %1407, %1403
  %1409 = xor i32 %1408, %1399
  %1410 = xor i32 %1357, %1305
  %1411 = xor i32 %1410, %94
  %1412 = xor i32 %1411, %1409
  %1413 = udiv i32 %1412, 16777216
  %1414 = zext i32 %1413 to i64
  %1415 = add i64 %1414, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1416 = inttoptr i64 %1415 to i8*
  %1417 = load i8, i8* %1416, align 1
  %1418 = urem i32 %1412, 256
  %1419 = zext i32 %1418 to i64
  %1420 = udiv i32 %1412, 65536
  %1421 = add i64 %1419, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1422 = inttoptr i64 %1421 to i8*
  %1423 = load i8, i8* %1422, align 1
  %1424 = zext i8 %1417 to i32
  %1425 = mul i32 %1424, 16777216
  %1426 = zext i8 %1423 to i32
  %1427 = or i32 %1425, %1426
  %1428 = urem i32 %1420, 256
  %1429 = zext i32 %1428 to i64
  %1430 = add i64 %1429, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1431 = inttoptr i64 %1430 to i8*
  %1432 = load i8, i8* %1431, align 1
  %1433 = zext i8 %1432 to i32
  %1434 = mul i32 %1433, 65536
  %1435 = or i32 %1427, %1434
  %1436 = udiv i32 %1412, 256
  %1437 = urem i32 %1436, 256
  %1438 = zext i32 %1437 to i64
  %1439 = add i64 %1438, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1440 = inttoptr i64 %1439 to i8*
  %1441 = load i8, i8* %1440, align 1
  %1442 = zext i8 %1441 to i32
  %1443 = mul i32 %1442, 256
  %1444 = or i32 %1443, %1435
  %1445 = udiv i32 %1444, 256
  %1446 = mul i32 %1426, 16777216
  %1447 = or i32 %1445, %1446
  %1448 = mul i32 %1444, 4
  %1449 = udiv i32 %1424, 64
  %1450 = or i32 %1448, %1449
  %1451 = xor i32 %1444, %1253
  %1452 = xor i32 %1451, %1450
  %1453 = udiv i32 %1444, 16384
  %1454 = mul i32 %1444, 262144
  %1455 = or i32 %1453, %1454
  %1456 = mul i32 %1444, 1024
  %1457 = udiv i32 %1435, 4194304
  %1458 = or i32 %1456, %1457
  %1459 = xor i32 %1452, %1458
  %1460 = xor i32 %1459, %1455
  %1461 = xor i32 %1460, %1447
  %1462 = xor i32 %1409, %1357
  %1463 = xor i32 %1462, %97
  %1464 = xor i32 %1463, %1461
  %1465 = udiv i32 %1464, 16777216
  %1466 = zext i32 %1465 to i64
  %1467 = add i64 %1466, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1468 = inttoptr i64 %1467 to i8*
  %1469 = load i8, i8* %1468, align 1
  %1470 = urem i32 %1464, 256
  %1471 = zext i32 %1470 to i64
  %1472 = udiv i32 %1464, 65536
  %1473 = add i64 %1471, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1474 = inttoptr i64 %1473 to i8*
  %1475 = load i8, i8* %1474, align 1
  %1476 = zext i8 %1469 to i32
  %1477 = mul i32 %1476, 16777216
  %1478 = zext i8 %1475 to i32
  %1479 = or i32 %1477, %1478
  %1480 = urem i32 %1472, 256
  %1481 = zext i32 %1480 to i64
  %1482 = add i64 %1481, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1483 = inttoptr i64 %1482 to i8*
  %1484 = load i8, i8* %1483, align 1
  %1485 = zext i8 %1484 to i32
  %1486 = mul i32 %1485, 65536
  %1487 = or i32 %1479, %1486
  %1488 = udiv i32 %1464, 256
  %1489 = urem i32 %1488, 256
  %1490 = zext i32 %1489 to i64
  %1491 = add i64 %1490, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1492 = inttoptr i64 %1491 to i8*
  %1493 = load i8, i8* %1492, align 1
  %1494 = zext i8 %1493 to i32
  %1495 = mul i32 %1494, 256
  %1496 = or i32 %1495, %1487
  %1497 = xor i32 %1496, %1305
  %1498 = mul i32 %1496, 4
  %1499 = udiv i32 %1476, 64
  %1500 = or i32 %1498, %1499
  %1501 = udiv i32 %1496, 256
  %1502 = mul i32 %1478, 16777216
  %1503 = or i32 %1501, %1502
  %1504 = xor i32 %1497, %1500
  %1505 = udiv i32 %1496, 16384
  %1506 = mul i32 %1496, 262144
  %1507 = or i32 %1505, %1506
  %1508 = mul i32 %1496, 1024
  %1509 = udiv i32 %1487, 4194304
  %1510 = or i32 %1508, %1509
  %1511 = xor i32 %1504, %1510
  %1512 = xor i32 %1511, %1507
  %1513 = xor i32 %1512, %1503
  %1514 = xor i32 %1461, %1409
  %1515 = xor i32 %1514, %100
  %1516 = xor i32 %1515, %1513
  %1517 = urem i32 %1516, 256
  %1518 = zext i32 %1517 to i64
  %1519 = udiv i32 %1516, 16777216
  %1520 = add i64 %1518, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1521 = inttoptr i64 %1520 to i8*
  %1522 = load i8, i8* %1521, align 1
  %1523 = zext i32 %1519 to i64
  %1524 = add i64 %1523, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1525 = inttoptr i64 %1524 to i8*
  %1526 = load i8, i8* %1525, align 1
  %1527 = zext i8 %1526 to i32
  %1528 = mul i32 %1527, 16777216
  %1529 = zext i8 %1522 to i32
  %1530 = or i32 %1528, %1529
  %1531 = udiv i32 %1516, 256
  %1532 = urem i32 %1531, 256
  %1533 = zext i32 %1532 to i64
  %1534 = udiv i32 %1516, 65536
  %1535 = add i64 %1533, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1536 = inttoptr i64 %1535 to i8*
  %1537 = load i8, i8* %1536, align 1
  %1538 = urem i32 %1534, 256
  %1539 = zext i32 %1538 to i64
  %1540 = add i64 %1539, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1541 = inttoptr i64 %1540 to i8*
  %1542 = load i8, i8* %1541, align 1
  %1543 = zext i8 %1537 to i32
  %1544 = mul i32 %1543, 256
  %1545 = zext i8 %1542 to i32
  %1546 = mul i32 %1545, 65536
  %1547 = or i32 %1530, %1546
  %1548 = or i32 %1547, %1544
  %1549 = xor i32 %1548, %1357
  %1550 = mul i32 %1548, 4
  %1551 = udiv i32 %1527, 64
  %1552 = or i32 %1550, %1551
  %1553 = udiv i32 %1548, 256
  %1554 = mul i32 %1529, 16777216
  %1555 = or i32 %1553, %1554
  %1556 = xor i32 %1549, %1552
  %1557 = udiv i32 %1548, 16384
  %1558 = mul i32 %1548, 262144
  %1559 = or i32 %1557, %1558
  %1560 = mul i32 %1548, 1024
  %1561 = udiv i32 %1547, 4194304
  %1562 = or i32 %1560, %1561
  %1563 = xor i32 %1556, %1562
  %1564 = xor i32 %1563, %1559
  %1565 = xor i32 %1564, %1555
  %1566 = xor i32 %1513, %1461
  %1567 = xor i32 %1566, %106
  %1568 = xor i32 %1567, %1565
  %1569 = urem i32 %1568, 256
  %1570 = zext i32 %1569 to i64
  %1571 = udiv i32 %1568, 16777216
  %1572 = add i64 %1570, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1573 = inttoptr i64 %1572 to i8*
  %1574 = load i8, i8* %1573, align 1
  %1575 = zext i32 %1571 to i64
  %1576 = add i64 %1575, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1577 = inttoptr i64 %1576 to i8*
  %1578 = load i8, i8* %1577, align 1
  %1579 = zext i8 %1578 to i32
  %1580 = mul i32 %1579, 16777216
  %1581 = zext i8 %1574 to i32
  %1582 = or i32 %1580, %1581
  %1583 = udiv i32 %1568, 256
  %1584 = urem i32 %1583, 256
  %1585 = zext i32 %1584 to i64
  %1586 = udiv i32 %1568, 65536
  %1587 = add i64 %1585, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1588 = inttoptr i64 %1587 to i8*
  %1589 = load i8, i8* %1588, align 1
  %1590 = urem i32 %1586, 256
  %1591 = zext i32 %1590 to i64
  %1592 = add i64 %1591, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1593 = inttoptr i64 %1592 to i8*
  %1594 = load i8, i8* %1593, align 1
  %1595 = zext i8 %1589 to i32
  %1596 = mul i32 %1595, 256
  %1597 = zext i8 %1594 to i32
  %1598 = mul i32 %1597, 65536
  %1599 = or i32 %1582, %1598
  %1600 = or i32 %1599, %1596
  %1601 = xor i32 %1600, %1409
  %1602 = mul i32 %1600, 4
  %1603 = udiv i32 %1579, 64
  %1604 = or i32 %1602, %1603
  %1605 = udiv i32 %1600, 256
  %1606 = mul i32 %1581, 16777216
  %1607 = or i32 %1605, %1606
  %1608 = xor i32 %1601, %1604
  %1609 = mul i32 %1600, 1024
  %1610 = udiv i32 %1599, 4194304
  %1611 = or i32 %1609, %1610
  %1612 = xor i32 %1608, %1611
  %1613 = udiv i32 %1600, 16384
  %1614 = mul i32 %1600, 262144
  %1615 = or i32 %1613, %1614
  %1616 = xor i32 %1612, %1615
  %1617 = xor i32 %1616, %1607
  %1618 = xor i32 %1565, %1513
  %1619 = xor i32 %1618, %103
  %1620 = xor i32 %1619, %1617
  %1621 = urem i32 %1620, 256
  %1622 = zext i32 %1621 to i64
  %1623 = udiv i32 %1620, 16777216
  %1624 = zext i32 %1623 to i64
  %1625 = add i64 %1622, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1626 = inttoptr i64 %1625 to i8*
  %1627 = load i8, i8* %1626, align 1
  %1628 = add i64 %1624, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1629 = inttoptr i64 %1628 to i8*
  %1630 = load i8, i8* %1629, align 1
  %1631 = zext i8 %1630 to i32
  %1632 = mul i32 %1631, 16777216
  %1633 = zext i8 %1627 to i32
  %1634 = or i32 %1632, %1633
  %1635 = udiv i32 %1620, 256
  %1636 = urem i32 %1635, 256
  %1637 = zext i32 %1636 to i64
  %1638 = udiv i32 %1620, 65536
  %1639 = add i64 %1637, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1640 = inttoptr i64 %1639 to i8*
  %1641 = load i8, i8* %1640, align 1
  %1642 = urem i32 %1638, 256
  %1643 = zext i32 %1642 to i64
  %1644 = add i64 %1643, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1645 = inttoptr i64 %1644 to i8*
  %1646 = load i8, i8* %1645, align 1
  %1647 = zext i8 %1641 to i32
  %1648 = mul i32 %1647, 256
  %1649 = zext i8 %1646 to i32
  %1650 = mul i32 %1649, 65536
  %1651 = or i32 %1634, %1650
  %1652 = or i32 %1651, %1648
  %1653 = xor i32 %1652, %1461
  %1654 = mul i32 %1652, 4
  %1655 = udiv i32 %1631, 64
  %1656 = or i32 %1654, %1655
  %1657 = udiv i32 %1652, 256
  %1658 = mul i32 %1633, 16777216
  %1659 = or i32 %1657, %1658
  %1660 = xor i32 %1653, %1656
  %1661 = udiv i32 %1652, 16384
  %1662 = mul i32 %1652, 262144
  %1663 = or i32 %1661, %1662
  %1664 = mul i32 %1652, 1024
  %1665 = udiv i32 %1651, 4194304
  %1666 = or i32 %1664, %1665
  %1667 = xor i32 %1660, %1666
  %1668 = xor i32 %1667, %1663
  %1669 = xor i32 %1668, %1659
  %1670 = xor i32 %1617, %1565
  %1671 = xor i32 %1670, %109
  %1672 = xor i32 %1671, %1669
  %1673 = urem i32 %1672, 256
  %1674 = zext i32 %1673 to i64
  %1675 = udiv i32 %1672, 16777216
  %1676 = zext i32 %1675 to i64
  %1677 = add i64 %1674, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1678 = inttoptr i64 %1677 to i8*
  %1679 = load i8, i8* %1678, align 1
  %1680 = add i64 %1676, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1681 = inttoptr i64 %1680 to i8*
  %1682 = load i8, i8* %1681, align 1
  %1683 = zext i8 %1682 to i32
  %1684 = mul i32 %1683, 16777216
  %1685 = zext i8 %1679 to i32
  %1686 = or i32 %1684, %1685
  %1687 = udiv i32 %1672, 256
  %1688 = urem i32 %1687, 256
  %1689 = zext i32 %1688 to i64
  %1690 = udiv i32 %1672, 65536
  %1691 = add i64 %1689, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1692 = inttoptr i64 %1691 to i8*
  %1693 = load i8, i8* %1692, align 1
  %1694 = urem i32 %1690, 256
  %1695 = zext i32 %1694 to i64
  %1696 = add i64 %1695, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1697 = inttoptr i64 %1696 to i8*
  %1698 = load i8, i8* %1697, align 1
  %1699 = zext i8 %1698 to i32
  %1700 = mul i32 %1699, 65536
  %1701 = or i32 %1686, %1700
  %1702 = zext i8 %1693 to i32
  %1703 = mul i32 %1702, 256
  %1704 = or i32 %1701, %1703
  %1705 = mul i32 %1704, 4
  %1706 = udiv i32 %1683, 64
  %1707 = or i32 %1705, %1706
  %1708 = udiv i32 %1704, 256
  %1709 = mul i32 %1685, 16777216
  %1710 = or i32 %1708, %1709
  %1711 = udiv i32 %1704, 16384
  %1712 = mul i32 %1704, 262144
  %1713 = or i32 %1711, %1712
  %1714 = mul i32 %1704, 1024
  %1715 = udiv i32 %1701, 4194304
  %1716 = or i32 %1714, %1715
  %1717 = xor i32 %1617, %1513
  %1718 = xor i32 %1717, %112
  %1719 = xor i32 %1718, %1704
  %1720 = xor i32 %1719, %1669
  %1721 = xor i32 %1720, %1707
  %1722 = xor i32 %1721, %1716
  %1723 = xor i32 %1722, %1713
  %1724 = xor i32 %1723, %1710
  %1725 = urem i32 %1724, 256
  %1726 = zext i32 %1725 to i64
  %1727 = udiv i32 %1724, 16777216
  %1728 = zext i32 %1727 to i64
  %1729 = add i64 %1726, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1730 = inttoptr i64 %1729 to i8*
  %1731 = load i8, i8* %1730, align 1
  %1732 = add i64 %1728, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1733 = inttoptr i64 %1732 to i8*
  %1734 = load i8, i8* %1733, align 1
  %1735 = zext i8 %1734 to i32
  %1736 = mul i32 %1735, 16777216
  %1737 = zext i8 %1731 to i32
  %1738 = or i32 %1736, %1737
  %1739 = udiv i32 %1724, 256
  %1740 = urem i32 %1739, 256
  %1741 = zext i32 %1740 to i64
  %1742 = udiv i32 %1724, 65536
  %1743 = urem i32 %1742, 256
  %1744 = zext i32 %1743 to i64
  %1745 = add i64 %1744, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1746 = inttoptr i64 %1745 to i8*
  %1747 = load i8, i8* %1746, align 1
  %1748 = add i64 %1741, ptrtoint ([256 x i8]* @SMS4_sbox_at_7020 to i64)
  %1749 = inttoptr i64 %1748 to i8*
  %1750 = load i8, i8* %1749, align 1
  %1751 = zext i8 %1747 to i32
  %1752 = mul i32 %1751, 65536
  %1753 = zext i8 %1750 to i32
  %1754 = mul i32 %1753, 256
  %1755 = or i32 %1738, %1752
  %1756 = or i32 %1754, %1755
  %1757 = xor i32 %1756, %1565
  %1758 = mul i32 %1756, 4
  %1759 = udiv i32 %1735, 64
  %1760 = or i32 %1758, %1759
  %1761 = udiv i32 %1756, 256
  %1762 = mul i32 %1737, 16777216
  %1763 = or i32 %1761, %1762
  %1764 = xor i32 %1757, %1760
  %1765 = udiv i32 %1756, 16384
  %1766 = mul i32 %1756, 262144
  %1767 = or i32 %1765, %1766
  %1768 = mul i32 %1756, 1024
  %1769 = udiv i32 %1755, 4194304
  %1770 = or i32 %1768, %1769
  %1771 = xor i32 %1764, %1770
  %1772 = xor i32 %1771, %1767
  %1773 = xor i32 %1772, %1763
  store i32 %1773, i32* %storemerge.in.reg2mem
  br label %dec_label_pc_41a5

dec_label_pc_41a5:                                ; preds = %dec_label_pc_42b0, %dec_label_pc_3417
  %1774 = ptrtoint i64* %arg3 to i64
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %1775 = call i32 @llvm.bswap.i32(i32 %storemerge.in.reload)
  %1776 = sext i32 %1775 to i128
  %1777 = call i128 @__asm_movdqa(i128 %1776)
  %1778 = bitcast i64* %rdx to i128*
  %1779 = load i128, i128* %1778, align 8
  call void @__asm_movups(i128 %1779, i128 %1777)
  ret i64 %1774

dec_label_pc_42b0:                                ; preds = %dec_label_pc_32f0
  %1780 = add i32 %22, -680876936
  %1781 = add i32 %25, 606105819
  %1782 = and i32 %26, %21
  %1783 = and i32 %27, %26
  %1784 = add i32 %30, -176418897
  %1785 = mul i32 %1780, 1024
  %1786 = udiv i32 %1780, 4194304
  %1787 = or i32 %1786, %1785
  %1788 = mul i32 %1780, 4
  %1789 = udiv i32 %1780, 1073741824
  %1790 = or i32 %1789, %1788
  %1791 = udiv i32 %1780, 16384
  %1792 = mul i32 %1780, 262144
  %1793 = or i32 %1791, %1792
  %1794 = udiv i32 %1780, 256
  %1795 = mul i32 %1780, 16777216
  %1796 = or i32 %1794, %1795
  %1797 = mul i32 %1781, 4
  %1798 = udiv i32 %1781, 1073741824
  %1799 = or i32 %1798, %1797
  %1800 = add i32 %1787, %1780
  %1801 = add i32 %1800, %1790
  %1802 = add i32 %1801, %1793
  %1803 = add i32 %1802, %1796
  %1804 = add i32 %1803, %27
  %1805 = add i32 %1804, %1782
  %1806 = add i32 %1805, %34
  %1807 = mul i32 %1781, 1024
  %1808 = udiv i32 %1781, 4194304
  %1809 = or i32 %1808, %1807
  %1810 = udiv i32 %1781, 16384
  %1811 = mul i32 %1781, 262144
  %1812 = or i32 %1810, %1811
  %1813 = udiv i32 %1781, 256
  %1814 = mul i32 %1781, 16777216
  %1815 = or i32 %1813, %1814
  %1816 = mul i32 %1784, 1024
  %1817 = udiv i32 %1784, 4194304
  %1818 = or i32 %1817, %1816
  %1819 = mul i32 %1784, 4
  %1820 = udiv i32 %1784, 1073741824
  %1821 = or i32 %1820, %1819
  %1822 = add i32 %34, %1783
  %1823 = add i32 %1822, %1781
  %1824 = add i32 %1823, %1809
  %1825 = add i32 %1824, %1799
  %1826 = add i32 %1825, %1812
  %1827 = add i32 %1826, %1815
  %1828 = add i32 %1827, %1806
  %1829 = udiv i32 %1784, 16384
  %1830 = mul i32 %1784, 262144
  %1831 = or i32 %1829, %1830
  %1832 = udiv i32 %1784, 256
  %1833 = mul i32 %1784, 16777216
  %1834 = or i32 %1832, %1833
  %1835 = add i32 %33, -1473231341
  %1836 = and i32 %34, %27
  %1837 = and i32 %1806, %34
  %1838 = add i32 %40, 1770035416
  %1839 = mul i32 %1835, 4
  %1840 = udiv i32 %1835, 1073741824
  %1841 = or i32 %1840, %1839
  %1842 = sub i32 %17, ptrtoint (i32* @global_var_a44f to i32)
  %1843 = mul i32 %1835, 1024
  %1844 = udiv i32 %1835, 4194304
  %1845 = or i32 %1844, %1843
  %1846 = and i32 %1828, %1806
  %1847 = add i32 %1784, %1836
  %1848 = add i32 %1847, %1818
  %1849 = add i32 %1848, %1821
  %1850 = add i32 %1849, %1831
  %1851 = add i32 %1850, %1834
  %1852 = add i32 %1851, %1806
  %1853 = add i32 %1852, %1828
  %1854 = udiv i32 %1835, 16384
  %1855 = mul i32 %1835, 262144
  %1856 = or i32 %1854, %1855
  %1857 = udiv i32 %1835, 256
  %1858 = mul i32 %1835, 16777216
  %1859 = or i32 %1857, %1858
  %1860 = mul i32 %1838, 1024
  %1861 = udiv i32 %1838, 4194304
  %1862 = or i32 %1861, %1860
  %1863 = add i32 %1845, %1835
  %1864 = add i32 %1863, %1841
  %1865 = add i32 %1864, %1856
  %1866 = add i32 %1865, %1859
  %1867 = add i32 %1866, %1837
  %1868 = add i32 %1867, %1828
  %1869 = add i32 %1868, %1853
  %1870 = mul i32 %1838, 4
  %1871 = udiv i32 %1838, 1073741824
  %1872 = or i32 %1871, %1870
  %1873 = udiv i32 %1838, 16384
  %1874 = mul i32 %1838, 262144
  %1875 = or i32 %1873, %1874
  %1876 = udiv i32 %1838, 256
  %1877 = mul i32 %1838, 16777216
  %1878 = or i32 %1876, %1877
  %1879 = add i32 %1862, %1838
  %1880 = add i32 %1879, %1872
  %1881 = add i32 %1880, %1875
  %1882 = add i32 %1881, %1878
  %1883 = add i32 %1882, %1846
  %1884 = add i32 %1883, %1853
  %1885 = add i32 %1884, %1869
  %1886 = mul i32 %1842, 4
  %1887 = udiv i32 %1842, 1073741824
  %1888 = or i32 %1887, %1886
  %1889 = mul i32 %1842, 1024
  %1890 = udiv i32 %1842, 4194304
  %1891 = or i32 %1890, %1889
  %1892 = and i32 %1853, %1828
  %1893 = and i32 %1869, %1853
  %1894 = udiv i32 %1842, 16384
  %1895 = mul i32 %1842, 262144
  %1896 = or i32 %1894, %1895
  %1897 = udiv i32 %1842, 256
  %1898 = mul i32 %1842, 16777216
  %1899 = or i32 %1897, %1898
  %1900 = add i32 %46, 1804603682
  %1901 = mul i32 %1900, 4
  %1902 = udiv i32 %1900, 1073741824
  %1903 = or i32 %1902, %1901
  %1904 = mul i32 %1900, 1024
  %1905 = udiv i32 %1900, 4194304
  %1906 = or i32 %1905, %1904
  %1907 = add i32 %1891, %1842
  %1908 = add i32 %1907, %1888
  %1909 = add i32 %1908, %1896
  %1910 = add i32 %1909, %1899
  %1911 = add i32 %1910, %1892
  %1912 = add i32 %1911, %1869
  %1913 = add i32 %1912, %1885
  %1914 = udiv i32 %1900, 16384
  %1915 = mul i32 %1900, 262144
  %1916 = or i32 %1914, %1915
  %1917 = udiv i32 %1900, 256
  %1918 = mul i32 %1900, 16777216
  %1919 = or i32 %1917, %1918
  %1920 = add i32 %43, -1502002290
  %1921 = mul i32 %1920, 4
  %1922 = udiv i32 %1920, 1073741824
  %1923 = or i32 %1922, %1921
  %1924 = add i32 %1906, %1900
  %1925 = add i32 %1924, %1903
  %1926 = add i32 %1925, %1916
  %1927 = add i32 %1926, %1919
  %1928 = add i32 %1927, %1893
  %1929 = add i32 %1928, %1885
  %1930 = add i32 %1929, %1913
  %1931 = mul i32 %1920, 1024
  %1932 = udiv i32 %1920, 4194304
  %1933 = or i32 %1932, %1931
  %1934 = udiv i32 %1920, 16384
  %1935 = mul i32 %1920, 262144
  %1936 = or i32 %1934, %1935
  %1937 = udiv i32 %1920, 256
  %1938 = mul i32 %1920, 16777216
  %1939 = or i32 %1937, %1938
  %1940 = and i32 %1885, %1869
  %1941 = and i32 %1913, %1885
  %1942 = and i32 %1930, %1913
  %1943 = add i32 %1933, %1920
  %1944 = add i32 %1943, %1923
  %1945 = add i32 %1944, %1936
  %1946 = add i32 %1945, %1939
  %1947 = add i32 %1946, %1913
  %1948 = add i32 %1947, %1940
  %1949 = add i32 %1948, %1930
  %1950 = add i32 %37, -165796510
  %1951 = mul i32 %1950, 1024
  %1952 = udiv i32 %1950, 4194304
  %1953 = or i32 %1952, %1951
  %1954 = mul i32 %1950, 4
  %1955 = udiv i32 %1950, 1073741824
  %1956 = or i32 %1955, %1954
  %1957 = udiv i32 %1950, 16384
  %1958 = mul i32 %1950, 262144
  %1959 = or i32 %1957, %1958
  %1960 = udiv i32 %1950, 256
  %1961 = mul i32 %1950, 16777216
  %1962 = or i32 %1960, %1961
  %1963 = add i32 %7, 643717713
  %1964 = add i32 %1953, %1950
  %1965 = add i32 %1964, %1956
  %1966 = add i32 %1965, %1959
  %1967 = add i32 %1966, %1962
  %1968 = add i32 %1967, %1941
  %1969 = add i32 %1968, %1930
  %1970 = add i32 %1969, %1949
  %1971 = mul i32 %1963, 1024
  %1972 = udiv i32 %1963, 4194304
  %1973 = or i32 %1972, %1971
  %1974 = mul i32 %1963, 4
  %1975 = udiv i32 %1963, 1073741824
  %1976 = or i32 %1975, %1974
  %1977 = udiv i32 %1963, 16384
  %1978 = mul i32 %1963, 262144
  %1979 = or i32 %1977, %1978
  %1980 = udiv i32 %1963, 256
  %1981 = mul i32 %1963, 16777216
  %1982 = or i32 %1980, %1981
  %1983 = add i32 %49, -701558691
  %1984 = add i32 %1973, %1963
  %1985 = add i32 %1984, %1976
  %1986 = add i32 %1985, %1979
  %1987 = add i32 %1986, %1982
  %1988 = add i32 %1987, %1942
  %1989 = add i32 %1988, %1949
  %1990 = add i32 %1989, %1970
  %1991 = mul i32 %1983, 1024
  %1992 = udiv i32 %1983, 4194304
  %1993 = or i32 %1992, %1991
  %1994 = mul i32 %1983, 4
  %1995 = udiv i32 %1983, 1073741824
  %1996 = or i32 %1995, %1994
  %1997 = udiv i32 %1983, 16384
  %1998 = mul i32 %1983, 262144
  %1999 = or i32 %1997, %1998
  %2000 = and i32 %1949, %1930
  %2001 = and i32 %1970, %1949
  %2002 = udiv i32 %1983, 256
  %2003 = mul i32 %1983, 16777216
  %2004 = or i32 %2002, %2003
  %2005 = and i32 %1990, %1970
  %2006 = add i32 %1993, %1983
  %2007 = add i32 %2006, %1996
  %2008 = add i32 %2007, %1999
  %2009 = add i32 %2008, %2004
  %2010 = add i32 %2009, %1970
  %2011 = add i32 %2010, %2000
  %2012 = add i32 %2011, %1990
  %2013 = add i32 %52, -660478335
  %2014 = mul i32 %2013, 1024
  %2015 = udiv i32 %2013, 4194304
  %2016 = or i32 %2015, %2014
  %2017 = mul i32 %2013, 4
  %2018 = udiv i32 %2013, 1073741824
  %2019 = or i32 %2018, %2017
  %2020 = udiv i32 %2013, 16384
  %2021 = mul i32 %2013, 262144
  %2022 = or i32 %2020, %2021
  %2023 = udiv i32 %2013, 256
  %2024 = mul i32 %2013, 16777216
  %2025 = or i32 %2023, %2024
  %2026 = add i32 %58, 568446438
  %2027 = mul i32 %2026, 1024
  %2028 = udiv i32 %2026, 4194304
  %2029 = or i32 %2028, %2027
  %2030 = mul i32 %2026, 4
  %2031 = udiv i32 %2026, 1073741824
  %2032 = or i32 %2031, %2030
  %2033 = add i32 %2016, %2013
  %2034 = add i32 %2033, %2019
  %2035 = add i32 %2034, %2022
  %2036 = add i32 %2035, %2025
  %2037 = add i32 %2036, %2001
  %2038 = add i32 %2037, %1990
  %2039 = add i32 %2038, %2012
  %2040 = udiv i32 %2026, 16384
  %2041 = mul i32 %2026, 262144
  %2042 = or i32 %2040, %2041
  %2043 = udiv i32 %2026, 256
  %2044 = mul i32 %2026, 16777216
  %2045 = or i32 %2043, %2044
  %2046 = add i32 %55, -187363961
  %2047 = and i32 %2012, %1990
  %2048 = and i32 %2039, %2012
  %2049 = add i32 %2029, %2026
  %2050 = add i32 %2049, %2032
  %2051 = add i32 %2050, %2042
  %2052 = add i32 %2051, %2045
  %2053 = add i32 %2052, %2005
  %2054 = add i32 %2053, %2012
  %2055 = add i32 %2054, %2039
  %2056 = mul i32 %2046, 1024
  %2057 = udiv i32 %2046, 4194304
  %2058 = or i32 %2057, %2056
  %2059 = mul i32 %2046, 4
  %2060 = udiv i32 %2046, 1073741824
  %2061 = or i32 %2060, %2059
  %2062 = udiv i32 %2046, 16384
  %2063 = mul i32 %2046, 262144
  %2064 = or i32 %2062, %2063
  %2065 = udiv i32 %2046, 256
  %2066 = mul i32 %2046, 16777216
  %2067 = or i32 %2065, %2066
  %2068 = add i32 %2058, %2046
  %2069 = add i32 %2068, %2061
  %2070 = add i32 %2069, %2064
  %2071 = add i32 %2070, %2067
  %2072 = add i32 %2071, %2039
  %2073 = add i32 %2072, %2047
  %2074 = add i32 %2073, %2055
  %2075 = add i32 %61, -1444681467
  %2076 = mul i32 %2075, 1024
  %2077 = udiv i32 %2075, 4194304
  %2078 = or i32 %2077, %2076
  %2079 = mul i32 %2075, 4
  %2080 = udiv i32 %2075, 1073741824
  %2081 = or i32 %2080, %2079
  %2082 = udiv i32 %2075, 16384
  %2083 = mul i32 %2075, 262144
  %2084 = or i32 %2082, %2083
  %2085 = udiv i32 %2075, 256
  %2086 = mul i32 %2075, 16777216
  %2087 = or i32 %2085, %2086
  %2088 = add i32 %64, 1735328473
  %2089 = mul i32 %2088, 1024
  %2090 = udiv i32 %2088, 4194304
  %2091 = or i32 %2090, %2089
  %2092 = mul i32 %2088, 4
  %2093 = udiv i32 %2088, 1073741824
  %2094 = or i32 %2093, %2092
  %2095 = add i32 %2078, %2075
  %2096 = add i32 %2095, %2081
  %2097 = add i32 %2096, %2084
  %2098 = add i32 %2097, %2087
  %2099 = add i32 %2098, %2048
  %2100 = add i32 %2099, %2055
  %2101 = add i32 %2100, %2074
  %2102 = udiv i32 %2088, 16384
  %2103 = mul i32 %2088, 262144
  %2104 = or i32 %2102, %2103
  %2105 = and i32 %2055, %2039
  %2106 = and i32 %2074, %2055
  %2107 = udiv i32 %2088, 256
  %2108 = mul i32 %2088, 16777216
  %2109 = or i32 %2107, %2108
  %2110 = and i32 %2101, %2074
  %2111 = sub i32 %70, ptrtoint (i32* @global_var_5c6be to i32)
  %2112 = add i32 %2091, %2088
  %2113 = add i32 %2112, %2094
  %2114 = add i32 %2113, %2104
  %2115 = add i32 %2114, %2109
  %2116 = add i32 %2115, %2074
  %2117 = add i32 %2116, %2105
  %2118 = add i32 %2117, %2101
  %2119 = mul i32 %2111, 1024
  %2120 = udiv i32 %2111, 4194304
  %2121 = or i32 %2120, %2119
  %2122 = mul i32 %2111, 4
  %2123 = udiv i32 %2111, 1073741824
  %2124 = or i32 %2123, %2122
  %2125 = udiv i32 %2111, 16384
  %2126 = mul i32 %2111, 262144
  %2127 = or i32 %2125, %2126
  %2128 = udiv i32 %2111, 256
  %2129 = mul i32 %2111, 16777216
  %2130 = or i32 %2128, %2129
  %2131 = add i32 %2121, %2111
  %2132 = add i32 %2131, %2124
  %2133 = add i32 %2132, %2127
  %2134 = add i32 %2133, %2130
  %2135 = add i32 %2134, %2101
  %2136 = add i32 %2135, %2106
  %2137 = add i32 %2136, %2118
  %2138 = add i32 %67, 1839030562
  %2139 = mul i32 %2138, 1024
  %2140 = udiv i32 %2138, 4194304
  %2141 = or i32 %2140, %2139
  %2142 = mul i32 %2138, 4
  %2143 = udiv i32 %2138, 1073741824
  %2144 = or i32 %2143, %2142
  %2145 = udiv i32 %2138, 16384
  %2146 = mul i32 %2138, 262144
  %2147 = or i32 %2145, %2146
  %2148 = udiv i32 %2138, 256
  %2149 = mul i32 %2138, 16777216
  %2150 = or i32 %2148, %2149
  %2151 = add i32 %2141, %2138
  %2152 = add i32 %2151, %2144
  %2153 = add i32 %2152, %2147
  %2154 = add i32 %2153, %2150
  %2155 = add i32 %2154, %2110
  %2156 = add i32 %2155, %2118
  %2157 = add i32 %2156, %2137
  %2158 = add i32 %73, -1530992060
  %2159 = and i32 %2118, %2101
  %2160 = and i32 %2137, %2118
  %2161 = mul i32 %2158, 1024
  %2162 = udiv i32 %2158, 4194304
  %2163 = or i32 %2162, %2161
  %2164 = mul i32 %2158, 4
  %2165 = udiv i32 %2158, 1073741824
  %2166 = or i32 %2165, %2164
  %2167 = udiv i32 %2158, 16384
  %2168 = mul i32 %2158, 262144
  %2169 = or i32 %2167, %2168
  %2170 = udiv i32 %2158, 256
  %2171 = mul i32 %2158, 16777216
  %2172 = or i32 %2170, %2171
  %2173 = add i32 %79, -155497632
  %2174 = add i32 %2163, %2158
  %2175 = add i32 %2174, %2166
  %2176 = add i32 %2175, %2169
  %2177 = add i32 %2176, %2172
  %2178 = add i32 %2177, %2137
  %2179 = add i32 %2178, %2159
  %2180 = add i32 %2179, %2157
  %2181 = mul i32 %2173, 1024
  %2182 = udiv i32 %2173, 4194304
  %2183 = or i32 %2182, %2181
  %2184 = mul i32 %2173, 4
  %2185 = udiv i32 %2173, 1073741824
  %2186 = or i32 %2185, %2184
  %2187 = udiv i32 %2173, 16384
  %2188 = mul i32 %2173, 262144
  %2189 = or i32 %2187, %2188
  %2190 = udiv i32 %2173, 256
  %2191 = mul i32 %2173, 16777216
  %2192 = or i32 %2190, %2191
  %2193 = add i32 %2183, %2173
  %2194 = add i32 %2193, %2186
  %2195 = add i32 %2194, %2189
  %2196 = add i32 %2195, %2192
  %2197 = add i32 %2196, %2157
  %2198 = add i32 %2197, %2160
  %2199 = add i32 %2198, %2180
  %2200 = add i32 %76, 681279174
  %2201 = mul i32 %2200, 1024
  %2202 = udiv i32 %2200, 4194304
  %2203 = or i32 %2202, %2201
  %2204 = mul i32 %2200, 4
  %2205 = udiv i32 %2200, 1073741824
  %2206 = or i32 %2205, %2204
  %2207 = udiv i32 %2200, 16384
  %2208 = mul i32 %2200, 262144
  %2209 = or i32 %2207, %2208
  %2210 = udiv i32 %2200, 256
  %2211 = mul i32 %2200, 16777216
  %2212 = or i32 %2210, %2211
  %2213 = and i32 %2157, %2137
  %2214 = and i32 %2180, %2157
  %2215 = add i32 %82, -722521979
  %2216 = and i32 %2199, %2180
  %2217 = mul i32 %2215, 1024
  %2218 = udiv i32 %2215, 4194304
  %2219 = or i32 %2218, %2217
  %2220 = mul i32 %2215, 4
  %2221 = udiv i32 %2215, 1073741824
  %2222 = or i32 %2221, %2220
  %2223 = add i32 %2203, %2200
  %2224 = add i32 %2223, %2206
  %2225 = add i32 %2224, %2209
  %2226 = add i32 %2225, %2212
  %2227 = add i32 %2226, %2213
  %2228 = add i32 %2227, %2180
  %2229 = add i32 %2228, %2199
  %2230 = udiv i32 %2215, 16384
  %2231 = mul i32 %2215, 262144
  %2232 = or i32 %2230, %2231
  %2233 = udiv i32 %2215, 256
  %2234 = mul i32 %2215, 16777216
  %2235 = or i32 %2233, %2234
  %2236 = add i32 %85, -640364487
  %2237 = add i32 %2219, %2215
  %2238 = add i32 %2237, %2222
  %2239 = add i32 %2238, %2232
  %2240 = add i32 %2239, %2235
  %2241 = add i32 %2240, %2199
  %2242 = add i32 %2241, %2214
  %2243 = add i32 %2242, %2229
  %2244 = mul i32 %2236, 1024
  %2245 = udiv i32 %2236, 4194304
  %2246 = or i32 %2245, %2244
  %2247 = mul i32 %2236, 4
  %2248 = udiv i32 %2236, 1073741824
  %2249 = or i32 %2248, %2247
  %2250 = udiv i32 %2236, 16384
  %2251 = mul i32 %2236, 262144
  %2252 = or i32 %2250, %2251
  %2253 = udiv i32 %2236, 256
  %2254 = mul i32 %2236, 16777216
  %2255 = or i32 %2253, %2254
  %2256 = add i32 %91, 530742520
  %2257 = and i32 %2229, %2199
  %2258 = and i32 %2243, %2229
  %2259 = add i32 %2246, %2236
  %2260 = add i32 %2259, %2249
  %2261 = add i32 %2260, %2252
  %2262 = add i32 %2261, %2255
  %2263 = add i32 %2262, %2229
  %2264 = add i32 %2263, %2216
  %2265 = add i32 %2264, %2243
  %2266 = mul i32 %2256, 1024
  %2267 = udiv i32 %2256, 4194304
  %2268 = or i32 %2267, %2266
  %2269 = mul i32 %2256, 4
  %2270 = udiv i32 %2256, 1073741824
  %2271 = or i32 %2270, %2269
  %2272 = udiv i32 %2256, 16384
  %2273 = mul i32 %2256, 262144
  %2274 = or i32 %2272, %2273
  %2275 = udiv i32 %2256, 256
  %2276 = mul i32 %2256, 16777216
  %2277 = or i32 %2275, %2276
  %2278 = add i32 %88, -198630844
  %2279 = add i32 %2268, %2256
  %2280 = add i32 %2279, %2271
  %2281 = add i32 %2280, %2274
  %2282 = add i32 %2281, %2277
  %2283 = add i32 %2282, %2257
  %2284 = add i32 %2283, %2243
  %2285 = add i32 %2284, %2265
  %2286 = mul i32 %2278, 1024
  %2287 = udiv i32 %2278, 4194304
  %2288 = or i32 %2287, %2286
  %2289 = mul i32 %2278, 4
  %2290 = udiv i32 %2278, 1073741824
  %2291 = or i32 %2290, %2289
  %2292 = udiv i32 %2278, 16384
  %2293 = mul i32 %2278, 262144
  %2294 = or i32 %2292, %2293
  %2295 = udiv i32 %2278, 256
  %2296 = mul i32 %2278, 16777216
  %2297 = or i32 %2295, %2296
  %2298 = add i32 %94, -1416354905
  %2299 = add i32 %2288, %2278
  %2300 = add i32 %2299, %2291
  %2301 = add i32 %2300, %2294
  %2302 = add i32 %2301, %2297
  %2303 = add i32 %2302, %2265
  %2304 = add i32 %2303, %2258
  %2305 = add i32 %2304, %2285
  %2306 = mul i32 %2298, 1024
  %2307 = udiv i32 %2298, 4194304
  %2308 = or i32 %2307, %2306
  %2309 = mul i32 %2298, 4
  %2310 = udiv i32 %2298, 1073741824
  %2311 = or i32 %2310, %2309
  %2312 = udiv i32 %2298, 16384
  %2313 = mul i32 %2298, 262144
  %2314 = or i32 %2312, %2313
  %2315 = udiv i32 %2298, 256
  %2316 = mul i32 %2298, 16777216
  %2317 = or i32 %2315, %2316
  %2318 = and i32 %2265, %2243
  %2319 = and i32 %2285, %2265
  %2320 = and i32 %2305, %2285
  %2321 = add i32 %2308, %2298
  %2322 = add i32 %2321, %2311
  %2323 = add i32 %2322, %2314
  %2324 = add i32 %2323, %2317
  %2325 = add i32 %2324, %2285
  %2326 = add i32 %2325, %2318
  %2327 = add i32 %2326, %2305
  %2328 = add i32 %97, 1700485571
  %2329 = mul i32 %2328, 1024
  %2330 = udiv i32 %2328, 4194304
  %2331 = or i32 %2330, %2329
  %2332 = mul i32 %2328, 4
  %2333 = udiv i32 %2328, 1073741824
  %2334 = or i32 %2333, %2332
  %2335 = udiv i32 %2328, 16384
  %2336 = mul i32 %2328, 262144
  %2337 = or i32 %2335, %2336
  %2338 = udiv i32 %2328, 256
  %2339 = mul i32 %2328, 16777216
  %2340 = or i32 %2338, %2339
  %2341 = add i32 %100, -1051523
  %2342 = add i32 %2331, %2328
  %2343 = add i32 %2342, %2334
  %2344 = add i32 %2343, %2337
  %2345 = add i32 %2344, %2340
  %2346 = add i32 %2345, %2319
  %2347 = add i32 %2346, %2305
  %2348 = add i32 %2347, %2327
  %2349 = mul i32 %2341, 1024
  %2350 = udiv i32 %2341, 4194304
  %2351 = or i32 %2350, %2349
  %2352 = mul i32 %2341, 4
  %2353 = udiv i32 %2341, 1073741824
  %2354 = or i32 %2353, %2352
  %2355 = udiv i32 %2341, 16384
  %2356 = mul i32 %2341, 262144
  %2357 = or i32 %2355, %2356
  %2358 = udiv i32 %2341, 256
  %2359 = mul i32 %2341, 16777216
  %2360 = or i32 %2358, %2359
  %2361 = add i32 %2351, %2341
  %2362 = add i32 %2361, %2354
  %2363 = add i32 %2362, %2357
  %2364 = add i32 %2363, %2360
  %2365 = add i32 %2364, %2327
  %2366 = add i32 %2365, %2320
  %2367 = add i32 %2366, %2348
  %2368 = add i32 %106, 1873313359
  %2369 = and i32 %2327, %2305
  %2370 = and i32 %2348, %2327
  %2371 = mul i32 %2368, 1024
  %2372 = udiv i32 %2368, 4194304
  %2373 = or i32 %2372, %2371
  %2374 = mul i32 %2368, 4
  %2375 = udiv i32 %2368, 1073741824
  %2376 = or i32 %2375, %2374
  %2377 = udiv i32 %2368, 16384
  %2378 = mul i32 %2368, 262144
  %2379 = or i32 %2377, %2378
  %2380 = udiv i32 %2368, 256
  %2381 = mul i32 %2368, 16777216
  %2382 = or i32 %2380, %2381
  %2383 = add i32 %2373, %2368
  %2384 = add i32 %2383, %2376
  %2385 = add i32 %2384, %2379
  %2386 = add i32 %2385, %2382
  %2387 = add i32 %2386, %2348
  %2388 = add i32 %2387, %2369
  %2389 = add i32 %2388, %2367
  %2390 = add i32 %103, -1560198380
  %2391 = mul i32 %2390, 1024
  %2392 = udiv i32 %2390, 4194304
  %2393 = or i32 %2392, %2391
  %2394 = mul i32 %2390, 4
  %2395 = udiv i32 %2390, 1073741824
  %2396 = or i32 %2395, %2394
  %2397 = udiv i32 %2390, 16384
  %2398 = mul i32 %2390, 262144
  %2399 = or i32 %2397, %2398
  %2400 = udiv i32 %2390, 256
  %2401 = mul i32 %2390, 16777216
  %2402 = or i32 %2400, %2401
  %2403 = add i32 %109, -145523070
  %2404 = add i32 %2393, %2390
  %2405 = add i32 %2404, %2396
  %2406 = add i32 %2405, %2399
  %2407 = add i32 %2406, %2402
  %2408 = add i32 %2407, %2370
  %2409 = add i32 %2408, %2367
  %2410 = add i32 %2409, %2389
  %2411 = mul i32 %2403, 1024
  %2412 = udiv i32 %2403, 4194304
  %2413 = or i32 %2412, %2411
  %2414 = mul i32 %2403, 4
  %2415 = udiv i32 %2403, 1073741824
  %2416 = or i32 %2415, %2414
  %2417 = udiv i32 %2403, 16384
  %2418 = mul i32 %2403, 262144
  %2419 = or i32 %2417, %2418
  %2420 = and i32 %2367, %2348
  %2421 = and i32 %2389, %2367
  %2422 = udiv i32 %2403, 256
  %2423 = mul i32 %2403, 16777216
  %2424 = or i32 %2422, %2423
  %2425 = add i32 %112, 718787259
  %2426 = mul i32 %2425, 1024
  %2427 = udiv i32 %2425, 4194304
  %2428 = or i32 %2427, %2426
  %2429 = mul i32 %2425, 4
  %2430 = udiv i32 %2425, 1073741824
  %2431 = or i32 %2430, %2429
  %2432 = udiv i32 %2425, 16384
  %2433 = mul i32 %2425, 262144
  %2434 = or i32 %2432, %2433
  %2435 = udiv i32 %2425, 256
  %2436 = mul i32 %2425, 16777216
  %2437 = or i32 %2435, %2436
  %factor = mul i32 %2410, 2
  %2438 = add i32 %2425, %2403
  %2439 = add i32 %2438, %2413
  %2440 = add i32 %2439, %2416
  %2441 = add i32 %2440, %2419
  %2442 = add i32 %2441, %2424
  %2443 = add i32 %2442, %2428
  %2444 = add i32 %2443, %2431
  %2445 = add i32 %2444, %2434
  %2446 = add i32 %2445, %2437
  %2447 = add i32 %2446, %2389
  %2448 = add i32 %2447, %2420
  %2449 = add i32 %2448, %2421
  %2450 = add i32 %2449, %factor
  store i32 %2450, i32* %storemerge.in.reg2mem
  br label %dec_label_pc_41a5

; uselistorder directives
  uselistorder i32 %2425, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2403, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2390, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2389, { 1, 0, 2 }
  uselistorder i32 %2368, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2348, { 1, 3, 2, 0 }
  uselistorder i32 %2341, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2328, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2305, { 0, 2, 3, 1 }
  uselistorder i32 %2298, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2285, { 3, 1, 2, 0 }
  uselistorder i32 %2278, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2256, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2243, { 0, 3, 2, 1 }
  uselistorder i32 %2236, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2229, { 3, 1, 2, 0 }
  uselistorder i32 %2215, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2200, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2199, { 0, 2, 3, 1 }
  uselistorder i32 %2180, { 3, 0, 1, 2 }
  uselistorder i32 %2173, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2158, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2157, { 1, 2, 3, 0 }
  uselistorder i32 %2138, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2137, { 0, 2, 1, 3 }
  uselistorder i32 %2118, { 0, 1, 3, 2 }
  uselistorder i32 %2111, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2101, { 1, 3, 0, 2 }
  uselistorder i32 %2088, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2075, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2074, { 2, 0, 1, 3 }
  uselistorder i32 %2055, { 0, 1, 3, 2 }
  uselistorder i32 %2046, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2039, { 1, 3, 0, 2 }
  uselistorder i32 %2026, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %2013, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1990, { 2, 0, 1, 3 }
  uselistorder i32 %1983, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1970, { 3, 0, 1, 2 }
  uselistorder i32 %1963, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1950, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1930, { 1, 3, 0, 2 }
  uselistorder i32 %1920, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1913, { 0, 2, 3, 1 }
  uselistorder i32 %1900, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1885, { 1, 2, 0, 3 }
  uselistorder i32 %1869, { 1, 3, 2, 0 }
  uselistorder i32 %1853, { 2, 3, 0, 1 }
  uselistorder i32 %1842, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1838, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1835, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1828, { 2, 0, 1, 3 }
  uselistorder i32 %1806, { 0, 2, 3, 1 }
  uselistorder i32 %1784, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1781, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1780, { 8, 0, 4, 1, 5, 6, 2, 7, 3 }
  uselistorder i32 %1756, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1735, { 1, 0 }
  uselistorder i32 %1704, { 5, 0, 1, 3, 4, 2 }
  uselistorder i32 %1683, { 1, 0 }
  uselistorder i32 %1652, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1631, { 1, 0 }
  uselistorder i32 %1600, { 0, 3, 1, 4, 2, 5 }
  uselistorder i32 %1579, { 1, 0 }
  uselistorder i32 %1548, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1527, { 1, 0 }
  uselistorder i32 %1496, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1476, { 1, 0 }
  uselistorder i32 %1464, { 0, 1, 3, 2 }
  uselistorder i32 %1444, { 0, 1, 3, 5, 2, 4 }
  uselistorder i32 %1424, { 1, 0 }
  uselistorder i32 %1412, { 0, 1, 3, 2 }
  uselistorder i32 %1392, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1375, { 1, 0 }
  uselistorder i32 %1360, { 0, 3, 1, 2 }
  uselistorder i32 %1340, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1319, { 1, 0 }
  uselistorder i32 %1308, { 0, 1, 3, 2 }
  uselistorder i32 %1288, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1271, { 1, 0 }
  uselistorder i32 %1256, { 0, 3, 1, 2 }
  uselistorder i32 %1236, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1215, { 1, 0 }
  uselistorder i32 %1204, { 0, 1, 3, 2 }
  uselistorder i32 %1184, { 0, 3, 1, 4, 2, 5 }
  uselistorder i32 %1163, { 1, 0 }
  uselistorder i32 %1132, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1111, { 1, 0 }
  uselistorder i32 %1080, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %1059, { 1, 0 }
  uselistorder i32 %1028, { 0, 1, 3, 5, 2, 4 }
  uselistorder i32 %1007, { 1, 0 }
  uselistorder i32 %996, { 0, 1, 3, 2 }
  uselistorder i32 %976, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %955, { 1, 0 }
  uselistorder i32 %924, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %903, { 1, 0 }
  uselistorder i32 %892, { 0, 1, 3, 2 }
  uselistorder i32 %872, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %851, { 1, 0 }
  uselistorder i32 %820, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %799, { 1, 0 }
  uselistorder i32 %768, { 0, 3, 1, 4, 2, 5 }
  uselistorder i32 %747, { 1, 0 }
  uselistorder i32 %716, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %695, { 1, 0 }
  uselistorder i32 %664, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %643, { 1, 0 }
  uselistorder i32 %612, { 0, 1, 3, 5, 2, 4 }
  uselistorder i32 %591, { 1, 0 }
  uselistorder i32 %560, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %539, { 1, 0 }
  uselistorder i32 %508, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %487, { 1, 0 }
  uselistorder i32 %476, { 0, 1, 3, 2 }
  uselistorder i32 %456, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %435, { 1, 0 }
  uselistorder i32 %404, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %392, { 1, 0 }
  uselistorder i32 %352, { 0, 3, 1, 4, 2, 5 }
  uselistorder i32 %331, { 1, 0 }
  uselistorder i32 %300, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %285, { 1, 0 }
  uselistorder i32 %268, { 0, 3, 1, 2 }
  uselistorder i32 %249, { 0, 1, 3, 4, 2, 5 }
  uselistorder i32 %228, { 1, 0 }
  uselistorder i32 %217, { 0, 1, 3, 2 }
  uselistorder i32 %197, { 0, 1, 3, 5, 2, 4 }
  uselistorder i32 %179, { 1, 0 }
  uselistorder i32 %146, { 0, 1, 3, 2, 4, 5 }
  uselistorder i32 %129, { 1, 0 }
  uselistorder i64 %118, { 0, 3, 1, 2 }
  uselistorder i32 %115, { 1, 0 }
  uselistorder i32 %112, { 1, 0 }
  uselistorder i32 %109, { 1, 0 }
  uselistorder i32 %106, { 1, 0 }
  uselistorder i32 %103, { 1, 0 }
  uselistorder i32 %100, { 1, 0 }
  uselistorder i32 %97, { 1, 0 }
  uselistorder i32 %94, { 1, 0 }
  uselistorder i32 %91, { 1, 0 }
  uselistorder i32 %88, { 1, 0 }
  uselistorder i32 %85, { 1, 0 }
  uselistorder i32 %82, { 1, 0 }
  uselistorder i32 %79, { 1, 0 }
  uselistorder i32 %76, { 1, 0 }
  uselistorder i32 %73, { 1, 0 }
  uselistorder i32 %70, { 1, 0 }
  uselistorder i32 %67, { 1, 0 }
  uselistorder i32 %64, { 1, 0 }
  uselistorder i32 %61, { 1, 0 }
  uselistorder i32 %58, { 1, 0 }
  uselistorder i32 %55, { 1, 0 }
  uselistorder i32 %52, { 1, 0 }
  uselistorder i32 %49, { 1, 0 }
  uselistorder i32 %46, { 1, 0 }
  uselistorder i32 %43, { 1, 0 }
  uselistorder i32 %40, { 1, 0 }
  uselistorder i32 %37, { 1, 0 }
  uselistorder i32 %34, { 1, 2, 3, 0, 5, 4, 6 }
  uselistorder i32 %33, { 1, 0 }
  uselistorder i32 %30, { 1, 0 }
  uselistorder i32 %27, { 1, 0, 2, 3, 4 }
  uselistorder i32 %25, { 1, 0 }
  uselistorder i32 %22, { 1, 0 }
  uselistorder i32 %17, { 1, 0 }
  uselistorder i32 %7, { 1, 0 }
  uselistorder i64 %4, { 9, 17, 24, 23, 3, 22, 21, 11, 14, 20, 19, 18, 0, 5, 1, 8, 12, 15, 2, 4, 6, 7, 30, 10, 29, 13, 28, 27, 26, 25, 16 }
  uselistorder i64 %3, { 2, 1, 0 }
  uselistorder i32* %storemerge.in.reg2mem, { 2, 0, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder void (i128, i128)* @__asm_movups, { 1, 0 }
  uselistorder i128 (i128)* @__asm_movdqa, { 4, 0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14 }
  uselistorder i32 65536, { 0, 94, 1, 95, 2, 96, 3, 97, 4, 98, 5, 99, 6, 100, 7, 101, 8, 102, 9, 103, 10, 104, 11, 105, 12, 106, 13, 107, 14, 108, 15, 109, 16, 110, 17, 111, 18, 112, 19, 113, 20, 114, 21, 115, 22, 116, 23, 117, 24, 118, 25, 119, 26, 120, 27, 121, 28, 122, 29, 123, 30, 124, 31, 32, 33, 125, 34, 126, 35, 127, 36, 128, 37, 129, 38, 130, 39, 131, 40, 132, 41, 133, 42, 134, 43, 135, 44, 136, 45, 137, 46, 138, 47, 139, 48, 140, 49, 141, 50, 142, 51, 143, 52, 144, 53, 145, 54, 146, 55, 147, 56, 148, 57, 149, 58, 150, 59, 151, 60, 152, 61, 153, 62, 154, 63, 155, 64, 156, 65, 66, 157, 67, 158, 68, 159, 69, 160, 70, 161, 71, 162, 72, 163, 73, 164, 74, 165, 75, 166, 76, 167, 77, 168, 78, 169, 79, 170, 80, 171, 81, 172, 82, 173, 83, 174, 84, 175, 85, 176, 86, 177, 87, 178, 88, 179, 89, 180, 90, 181, 91, 182, 92, 183, 184, 185, 186, 93, 187 }
  uselistorder i32 256, { 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 0, 190, 191, 128, 192, 129, 1, 193, 194, 130, 195, 131, 2, 196, 197, 132, 198, 133, 3, 199, 200, 134, 201, 135, 4, 202, 203, 136, 204, 137, 5, 205, 138, 206, 207, 139, 6, 208, 140, 209, 210, 141, 7, 211, 212, 142, 213, 143, 8, 214, 215, 144, 216, 145, 9, 217, 218, 146, 219, 147, 10, 220, 221, 148, 222, 149, 11, 223, 224, 150, 225, 151, 12, 226, 227, 152, 228, 153, 13, 229, 230, 154, 231, 155, 14, 232, 233, 156, 234, 157, 15, 235, 236, 158, 237, 159, 16, 238, 239, 160, 240, 161, 17, 241, 242, 162, 243, 163, 18, 244, 245, 164, 246, 165, 19, 247, 248, 166, 249, 167, 20, 250, 251, 168, 252, 169, 21, 253, 254, 170, 255, 171, 22, 256, 257, 172, 258, 173, 23, 259, 260, 174, 261, 175, 24, 262, 263, 176, 264, 177, 25, 265, 266, 178, 267, 179, 268, 26, 269, 180, 270, 181, 27, 271, 272, 182, 273, 183, 28, 274, 275, 276, 184, 185, 29, 277, 278, 186, 279, 187, 30, 280, 281, 188, 282, 189, 31, 32, 33, 315, 316, 283, 317, 34, 318, 319, 284, 320, 35, 321, 322, 285, 323, 36, 324, 325, 286, 326, 37, 327, 328, 287, 329, 38, 330, 331, 288, 332, 39, 333, 334, 289, 335, 40, 336, 337, 290, 338, 41, 339, 340, 291, 341, 42, 342, 343, 292, 344, 43, 345, 346, 293, 347, 44, 348, 349, 294, 350, 45, 351, 352, 295, 353, 46, 354, 355, 296, 356, 47, 357, 358, 297, 359, 48, 360, 361, 298, 362, 49, 363, 364, 299, 365, 50, 366, 367, 300, 368, 51, 369, 370, 301, 371, 52, 372, 373, 302, 374, 53, 375, 376, 303, 377, 54, 378, 379, 304, 380, 55, 381, 382, 305, 383, 56, 384, 385, 306, 386, 57, 387, 388, 307, 389, 58, 390, 391, 308, 392, 59, 393, 394, 309, 395, 60, 396, 397, 310, 398, 61, 399, 400, 311, 401, 62, 402, 403, 312, 404, 63, 405, 406, 313, 407, 64, 408, 409, 314, 410, 65, 66, 441, 442, 411, 443, 67, 444, 445, 412, 446, 68, 447, 448, 413, 449, 69, 450, 451, 414, 452, 70, 453, 415, 454, 455, 71, 456, 457, 416, 458, 72, 459, 460, 417, 461, 73, 462, 463, 418, 464, 74, 465, 419, 466, 467, 75, 468, 420, 469, 470, 76, 471, 472, 421, 473, 77, 474, 475, 422, 476, 78, 477, 478, 423, 479, 79, 480, 481, 424, 482, 80, 483, 484, 425, 485, 81, 486, 487, 426, 488, 82, 489, 490, 427, 491, 83, 492, 493, 428, 494, 84, 495, 496, 429, 497, 85, 498, 499, 430, 500, 86, 501, 502, 431, 503, 87, 504, 432, 505, 506, 88, 507, 508, 433, 509, 89, 510, 434, 511, 512, 90, 513, 514, 435, 515, 91, 516, 517, 436, 518, 92, 519, 520, 437, 521, 522, 523, 438, 524, 525, 526, 439, 527, 528, 529, 440, 530, 93, 532, 533, 531, 534, 94 }
  uselistorder i64 65536, { 10, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11 }
  uselistorder i32 16777216, { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 158, 34, 35, 159, 36, 37, 160, 38, 39, 161, 40, 41, 162, 42, 43, 163, 44, 45, 164, 46, 47, 165, 48, 49, 166, 50, 51, 167, 52, 53, 168, 54, 55, 169, 56, 57, 170, 58, 59, 171, 60, 61, 172, 62, 63, 173, 64, 65, 174, 66, 67, 175, 68, 69, 176, 70, 71, 177, 72, 73, 178, 74, 75, 179, 76, 77, 180, 78, 79, 181, 80, 81, 182, 82, 83, 183, 84, 85, 184, 86, 87, 185, 88, 89, 186, 90, 91, 187, 92, 93, 188, 94, 95, 96, 97, 189, 98, 190, 99, 191, 100, 192, 101, 193, 102, 194, 103, 195, 104, 196, 105, 197, 106, 198, 107, 199, 108, 200, 109, 201, 110, 202, 111, 203, 112, 204, 113, 205, 114, 206, 115, 207, 116, 208, 117, 209, 118, 210, 119, 211, 120, 212, 121, 213, 122, 214, 123, 215, 124, 216, 125, 217, 126, 218, 127, 219, 128, 220, 129, 130, 221, 131, 222, 132, 223, 133, 224, 134, 225, 135, 226, 136, 227, 137, 228, 138, 229, 139, 230, 140, 231, 141, 232, 142, 233, 143, 234, 144, 235, 145, 236, 146, 237, 147, 238, 148, 239, 149, 240, 150, 241, 151, 242, 152, 243, 153, 244, 154, 245, 155, 246, 156, 247, 248, 249, 250, 157, 251 }
  uselistorder i64 256, { 12, 13, 14, 11, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 16, 17, 15, 18, 10 }
  uselistorder i64 16777216, { 10, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11 }
  uselistorder i32 0, { 5, 4, 6, 7, 8, 9, 0, 1, 2, 3 }
  uselistorder i32* @global_var_87240, { 5, 4, 3, 2, 1, 0 }
  uselistorder i64 124, { 2, 0, 1, 3, 4 }
  uselistorder i64 120, { 2, 0, 1, 3, 4 }
  uselistorder i64 112, { 2, 0, 1, 3, 4 }
  uselistorder i64 116, { 2, 0, 1, 3, 4 }
  uselistorder i64 108, { 2, 0, 1, 3, 4 }
  uselistorder i64 104, { 2, 0, 1, 3, 4 }
  uselistorder i64 100, { 2, 0, 1, 3, 4 }
  uselistorder i64 92, { 2, 0, 1, 3, 4 }
  uselistorder i64 96, { 2, 0, 1, 3, 4 }
  uselistorder i64 88, { 2, 0, 1, 3, 4 }
  uselistorder i64 84, { 2, 0, 1, 3, 4 }
  uselistorder i64 76, { 2, 0, 1, 3, 4 }
  uselistorder i64 80, { 2, 0, 1, 3, 4 }
  uselistorder i64 72, { 2, 0, 1, 3, 4 }
  uselistorder i64 64, { 2, 0, 1, 3, 4 }
  uselistorder i64 68, { 2, 0, 1, 3, 4 }
  uselistorder i64 60, { 2, 0, 1, 3, 4 }
  uselistorder i64 56, { 2, 0, 1, 3, 4 }
  uselistorder i64 48, { 4, 2, 3, 5, 6, 0, 1 }
  uselistorder i64 52, { 2, 0, 1, 3, 4 }
  uselistorder i64 44, { 2, 0, 1, 3, 4 }
  uselistorder i64 40, { 4, 2, 3, 5, 6, 0, 1 }
  uselistorder i64 24, { 2, 0, 1, 3, 4 }
  uselistorder i64 28, { 2, 0, 1, 3, 4 }
  uselistorder i64 16, { 4, 2, 5, 6, 3, 0, 1 }
  uselistorder i64 32, { 4, 2, 3, 5, 6, 0, 1 }
  uselistorder i32 (i32)* @llvm.bswap.i32, { 2, 9, 10, 11, 12, 0, 3, 4, 5, 1, 6, 7, 8 }
  uselistorder i64 12, { 2, 3, 0, 1, 4, 5, 6 }
  uselistorder i64 20, { 2, 0, 1, 3, 4 }
  uselistorder i64 8, { 2, 3, 0, 1, 4, 5, 6, 7 }
  uselistorder i64 4, { 4, 5, 1, 2, 3, 6, 7, 8, 0 }
  uselistorder i64 36, { 2, 0, 1, 3, 4 }
}


declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @memcmp(i64*, i64*, i32) local_unnamed_addr

declare i32 @strtol(i8*, i8**, i32) local_unnamed_addr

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

