main:
    001010c0  endbr64 
    001010c4  sub     rsp, 0x18
    001010c8  call    0x00101970
    001010cd  call    0x001017d0
    001010d2  mov     edi, 0x1
    001010d7  call    0x001017e0
    001010dc  call    0x00101980
    001010e1  call    0x001017f0
    001010e6  mov     dword ptr [rsp + 0xc], eax
    001010ea  call    0x00101990
    001010ef  mov     edi, dword ptr [rsp + 0xc]
    001010f3  call    0x00101800
    001010f8  test    eax, eax
    001010fa  setz    al
    001010fd  add     rsp, 0x18
    00101101  movzx   eax, al
    00101104  ret     

md5:
    00101200  endbr64 
    00101204  push    r15
    00101206  push    r14
    00101208  push    r13
    0010120a  push    r12
    0010120c  push    rbp
    0010120d  mov     rbp, rdi
    00101210  push    rbx
    00101211  mov     rbx, rsi
    00101214  sub     rsp, 0x228
    0010121b  movdqa  xmm0, xmmword ptr [0x00102000]
    00101223  mov     rax, qword ptr fs:[0x28]
    0010122c  mov     qword ptr [rsp + 0x218], rax
    00101234  xor     eax, eax
    00101236  lea     eax, [rsi + 0x8]
    00101239  mov     esi, 0x1
    0010123e  movaps  xmmword ptr [rsp + 0x10], xmm0
    00101243  and     eax, 0xffffffc0
    00101246  movaps  xmmword ptr [rsp + 0x20], xmm0
    0010124b  lea     r14d, [rax + 0x38]
    0010124f  add     eax, 0x78
    00101252  movaps  xmmword ptr [rsp + 0x30], xmm0
    00101257  movsxd  rdi, eax
    0010125a  movaps  xmmword ptr [rsp + 0x40], xmm0
    0010125f  movdqa  xmm0, xmmword ptr [0x00102010]
    00101267  movaps  xmmword ptr [rsp + 0x50], xmm0
    0010126c  movaps  xmmword ptr [rsp + 0x60], xmm0
    00101271  movaps  xmmword ptr [rsp + 0x70], xmm0
    00101276  movaps  xmmword ptr [rsp + 0x80], xmm0
    0010127e  movdqa  xmm0, xmmword ptr [0x00102020]
    00101286  movaps  xmmword ptr [rsp + 0x90], xmm0
    0010128e  movaps  xmmword ptr [rsp + 0xa0], xmm0
    00101296  movaps  xmmword ptr [rsp + 0xb0], xmm0
    0010129e  movaps  xmmword ptr [rsp + 0xc0], xmm0
    001012a6  movdqa  xmm0, xmmword ptr [0x00102030]
    001012ae  movaps  xmmword ptr [rsp + 0xd0], xmm0
    001012b6  movaps  xmmword ptr [rsp + 0xe0], xmm0
    001012be  movaps  xmmword ptr [rsp + 0xf0], xmm0
    001012c6  movaps  xmmword ptr [rsp + 0x100], xmm0
    001012ce  movdqa  xmm0, xmmword ptr [0x00102040]
    001012d6  movaps  xmmword ptr [rsp + 0x110], xmm0
    001012de  movdqa  xmm0, xmmword ptr [0x00102050]
    001012e6  movaps  xmmword ptr [rsp + 0x120], xmm0
    001012ee  movdqa  xmm0, xmmword ptr [0x00102060]
    001012f6  movaps  xmmword ptr [rsp + 0x130], xmm0
    001012fe  movdqa  xmm0, xmmword ptr [0x00102070]
    00101306  movaps  xmmword ptr [rsp + 0x140], xmm0
    0010130e  movdqa  xmm0, xmmword ptr [0x00102080]
    00101316  movaps  xmmword ptr [rsp + 0x150], xmm0
    0010131e  movdqa  xmm0, xmmword ptr [0x00102090]
    00101326  movaps  xmmword ptr [rsp + 0x160], xmm0
    0010132e  movdqa  xmm0, xmmword ptr [0x001020a0]
    00101336  movaps  xmmword ptr [rsp + 0x170], xmm0
    0010133e  movdqa  xmm0, xmmword ptr [0x001020b0]
    00101346  movaps  xmmword ptr [rsp + 0x180], xmm0
    0010134e  movdqa  xmm0, xmmword ptr [0x001020c0]
    00101356  movaps  xmmword ptr [rsp + 0x190], xmm0
    0010135e  movdqa  xmm0, xmmword ptr [0x001020d0]
    00101366  movaps  xmmword ptr [rsp + 0x1a0], xmm0
    0010136e  movdqa  xmm0, xmmword ptr [0x001020e0]
    00101376  movaps  xmmword ptr [rsp + 0x1b0], xmm0
    0010137e  movdqa  xmm0, xmmword ptr [0x001020f0]
    00101386  movaps  xmmword ptr [rsp + 0x1c0], xmm0
    0010138e  movdqa  xmm0, xmmword ptr [0x00102100]
    00101396  movaps  xmmword ptr [rsp + 0x1d0], xmm0
    0010139e  movdqa  xmm0, xmmword ptr [0x00102110]
    001013a6  movaps  xmmword ptr [rsp + 0x1e0], xmm0
    001013ae  movdqa  xmm0, xmmword ptr [0x00102120]
    001013b6  movaps  xmmword ptr [rsp + 0x1f0], xmm0
    001013be  movdqa  xmm0, xmmword ptr [0x00102130]
    001013c6  mov     dword ptr [0x00104030], 0x67452301
    001013d0  movaps  xmmword ptr [rsp + 0x200], xmm0
    001013d8  mov     dword ptr [0x0010402c], 0xefcdab89
    001013e2  mov     dword ptr [0x00104028], 0x98badcfe
    001013ec  mov     dword ptr [0x00104024], 0x10325476
    001013f6  mov     dword ptr [rsp + 0xc], r14d
    001013fb  call    0x001018d0
    00101400  mov     rdx, rbx
    00101403  mov     rsi, rbp
    00101406  mov     rdi, rax
    00101409  call    0x001010b0
    0010140e  mov     byte ptr [rax + rbx*0x1], 0x80
    00101412  mov     r11, rax
    00101415  shl     ebx, 0x3
    00101418  movsxd  rax, r14d
    0010141b  mov     dword ptr [r11 + rax*0x1], ebx
    0010141f  test    r14d, r14d
    00101422  jle     0x0010154c
    00101428  mov     r15d, dword ptr [0x00104030]
    0010142f  xor     r10d, r10d
    00101432  lea     rbx, [rsp + 0x10]
    00101437  mov     r14d, dword ptr [0x0010402c]
    0010143e  mov     r13d, dword ptr [0x00104028]
    00101445  mov     r12d, dword ptr [0x00104024]
    0010144c  lea     rbp, [rsp + 0x110]
    00101454  nop     dword ptr [rax]
    00101458  mov     r9d, r12d
    0010145b  mov     r8d, r13d
    0010145e  mov     edi, r14d
    00101461  mov     eax, r15d
    00101464  xor     esi, esi
    00101466  jmp     0x001014a9
    00101470  cmp     rsi, 0x2f
    00101474  ja      0x001014e0
    00101476  mov     edx, r9d
    00101479  lea     ecx, [rcx + rcx*0x2 + 0x5]
    0010147d  xor     edx, edi
    0010147f  and     ecx, 0xf
    00101482  xor     edx, r8d
    00101485  lea     rcx, [r11 + rcx*0x4]
    00101489  add     edx, dword ptr [rbp + rsi*0x4]
    0010148d  add     edx, dword ptr [rcx + r10*0x1]
    00101491  mov     ecx, dword ptr [rbx + rsi*0x4]
    00101494  add     rsi, 0x1
    00101498  add     edx, eax
    0010149a  rol     edx, cl
    0010149c  add     edx, edi
    0010149e  mov     eax, r9d
    001014a1  mov     r9d, r8d
    001014a4  mov     r8d, edi
    001014a7  mov     edi, edx
    001014a9  mov     ecx, esi
    001014ab  cmp     rsi, 0xf
    001014af  jbe     0x001014d0
    001014b1  cmp     rsi, 0x1f
    001014b5  ja      0x00101470
    001014b7  mov     edx, edi
    001014b9  lea     ecx, [rcx + rcx*0x4 + 0x1]
    001014bd  xor     edx, r8d
    001014c0  and     ecx, 0xf
    001014c3  and     edx, r9d
    001014c6  xor     edx, r8d
    001014c9  jmp     0x00101485
    001014d0  mov     edx, r9d
    001014d3  xor     edx, r8d
    001014d6  and     edx, edi
    001014d8  xor     edx, r9d
    001014db  jmp     0x00101485
    001014e0  lea     edx, [rcx*0x8]
    001014e7  sub     edx, ecx
    001014e9  and     edx, 0xf
    001014ec  lea     rcx, [r11 + rdx*0x4]
    001014f0  mov     edx, r9d
    001014f3  not     edx
    001014f5  or      edx, edi
    001014f7  xor     edx, r8d
    001014fa  add     edx, dword ptr [rbp + rsi*0x4]
    001014fe  add     edx, dword ptr [rcx + r10*0x1]
    00101502  mov     ecx, dword ptr [rbx + rsi*0x4]
    00101505  add     edx, eax
    00101507  add     rsi, 0x1
    0010150b  rol     edx, cl
    0010150d  add     edx, edi
    0010150f  cmp     rsi, 0x40
    00101513  jnz     0x0010149e
    00101515  add     r15d, r9d
    00101518  add     r14d, edx
    0010151b  add     r13d, edi
    0010151e  add     r12d, r8d
    00101521  add     r10, 0x40
    00101525  cmp     dword ptr [rsp + 0xc], r10d
    0010152a  jg      0x00101458
    00101530  mov     dword ptr [0x00104030], r15d
    00101537  mov     dword ptr [0x0010402c], r14d
    0010153e  mov     dword ptr [0x00104028], r13d
    00101545  mov     dword ptr [0x00104024], r12d
    0010154c  mov     rax, qword ptr [rsp + 0x218]
    00101554  sub     rax, qword ptr fs:[0x28]
    0010155d  jnz     0x00101578
    0010155f  add     rsp, 0x228
    00101566  mov     rdi, r11
    00101569  pop     rbx
    0010156a  pop     rbp
    0010156b  pop     r12
    0010156d  pop     r13
    0010156f  pop     r14
    00101571  pop     r15
    00101573  jmp     0x00101960
    00101578  call    0x00101080

