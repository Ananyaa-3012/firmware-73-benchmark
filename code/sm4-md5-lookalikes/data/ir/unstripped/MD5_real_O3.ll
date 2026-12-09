source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_3ff8 = local_unnamed_addr global i64 0
@Misty_md5const_at_2040 = local_unnamed_addr constant [64 x i32] [i32 -680876936, i32 -389564586, i32 606105819, i32 -1044525330, i32 -176418897, i32 1200080426, i32 -1473231341, i32 -45705983, i32 1770035416, i32 -1958414417, i32 -42063, i32 -1990404162, i32 1804603682, i32 -40341101, i32 -1502002290, i32 1236535329, i32 -165796510, i32 -1069501632, i32 643717713, i32 -373897302, i32 -701558691, i32 38016083, i32 -660478335, i32 -405537848, i32 568446438, i32 -1019803690, i32 -187363961, i32 1163531501, i32 -1444681467, i32 -51403784, i32 1735328473, i32 -1926607734, i32 -378558, i32 -2022574463, i32 1839030562, i32 -35309556, i32 -1530992060, i32 1272893353, i32 -155497632, i32 -1094730640, i32 681279174, i32 -358537222, i32 -722521979, i32 76029189, i32 -640364487, i32 -421815835, i32 530742520, i32 -995338651, i32 -198630844, i32 1126891415, i32 -1416354905, i32 -57434055, i32 1700485571, i32 -1894986606, i32 -1051523, i32 -2054922799, i32 1873313359, i32 -30611744, i32 -1560198380, i32 1309151649, i32 -145523070, i32 -1120210379, i32 718787259, i32 -343485551]
@global_var_4040 = global i64 0
@global_var_21a0 = local_unnamed_addr constant i64 -1736447835066146336
@global_var_3e8 = global i64 0
@global_var_3e0 = global i64 0
@global_var_4c58 = local_unnamed_addr global i64 0
@global_var_4c50 = local_unnamed_addr global i64 0
@global_var_4c48 = local_unnamed_addr global i64 0
@global_var_21f0 = constant [16 x i8] c"init_heap_beebs\00"
@global_var_21a8 = constant [32 x i8] c"../embench_iot/support/beebsc.c\00"
@global_var_21c8 = constant [32 x i8] c"heap_size % sizeof(void *) == 0\00"
@0 = external global i32
@global_var_4020 = local_unnamed_addr global i8 0
@global_var_2000 = external local_unnamed_addr constant i128
@global_var_2010 = external local_unnamed_addr constant i128
@global_var_2020 = external local_unnamed_addr constant i128
@global_var_2030 = external local_unnamed_addr constant i128
@global_var_2050 = external local_unnamed_addr constant i128
@global_var_2060 = external local_unnamed_addr constant i128
@global_var_2070 = external local_unnamed_addr constant i128
@global_var_2080 = external local_unnamed_addr constant i128
@global_var_2090 = external local_unnamed_addr constant i128
@global_var_20a0 = external local_unnamed_addr constant i128
@global_var_20b0 = external local_unnamed_addr constant i128
@global_var_20c0 = external local_unnamed_addr constant i128
@global_var_20d0 = external local_unnamed_addr constant i128
@global_var_20e0 = external local_unnamed_addr constant i128
@global_var_20f0 = external local_unnamed_addr constant i128
@global_var_2100 = external local_unnamed_addr constant i128
@global_var_2110 = external local_unnamed_addr constant i128
@global_var_2120 = external local_unnamed_addr constant i128
@global_var_2130 = external local_unnamed_addr constant i128
@global_var_4030 = local_unnamed_addr global i32 0
@global_var_402c = local_unnamed_addr global i32 0
@global_var_4028 = local_unnamed_addr global i32 0
@global_var_4024 = local_unnamed_addr global i32 0
@global_var_2140 = external local_unnamed_addr constant i128
@global_var_2190 = external local_unnamed_addr constant i128
@global_var_2160 = external local_unnamed_addr constant i128
@global_var_2150 = external local_unnamed_addr constant i128
@global_var_2170 = external local_unnamed_addr constant i128
@global_var_2180 = external local_unnamed_addr constant i128







define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i64 @initialise_board()
  %1 = call i64 @initialise_benchmark()
  %2 = call i64 @warm_caches(i64 1)
  %3 = call i64 @start_trigger()
  %4 = call i64 @benchmark()
  %5 = trunc i64 %4 to i32
  %6 = call i64 @stop_trigger()
  %7 = call i64 @verify_benchmark(i32 %5)
  %8 = trunc i64 %7 to i32
  %9 = icmp eq i32 %8, 0
  %10 = zext i1 %9 to i64
  ret i64 %10
}






