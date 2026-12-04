main:
    00101080  endbr64 
    00101084  push    rbx
    00101085  sub     rsp, 0x150
    0010108c  movdqa  xmm1, xmmword ptr [0x00103010]
    00101094  movdqa  xmm0, xmmword ptr [0x00103090]
    0010109c  mov     rax, qword ptr fs:[0x28]
    001010a5  mov     qword ptr [rsp + 0x148], rax
    001010ad  xor     eax, eax
    001010af  mov     rbx, rsp
    001010b2  lea     rsi, [rsp + 0x110]
    001010ba  movaps  xmmword ptr [rsp + 0x80], xmm1
    001010c2  movdqa  xmm1, xmmword ptr [0x00103020]
    001010ca  mov     rdi, rbx
    001010cd  movaps  xmmword ptr [rsp + 0x110], xmm0
    001010d5  movaps  xmmword ptr [rsp + 0x90], xmm1
    001010dd  movdqa  xmm1, xmmword ptr [0x00103030]
    001010e5  movaps  xmmword ptr [rsp + 0x120], xmm0
    001010ed  movdqa  xmm0, xmmword ptr [0x001030a0]
    001010f5  movaps  xmmword ptr [rsp + 0xa0], xmm1
    001010fd  movdqa  xmm1, xmmword ptr [0x00103040]
    00101105  movaps  xmmword ptr [rsp + 0x130], xmm0
    0010110d  movaps  xmmword ptr [rsp + 0xb0], xmm1
    00101115  movdqa  xmm1, xmmword ptr [0x00103050]
    0010111d  movaps  xmmword ptr [rsp + 0xc0], xmm1
    00101125  movdqa  xmm1, xmmword ptr [0x00103060]
    0010112d  movaps  xmmword ptr [rsp + 0xd0], xmm1
    00101135  movdqa  xmm1, xmmword ptr [0x00103070]
    0010113d  movaps  xmmword ptr [rsp + 0xe0], xmm1
    00101145  movdqa  xmm1, xmmword ptr [0x00103080]
    0010114d  movaps  xmmword ptr [rsp + 0xf0], xmm1
    00101155  call    0x001013b0
    0010115a  lea     rsi, [rsp + 0x80]
    00101162  mov     edx, 0x80
    00101167  mov     rdi, rbx
    0010116a  call    0x00101070
    0010116f  test    eax, eax
    00101171  jnz     0x001011d2
    00101173  lea     rdx, [rsp + 0x100]
    0010117b  lea     rsi, [rsp + 0x120]
    00101183  mov     rdi, rbx
    00101186  call    0x00101820
    0010118b  mov     rax, qword ptr [rsp + 0x100]
    00101193  mov     rdx, qword ptr [rsp + 0x108]
    0010119b  xor     rax, qword ptr [rsp + 0x130]
    001011a3  xor     rdx, qword ptr [rsp + 0x138]
    001011ab  or      rax, rdx
    001011ae  setnz   al
    001011b1  movzx   eax, al
    001011b4  neg     eax
    001011b6  mov     rdx, qword ptr [rsp + 0x148]
    001011be  sub     rdx, qword ptr fs:[0x28]
    001011c7  jnz     0x001011d7
    001011c9  add     rsp, 0x150
    001011d0  pop     rbx
    001011d1  ret     
    001011d2  or      eax, 0xffffffff
    001011d5  jmp     0x001011b6
    001011d7  call    0x00101060

sms4_init_sbox32:
    001012d0  endbr64 
    001012d4  lea     rsi, [0x185040]
    001012db  lea     rdx, [0x145040]
    001012e2  pxor    xmm6, xmm6
    001012e6  mov     rdi, rsi
    001012e9  lea     rcx, [0x105040]
    001012f0  lea     r8, [rdx + 0x40000]
    001012f7  pxor    xmm4, xmm4
    001012fb  nop     dword ptr [rax + rax*0x1]
    00101300  movzx   eax, byte ptr [rdi]
    00101303  shl     eax, 0x8
    00101306  movd    xmm5, eax
    0010130a  xor     eax, eax
    0010130c  punpcklwdxmm5, xmm5
    00101310  pshufd  xmm5, xmm5, 0x0
    00101315  nop     dword ptr [rax]
    00101318  movdqa  xmm0, xmmword ptr [rsi + rax*0x1]
    0010131d  movdqa  xmm1, xmm0
    00101321  punpckhbwxmm0, xmm6
    00101325  punpcklbwxmm1, xmm6
    00101329  por     xmm0, xmm5
    0010132d  por     xmm1, xmm5
    00101331  movdqa  xmm2, xmm0
    00101335  punpckhwdxmm0, xmm4
    00101339  movdqa  xmm3, xmm1
    0010133d  punpcklwdxmm2, xmm4
    00101341  punpckhwdxmm1, xmm4
    00101345  movaps  xmmword ptr [rdx + rax*0x4 + 0x30], xmm0
    0010134a  punpcklwdxmm3, xmm4
    0010134e  movaps  xmmword ptr [rdx + rax*0x4 + 0x10], xmm1
    00101353  pslld   xmm0, 0x10
    00101358  movaps  xmmword ptr [rdx + rax*0x4], xmm3
    0010135c  pslld   xmm1, 0x10
    00101361  pslld   xmm3, 0x10
    00101366  movaps  xmmword ptr [rdx + rax*0x4 + 0x20], xmm2
    0010136b  pslld   xmm2, 0x10
    00101370  movaps  xmmword ptr [rcx + rax*0x4], xmm3
    00101374  movaps  xmmword ptr [rcx + rax*0x4 + 0x10], xmm1
    00101379  movaps  xmmword ptr [rcx + rax*0x4 + 0x20], xmm2
    0010137e  movaps  xmmword ptr [rcx + rax*0x4 + 0x30], xmm0
    00101383  add     rax, 0x10
    00101387  cmp     rax, 0x100
    0010138d  jnz     0x00101318
    0010138f  add     rdx, 0x400
    00101396  add     rdi, 0x1
    0010139a  add     rcx, 0x400
    001013a1  cmp     rdx, r8
    001013a4  jnz     0x00101300
    001013aa  ret     