benchmark_body.constprop.0:
    00101580  push    r13
    00101582  lea     r13, [0x104040]
    00101589  push    r12
    0010158b  push    rbp
    0010158c  mov     ebp, 0x33
    00101591  push    rbx
    00101592  sub     rsp, 0x8
    00101596  mov     r12, qword ptr [0x001021a0]
    0010159d  nop     dword ptr [rax]
    001015a0  mov     esi, 0xc08
    001015a5  mov     rdi, r13
    001015a8  call    0x00101810
    001015ad  mov     edi, 0x3e8
    001015b2  call    0x00101860
    001015b7  movdqa  xmm3, xmmword ptr [0x00102140]
    001015bf  movdqa  xmm5, xmmword ptr [0x00102190]
    001015c7  mov     rbx, rax
    001015ca  mov     rdx, rax
    001015cd  lea     rax, [rax + 0x3e0]
    001015d4  nop     dword ptr [rax]
    001015d8  movdqa  xmm4, xmmword ptr [0x00102160]
    001015e0  movdqa  xmm2, xmm3
    001015e4  add     rdx, 0x10
    001015e8  paddd   xmm3, xmmword ptr [0x00102150]
    001015f0  movdqa  xmm1, xmm2
    001015f4  movdqa  xmm0, xmm2
    001015f8  paddd   xmm4, xmm2
    001015fc  punpcklwdxmm1, xmm4
    00101600  punpckhwdxmm0, xmm4
    00101604  movdqa  xmm4, xmm1
    00101608  punpcklwdxmm1, xmm0
    0010160c  punpckhwdxmm4, xmm0
    00101610  movdqa  xmm0, xmmword ptr [0x00102170]
    00101618  punpcklwdxmm1, xmm4
    0010161c  paddd   xmm0, xmm2
    00101620  paddd   xmm2, xmmword ptr [0x00102180]
    00101628  pand    xmm1, xmm5
    0010162c  movdqa  xmm4, xmm0
    00101630  punpcklwdxmm0, xmm2
    00101634  punpckhwdxmm4, xmm2
    00101638  movdqa  xmm2, xmm0
    0010163c  punpcklwdxmm0, xmm4
    00101640  punpckhwdxmm2, xmm4
    00101644  punpcklwdxmm0, xmm2
    00101648  pand    xmm0, xmm5
    0010164c  packuswbxmm1, xmm0
    00101650  movups  xmmword ptr [rdx + -0x10], xmm1
    00101654  cmp     rdx, rax
    00101657  jnz     0x001015d8
    0010165d  mov     qword ptr [rbx + 0x3e0], r12
    00101664  mov     rdi, rbx
    00101667  mov     esi, 0x3e8
    0010166c  call    0x00101200
    00101671  mov     rdi, rbx
    00101674  call    0x00101960
    00101679  sub     ebp, 0x1
    0010167c  jnz     0x001015a0
    00101682  mov     eax, dword ptr [0x00104030]
    00101688  xor     eax, dword ptr [0x0010402c]
    0010168e  xor     eax, dword ptr [0x00104028]
    00101694  xor     eax, dword ptr [0x00104024]
    0010169a  add     rsp, 0x8
    0010169e  pop     rbx
    0010169f  pop     rbp
    001016a0  pop     r12
    001016a2  pop     r13
    001016a4  ret     