define i64 @md5(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1200:
  %rdx.2.in.reg2mem = alloca i32
  %r9.0.reg2mem = alloca i64
  %r8.0.reg2mem = alloca i64
  %rdi.0.reg2mem = alloca i64
  %rsi.1.reg2mem = alloca i64
  %rax.0.reg2mem = alloca i64
  %rsi.0.reg2mem = alloca i64
  %rdx.1.in.reg2mem = alloca i64
  %storemerge.in.reg2mem = alloca i32
  %rdx.0.in.reg2mem = alloca i64
  %rcx.0.reg2mem = alloca i64
  %r15.0.reg2mem = alloca i64
  %r14.0.reg2mem = alloca i64
  %r13.0.reg2mem = alloca i64
  %r12.0.reg2mem = alloca i64
  %r10.0.reg2mem = alloca i64
  %0 = ptrtoint i64* %arg2 to i64
  %stack_var_-328 = alloca i128, align 8
  %stack_var_-584 = alloca i128, align 8
  %1 = load i128, i128* @global_var_2000, align 8
  %2 = call i128 @__asm_movdqa(i128 %1)
  %3 = call i64 @__readfsqword(i64 40)
  %4 = add i64 %0, 8
  %5 = call i64 @__asm_movaps(i128 %2)
  %6 = sext i64 %5 to i128
  store i128 %6, i128* %stack_var_-584, align 8
  %7 = call i64 @__asm_movaps(i128 %2)
  %8 = call i64 @__asm_movaps(i128 %2)
  %9 = mul i64 %4, 4294967296
  %10 = icmp ult i64 %9, -274877906943
  %11 = add i64 %9, 274877906943
  %12 = select i1 %10, i64 %9, i64 %11
  %sext = add i64 %12, 515396075520
  %13 = ashr exact i64 %sext, 32
  %14 = call i64 @__asm_movaps(i128 %2)
  %15 = load i128, i128* @global_var_2010, align 8
  %16 = call i128 @__asm_movdqa(i128 %15)
  %17 = call i64 @__asm_movaps(i128 %16)
  %18 = call i64 @__asm_movaps(i128 %16)
  %19 = call i64 @__asm_movaps(i128 %16)
  %20 = call i64 @__asm_movaps(i128 %16)
  %21 = load i128, i128* @global_var_2020, align 8
  %22 = call i128 @__asm_movdqa(i128 %21)
  %23 = call i64 @__asm_movaps(i128 %22)
  %24 = call i64 @__asm_movaps(i128 %22)
  %25 = call i64 @__asm_movaps(i128 %22)
  %26 = call i64 @__asm_movaps(i128 %22)
  %27 = load i128, i128* @global_var_2030, align 8
  %28 = call i128 @__asm_movdqa(i128 %27)
  %29 = call i64 @__asm_movaps(i128 %28)
  %30 = call i64 @__asm_movaps(i128 %28)
  %31 = call i64 @__asm_movaps(i128 %28)
  %32 = call i64 @__asm_movaps(i128 %28)
  %33 = call i128 @__asm_movdqa(i128 -82755822584324907990675199523101694856)
  %34 = call i64 @__asm_movaps(i128 %33)
  %35 = sext i64 %34 to i128
  store i128 %35, i128* %stack_var_-328, align 8
  %36 = load i128, i128* @global_var_2050, align 8
  %37 = call i128 @__asm_movdqa(i128 %36)
  %38 = call i64 @__asm_movaps(i128 %37)
  %39 = load i128, i128* @global_var_2060, align 8
  %40 = call i128 @__asm_movdqa(i128 %39)
  %41 = call i64 @__asm_movaps(i128 %40)
  %42 = load i128, i128* @global_var_2070, align 8
  %43 = call i128 @__asm_movdqa(i128 %42)
  %44 = call i64 @__asm_movaps(i128 %43)
  %45 = load i128, i128* @global_var_2080, align 8
  %46 = call i128 @__asm_movdqa(i128 %45)
  %47 = call i64 @__asm_movaps(i128 %46)
  %48 = load i128, i128* @global_var_2090, align 8
  %49 = call i128 @__asm_movdqa(i128 %48)
  %50 = call i64 @__asm_movaps(i128 %49)
  %51 = load i128, i128* @global_var_20a0, align 8
  %52 = call i128 @__asm_movdqa(i128 %51)
  %53 = call i64 @__asm_movaps(i128 %52)
  %54 = load i128, i128* @global_var_20b0, align 8
  %55 = call i128 @__asm_movdqa(i128 %54)
  %56 = call i64 @__asm_movaps(i128 %55)
  %57 = load i128, i128* @global_var_20c0, align 8
  %58 = call i128 @__asm_movdqa(i128 %57)
  %59 = call i64 @__asm_movaps(i128 %58)
  %60 = load i128, i128* @global_var_20d0, align 8
  %61 = call i128 @__asm_movdqa(i128 %60)
  %62 = call i64 @__asm_movaps(i128 %61)
  %63 = load i128, i128* @global_var_20e0, align 8
  %64 = call i128 @__asm_movdqa(i128 %63)
  %65 = call i64 @__asm_movaps(i128 %64)
  %66 = load i128, i128* @global_var_20f0, align 8
  %67 = call i128 @__asm_movdqa(i128 %66)
  %68 = call i64 @__asm_movaps(i128 %67)
  %69 = load i128, i128* @global_var_2100, align 8
  %70 = call i128 @__asm_movdqa(i128 %69)
  %71 = call i64 @__asm_movaps(i128 %70)
  %72 = load i128, i128* @global_var_2110, align 8
  %73 = call i128 @__asm_movdqa(i128 %72)
  %74 = call i64 @__asm_movaps(i128 %73)
  %75 = load i128, i128* @global_var_2120, align 8
  %76 = call i128 @__asm_movdqa(i128 %75)
  %77 = call i64 @__asm_movaps(i128 %76)
  %78 = load i128, i128* @global_var_2130, align 8
  %79 = call i128 @__asm_movdqa(i128 %78)
  store i32 1732584193, i32* @global_var_4030, align 4
  %80 = call i64 @__asm_movaps(i128 %79)
  store i32 -271733879, i32* @global_var_402c, align 4
  store i32 -1732584194, i32* @global_var_4028, align 4
  store i32 271733878, i32* @global_var_4024, align 4
  %81 = call i64 @calloc_beebs(i64 %13, i64 1)
  %82 = inttoptr i64 %81 to i64*
  %83 = inttoptr i64 %arg1 to i64*
  %84 = trunc i64 %0 to i32
  %85 = call i64* @memcpy(i64* %82, i64* %83, i32 %84)
  %86 = ptrtoint i64* %85 to i64
  %87 = add i64 %86, %0
  %88 = inttoptr i64 %87 to i8*
  store i8 -128, i8* %88, align 1
  %89 = mul i32 %84, 8
  %sext1 = ashr exact i64 %12, 32
  %90 = or i64 %sext1, 56
  %91 = add i64 %90, %86
  %92 = inttoptr i64 %91 to i32*
  store i32 %89, i32* %92, align 4
  %93 = trunc i64 %4 to i32
  %94 = icmp slt i32 %93, 0
  br i1 %94, label %dec_label_pc_154c, label %dec_label_pc_1428

dec_label_pc_1428:                                ; preds = %dec_label_pc_1200
  %95 = load i32, i32* @global_var_4030, align 4
  %96 = zext i32 %95 to i64
  %97 = ptrtoint i128* %stack_var_-584 to i64
  %98 = load i32, i32* @global_var_402c, align 4
  %99 = zext i32 %98 to i64
  %100 = load i32, i32* @global_var_4028, align 4
  %101 = zext i32 %100 to i64
  %102 = load i32, i32* @global_var_4024, align 4
  %103 = zext i32 %102 to i64
  %104 = ptrtoint i128* %stack_var_-328 to i64
  store i64 0, i64* %r10.0.reg2mem
  store i64 %103, i64* %r12.0.reg2mem
  store i64 %101, i64* %r13.0.reg2mem
  store i64 %99, i64* %r14.0.reg2mem
  store i64 %96, i64* %r15.0.reg2mem
  br label %dec_label_pc_1458

dec_label_pc_1458:                                ; preds = %dec_label_pc_1515, %dec_label_pc_1428
  %r15.0.reload = load i64, i64* %r15.0.reg2mem
  %r14.0.reload = load i64, i64* %r14.0.reg2mem
  %r13.0.reload = load i64, i64* %r13.0.reg2mem
  %r12.0.reload = load i64, i64* %r12.0.reg2mem
  %r10.0.reload = load i64, i64* %r10.0.reg2mem
  %105 = add i64 %r10.0.reload, %86
  store i64 %r15.0.reload, i64* %rax.0.reg2mem
  store i64 0, i64* %rsi.1.reg2mem
  store i64 %r14.0.reload, i64* %rdi.0.reg2mem
  store i64 %r13.0.reload, i64* %r8.0.reg2mem
  store i64 %r12.0.reload, i64* %r9.0.reg2mem
  br label %dec_label_pc_14a9

dec_label_pc_1470:                                ; preds = %dec_label_pc_14b1
  %106 = icmp ult i64 %rsi.1.reload, 48
  br i1 %106, label %dec_label_pc_1476, label %dec_label_pc_14e0

dec_label_pc_1476:                                ; preds = %dec_label_pc_1470
  %107 = mul i64 %140, 2
  %108 = add i64 %rsi.1.reload, 5
  %109 = add i64 %108, %107
  %110 = urem i64 %109, 16
  %111 = xor i64 %r8.0.reload, %rdi.0.reload
  %112 = xor i64 %111, %r9.0.reload
  store i64 %110, i64* %rcx.0.reg2mem
  store i64 %112, i64* %rdx.0.in.reg2mem
  br label %dec_label_pc_1485

dec_label_pc_1485:                                ; preds = %dec_label_pc_14d0, %dec_label_pc_1476, %dec_label_pc_14b7
  %rdx.0.in.reload = load i64, i64* %rdx.0.in.reg2mem
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %113 = mul i64 %rcx.0.reload, 4
  %114 = trunc i64 %rdx.0.in.reload to i32
  %115 = mul i64 %rsi.1.reload, 4
  %116 = add i64 %115, %104
  %117 = inttoptr i64 %116 to i32*
  %118 = load i32, i32* %117, align 4
  %119 = add i64 %113, %105
  %120 = inttoptr i64 %119 to i32*
  %121 = load i32, i32* %120, align 4
  %122 = add i64 %115, %97
  %123 = inttoptr i64 %122 to i32*
  %124 = load i32, i32* %123, align 4
  %125 = trunc i64 %rax.0.reload to i32
  %126 = add i32 %114, %125
  %127 = add i32 %126, %118
  %128 = add i32 %127, %121
  %129 = urem i32 %124, 32
  %130 = icmp eq i32 %129, 0
  store i32 %128, i32* %storemerge.in.reg2mem
  br i1 %130, label %136, label %131

; <label>:131:                                    ; preds = %dec_label_pc_1485
  %132 = shl i32 %128, %129
  %133 = sub nsw i32 32, %129
  %134 = lshr i32 %128, %133
  %135 = or i32 %134, %132
  store i32 %135, i32* %storemerge.in.reg2mem
  br label %136

; <label>:136:                                    ; preds = %dec_label_pc_1485, %131
  %137 = add i64 %rsi.1.reload, 1
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = zext i32 %storemerge.in.reload to i64
  %138 = add nsw i64 %rdi.0.reload, %storemerge
  store i64 %138, i64* %rdx.1.in.reg2mem
  store i64 %137, i64* %rsi.0.reg2mem
  br label %dec_label_pc_149e

dec_label_pc_149e:                                ; preds = %183, %136
  %rsi.0.reload = load i64, i64* %rsi.0.reg2mem
  %rdx.1.in.reload = load i64, i64* %rdx.1.in.reg2mem
  %rdx.1 = and i64 %rdx.1.in.reload, 4294967295
  %139 = and i64 %r9.0.reload, 4294967295
  store i64 %139, i64* %rax.0.reg2mem
  store i64 %rsi.0.reload, i64* %rsi.1.reg2mem
  store i64 %rdx.1, i64* %rdi.0.reg2mem
  store i64 %rdi.0.reload, i64* %r8.0.reg2mem
  store i64 %r8.0.reload, i64* %r9.0.reg2mem
  br label %dec_label_pc_14a9

dec_label_pc_14a9:                                ; preds = %dec_label_pc_149e, %dec_label_pc_1458
  %r9.0.reload = load i64, i64* %r9.0.reg2mem
  %r8.0.reload = load i64, i64* %r8.0.reg2mem
  %rdi.0.reload = load i64, i64* %rdi.0.reg2mem
  %rsi.1.reload = load i64, i64* %rsi.1.reg2mem
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %140 = and i64 %rsi.1.reload, 4294967295
  %141 = icmp ult i64 %rsi.1.reload, 16
  br i1 %141, label %dec_label_pc_14d0, label %dec_label_pc_14b1

dec_label_pc_14b1:                                ; preds = %dec_label_pc_14a9
  %142 = icmp ult i64 %rsi.1.reload, 32
  br i1 %142, label %dec_label_pc_14b7, label %dec_label_pc_1470

dec_label_pc_14b7:                                ; preds = %dec_label_pc_14b1
  %143 = mul i64 %140, 4
  %144 = add i64 %rsi.1.reload, 1
  %145 = add i64 %144, %143
  %146 = xor i64 %r8.0.reload, %rdi.0.reload
  %147 = urem i64 %145, 16
  %148 = and i64 %146, %r9.0.reload
  %149 = xor i64 %148, %r8.0.reload
  store i64 %147, i64* %rcx.0.reg2mem
  store i64 %149, i64* %rdx.0.in.reg2mem
  br label %dec_label_pc_1485

dec_label_pc_14d0:                                ; preds = %dec_label_pc_14a9
  %150 = xor i64 %r9.0.reload, %r8.0.reload
  %151 = and i64 %150, %rdi.0.reload
  %152 = xor i64 %151, %r9.0.reload
  store i64 %140, i64* %rcx.0.reg2mem
  store i64 %152, i64* %rdx.0.in.reg2mem
  br label %dec_label_pc_1485

dec_label_pc_14e0:                                ; preds = %dec_label_pc_1470
  %153 = mul nuw nsw i64 %140, 28
  %154 = and i64 %153, 60
  %155 = trunc i64 %r9.0.reload to i32
  %156 = sub i32 0, %155
  %157 = sub i32 %156, 1
  %158 = trunc i64 %rdi.0.reload to i32
  %159 = or i32 %157, %158
  %160 = trunc i64 %r8.0.reload to i32
  %161 = xor i32 %159, %160
  %162 = mul i64 %rsi.1.reload, 4
  %163 = add i64 %162, %104
  %164 = inttoptr i64 %163 to i32*
  %165 = load i32, i32* %164, align 4
  %166 = add i64 %154, %105
  %167 = inttoptr i64 %166 to i32*
  %168 = load i32, i32* %167, align 4
  %169 = add i64 %162, %97
  %170 = inttoptr i64 %169 to i32*
  %171 = load i32, i32* %170, align 4
  %172 = trunc i64 %rax.0.reload to i32
  %173 = add i32 %161, %172
  %174 = add i32 %173, %165
  %175 = add i32 %174, %168
  %176 = urem i32 %171, 32
  %177 = icmp eq i32 %176, 0
  store i32 %175, i32* %rdx.2.in.reg2mem
  br i1 %177, label %183, label %178

; <label>:178:                                    ; preds = %dec_label_pc_14e0
  %179 = shl i32 %175, %176
  %180 = sub nsw i32 32, %176
  %181 = lshr i32 %175, %180
  %182 = or i32 %181, %179
  store i32 %182, i32* %rdx.2.in.reg2mem
  br label %183

; <label>:183:                                    ; preds = %dec_label_pc_14e0, %178
  %184 = add i64 %rsi.1.reload, 1
  %rdx.2.in.reload = load i32, i32* %rdx.2.in.reg2mem
  %rdx.2 = zext i32 %rdx.2.in.reload to i64
  %185 = add nsw i64 %rdi.0.reload, %rdx.2
  %186 = icmp eq i64 %184, 64
  %187 = icmp eq i1 %186, false
  store i64 %185, i64* %rdx.1.in.reg2mem
  store i64 %184, i64* %rsi.0.reg2mem
  br i1 %187, label %dec_label_pc_149e, label %dec_label_pc_1515

dec_label_pc_1515:                                ; preds = %183
  %188 = add nsw i64 %r9.0.reload, %r15.0.reload
  %189 = and i64 %188, 4294967295
  %190 = add nsw i64 %185, %r14.0.reload
  %191 = and i64 %190, 4294967295
  %192 = add nsw i64 %rdi.0.reload, %r13.0.reload
  %193 = and i64 %192, 4294967295
  %194 = add nsw i64 %r8.0.reload, %r12.0.reload
  %195 = and i64 %194, 4294967295
  %196 = add nuw nsw i64 %r10.0.reload, 64
  %197 = icmp slt i64 %196, %90
  store i64 %196, i64* %r10.0.reg2mem
  store i64 %195, i64* %r12.0.reg2mem
  store i64 %193, i64* %r13.0.reg2mem
  store i64 %191, i64* %r14.0.reg2mem
  store i64 %189, i64* %r15.0.reg2mem
  br i1 %197, label %dec_label_pc_1458, label %dec_label_pc_1530

dec_label_pc_1530:                                ; preds = %dec_label_pc_1515
  %198 = trunc i64 %188 to i32
  store i32 %198, i32* @global_var_4030, align 4
  %199 = trunc i64 %190 to i32
  store i32 %199, i32* @global_var_402c, align 4
  %200 = trunc i64 %192 to i32
  store i32 %200, i32* @global_var_4028, align 4
  %201 = trunc i64 %194 to i32
  store i32 %201, i32* @global_var_4024, align 4
  br label %dec_label_pc_154c

dec_label_pc_154c:                                ; preds = %dec_label_pc_1530, %dec_label_pc_1200
  %202 = call i64 @__readfsqword(i64 40)
  %203 = icmp eq i64 %3, %202
  %204 = icmp eq i1 %203, false
  br i1 %204, label %dec_label_pc_1578, label %dec_label_pc_155f

dec_label_pc_155f:                                ; preds = %dec_label_pc_154c
  %205 = call i64 @free_beebs()
  ret i64 %205

dec_label_pc_1578:                                ; preds = %dec_label_pc_154c
  call void @__stack_chk_fail()
  ret i64 ptrtoint (i32* @0 to i64)

; uselistorder directives
  uselistorder i64 %185, { 1, 0 }
  uselistorder i32 %176, { 2, 1, 0 }
  uselistorder i32 %175, { 1, 2, 0 }
  uselistorder i64 %162, { 1, 0 }
  uselistorder i64 %140, { 3, 0, 1, 2 }
  uselistorder i64 %rax.0.reload, { 1, 0 }
  uselistorder i64 %rsi.1.reload, { 5, 9, 7, 4, 0, 1, 3, 6, 8, 2 }
  uselistorder i64 %rdi.0.reload, { 7, 5, 1, 4, 3, 2, 6, 0 }
  uselistorder i64 %r8.0.reload, { 6, 1, 5, 4, 3, 2, 0 }
  uselistorder i64 %r9.0.reload, { 6, 2, 5, 4, 1, 3, 0 }
  uselistorder i32 %129, { 2, 1, 0 }
  uselistorder i32 %128, { 1, 2, 0 }
  uselistorder i64 %115, { 1, 0 }
  uselistorder i64 %105, { 1, 0 }
  uselistorder i64 %r12.0.reload, { 1, 0 }
  uselistorder i64 %r13.0.reload, { 1, 0 }
  uselistorder i64 %r14.0.reload, { 1, 0 }
  uselistorder i64 %r15.0.reload, { 1, 0 }
  uselistorder i64 %104, { 1, 0 }
  uselistorder i64 %97, { 1, 0 }
  uselistorder i64 %90, { 1, 0 }
  uselistorder i64 %86, { 1, 0, 2 }
  uselistorder i128 %28, { 3, 2, 1, 0 }
  uselistorder i128 %22, { 3, 2, 1, 0 }
  uselistorder i128 %16, { 3, 2, 1, 0 }
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64 %9, { 1, 2, 0 }
  uselistorder i64 %4, { 1, 0 }
  uselistorder i128 %2, { 3, 2, 1, 0 }
  uselistorder i64 %0, { 0, 2, 1 }
  uselistorder i64* %r10.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %r12.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %r13.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %r14.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %r15.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rcx.0.reg2mem, { 3, 2, 0, 1 }
  uselistorder i64* %rdx.0.in.reg2mem, { 3, 2, 0, 1 }
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rdx.1.in.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rsi.0.reg2mem, { 1, 0, 2 }
  uselistorder i64 64, { 1, 0 }
  uselistorder i32 32, { 2, 0, 3, 1 }
  uselistorder i64 32, { 1, 0, 2 }
  uselistorder label %183, { 1, 0 }
  uselistorder label %136, { 1, 0 }
  uselistorder label %dec_label_pc_1485, { 0, 2, 1 }
}