sms4_set_encrypt_key:
    001013b0  endbr64 
    001013b4  movzx   ecx, byte ptr [rsi + 0x4]
    001013b8  mov     rdx, rsi
    001013bb  movzx   esi, byte ptr [rsi + 0x7]
    001013bf  mov     rax, rdi
    001013c2  movzx   edi, byte ptr [rdx + 0xb]
    001013c6  movzx   r8d, byte ptr [rdx + 0xf]
    001013cb  shl     ecx, 0x18
    001013ce  movzx   r9d, byte ptr [rdx + 0x3]
    001013d3  lea     esi, [rcx + rsi*0x1 + -0x10325477]
    001013da  movzx   ecx, byte ptr [rdx + 0x5]
    001013de  shl     ecx, 0x10
    001013e1  add     esi, ecx
    001013e3  movzx   ecx, byte ptr [rdx + 0x6]
    001013e7  shl     ecx, 0x8
    001013ea  add     esi, ecx
    001013ec  movzx   ecx, byte ptr [rdx + 0x8]
    001013f0  shl     ecx, 0x18
    001013f3  lea     edi, [rcx + rdi*0x1 + -0x67452302]
    001013fa  movzx   ecx, byte ptr [rdx + 0x9]
    001013fe  shl     ecx, 0x10
    00101401  add     edi, ecx
    00101403  movzx   ecx, byte ptr [rdx + 0xa]
    00101407  shl     ecx, 0x8
    0010140a  add     edi, ecx
    0010140c  movzx   ecx, byte ptr [rdx + 0xc]
    00101410  shl     ecx, 0x18
    00101413  lea     r8d, [rcx + r8*0x1 + 0x10325476]
    0010141b  movzx   ecx, byte ptr [rdx + 0xd]
    0010141f  shl     ecx, 0x10
    00101422  add     r8d, ecx
    00101425  movzx   ecx, byte ptr [rdx + 0xe]
    00101429  shl     ecx, 0x8
    0010142c  add     r8d, ecx
    0010142f  movzx   ecx, byte ptr [rdx]
    00101432  shl     ecx, 0x18
    00101435  lea     ecx, [rcx + r9*0x1 + 0x500cda57]
    0010143d  movzx   r9d, byte ptr [rdx + 0x1]
    00101442  movzx   edx, byte ptr [rdx + 0x2]
    00101446  shl     r9d, 0x10
    0010144a  shl     edx, 0x8
    0010144d  add     ecx, r9d
    00101450  add     ecx, edx
    00101452  lea     edx, [rsi + rdi*0x1 + -0x3e423112]
    00101459  add     ecx, esi
    0010145b  lea     esi, [rdi + r8*0x1]
    0010145f  mov     dword ptr [rax + 0x4], edx
    00101462  lea     edi, [rsi + 0x4787c62a]
    00101468  lea     r9d, [r8 + rcx*0x1 + -0x2b96aff]
    00101470  mov     dword ptr [rax], ecx
    00101472  mov     dword ptr [rax + 0x8], edi
    00101475  add     edi, edx
    00101477  lea     ecx, [rcx + rdx*0x1 + -0x74bb0851]
    0010147e  lea     r8d, [rsi + r9*0x1 + 0x452037bd]
    00101486  lea     r10d, [rdi + -0x76a32842]
    0010148d  lea     edx, [r9 + rcx*0x1 + 0x49b40821]
    00101495  add     edi, r8d
    00101498  mov     dword ptr [rax + 0xc], r9d
    0010149c  lea     esi, [rcx + r10*0x1]
    001014a0  mov     dword ptr [rax + 0x10], ecx
    001014a3  lea     ecx, [r8 + rdx*0x1 + 0x2441453]
    001014ab  lea     r9d, [rsi + -0x3fbf4cc0]
    001014b2  mov     dword ptr [rax + 0x14], r10d
    001014b6  lea     r10d, [rdi + 0x73139f68]
    001014bd  mov     dword ptr [rax + 0x18], r8d
    001014c1  lea     r8d, [rdx + r9*0x1]
    001014c5  add     esi, r10d
    001014c8  mov     dword ptr [rax + 0x20], r9d
    001014cc  lea     r9d, [r8 + -0x182c0438]
    001014d3  mov     dword ptr [rax + 0x1c], edx
    001014d6  lea     edx, [rdi + rcx*0x1 + -0x47924bab]
    001014dd  lea     edi, [rcx + r9*0x1]
    001014e1  mov     dword ptr [rax + 0x24], r10d
    001014e5  lea     r10d, [rsi + -0x7c8844ea]
    001014ec  add     r8d, r10d
    001014ef  mov     dword ptr [rax + 0x2c], r9d
    001014f3  lea     r9d, [rdi + -0x3105c08]
    001014fa  mov     dword ptr [rax + 0x28], ecx
    001014fd  lea     ecx, [rsi + rdx*0x1 + 0xae9b197]
    00101504  lea     esi, [rdx + r9*0x1]
    00101508  mov     dword ptr [rax + 0x30], r10d
    0010150c  lea     r10d, [r8 + 0x74fe4852]
    00101513  mov     dword ptr [rax + 0x38], r9d
    00101517  add     edi, r10d
    0010151a  lea     r9d, [rsi + -0x21ac7f4]
    00101521  mov     dword ptr [rax + 0x34], edx
    00101524  lea     edx, [r8 + rcx*0x1 + 0x33be04c2]
    0010152c  mov     dword ptr [rax + 0x3c], r10d
    00101530  lea     r10d, [rdi + 0x48ce73a1]
    00101537  lea     edi, [rdx + rdi*0x1 + 0x2faa0d86]
    0010153e  mov     dword ptr [rax + 0x40], ecx
    00101541  add     ecx, r9d
    00101544  add     esi, r10d
    00101547  mov     dword ptr [rax + 0x44], r9d
    0010154b  lea     r9d, [rcx + -0x155ed806]
    00101552  lea     r8d, [rsi + 0x26d5511]
    00101559  mov     dword ptr [rax + 0x4c], edx
    0010155c  add     edx, r9d
    0010155f  add     ecx, r8d
    00101562  lea     esi, [rdi + rsi*0x1 + -0xff0ab6]
    00101569  mov     dword ptr [rax + 0x50], r9d
    0010156d  lea     r9d, [rdx + -0x3b53a99b]
    00101574  mov     dword ptr [rax + 0x54], r8d
    00101578  lea     r8d, [rcx + 0x2dcc2791]
    0010157f  lea     ecx, [rsi + rcx*0x1 + 0x2bf90e71]
    00101586  mov     dword ptr [rax + 0x58], edi
    00101589  add     edi, r9d
    0010158c  add     edx, r8d
    0010158f  mov     dword ptr [rax + 0x5c], r9d
    00101593  lea     r9d, [rdi + -0x70f3336e]
    0010159a  mov     dword ptr [rax + 0x60], r8d
    0010159e  lea     r8d, [rdx + 0x4a30b436]
    001015a5  lea     edx, [rcx + rdx*0x1 + 0x35b787c7]
    001015ac  mov     dword ptr [rax + 0x64], esi
    001015af  lea     esi, [rsi + r9*0x1 + 0x4e0811a1]
    001015b7  mov     dword ptr [rax + 0x74], esi
    001015ba  lea     esi, [rdi + r8*0x1 + 0x4c47bec7]
    001015c2  mov     dword ptr [rax + 0x48], r10d
    001015c6  mov     dword ptr [rax + 0x68], r9d
    001015ca  mov     dword ptr [rax + 0x6c], r8d
    001015ce  mov     dword ptr [rax + 0x70], ecx
    001015d1  mov     dword ptr [rax + 0x78], esi
    001015d4  mov     dword ptr [rax + 0x7c], edx
    001015d7  ret     