benchmark_body.constprop.1.isra.0:
    001016b0  test    edi, edi
    001016b2  jle     0x001017c6
    001016b8  push    r14
    001016ba  lea     r14, [0x104040]
    001016c1  push    r13
    001016c3  mov     r13, qword ptr [0x001021a0]
    001016ca  push    r12
    001016cc  mov     r12d, edi
    001016cf  push    rbp
    001016d0  xor     ebp, ebp
    001016d2  push    rbx
    001016d3  nop     dword ptr [rax + rax*0x1]
    001016d8  mov     esi, 0xc08
    001016dd  mov     rdi, r14
    001016e0  call    0x00101810
    001016e5  mov     edi, 0x3e8
    001016ea  call    0x00101860
    001016ef  movdqa  xmm3, xmmword ptr [0x00102140]
    001016f7  movdqa  xmm5, xmmword ptr [0x00102190]
    001016ff  mov     rbx, rax
    00101702  mov     rdx, rax
    00101705  lea     rax, [rax + 0x3e0]
    0010170c  nop     dword ptr [rax]
    00101710  movdqa  xmm4, xmmword ptr [0x00102160]
    00101718  movdqa  xmm2, xmm3
    0010171c  add     rdx, 0x10
    00101720  paddd   xmm3, xmmword ptr [0x00102150]
    00101728  movdqa  xmm1, xmm2
    0010172c  movdqa  xmm0, xmm2
    00101730  paddd   xmm4, xmm2
    00101734  punpcklwdxmm1, xmm4
    00101738  punpckhwdxmm0, xmm4
    0010173c  movdqa  xmm4, xmm1
    00101740  punpcklwdxmm1, xmm0
    00101744  punpckhwdxmm4, xmm0
    00101748  movdqa  xmm0, xmmword ptr [0x00102170]
    00101750  punpcklwdxmm1, xmm4
    00101754  paddd   xmm0, xmm2
    00101758  paddd   xmm2, xmmword ptr [0x00102180]
    00101760  pand    xmm1, xmm5
    00101764  movdqa  xmm4, xmm0
    00101768  punpcklwdxmm0, xmm2
    0010176c  punpckhwdxmm4, xmm2
    00101770  movdqa  xmm2, xmm0
    00101774  punpcklwdxmm0, xmm4
    00101778  punpckhwdxmm2, xmm4
    0010177c  punpcklwdxmm0, xmm2
    00101780  pand    xmm0, xmm5
    00101784  packuswbxmm1, xmm0
    00101788  movups  xmmword ptr [rdx + -0x10], xmm1
    0010178c  cmp     rdx, rax
    0010178f  jnz     0x00101710
    00101795  mov     qword ptr [rbx + 0x3e0], r13
    0010179c  mov     esi, 0x3e8
    001017a1  mov     rdi, rbx
    001017a4  add     ebp, 0x1
    001017a7  call    0x00101200
    001017ac  mov     rdi, rbx
    001017af  call    0x00101960
    001017b4  cmp     ebp, r12d
    001017b7  jnz     0x001016d8
    001017bd  pop     rbx
    001017be  pop     rbp
    001017bf  pop     r12
    001017c1  pop     r13
    001017c3  pop     r14
    001017c5  ret     
    001017c6  ret     