define i64 @benchmark_body.constprop.0() local_unnamed_addr {
dec_label_pc_1580:
  %rdx.0.reg2mem = alloca i64
  %xmm3.0.reg2mem = alloca i128
  %rbp.0.reg2mem = alloca i32
  %0 = load i128, i128* @global_var_2140, align 8
  %1 = load i128, i128* @global_var_2190, align 8
  %2 = load i128, i128* @global_var_2160, align 8
  %3 = load i128, i128* @global_var_2150, align 8
  %4 = load i128, i128* @global_var_2170, align 8
  %5 = load i128, i128* @global_var_2180, align 8
  store i32 51, i32* %rbp.0.reg2mem
  br label %dec_label_pc_15a0

dec_label_pc_15a0:                                ; preds = %dec_label_pc_165d, %dec_label_pc_1580
  %rbp.0.reload = load i32, i32* %rbp.0.reg2mem
  %6 = call i64 @init_heap_beebs(i64 ptrtoint (i64* @global_var_4040 to i64), i64 3080)
  %7 = call i64 @malloc_beebs(i64* nonnull @global_var_3e8)
  %8 = call i128 @__asm_movdqa(i128 %0)
  %9 = call i128 @__asm_movdqa(i128 %1)
  %10 = add i64 %7, ptrtoint (i64* @global_var_3e0 to i64)
  store i128 %8, i128* %xmm3.0.reg2mem
  store i64 %7, i64* %rdx.0.reg2mem
  br label %dec_label_pc_15d8

dec_label_pc_15d8:                                ; preds = %dec_label_pc_15d8, %dec_label_pc_15a0
  %rdx.0.reload = load i64, i64* %rdx.0.reg2mem
  %xmm3.0.reload = load i128, i128* %xmm3.0.reg2mem
  %11 = call i128 @__asm_movdqa(i128 %2)
  %12 = call i128 @__asm_movdqa(i128 %xmm3.0.reload)
  %13 = add i64 %rdx.0.reload, 16
  %14 = call i128 @__asm_paddd(i128 %xmm3.0.reload, i128 %3)
  %15 = call i128 @__asm_movdqa(i128 %12)
  %16 = call i128 @__asm_movdqa(i128 %12)
  %17 = call i128 @__asm_paddd(i128 %11, i128 %12)
  %18 = call i128 @__asm_punpcklwd(i128 %15, i128 %17)
  %19 = call i128 @__asm_punpckhwd(i128 %16, i128 %17)
  %20 = call i128 @__asm_movdqa(i128 %18)
  %21 = call i128 @__asm_punpcklwd(i128 %18, i128 %19)
  %22 = call i128 @__asm_punpckhwd(i128 %20, i128 %19)
  %23 = call i128 @__asm_movdqa(i128 %4)
  %24 = call i128 @__asm_punpcklwd(i128 %21, i128 %22)
  %25 = call i128 @__asm_paddd(i128 %23, i128 %12)
  %26 = call i128 @__asm_paddd(i128 %12, i128 %5)
  %27 = call i128 @__asm_pand(i128 %24, i128 %9)
  %28 = call i128 @__asm_movdqa(i128 %25)
  %29 = call i128 @__asm_punpcklwd(i128 %25, i128 %26)
  %30 = call i128 @__asm_punpckhwd(i128 %28, i128 %26)
  %31 = call i128 @__asm_movdqa(i128 %29)
  %32 = call i128 @__asm_punpcklwd(i128 %29, i128 %30)
  %33 = call i128 @__asm_punpckhwd(i128 %31, i128 %30)
  %34 = call i128 @__asm_punpcklwd(i128 %32, i128 %33)
  %35 = call i128 @__asm_pand(i128 %34, i128 %9)
  %36 = call i128 @__asm_packuswb(i128 %27, i128 %35)
  %37 = inttoptr i64 %rdx.0.reload to i128*
  %38 = load i128, i128* %37, align 8
  call void @__asm_movups(i128 %38, i128 %36)
  %39 = icmp eq i64 %13, %10
  %40 = icmp eq i1 %39, false
  store i128 %14, i128* %xmm3.0.reg2mem
  store i64 %13, i64* %rdx.0.reg2mem
  br i1 %40, label %dec_label_pc_15d8, label %dec_label_pc_165d

dec_label_pc_165d:                                ; preds = %dec_label_pc_15d8
  %41 = inttoptr i64 %10 to i64*
  store i64 -1736447835066146336, i64* %41, align 8
  %42 = call i64 @md5(i64 %7, i64* nonnull @global_var_3e8)
  %43 = call i64 @free_beebs()
  %44 = add nsw i32 %rbp.0.reload, -1
  %45 = icmp eq i32 %44, 0
  %46 = icmp eq i1 %45, false
  store i32 %44, i32* %rbp.0.reg2mem
  br i1 %46, label %dec_label_pc_15a0, label %dec_label_pc_1682

dec_label_pc_1682:                                ; preds = %dec_label_pc_165d
  %47 = load i32, i32* @global_var_4030, align 4
  %48 = load i32, i32* @global_var_402c, align 4
  %49 = xor i32 %48, %47
  %50 = load i32, i32* @global_var_4028, align 4
  %51 = xor i32 %49, %50
  %52 = load i32, i32* @global_var_4024, align 4
  %53 = xor i32 %51, %52
  %54 = zext i32 %53 to i64
  ret i64 %54

; uselistorder directives
  uselistorder i128 %30, { 1, 0 }
  uselistorder i128 %29, { 1, 0 }
  uselistorder i128 %26, { 1, 0 }
  uselistorder i128 %25, { 1, 0 }
  uselistorder i128 %19, { 1, 0 }
  uselistorder i128 %18, { 1, 0 }
  uselistorder i128 %17, { 1, 0 }
  uselistorder i128 %12, { 4, 3, 2, 1, 0 }
  uselistorder i64 %7, { 1, 0, 2 }
  uselistorder i32* %rbp.0.reg2mem, { 1, 0, 2 }
  uselistorder i128* %xmm3.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rdx.0.reg2mem, { 1, 0, 2 }
  uselistorder i32* @global_var_4024, { 3, 2, 1, 0 }
  uselistorder i32* @global_var_4028, { 3, 2, 1, 0 }
  uselistorder i32* @global_var_402c, { 3, 2, 1, 0 }
  uselistorder i32* @global_var_4030, { 3, 2, 1, 0 }
}