sms4_set_decrypt_key:
    001015e0  endbr64 
    001015e4  movzx   ecx, byte ptr [rsi + 0x4]
    001015e8  mov     rdx, rsi
    001015eb  movzx   esi, byte ptr [rsi + 0x7]
    001015ef  mov     rax, rdi
    001015f2  movzx   edi, byte ptr [rdx + 0xb]
    001015f6  movzx   r8d, byte ptr [rdx + 0xf]
    001015fb  shl     ecx, 0x18
    001015fe  movzx   r9d, byte ptr [rdx + 0x3]
    00101603  lea     esi, [rcx + rsi*0x1 + -0x10325477]
    0010160a  movzx   ecx, byte ptr [rdx + 0x5]
    0010160e  shl     ecx, 0x10
    00101611  add     esi, ecx
    00101613  movzx   ecx, byte ptr [rdx + 0x6]
    00101617  shl     ecx, 0x8
    0010161a  add     esi, ecx
    0010161c  movzx   ecx, byte ptr [rdx + 0x8]
    00101620  shl     ecx, 0x18
    00101623  lea     edi, [rcx + rdi*0x1 + -0x67452302]
    0010162a  movzx   ecx, byte ptr [rdx + 0x9]
    0010162e  shl     ecx, 0x10
    00101631  add     edi, ecx
    00101633  movzx   ecx, byte ptr [rdx + 0xa]
    00101637  shl     ecx, 0x8
    0010163a  add     edi, ecx
    0010163c  movzx   ecx, byte ptr [rdx + 0xc]
    00101640  shl     ecx, 0x18
    00101643  lea     r8d, [rcx + r8*0x1 + 0x10325476]
    0010164b  movzx   ecx, byte ptr [rdx + 0xd]
    0010164f  shl     ecx, 0x10
    00101652  add     r8d, ecx
    00101655  movzx   ecx, byte ptr [rdx + 0xe]
    00101659  shl     ecx, 0x8
    0010165c  add     r8d, ecx
    0010165f  movzx   ecx, byte ptr [rdx]
    00101662  shl     ecx, 0x18
    00101665  lea     ecx, [rcx + r9*0x1 + 0x500cda57]
    0010166d  movzx   r9d, byte ptr [rdx + 0x1]
    00101672  movzx   edx, byte ptr [rdx + 0x2]
    00101676  shl     r9d, 0x10
    0010167a  shl     edx, 0x8
    0010167d  add     ecx, r9d
    00101680  add     ecx, edx
    00101682  lea     edx, [rsi + rdi*0x1 + -0x3e423112]
    00101689  add     ecx, esi
    0010168b  lea     esi, [rdi + r8*0x1]
    0010168f  mov     dword ptr [rax + 0x78], edx
    00101692  lea     edi, [rsi + 0x4787c62a]
    00101698  lea     r9d, [r8 + rcx*0x1 + -0x2b96aff]
    001016a0  mov     dword ptr [rax + 0x7c], ecx
    001016a3  mov     dword ptr [rax + 0x74], edi
    001016a6  add     edi, edx
    001016a8  lea     r8d, [rsi + r9*0x1 + 0x452037bd]
    001016b0  lea     ecx, [rcx + rdx*0x1 + -0x74bb0851]
    001016b7  lea     r10d, [rdi + -0x76a32842]
    001016be  add     edi, r8d
    001016c1  lea     edx, [r9 + rcx*0x1 + 0x49b40821]
    001016c9  mov     dword ptr [rax + 0x70], r9d
    001016cd  lea     esi, [rcx + r10*0x1]
    001016d1  lea     r9d, [rdi + 0x73139f68]
    001016d8  mov     dword ptr [rax + 0x68], r10d
    001016dc  lea     r10d, [rsi + -0x3fbf4cc0]
    001016e3  mov     dword ptr [rax + 0x6c], ecx
    001016e6  add     esi, r9d
    001016e9  lea     ecx, [r8 + rdx*0x1 + 0x2441453]
    001016f1  mov     dword ptr [rax + 0x64], r8d
    001016f5  lea     r8d, [rdx + r10*0x1]
    001016f9  mov     dword ptr [rax + 0x5c], r10d
    001016fd  lea     r10d, [r8 + -0x182c0438]
    00101704  mov     dword ptr [rax + 0x58], r9d
    00101708  lea     r9d, [rsi + -0x7c8844ea]
    0010170f  add     r8d, r9d
    00101712  mov     dword ptr [rax + 0x60], edx
    00101715  lea     edx, [rdi + rcx*0x1 + -0x47924bab]
    0010171c  lea     edi, [rcx + r10*0x1]
    00101720  mov     dword ptr [rax + 0x50], r10d
    00101724  lea     r10d, [rdi + -0x3105c08]
    0010172b  mov     dword ptr [rax + 0x4c], r9d
    0010172f  lea     r9d, [r8 + 0x74fe4852]
    00101736  mov     dword ptr [rax + 0x54], ecx
    00101739  add     edi, r9d
    0010173c  lea     ecx, [rsi + rdx*0x1 + 0xae9b197]
    00101743  lea     esi, [rdx + r10*0x1]
    00101747  mov     dword ptr [rax + 0x44], r10d
    0010174b  lea     r10d, [rsi + -0x21ac7f4]
    00101752  mov     dword ptr [rax + 0x40], r9d
    00101756  lea     r9d, [rdi + 0x48ce73a1]
    0010175d  mov     dword ptr [rax + 0x48], edx
    00101760  add     esi, r9d
    00101763  lea     edx, [r8 + rcx*0x1 + 0x33be04c2]
    0010176b  mov     dword ptr [rax + 0x3c], ecx
    0010176e  add     ecx, r10d
    00101771  lea     edi, [rdi + rdx*0x1 + 0x2faa0d86]
    00101778  lea     r8d, [rcx + -0x155ed806]
    0010177f  mov     dword ptr [rax + 0x34], r9d
    00101783  lea     r9d, [rsi + 0x26d5511]
    0010178a  add     ecx, r9d
    0010178d  mov     dword ptr [rax + 0x30], edx
    00101790  add     edx, r8d
    00101793  lea     esi, [rsi + rdi*0x1 + -0xff0ab6]
    0010179a  mov     dword ptr [rax + 0x2c], r8d
    0010179e  lea     r8d, [rdx + -0x3b53a99b]
    001017a5  mov     dword ptr [rax + 0x28], r9d
    001017a9  lea     r9d, [rcx + 0x2dcc2791]
    001017b0  lea     ecx, [rcx + rsi*0x1 + 0x2bf90e71]
    001017b7  add     edx, r9d
    001017ba  mov     dword ptr [rax + 0x24], edi
    001017bd  add     edi, r8d
    001017c0  movd    xmm2, ecx
    001017c4  mov     dword ptr [rax + 0x20], r8d
    001017c8  lea     r8d, [rdi + -0x70f3336e]
    001017cf  mov     dword ptr [rax + 0x1c], r9d
    001017d3  lea     r9d, [rdx + 0x4a30b436]
    001017da  lea     edx, [rdx + rcx*0x1 + 0x35b787c7]
    001017e1  movd    xmm0, edx
    001017e5  mov     dword ptr [rax + 0x18], esi
    001017e8  lea     edx, [rdi + r9*0x1 + 0x4c47bec7]
    001017f0  lea     esi, [rsi + r8*0x1 + 0x4e0811a1]
    001017f8  movd    xmm1, esi
    001017fc  movd    xmm3, edx
    00101800  mov     dword ptr [rax + 0x38], r10d
    00101804  punpckldqxmm1, xmm2
    00101808  punpckldqxmm0, xmm3
    0010180c  mov     dword ptr [rax + 0x14], r8d
    00101810  punpcklqdqxmm0, xmm1
    00101814  mov     dword ptr [rax + 0x10], r9d
    00101818  movups  xmmword ptr [rax], xmm0
    0010181b  ret     