initialise_benchmark:
    001017d0  endbr64 
    001017d4  ret     

verify_benchmark:
    00101800  endbr64 
    00101804  xor     eax, eax
    00101806  cmp     edi, 0x33f673b4
    0010180c  setz    al
    0010180f  ret     

init_heap_beebs:
    00101810  endbr64 
    00101814  test    sil, 0x7
    00101818  jnz     0x00101837
    0010181a  mov     qword ptr [0x00104c58], rdi
    00101821  add     rdi, rsi
    00101824  mov     qword ptr [0x00104c50], rdi
    0010182b  mov     qword ptr [0x00104c48], 0x0
    00101836  ret     
    00101837  push    rax
    00101838  lea     rcx, [0x1021f0]
    0010183f  mov     edx, 0x41
    00101844  lea     rsi, [0x1021a8]
    0010184b  lea     rdi, [0x1021c8]
    00101852  call    0x00101090

malloc_beebs:
    00101860  endbr64 
    00101864  test    rdi, rdi
    00101867  jz      0x001018be
    00101869  mov     rdx, qword ptr [0x00104c58]
    00101870  lea     rax, [rdx + rdi*0x1]
    00101874  add     rdi, qword ptr [0x00104c48]
    0010187b  mov     rsi, rax
    0010187e  and     esi, 0x7
    00101881  jnz     0x001018a0
    00101883  cmp     qword ptr [0x00104c50], rax
    0010188a  mov     qword ptr [0x00104c48], rdi
    00101891  jc      0x001018be
    00101893  mov     qword ptr [0x00104c58], rax
    0010189a  mov     rax, rdx
    0010189d  ret     
    001018a0  mov     ecx, 0x8
    001018a5  sub     rcx, rsi
    001018a8  add     rdi, rcx
    001018ab  add     rax, rcx
    001018ae  cmp     qword ptr [0x00104c50], rax
    001018b5  mov     qword ptr [0x00104c48], rdi
    001018bc  jnc     0x00101893
    001018be  xor     edx, edx
    001018c0  mov     rax, rdx
    001018c3  ret     