define i64 @benchmark_body.constprop.1.isra.0(i64 %arg1) local_unnamed_addr {
dec_label_pc_16b0:
  %merge.reg2mem = alloca i64
  %rdx.0.reg2mem = alloca i64
  %xmm3.0.reg2mem = alloca i128
  %rbp.0.reg2mem = alloca i64
  %0 = trunc i64 %arg1 to i32
  %1 = icmp slt i32 %0, 1
  br i1 %1, label %dec_label_pc_17bd, label %dec_label_pc_16d8.preheader

dec_label_pc_16d8.preheader:                      ; preds = %dec_label_pc_16b0
  %2 = load i128, i128* @global_var_2140, align 8
  %3 = load i128, i128* @global_var_2190, align 8
  %4 = load i128, i128* @global_var_2160, align 8
  %5 = load i128, i128* @global_var_2150, align 8
  %6 = load i128, i128* @global_var_2170, align 8
  %7 = load i128, i128* @global_var_2180, align 8
  store i64 0, i64* %rbp.0.reg2mem
  br label %dec_label_pc_16d8

dec_label_pc_16d8:                                ; preds = %dec_label_pc_16d8.preheader, %dec_label_pc_1795
  %rbp.0.reload = load i64, i64* %rbp.0.reg2mem
  %8 = call i64 @init_heap_beebs(i64 ptrtoint (i64* @global_var_4040 to i64), i64 3080)
  %9 = call i64 @malloc_beebs(i64* nonnull @global_var_3e8)
  %10 = call i128 @__asm_movdqa(i128 %2)
  %11 = call i128 @__asm_movdqa(i128 %3)
  %12 = add i64 %9, ptrtoint (i64* @global_var_3e0 to i64)
  store i128 %10, i128* %xmm3.0.reg2mem
  store i64 %9, i64* %rdx.0.reg2mem
  br label %dec_label_pc_1710

dec_label_pc_1710:                                ; preds = %dec_label_pc_1710, %dec_label_pc_16d8
  %rdx.0.reload = load i64, i64* %rdx.0.reg2mem
  %xmm3.0.reload = load i128, i128* %xmm3.0.reg2mem
  %13 = call i128 @__asm_movdqa(i128 %4)
  %14 = call i128 @__asm_movdqa(i128 %xmm3.0.reload)
  %15 = add i64 %rdx.0.reload, 16
  %16 = call i128 @__asm_paddd(i128 %xmm3.0.reload, i128 %5)
  %17 = call i128 @__asm_movdqa(i128 %14)
  %18 = call i128 @__asm_movdqa(i128 %14)
  %19 = call i128 @__asm_paddd(i128 %13, i128 %14)
  %20 = call i128 @__asm_punpcklwd(i128 %17, i128 %19)
  %21 = call i128 @__asm_punpckhwd(i128 %18, i128 %19)
  %22 = call i128 @__asm_movdqa(i128 %20)
  %23 = call i128 @__asm_punpcklwd(i128 %20, i128 %21)
  %24 = call i128 @__asm_punpckhwd(i128 %22, i128 %21)
  %25 = call i128 @__asm_movdqa(i128 %6)
  %26 = call i128 @__asm_punpcklwd(i128 %23, i128 %24)
  %27 = call i128 @__asm_paddd(i128 %25, i128 %14)
  %28 = call i128 @__asm_paddd(i128 %14, i128 %7)
  %29 = call i128 @__asm_pand(i128 %26, i128 %11)
  %30 = call i128 @__asm_movdqa(i128 %27)
  %31 = call i128 @__asm_punpcklwd(i128 %27, i128 %28)
  %32 = call i128 @__asm_punpckhwd(i128 %30, i128 %28)
  %33 = call i128 @__asm_movdqa(i128 %31)
  %34 = call i128 @__asm_punpcklwd(i128 %31, i128 %32)
  %35 = call i128 @__asm_punpckhwd(i128 %33, i128 %32)
  %36 = call i128 @__asm_punpcklwd(i128 %34, i128 %35)
  %37 = call i128 @__asm_pand(i128 %36, i128 %11)
  %38 = call i128 @__asm_packuswb(i128 %29, i128 %37)
  %39 = inttoptr i64 %rdx.0.reload to i128*
  %40 = load i128, i128* %39, align 8
  call void @__asm_movups(i128 %40, i128 %38)
  %41 = icmp eq i64 %15, %12
  %42 = icmp eq i1 %41, false
  store i128 %16, i128* %xmm3.0.reg2mem
  store i64 %15, i64* %rdx.0.reg2mem
  br i1 %42, label %dec_label_pc_1710, label %dec_label_pc_1795

dec_label_pc_1795:                                ; preds = %dec_label_pc_1710
  %43 = inttoptr i64 %12 to i64*
  store i64 -1736447835066146336, i64* %43, align 8
  %44 = add nuw nsw i64 %rbp.0.reload, 1
  %45 = and i64 %44, 4294967295
  %46 = call i64 @md5(i64 %9, i64* nonnull @global_var_3e8)
  %47 = call i64 @free_beebs()
  %48 = trunc i64 %44 to i32
  %49 = icmp eq i32 %48, %0
  %50 = icmp eq i1 %49, false
  store i64 %45, i64* %rbp.0.reg2mem
  store i64 %47, i64* %merge.reg2mem
  br i1 %50, label %dec_label_pc_16d8, label %dec_label_pc_17bd

dec_label_pc_17bd:                                ; preds = %dec_label_pc_1795, %dec_label_pc_16b0
  %merge.reload = load i64, i64* %merge.reg2mem
  ret i64 %merge.reload

; uselistorder directives
  uselistorder i128 %32, { 1, 0 }
  uselistorder i128 %31, { 1, 0 }
  uselistorder i128 %28, { 1, 0 }
  uselistorder i128 %27, { 1, 0 }
  uselistorder i128 %21, { 1, 0 }
  uselistorder i128 %20, { 1, 0 }
  uselistorder i128 %19, { 1, 0 }
  uselistorder i128 %14, { 4, 3, 2, 1, 0 }
  uselistorder i64 %9, { 1, 0, 2 }
  uselistorder i64* %rbp.0.reg2mem, { 2, 0, 1 }
  uselistorder i128* %xmm3.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rdx.0.reg2mem, { 1, 0, 2 }
  uselistorder i64 ()* @free_beebs, { 0, 2, 1 }
  uselistorder i64 4294967295, { 1, 2, 3, 4, 5, 7, 6, 0 }
  uselistorder i64 1, { 0, 3, 5, 4, 1, 2 }
  uselistorder void (i128, i128)* @__asm_movups, { 1, 0 }
  uselistorder i128 (i128, i128)* @__asm_packuswb, { 1, 0 }
  uselistorder i128 (i128, i128)* @__asm_pand, { 2, 3, 0, 1 }
  uselistorder i128 (i128, i128)* @__asm_punpckhwd, { 4, 5, 6, 7, 0, 1, 2, 3 }
  uselistorder i128 (i128, i128)* @__asm_punpcklwd, { 6, 7, 8, 9, 10, 11, 0, 1, 2, 3, 4, 5 }
  uselistorder i128 (i128, i128)* @__asm_paddd, { 4, 5, 6, 7, 0, 1, 2, 3 }
  uselistorder i64 16, { 4, 3, 0, 2, 1 }
  uselistorder i128 (i128)* @__asm_movdqa, { 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29 }
  uselistorder i128* @global_var_2180, { 1, 0 }
  uselistorder i128* @global_var_2170, { 1, 0 }
  uselistorder i128* @global_var_2150, { 1, 0 }
  uselistorder i128* @global_var_2160, { 1, 0 }
  uselistorder i128* @global_var_2190, { 1, 0 }
  uselistorder i128* @global_var_2140, { 1, 0 }
  uselistorder label %dec_label_pc_16d8, { 1, 0 }
}