sms4_encrypt:
    00101820  endbr64 
    00101824  push    r15
    00101826  mov     r15, rdx
    00101829  mov     rax, rdi
    0010182c  push    r14
    0010182e  push    r13
    00101830  push    r12
    00101832  push    rbp
    00101833  push    rbx
    00101834  mov     ecx, dword ptr [rdi]
    00101836  mov     r10d, dword ptr [rsi]
    00101839  mov     edx, dword ptr [rsi + 0x4]
    0010183c  mov     r9d, dword ptr [rsi + 0x8]
    00101840  mov     r8d, dword ptr [rsi + 0xc]
    00101844  lea     esi, [rcx + -0x28955b88]
    0010184a  mov     edi, esi
    0010184c  mov     r11d, esi
    0010184f  mov     ecx, dword ptr [rax + 0x4]
    00101852  bswap   edx
    00101854  rol     r11d, 0xa
    00101858  rol     edi, 0x2
    0010185b  bswap   r9d
    0010185e  bswap   r8d
    00101861  add     edi, r11d
    00101864  mov     r11d, esi
    00101867  bswap   r10d
    0010186a  and     r10d, edx
    0010186d  add     edi, esi
    0010186f  ror     r11d, 0xe
    00101873  and     edx, r9d
    00101876  mov     ebx, dword ptr [rax + 0x24]
    00101879  add     edi, r11d
    0010187c  ror     esi, 0x8
    0010187f  add     edi, esi
    00101881  add     edi, r9d
    00101884  add     edi, r8d
    00101887  add     edi, r10d
    0010188a  lea     r10d, [rcx + 0x242070db]
    00101891  mov     ecx, dword ptr [rax + 0x8]
    00101894  mov     esi, r10d
    00101897  mov     r11d, r10d
    0010189a  rol     r11d, 0xa
    0010189e  rol     esi, 0x2
    001018a1  add     esi, r11d
    001018a4  mov     r11d, r10d
    001018a7  add     esi, r10d
    001018aa  ror     r11d, 0xe
    001018ae  add     esi, r11d
    001018b1  ror     r10d, 0x8
    001018b5  add     esi, r10d
    001018b8  lea     r10d, [rcx + -0xa83f051]
    001018bf  mov     ecx, dword ptr [rax + 0xc]
    001018c2  add     esi, r8d
    001018c5  mov     r11d, r10d
    001018c8  add     esi, edx
    001018ca  mov     edx, r10d
    001018cd  rol     r11d, 0xa
    001018d1  rol     edx, 0x2
    001018d4  add     esi, edi
    001018d6  add     edx, r11d
    001018d9  mov     r11d, r10d
    001018dc  add     edx, r10d
    001018df  ror     r11d, 0xe
    001018e3  add     edx, r11d
    001018e6  ror     r10d, 0x8
    001018ea  add     edx, r10d
    001018ed  and     r9d, r8d
    001018f0  lea     r10d, [rcx + -0x57cfb9ed]
    001018f7  mov     ecx, dword ptr [rax + 0x10]
    001018fa  add     edx, r9d
    001018fd  mov     r11d, r10d
    00101900  mov     r9d, r10d
    00101903  and     r8d, edi
    00101906  rol     r11d, 0xa
    0010190a  rol     r9d, 0x2
    0010190e  add     edx, edi
    00101910  and     edi, esi
    00101912  add     r9d, r11d
    00101915  mov     r11d, r10d
    00101918  add     edx, esi
    0010191a  add     r9d, r10d
    0010191d  ror     r11d, 0xe
    00101921  add     r9d, r11d
    00101924  ror     r10d, 0x8
    00101928  add     r9d, r10d
    0010192b  lea     r10d, [rcx + 0x698098d8]
    00101932  mov     ecx, dword ptr [rax + 0x14]
    00101935  add     r9d, esi
    00101938  mov     r11d, r10d
    0010193b  add     r9d, r8d
    0010193e  mov     r8d, r10d
    00101941  rol     r11d, 0xa
    00101945  rol     r8d, 0x2
    00101949  add     r9d, edx
    0010194c  add     r8d, r11d
    0010194f  mov     r11d, r10d
    00101952  add     r8d, r10d
    00101955  ror     r11d, 0xe
    00101959  add     r8d, r11d
    0010195c  ror     r10d, 0x8
    00101960  add     r8d, r10d
    00101963  lea     r10d, [rcx + -0xa44f]
    0010196a  mov     ecx, dword ptr [rax + 0x18]
    0010196d  add     r8d, edx
    00101970  mov     r11d, r10d
    00101973  add     r8d, edi
    00101976  mov     edi, r10d
    00101979  rol     r11d, 0xa
    0010197d  rol     edi, 0x2
    00101980  add     r8d, r9d
    00101983  add     edi, r11d
    00101986  mov     r11d, r10d
    00101989  add     edi, r10d
    0010198c  ror     r11d, 0xe
    00101990  and     esi, edx
    00101992  and     edx, r9d
    00101995  add     edi, r11d
    00101998  ror     r10d, 0x8
    0010199c  add     edi, r10d
    0010199f  lea     r10d, [rcx + 0x6b901122]
    001019a6  mov     ecx, dword ptr [rax + 0x1c]
    001019a9  add     edi, esi
    001019ab  mov     r11d, r10d
    001019ae  mov     esi, r10d
    001019b1  rol     r11d, 0xa
    001019b5  rol     esi, 0x2
    001019b8  add     edi, r9d
    001019bb  and     r9d, r8d
    001019be  add     esi, r11d
    001019c1  mov     r11d, r10d
    001019c4  add     edi, r8d
    001019c7  add     esi, r10d
    001019ca  ror     r11d, 0xe
    001019ce  add     esi, r11d
    001019d1  ror     r10d, 0x8
    001019d5  add     esi, r10d
    001019d8  lea     r10d, [rcx + -0x5986bc72]
    001019df  mov     ecx, dword ptr [rax + 0x20]
    001019e2  add     esi, r8d
    001019e5  mov     r11d, r10d
    001019e8  add     esi, edx
    001019ea  mov     edx, r10d
    001019ed  rol     r11d, 0xa
    001019f1  rol     edx, 0x2
    001019f4  add     esi, edi
    001019f6  add     edx, r11d
    001019f9  mov     r11d, r10d
    001019fc  add     edx, r10d
    001019ff  ror     r11d, 0xe
    00101a03  add     edx, r11d
    00101a06  ror     r10d, 0x8
    00101a0a  add     edx, r10d
    00101a0d  lea     r10d, [rcx + -0x9e1da9e]
    00101a14  mov     ecx, dword ptr [rax + 0x28]
    00101a17  add     edx, edi
    00101a19  mov     r11d, r10d
    00101a1c  add     edx, r9d
    00101a1f  mov     r9d, r10d
    00101a22  add     edx, esi
    00101a24  rol     r9d, 0x2
    00101a28  and     r8d, edi
    00101a2b  and     edi, esi
    00101a2d  rol     r11d, 0xa
    00101a31  add     r9d, r11d
    00101a34  mov     r11d, r10d
    00101a37  add     r9d, r10d
    00101a3a  ror     r11d, 0xe
    00101a3e  add     r9d, r11d
    00101a41  ror     r10d, 0x8
    00101a45  add     r9d, r10d
    00101a48  lea     r10d, [rbx + 0x265e5a51]
    00101a4f  mov     ebx, dword ptr [rax + 0x2c]
    00101a52  add     r9d, r8d
    00101a55  mov     r11d, r10d
    00101a58  mov     r8d, r10d
    00101a5b  rol     r11d, 0xa
    00101a5f  rol     r8d, 0x2
    00101a63  add     r9d, esi
    00101a66  add     r8d, r11d
    00101a69  mov     r11d, r10d
    00101a6c  add     r9d, edx
    00101a6f  add     r8d, r10d
    00101a72  ror     r11d, 0xe
    00101a76  add     r8d, r11d
    00101a79  ror     r10d, 0x8
    00101a7d  add     r8d, r10d
    00101a80  lea     r10d, [rcx + -0x29d0efa3]
    00101a87  mov     ecx, dword ptr [rax + 0x30]
    00101a8a  add     r8d, edx
    00101a8d  mov     r11d, r10d
    00101a90  add     r8d, edi
    00101a93  mov     edi, r10d
    00101a96  rol     r11d, 0xa
    00101a9a  rol     edi, 0x2
    00101a9d  add     r8d, r9d
    00101aa0  add     edi, r11d
    00101aa3  mov     r11d, r10d
    00101aa6  add     edi, r10d
    00101aa9  ror     r11d, 0xe
    00101aad  add     edi, r11d
    00101ab0  ror     r10d, 0x8
    00101ab4  add     edi, r10d
    00101ab7  lea     r10d, [rbx + -0x275e197f]
    00101abe  mov     ebx, dword ptr [rax + 0x34]
    00101ac1  add     edi, r9d
    00101ac4  and     esi, edx
    00101ac6  mov     r11d, r10d
    00101ac9  and     edx, r9d
    00101acc  add     edi, esi
    00101ace  mov     esi, r10d
    00101ad1  rol     r11d, 0xa
    00101ad5  and     r9d, r8d
    00101ad8  rol     esi, 0x2
    00101adb  add     edi, r8d
    00101ade  add     esi, r11d
    00101ae1  mov     r11d, r10d
    00101ae4  add     esi, r10d
    00101ae7  ror     r11d, 0xe
    00101aeb  add     esi, r11d
    00101aee  ror     r10d, 0x8
    00101af2  add     esi, r10d
    00101af5  lea     r10d, [rcx + 0x21e1cde6]
    00101afc  mov     ecx, dword ptr [rax + 0x38]
    00101aff  add     esi, edx
    00101b01  mov     r11d, r10d
    00101b04  mov     edx, r10d
    00101b07  rol     r11d, 0xa
    00101b0b  rol     edx, 0x2
    00101b0e  add     esi, r8d
    00101b11  add     edx, r11d
    00101b14  mov     r11d, r10d
    00101b17  add     esi, edi
    00101b19  add     edx, r10d
    00101b1c  ror     r11d, 0xe
    00101b20  add     edx, r11d
    00101b23  ror     r10d, 0x8
    00101b27  add     edx, r10d
    00101b2a  lea     r10d, [rbx + -0xb2af279]
    00101b31  mov     ebx, dword ptr [rax + 0x3c]
    00101b34  add     edx, edi
    00101b36  mov     r11d, r10d
    00101b39  add     edx, r9d
    00101b3c  mov     r9d, r10d
    00101b3f  rol     r11d, 0xa
    00101b43  rol     r9d, 0x2
    00101b47  add     edx, esi
    00101b49  add     r9d, r11d
    00101b4c  mov     r11d, r10d
    00101b4f  add     r9d, r10d
    00101b52  ror     r11d, 0xe
    00101b56  and     r8d, edi
    00101b59  and     edi, esi
    00101b5b  add     r9d, r11d
    00101b5e  ror     r10d, 0x8
    00101b62  add     r9d, r10d
    00101b65  lea     r10d, [rcx + -0x561c16fb]
    00101b6c  mov     ecx, dword ptr [rax + 0x40]
    00101b6f  add     r9d, esi
    00101b72  mov     r11d, r10d
    00101b75  and     esi, edx
    00101b77  add     r9d, r8d
    00101b7a  mov     r8d, r10d
    00101b7d  rol     r11d, 0xa
    00101b81  rol     r8d, 0x2
    00101b85  add     r9d, edx
    00101b88  add     r8d, r11d
    00101b8b  mov     r11d, r10d
    00101b8e  add     r8d, r10d
    00101b91  ror     r11d, 0xe
    00101b95  add     r8d, r11d
    00101b98  ror     r10d, 0x8
    00101b9c  add     r8d, r10d
    00101b9f  lea     r10d, [rbx + 0x676f02d9]
    00101ba6  mov     ebx, dword ptr [rax + 0x44]
    00101ba9  add     r8d, edi
    00101bac  mov     r11d, r10d
    00101baf  mov     edi, r10d
    00101bb2  rol     r11d, 0xa
    00101bb6  rol     edi, 0x2
    00101bb9  add     r8d, edx
    00101bbc  add     edi, r11d
    00101bbf  mov     r11d, r10d
    00101bc2  add     r8d, r9d
    00101bc5  add     edi, r10d
    00101bc8  ror     r11d, 0xe
    00101bcc  add     edi, r11d
    00101bcf  ror     r10d, 0x8
    00101bd3  add     edi, r10d
    00101bd6  lea     r10d, [rcx + -0x5c6be]
    00101bdd  mov     ecx, dword ptr [rax + 0x48]
    00101be0  add     edi, r9d
    00101be3  mov     r11d, r10d
    00101be6  add     edi, esi
    00101be8  mov     esi, r10d
    00101beb  add     edi, r8d
    00101bee  rol     esi, 0x2
    00101bf1  and     edx, r9d
    00101bf4  and     r9d, r8d
    00101bf7  rol     r11d, 0xa
    00101bfb  add     esi, r11d
    00101bfe  mov     r11d, r10d
    00101c01  add     esi, r10d
    00101c04  ror     r11d, 0xe
    00101c08  add     esi, r11d
    00101c0b  ror     r10d, 0x8
    00101c0f  add     esi, r10d
    00101c12  lea     r10d, [rbx + 0x6d9d6122]
    00101c19  mov     ebx, dword ptr [rax + 0x4c]
    00101c1c  add     esi, r8d
    00101c1f  mov     r11d, r10d
    00101c22  add     esi, edx
    00101c24  mov     edx, r10d
    00101c27  rol     r11d, 0xa
    00101c2b  rol     edx, 0x2
    00101c2e  add     esi, edi
    00101c30  add     edx, r11d
    00101c33  mov     r11d, r10d
    00101c36  add     edx, r10d
    00101c39  ror     r11d, 0xe
    00101c3d  add     edx, r11d
    00101c40  ror     r10d, 0x8
    00101c44  add     edx, r10d
    00101c47  lea     r10d, [rcx + -0x5b4115bc]
    00101c4e  mov     ecx, dword ptr [rax + 0x50]
    00101c51  add     edx, r9d
    00101c54  mov     r11d, r10d
    00101c57  mov     r9d, r10d
    00101c5a  rol     r11d, 0xa
    00101c5e  rol     r9d, 0x2
    00101c62  add     edx, edi
    00101c64  add     r9d, r11d
    00101c67  mov     r11d, r10d
    00101c6a  add     edx, esi
    00101c6c  add     r9d, r10d
    00101c6f  ror     r11d, 0xe
    00101c73  add     r9d, r11d
    00101c76  ror     r10d, 0x8
    00101c7a  add     r9d, r10d
    00101c7d  lea     r10d, [rbx + -0x944b4a0]
    00101c84  mov     ebx, dword ptr [rax + 0x54]
    00101c87  add     r9d, esi
    00101c8a  and     r8d, edi
    00101c8d  mov     r11d, r10d
    00101c90  and     edi, esi
    00101c92  add     r9d, r8d
    00101c95  mov     r8d, r10d
    00101c98  rol     r11d, 0xa
    00101c9c  and     esi, edx
    00101c9e  rol     r8d, 0x2
    00101ca2  add     r9d, edx
    00101ca5  add     r8d, r11d
    00101ca8  mov     r11d, r10d
    00101cab  add     r8d, r10d
    00101cae  ror     r11d, 0xe
    00101cb2  add     r8d, r11d
    00101cb5  ror     r10d, 0x8
    00101cb9  add     r8d, r10d
    00101cbc  lea     r10d, [rcx + 0x289b7ec6]
    00101cc3  mov     ecx, dword ptr [rax + 0x58]
    00101cc6  add     r8d, edx
    00101cc9  mov     r11d, r10d
    00101ccc  add     r8d, edi
    00101ccf  mov     edi, r10d
    00101cd2  rol     r11d, 0xa
    00101cd6  rol     edi, 0x2
    00101cd9  add     r8d, r9d
    00101cdc  add     edi, r11d
    00101cdf  mov     r11d, r10d
    00101ce2  add     edi, r10d
    00101ce5  ror     r11d, 0xe
    00101ce9  add     edi, r11d
    00101cec  ror     r10d, 0x8
    00101cf0  add     edi, r10d
    00101cf3  lea     r10d, [rbx + -0x2b10cf7b]
    00101cfa  mov     ebx, dword ptr [rax + 0x5c]
    00101cfd  add     edi, esi
    00101cff  mov     r11d, r10d
    00101d02  mov     esi, r10d
    00101d05  rol     r11d, 0xa
    00101d09  rol     esi, 0x2
    00101d0c  add     edi, r9d
    00101d0f  add     esi, r11d
    00101d12  mov     r11d, r10d
    00101d15  add     edi, r8d
    00101d18  add     esi, r10d
    00101d1b  ror     r11d, 0xe
    00101d1f  and     edx, r9d
    00101d22  and     r9d, r8d
    00101d25  add     esi, r11d
    00101d28  ror     r10d, 0x8
    00101d2c  add     esi, r10d
    00101d2f  lea     r10d, [rcx + -0x262b2fc7]
    00101d36  mov     ecx, dword ptr [rax + 0x60]
    00101d39  add     esi, r8d
    00101d3c  mov     r11d, r10d
    00101d3f  and     r8d, edi
    00101d42  add     esi, edx
    00101d44  mov     edx, r10d
    00101d47  rol     r11d, 0xa
    00101d4b  rol     edx, 0x2
    00101d4e  add     esi, edi
    00101d50  add     edx, r11d
    00101d53  mov     r11d, r10d
    00101d56  add     edx, r10d
    00101d59  ror     r11d, 0xe
    00101d5d  add     edx, r11d
    00101d60  ror     r10d, 0x8
    00101d64  add     edx, r10d
    00101d67  lea     r10d, [rbx + 0x1fa27cf8]
    00101d6e  mov     ebx, dword ptr [rax + 0x64]
    00101d71  add     edx, edi
    00101d73  mov     r11d, r10d
    00101d76  add     edx, r9d
    00101d79  mov     r9d, r10d
    00101d7c  rol     r11d, 0xa
    00101d80  rol     r9d, 0x2
    00101d84  add     edx, esi
    00101d86  add     r9d, r11d
    00101d89  mov     r11d, r10d
    00101d8c  add     r9d, r10d
    00101d8f  ror     r11d, 0xe
    00101d93  add     r9d, r11d
    00101d96  ror     r10d, 0x8
    00101d9a  add     r9d, r10d
    00101d9d  lea     r10d, [rcx + -0xbd6ddbc]
    00101da4  mov     ecx, dword ptr [rax + 0x68]
    00101da7  add     r9d, r8d
    00101daa  mov     r11d, r10d
    00101dad  mov     r8d, r10d
    00101db0  add     r9d, esi
    00101db3  add     r9d, edx
    00101db6  rol     r8d, 0x2
    00101dba  and     edi, esi
    00101dbc  and     esi, edx
    00101dbe  rol     r11d, 0xa
    00101dc2  add     r8d, r11d
    00101dc5  mov     r11d, r10d
    00101dc8  add     r8d, r10d
    00101dcb  ror     r11d, 0xe
    00101dcf  add     r8d, r11d
    00101dd2  ror     r10d, 0x8
    00101dd6  add     r8d, r10d
    00101dd9  lea     r10d, [rbx + -0x546bdc59]
    00101de0  mov     ebx, dword ptr [rax + 0x6c]
    00101de3  add     r8d, edx
    00101de6  mov     r11d, r10d
    00101de9  add     r8d, edi
    00101dec  mov     edi, r10d
    00101def  rol     r11d, 0xa
    00101df3  rol     edi, 0x2
    00101df6  add     r8d, r9d
    00101df9  add     edi, r11d
    00101dfc  mov     r11d, r10d
    00101dff  add     edi, r10d
    00101e02  ror     r11d, 0xe
    00101e06  add     edi, r11d
    00101e09  ror     r10d, 0x8
    00101e0d  add     edi, r10d
    00101e10  lea     r10d, [rcx + 0x655b59c3]
    00101e17  mov     ecx, dword ptr [rax + 0x70]
    00101e1a  add     edi, r9d
    00101e1d  mov     r11d, r10d
    00101e20  add     edi, esi
    00101e22  mov     esi, r10d
    00101e25  rol     r11d, 0xa
    00101e29  rol     esi, 0x2
    00101e2c  add     edi, r8d
    00101e2f  add     esi, r11d
    00101e32  mov     r11d, r10d
    00101e35  add     esi, r10d
    00101e38  ror     r11d, 0xe
    00101e3c  add     esi, r11d
    00101e3f  ror     r10d, 0x8
    00101e43  add     esi, r10d
    00101e46  and     edx, r9d
    00101e49  lea     r10d, [rbx + -0x100b83]
    00101e50  and     r9d, r8d
    00101e53  add     esi, edx
    00101e55  mov     r11d, r10d
    00101e58  mov     edx, r10d
    00101e5b  mov     ebx, dword ptr [rax + 0x74]
    00101e5e  rol     r11d, 0xa
    00101e62  rol     edx, 0x2
    00101e65  add     esi, r8d
    00101e68  and     r8d, edi
    00101e6b  add     edx, r11d
    00101e6e  mov     r11d, r10d
    00101e71  add     esi, edi
    00101e73  add     edx, r10d
    00101e76  ror     r11d, 0xe
    00101e7a  add     edx, r11d
    00101e7d  ror     r10d, 0x8
    00101e81  add     edx, r10d
    00101e84  add     edx, edi
    00101e86  add     edx, r9d
    00101e89  lea     r9d, [rcx + 0x6fa87e4f]
    00101e90  mov     ecx, dword ptr [rax + 0x78]
    00101e93  mov     eax, dword ptr [rax + 0x7c]
    00101e96  mov     r11d, r9d
    00101e99  mov     r10d, r9d
    00101e9c  add     edx, esi
    00101e9e  rol     r10d, 0xa
    00101ea2  rol     r11d, 0x2
    00101ea6  add     r11d, r10d
    00101ea9  mov     r10d, r9d
    00101eac  add     r11d, r9d
    00101eaf  ror     r10d, 0xe
    00101eb3  add     r11d, r10d
    00101eb6  ror     r9d, 0x8
    00101eba  add     r11d, r9d
    00101ebd  add     r11d, esi
    00101ec0  add     r11d, r8d
    00101ec3  lea     r8d, [rbx + -0x5cfebcec]
    00101eca  mov     ebx, r8d
    00101ecd  mov     r9d, r8d
    00101ed0  add     r11d, edx
    00101ed3  rol     r9d, 0xa
    00101ed7  rol     ebx, 0x2
    00101eda  mov     r10d, r11d
    00101edd  add     ebx, r9d
    00101ee0  mov     r9d, r8d
    00101ee3  add     ebx, r8d
    00101ee6  ror     r9d, 0xe
    00101eea  and     edi, esi
    00101eec  add     eax, 0x2ad7d2bb
    00101ef1  add     ebx, r9d
    00101ef4  ror     r8d, 0x8
    00101ef8  and     esi, edx
    00101efa  mov     ebp, eax
    00101efc  add     ebx, r8d
    00101eff  rol     ebp, 0x2
    00101f02  mov     r9d, r11d
    00101f05  add     ebx, edi
    00101f07  lea     edi, [rcx + -0x8ac817e]
    00101f0d  mov     r14d, edi
    00101f10  mov     r8d, edi
    00101f13  add     ebx, edx
    00101f15  and     edx, r11d
    00101f18  rol     r8d, 0xa
    00101f1c  rol     r14d, 0x2
    00101f20  add     ebx, r11d
    00101f23  add     r14d, r8d
    00101f26  mov     r8d, edi
    00101f29  add     r14d, edi
    00101f2c  ror     r8d, 0xe
    00101f30  add     r14d, r8d
    00101f33  ror     edi, 0x8
    00101f36  mov     r8d, ebx
    00101f39  add     r14d, edi
    00101f3c  mov     edi, ebx
    00101f3e  add     r14d, r11d
    00101f41  add     r14d, esi
    00101f44  mov     esi, eax
    00101f46  rol     esi, 0xa
    00101f49  add     r14d, ebx
    00101f4c  add     ebp, esi
    00101f4e  mov     esi, eax
    00101f50  mov     ecx, r14d
    00101f53  mov     r13d, r14d
    00101f56  add     ebp, eax
    00101f58  ror     esi, 0xe
    00101f5b  movzx   ecx, ch
    00101f5e  mov     r12d, r14d
    00101f61  add     ebp, esi
    00101f63  ror     eax, 0x8
    00101f66  add     ebp, eax
    00101f68  add     ebp, ebx
    00101f6a  add     ebp, edx
    00101f6c  movzx   edx, r14b
    00101f70  add     ebp, r14d
    00101f73  shl     rdx, 0x8
    00101f77  or      rdx, rcx
    00101f7a  shr     r13d, 0x10
    00101f7e  mov     ecx, ebp
    00101f80  mov     esi, ebp
    00101f82  shl     rdx, 0x8
    00101f86  movzx   r13d, r13b
    00101f8a  shr     r12d, 0x18
    00101f8e  mov     eax, ebp
    00101f90  shr     eax, 0x10
    00101f93  or      rdx, r13
    00101f96  movzx   r12d, r12b
    00101f9a  shr     r10d, 0x10
    00101f9e  shl     rdx, 0x8
    00101fa2  movzx   eax, al
    00101fa5  movzx   r10d, r10b
    00101fa9  shr     r9d, 0x18
    00101fad  shr     r8d, 0x10
    00101fb1  or      rdx, r12
    00101fb4  movzx   r12d, bpl
    00101fb8  movzx   ebp, ch
    00101fbb  shl     rdx, 0x8
    00101fbf  mov     ecx, r11d
    00101fc2  movzx   r9d, r9b
    00101fc6  shr     esi, 0x18
    00101fc9  or      rdx, r12
    00101fcc  movzx   ecx, ch
    00101fcf  shr     edi, 0x18
    00101fd2  movzx   r8d, r8b
    00101fd6  shl     rdx, 0x8
    00101fda  movzx   esi, sil
    00101fde  movzx   edi, dil
    00101fe2  or      rdx, rbp
    00101fe5  shl     rdx, 0x8
    00101fe9  or      rdx, rax
    00101fec  movzx   eax, r11b
    00101ff0  shl     rax, 0x8
    00101ff4  shl     rdx, 0x8
    00101ff8  or      rax, rcx
    00101ffb  shl     rax, 0x8
    00101fff  or      rax, r10
    00102002  shl     rax, 0x8
    00102006  or      rax, r9
    00102009  movzx   r9d, bl
    0010200d  movzx   ebx, bh
    00102010  shl     rax, 0x8
    00102014  or      rax, r9
    00102017  shl     rax, 0x8
    0010201b  or      rax, rbx
    0010201e  shl     rax, 0x8
    00102022  or      rdx, rsi
    00102025  or      rax, r8
    00102028  mov     qword ptr [rsp + -0x18], rdx
    0010202d  shl     rax, 0x8
    00102031  or      rax, rdi
    00102034  mov     qword ptr [rsp + -0x10], rax
    00102039  movdqa  xmm0, xmmword ptr [rsp + -0x18]
    0010203f  movups  xmmword ptr [r15], xmm0
    00102043  pop     rbx
    00102044  pop     rbp
    00102045  pop     r12
    00102047  pop     r13
    00102049  pop     r14
    0010204b  pop     r15
    0010204d  ret     