calloc_beebs:
    001018d0  endbr64 
    001018d4  mov     rdx, rdi
    001018d7  imul    rdx, rsi
    001018db  test    rdx, rdx
    001018de  jz      0x0010194e
    001018e0  mov     rcx, qword ptr [0x00104c58]
    001018e7  mov     rsi, qword ptr [0x00104c48]
    001018ee  lea     rax, [rcx + rdx*0x1]
    001018f2  add     rsi, rdx
    001018f5  mov     r8, rax
    001018f8  and     r8d, 0x7
    001018fc  jnz     0x00101930
    001018fe  cmp     qword ptr [0x00104c50], rax
    00101905  mov     qword ptr [0x00104c48], rsi
    0010190c  jc      0x0010194e
    0010190e  mov     qword ptr [0x00104c58], rax
    00101915  test    rcx, rcx
    00101918  jz      0x00101950
    0010191a  sub     rsp, 0x8
    0010191e  xor     esi, esi
    00101920  mov     rdi, rcx
    00101923  call    0x001010a0
    00101928  add     rsp, 0x8
    0010192c  ret     
    00101930  mov     edi, 0x8
    00101935  sub     rdi, r8
    00101938  add     rsi, rdi
    0010193b  add     rax, rdi
    0010193e  cmp     qword ptr [0x00104c50], rax
    00101945  mov     qword ptr [0x00104c48], rsi
    0010194c  jnc     0x0010190e
    0010194e  xor     ecx, ecx
    00101950  mov     rax, rcx
    00101953  ret     

free_beebs:
    00101960  endbr64 
    00101964  ret     

initialise_board:
    00101970  endbr64 
    00101974  ret     

start_trigger:
    00101980  endbr64 
    00101984  ret     

stop_trigger:
    00101990  endbr64 
    00101994  ret     