define i64 @initialise_benchmark() local_unnamed_addr {
dec_label_pc_17d0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1
}

define i64 @warm_caches(i64 %arg1) local_unnamed_addr {
dec_label_pc_17e0:
  %0 = call i64 @benchmark_body.constprop.1.isra.0(i64 %arg1)
  ret i64 %0
}

define i64 @benchmark() local_unnamed_addr {
dec_label_pc_17f0:
  %0 = call i64 @benchmark_body.constprop.0()
  ret i64 %0
}

define i64 @verify_benchmark(i32 %arg1) local_unnamed_addr {
dec_label_pc_1800:
  %0 = icmp eq i32 %arg1, 871789492
  %1 = zext i1 %0 to i64
  ret i64 %1
}

define i64 @init_heap_beebs(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1810:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = urem i64 %arg2, 8
  %3 = icmp eq i64 %2, 0
  %4 = icmp eq i1 %3, false
  br i1 %4, label %dec_label_pc_1837, label %dec_label_pc_181a

dec_label_pc_181a:                                ; preds = %dec_label_pc_1810
  store i64 %arg1, i64* @global_var_4c58, align 8
  %5 = add i64 %arg2, %arg1
  store i64 %5, i64* @global_var_4c50, align 8
  store i64 0, i64* @global_var_4c48, align 8
  ret i64 %1

dec_label_pc_1837:                                ; preds = %dec_label_pc_1810
  call void @__assert_fail(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_21c8, i64 0, i64 0), i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_21a8, i64 0, i64 0), i32 65, i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_21f0, i64 0, i64 0))
  ret i64 ptrtoint (i32* @0 to i64)

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 2, 0 }
  uselistorder i64 %arg2, { 1, 0 }
}

define i64 @malloc_beebs(i64* %arg1) local_unnamed_addr {
dec_label_pc_1860:
  %rax.0.reg2mem = alloca i64
  %0 = icmp eq i64* %arg1, null
  br i1 %0, label %dec_label_pc_18be, label %dec_label_pc_1869

dec_label_pc_1869:                                ; preds = %dec_label_pc_1860
  %1 = ptrtoint i64* %arg1 to i64
  %2 = load i64, i64* @global_var_4c58, align 8
  %3 = add i64 %2, %1
  %4 = load i64, i64* @global_var_4c48, align 8
  %5 = add i64 %4, %1
  %6 = trunc i64 %3 to i32
  %7 = urem i32 %6, 8
  %8 = icmp eq i32 %7, 0
  %9 = icmp eq i1 %8, false
  br i1 %9, label %dec_label_pc_18a0, label %dec_label_pc_1883

dec_label_pc_1883:                                ; preds = %dec_label_pc_1869
  %10 = load i64, i64* @global_var_4c50, align 8
  %11 = icmp ult i64 %10, %3
  store i64 %5, i64* @global_var_4c48, align 8
  store i64 %3, i64* %rax.0.reg2mem
  br i1 %11, label %dec_label_pc_18be, label %dec_label_pc_1893

dec_label_pc_1893:                                ; preds = %dec_label_pc_18a0, %dec_label_pc_1883
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  store i64 %rax.0.reload, i64* @global_var_4c58, align 8
  ret i64 %2

dec_label_pc_18a0:                                ; preds = %dec_label_pc_1869
  %12 = zext i32 %7 to i64
  %13 = sub nsw i64 8, %12
  %14 = add i64 %13, %5
  %15 = add i64 %13, %3
  %16 = load i64, i64* @global_var_4c50, align 8
  %17 = icmp ult i64 %16, %15
  store i64 %14, i64* @global_var_4c48, align 8
  %18 = icmp eq i1 %17, false
  store i64 %15, i64* %rax.0.reg2mem
  br i1 %18, label %dec_label_pc_1893, label %dec_label_pc_18be

dec_label_pc_18be:                                ; preds = %dec_label_pc_18a0, %dec_label_pc_1883, %dec_label_pc_1860
  ret i64 0

; uselistorder directives
  uselistorder i32 %7, { 1, 0 }
  uselistorder i64 %3, { 1, 0, 2, 3 }
  uselistorder i64 %2, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 2, 0, 1 }
  uselistorder i64* %arg1, { 1, 0 }
}

define i64 @calloc_beebs(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_18d0:
  %rax.0.reg2mem = alloca i64
  %0 = mul i64 %arg2, %arg1
  %1 = icmp eq i64 %0, 0
  br i1 %1, label %dec_label_pc_1950, label %dec_label_pc_18e0

dec_label_pc_18e0:                                ; preds = %dec_label_pc_18d0
  %2 = load i64, i64* @global_var_4c58, align 8
  %3 = load i64, i64* @global_var_4c48, align 8
  %4 = add i64 %2, %0
  %5 = add i64 %3, %0
  %6 = trunc i64 %4 to i32
  %7 = urem i32 %6, 8
  %8 = icmp eq i32 %7, 0
  %9 = icmp eq i1 %8, false
  br i1 %9, label %dec_label_pc_1930, label %dec_label_pc_18fe

dec_label_pc_18fe:                                ; preds = %dec_label_pc_18e0
  %10 = load i64, i64* @global_var_4c50, align 8
  %11 = icmp ult i64 %10, %4
  store i64 %5, i64* @global_var_4c48, align 8
  store i64 %4, i64* %rax.0.reg2mem
  br i1 %11, label %dec_label_pc_1950, label %dec_label_pc_190e

dec_label_pc_190e:                                ; preds = %dec_label_pc_1930, %dec_label_pc_18fe
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  store i64 %rax.0.reload, i64* @global_var_4c58, align 8
  %12 = icmp eq i64 %2, 0
  br i1 %12, label %dec_label_pc_1950, label %dec_label_pc_191a

dec_label_pc_191a:                                ; preds = %dec_label_pc_190e
  %13 = inttoptr i64 %2 to i64*
  %14 = trunc i64 %0 to i32
  %15 = call i64* @memset(i64* %13, i32 0, i32 %14)
  %16 = ptrtoint i64* %15 to i64
  ret i64 %16

dec_label_pc_1930:                                ; preds = %dec_label_pc_18e0
  %17 = zext i32 %7 to i64
  %18 = sub nsw i64 8, %17
  %19 = add i64 %18, %5
  %20 = add i64 %18, %4
  %21 = load i64, i64* @global_var_4c50, align 8
  %22 = icmp ult i64 %21, %20
  store i64 %19, i64* @global_var_4c48, align 8
  %23 = icmp eq i1 %22, false
  store i64 %20, i64* %rax.0.reg2mem
  br i1 %23, label %dec_label_pc_190e, label %dec_label_pc_1950

dec_label_pc_1950:                                ; preds = %dec_label_pc_18d0, %dec_label_pc_18fe, %dec_label_pc_1930, %dec_label_pc_190e
  ret i64 0

; uselistorder directives
  uselistorder i32 %7, { 1, 0 }
  uselistorder i64 %4, { 1, 0, 2, 3 }
  uselistorder i64 %2, { 2, 1, 0 }
  uselistorder i64 %0, { 2, 0, 1, 3 }
  uselistorder i64* %rax.0.reg2mem, { 2, 0, 1 }
  uselistorder i64 8, { 2, 3, 0, 1 }
  uselistorder i1 false, { 1, 2, 3, 4, 5, 10, 11, 6, 7, 8, 9, 0 }
  uselistorder i32 0, { 1, 6, 7, 8, 9, 0, 10, 11, 12, 2, 3, 4, 5 }
  uselistorder i32 8, { 1, 2, 0 }
  uselistorder i64 0, { 4, 22, 23, 5, 8, 9, 10, 11, 12, 13, 24, 7, 0, 1, 2, 21, 6, 3, 25, 14, 15, 16, 17, 18, 19, 20 }
  uselistorder label %dec_label_pc_1950, { 2, 3, 1, 0 }
}

define i64 @free_beebs() local_unnamed_addr {
dec_label_pc_1960:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1
}

define i64 @initialise_board() local_unnamed_addr {
dec_label_pc_1970:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1
}

define i64 @start_trigger() local_unnamed_addr {
dec_label_pc_1980:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1
}

define i64 @stop_trigger() local_unnamed_addr {
dec_label_pc_1990:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1
}


declare void @__stack_chk_fail() local_unnamed_addr

declare void @__assert_fail(i8*, i8*, i32, i8*) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_movdqa(i128) local_unnamed_addr

declare i128 @__asm_paddd(i128, i128) local_unnamed_addr

declare i128 @__asm_punpcklwd(i128, i128) local_unnamed_addr

declare i128 @__asm_punpckhwd(i128, i128) local_unnamed_addr

declare i128 @__asm_pand(i128, i128) local_unnamed_addr

declare i128 @__asm_packuswb(i128, i128) local_unnamed_addr

declare void @__asm_movups(i128, i128) local_unnamed_addr

declare i64 @__asm_movaps(i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

