main:
    00101080  endbr64 
    00101084  push    rbx
    00101085  sub     rsp, 0x150
    0010108c  movdqa  xmm1, xmmword ptr [0x00105010]
    00101094  movdqa  xmm0, xmmword ptr [0x00105090]
    0010109c  mov     rax, qword ptr fs:[0x28]
    001010a5  mov     qword ptr [rsp + 0x148], rax
    001010ad  xor     eax, eax
    001010af  mov     rbx, rsp
    001010b2  lea     rsi, [rsp + 0x110]
    001010ba  movaps  xmmword ptr [rsp + 0x80], xmm1
    001010c2  movdqa  xmm1, xmmword ptr [0x00105020]
    001010ca  mov     rdi, rbx
    001010cd  movaps  xmmword ptr [rsp + 0x110], xmm0
    001010d5  movaps  xmmword ptr [rsp + 0x90], xmm1
    001010dd  movdqa  xmm1, xmmword ptr [0x00105030]
    001010e5  movaps  xmmword ptr [rsp + 0x120], xmm0
    001010ed  movdqa  xmm0, xmmword ptr [0x001050a0]
    001010f5  movaps  xmmword ptr [rsp + 0xa0], xmm1
    001010fd  movdqa  xmm1, xmmword ptr [0x00105040]
    00101105  movaps  xmmword ptr [rsp + 0x130], xmm0
    0010110d  movaps  xmmword ptr [rsp + 0xb0], xmm1
    00101115  movdqa  xmm1, xmmword ptr [0x00105050]
    0010111d  movaps  xmmword ptr [rsp + 0xc0], xmm1
    00101125  movdqa  xmm1, xmmword ptr [0x00105060]
    0010112d  movaps  xmmword ptr [rsp + 0xd0], xmm1
    00101135  movdqa  xmm1, xmmword ptr [0x00105070]
    0010113d  movaps  xmmword ptr [rsp + 0xe0], xmm1
    00101145  movdqa  xmm1, xmmword ptr [0x00105080]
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
    00101186  call    0x00103180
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
    001012d4  lea     rsi, [0x187140]
    001012db  lea     rdx, [0x147140]
    001012e2  pxor    xmm6, xmm6
    001012e6  mov     rdi, rsi
    001012e9  lea     rcx, [0x107140]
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

sms4_expand_key:
    00101820  endbr64 
    00101824  push    rbx
    00101825  mov     rdx, rdi
    00101828  mov     edi, dword ptr [rsi + 0x4]
    0010182b  lea     rax, [0x107020]
    00101832  mov     r9d, dword ptr [rsi + 0xc]
    00101836  mov     r8d, dword ptr [rsi + 0x8]
    0010183a  bswap   edi
    0010183c  xor     edi, 0x56aa3350
    00101842  mov     r10d, dword ptr [rsi]
    00101845  bswap   r9d
    00101848  mov     esi, edi
    0010184a  xor     r9d, 0xb27022dc
    00101851  bswap   r8d
    00101854  xor     esi, r9d
    00101857  xor     r8d, 0x677d9197
    0010185e  bswap   r10d
    00101861  xor     esi, r8d
    00101864  mov     ebx, r8d
    00101867  mov     ecx, esi
    00101869  shr     esi, 0x18
    0010186c  xor     ebx, r9d
    0010186f  xor     ecx, 0x70e15
    00101875  movzx   esi, byte ptr [rax + rsi*0x1]
    00101879  movzx   r11d, cl
    0010187d  movzx   r11d, byte ptr [rax + r11*0x1]
    00101882  shl     esi, 0x18
    00101885  xor     esi, r11d
    00101888  mov     r11d, ecx
    0010188b  movzx   ecx, ch
    0010188e  shr     r11d, 0x10
    00101892  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101896  movzx   r11d, r11b
    0010189a  movzx   r11d, byte ptr [rax + r11*0x1]
    0010189f  shl     ecx, 0x8
    001018a2  shl     r11d, 0x10
    001018a6  xor     esi, r11d
    001018a9  xor     esi, ecx
    001018ab  mov     ecx, esi
    001018ad  ror     ecx, 0x9
    001018b0  xor     ecx, r10d
    001018b3  xor     ecx, esi
    001018b5  rol     esi, 0xd
    001018b8  xor     ecx, esi
    001018ba  xor     ecx, 0xa3b1bac6
    001018c0  xor     ebx, ecx
    001018c2  mov     dword ptr [rdx], ecx
    001018c4  xor     ebx, 0x1c232a31
    001018ca  mov     esi, ebx
    001018cc  movzx   r10d, bl
    001018d0  shr     esi, 0x18
    001018d3  movzx   r10d, byte ptr [rax + r10*0x1]
    001018d8  movzx   esi, byte ptr [rax + rsi*0x1]
    001018dc  shl     esi, 0x18
    001018df  xor     esi, r10d
    001018e2  mov     r10d, ebx
    001018e5  movzx   ebx, bh
    001018e8  shr     r10d, 0x10
    001018ec  movzx   r10d, r10b
    001018f0  movzx   r10d, byte ptr [rax + r10*0x1]
    001018f5  shl     r10d, 0x10
    001018f9  xor     esi, r10d
    001018fc  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101901  mov     ebx, r9d
    00101904  shl     r10d, 0x8
    00101908  xor     esi, r10d
    0010190b  mov     r10d, esi
    0010190e  mov     r11d, esi
    00101911  ror     r10d, 0x9
    00101915  rol     r11d, 0xd
    00101919  xor     edi, esi
    0010191b  mov     esi, r11d
    0010191e  xor     esi, edi
    00101920  xor     r10d, esi
    00101923  xor     ebx, r10d
    00101926  mov     dword ptr [rdx + 0x4], r10d
    0010192a  xor     ebx, ecx
    0010192c  xor     ebx, 0x383f464d
    00101932  mov     esi, ebx
    00101934  movzx   edi, bl
    00101937  shr     esi, 0x18
    0010193a  movzx   edi, byte ptr [rax + rdi*0x1]
    0010193e  movzx   esi, byte ptr [rax + rsi*0x1]
    00101942  shl     esi, 0x18
    00101945  xor     esi, edi
    00101947  mov     edi, ebx
    00101949  movzx   ebx, bh
    0010194c  shr     edi, 0x10
    0010194f  movzx   edi, dil
    00101953  movzx   edi, byte ptr [rax + rdi*0x1]
    00101957  shl     edi, 0x10
    0010195a  xor     esi, edi
    0010195c  movzx   edi, byte ptr [rax + rbx*0x1]
    00101960  mov     ebx, ecx
    00101962  shl     edi, 0x8
    00101965  xor     esi, edi
    00101967  mov     r11d, esi
    0010196a  xor     r8d, esi
    0010196d  mov     edi, esi
    0010196f  rol     r11d, 0xd
    00101973  ror     edi, 0x9
    00101976  mov     esi, r11d
    00101979  xor     esi, r8d
    0010197c  xor     edi, esi
    0010197e  xor     ebx, edi
    00101980  mov     dword ptr [rdx + 0x8], edi
    00101983  xor     ebx, r10d
    00101986  xor     ebx, 0x545b6269
    0010198c  mov     esi, ebx
    0010198e  movzx   r8d, bl
    00101992  shr     esi, 0x18
    00101995  movzx   r8d, byte ptr [rax + r8*0x1]
    0010199a  movzx   esi, byte ptr [rax + rsi*0x1]
    0010199e  shl     esi, 0x18
    001019a1  xor     esi, r8d
    001019a4  mov     r8d, ebx
    001019a7  movzx   ebx, bh
    001019aa  shr     r8d, 0x10
    001019ae  movzx   r8d, r8b
    001019b2  movzx   r8d, byte ptr [rax + r8*0x1]
    001019b7  shl     r8d, 0x10
    001019bb  xor     esi, r8d
    001019be  movzx   r8d, byte ptr [rax + rbx*0x1]
    001019c3  mov     ebx, r10d
    001019c6  shl     r8d, 0x8
    001019ca  xor     esi, r8d
    001019cd  mov     r8d, esi
    001019d0  mov     r11d, esi
    001019d3  ror     r8d, 0x9
    001019d7  rol     r11d, 0xd
    001019db  xor     r9d, esi
    001019de  mov     esi, r11d
    001019e1  xor     esi, r9d
    001019e4  xor     r8d, esi
    001019e7  xor     ebx, r8d
    001019ea  mov     dword ptr [rdx + 0xc], r8d
    001019ee  xor     ebx, edi
    001019f0  xor     ebx, 0x70777e85
    001019f6  mov     esi, ebx
    001019f8  movzx   r9d, bl
    001019fc  shr     esi, 0x18
    001019ff  movzx   r9d, byte ptr [rax + r9*0x1]
    00101a04  movzx   esi, byte ptr [rax + rsi*0x1]
    00101a08  shl     esi, 0x18
    00101a0b  xor     esi, r9d
    00101a0e  mov     r9d, ebx
    00101a11  movzx   ebx, bh
    00101a14  shr     r9d, 0x10
    00101a18  movzx   r9d, r9b
    00101a1c  movzx   r9d, byte ptr [rax + r9*0x1]
    00101a21  shl     r9d, 0x10
    00101a25  xor     esi, r9d
    00101a28  movzx   r9d, byte ptr [rax + rbx*0x1]
    00101a2d  mov     ebx, edi
    00101a2f  shl     r9d, 0x8
    00101a33  xor     esi, r9d
    00101a36  mov     r9d, esi
    00101a39  mov     r11d, esi
    00101a3c  xor     ecx, esi
    00101a3e  rol     r9d, 0xd
    00101a42  ror     r11d, 0x9
    00101a46  mov     esi, r9d
    00101a49  xor     esi, ecx
    00101a4b  mov     ecx, r11d
    00101a4e  xor     ecx, esi
    00101a50  xor     ebx, ecx
    00101a52  mov     dword ptr [rdx + 0x10], ecx
    00101a55  xor     ebx, r8d
    00101a58  xor     ebx, 0x8c939aa1
    00101a5e  mov     esi, ebx
    00101a60  movzx   r9d, bl
    00101a64  shr     esi, 0x18
    00101a67  movzx   esi, byte ptr [rax + rsi*0x1]
    00101a6b  movzx   r9d, byte ptr [rax + r9*0x1]
    00101a70  shl     esi, 0x18
    00101a73  xor     esi, r9d
    00101a76  mov     r9d, ebx
    00101a79  movzx   ebx, bh
    00101a7c  shr     r9d, 0x10
    00101a80  movzx   r9d, r9b
    00101a84  movzx   r9d, byte ptr [rax + r9*0x1]
    00101a89  shl     r9d, 0x10
    00101a8d  xor     esi, r9d
    00101a90  movzx   r9d, byte ptr [rax + rbx*0x1]
    00101a95  mov     ebx, r8d
    00101a98  shl     r9d, 0x8
    00101a9c  xor     esi, r9d
    00101a9f  mov     r9d, esi
    00101aa2  mov     r11d, esi
    00101aa5  ror     r9d, 0x9
    00101aa9  rol     r11d, 0xd
    00101aad  xor     r10d, esi
    00101ab0  mov     esi, r11d
    00101ab3  xor     esi, r10d
    00101ab6  xor     r9d, esi
    00101ab9  xor     ebx, r9d
    00101abc  mov     dword ptr [rdx + 0x14], r9d
    00101ac0  xor     ebx, ecx
    00101ac2  xor     ebx, 0xa8afb6bd
    00101ac8  mov     esi, ebx
    00101aca  movzx   r10d, bl
    00101ace  shr     esi, 0x18
    00101ad1  movzx   r10d, byte ptr [rax + r10*0x1]
    00101ad6  movzx   esi, byte ptr [rax + rsi*0x1]
    00101ada  shl     esi, 0x18
    00101add  xor     esi, r10d
    00101ae0  mov     r10d, ebx
    00101ae3  movzx   ebx, bh
    00101ae6  shr     r10d, 0x10
    00101aea  movzx   r10d, r10b
    00101aee  movzx   r10d, byte ptr [rax + r10*0x1]
    00101af3  shl     r10d, 0x10
    00101af7  xor     esi, r10d
    00101afa  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101aff  mov     ebx, ecx
    00101b01  shl     r10d, 0x8
    00101b05  xor     esi, r10d
    00101b08  mov     r11d, esi
    00101b0b  xor     edi, esi
    00101b0d  mov     r10d, esi
    00101b10  rol     r11d, 0xd
    00101b14  ror     r10d, 0x9
    00101b18  mov     esi, r11d
    00101b1b  xor     esi, edi
    00101b1d  xor     r10d, esi
    00101b20  xor     ebx, r10d
    00101b23  mov     dword ptr [rdx + 0x18], r10d
    00101b27  xor     ebx, r9d
    00101b2a  xor     ebx, 0xc4cbd2d9
    00101b30  mov     esi, ebx
    00101b32  shr     esi, 0x18
    00101b35  movzx   edi, byte ptr [rax + rsi*0x1]
    00101b39  movzx   esi, bl
    00101b3c  movzx   esi, byte ptr [rax + rsi*0x1]
    00101b40  shl     edi, 0x18
    00101b43  xor     edi, esi
    00101b45  mov     esi, ebx
    00101b47  movzx   ebx, bh
    00101b4a  shr     esi, 0x10
    00101b4d  movzx   esi, sil
    00101b51  movzx   esi, byte ptr [rax + rsi*0x1]
    00101b55  shl     esi, 0x10
    00101b58  xor     edi, esi
    00101b5a  movzx   esi, byte ptr [rax + rbx*0x1]
    00101b5e  mov     ebx, r9d
    00101b61  shl     esi, 0x8
    00101b64  xor     edi, esi
    00101b66  mov     esi, edi
    00101b68  mov     r11d, edi
    00101b6b  ror     esi, 0x9
    00101b6e  rol     r11d, 0xd
    00101b72  xor     r8d, edi
    00101b75  mov     edi, r11d
    00101b78  xor     edi, r8d
    00101b7b  xor     esi, edi
    00101b7d  xor     ebx, esi
    00101b7f  mov     dword ptr [rdx + 0x1c], esi
    00101b82  xor     ebx, r10d
    00101b85  xor     ebx, 0xe0e7eef5
    00101b8b  mov     edi, ebx
    00101b8d  shr     edi, 0x18
    00101b90  movzx   r8d, byte ptr [rax + rdi*0x1]
    00101b95  movzx   edi, bl
    00101b98  movzx   edi, byte ptr [rax + rdi*0x1]
    00101b9c  shl     r8d, 0x18
    00101ba0  xor     r8d, edi
    00101ba3  mov     edi, ebx
    00101ba5  movzx   ebx, bh
    00101ba8  shr     edi, 0x10
    00101bab  movzx   edi, dil
    00101baf  movzx   edi, byte ptr [rax + rdi*0x1]
    00101bb3  shl     edi, 0x10
    00101bb6  xor     r8d, edi
    00101bb9  movzx   edi, byte ptr [rax + rbx*0x1]
    00101bbd  mov     ebx, r10d
    00101bc0  shl     edi, 0x8
    00101bc3  xor     r8d, edi
    00101bc6  mov     r11d, r8d
    00101bc9  xor     ecx, r8d
    00101bcc  mov     edi, r8d
    00101bcf  rol     r11d, 0xd
    00101bd3  ror     edi, 0x9
    00101bd6  xor     ecx, r11d
    00101bd9  xor     edi, ecx
    00101bdb  xor     ebx, edi
    00101bdd  mov     dword ptr [rdx + 0x20], edi
    00101be0  xor     ebx, esi
    00101be2  xor     ebx, 0xfc030a11
    00101be8  mov     ecx, ebx
    00101bea  movzx   r8d, bl
    00101bee  shr     ecx, 0x18
    00101bf1  movzx   r8d, byte ptr [rax + r8*0x1]
    00101bf6  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101bfa  shl     ecx, 0x18
    00101bfd  xor     ecx, r8d
    00101c00  mov     r8d, ebx
    00101c03  movzx   ebx, bh
    00101c06  shr     r8d, 0x10
    00101c0a  movzx   r8d, r8b
    00101c0e  movzx   r8d, byte ptr [rax + r8*0x1]
    00101c13  shl     r8d, 0x10
    00101c17  xor     ecx, r8d
    00101c1a  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101c1f  mov     ebx, esi
    00101c21  shl     r8d, 0x8
    00101c25  xor     ecx, r8d
    00101c28  mov     r8d, ecx
    00101c2b  mov     r11d, ecx
    00101c2e  ror     r8d, 0x9
    00101c32  rol     r11d, 0xd
    00101c36  xor     r9d, ecx
    00101c39  mov     ecx, r11d
    00101c3c  xor     ecx, r9d
    00101c3f  xor     r8d, ecx
    00101c42  xor     ebx, r8d
    00101c45  mov     dword ptr [rdx + 0x24], r8d
    00101c49  xor     ebx, edi
    00101c4b  xor     ebx, 0x181f262d
    00101c51  mov     ecx, ebx
    00101c53  movzx   r9d, bl
    00101c57  shr     ecx, 0x18
    00101c5a  movzx   r9d, byte ptr [rax + r9*0x1]
    00101c5f  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101c63  shl     ecx, 0x18
    00101c66  xor     ecx, r9d
    00101c69  mov     r9d, ebx
    00101c6c  movzx   ebx, bh
    00101c6f  shr     r9d, 0x10
    00101c73  movzx   r9d, r9b
    00101c77  movzx   r9d, byte ptr [rax + r9*0x1]
    00101c7c  shl     r9d, 0x10
    00101c80  xor     ecx, r9d
    00101c83  movzx   r9d, byte ptr [rax + rbx*0x1]
    00101c88  mov     ebx, edi
    00101c8a  shl     r9d, 0x8
    00101c8e  xor     ecx, r9d
    00101c91  mov     r11d, ecx
    00101c94  xor     r10d, ecx
    00101c97  mov     r9d, ecx
    00101c9a  rol     r11d, 0xd
    00101c9e  ror     r9d, 0x9
    00101ca2  mov     ecx, r11d
    00101ca5  xor     ecx, r10d
    00101ca8  xor     r9d, ecx
    00101cab  xor     ebx, r9d
    00101cae  mov     dword ptr [rdx + 0x28], r9d
    00101cb2  xor     ebx, r8d
    00101cb5  xor     ebx, 0x343b4249
    00101cbb  mov     ecx, ebx
    00101cbd  movzx   r10d, bl
    00101cc1  shr     ecx, 0x18
    00101cc4  movzx   r10d, byte ptr [rax + r10*0x1]
    00101cc9  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101ccd  shl     ecx, 0x18
    00101cd0  xor     ecx, r10d
    00101cd3  mov     r10d, ebx
    00101cd6  movzx   ebx, bh
    00101cd9  shr     r10d, 0x10
    00101cdd  movzx   r10d, r10b
    00101ce1  movzx   r10d, byte ptr [rax + r10*0x1]
    00101ce6  shl     r10d, 0x10
    00101cea  xor     ecx, r10d
    00101ced  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101cf2  mov     ebx, r8d
    00101cf5  shl     r10d, 0x8
    00101cf9  xor     ecx, r10d
    00101cfc  mov     r10d, ecx
    00101cff  mov     r11d, ecx
    00101d02  ror     r10d, 0x9
    00101d06  rol     r11d, 0xd
    00101d0a  xor     esi, ecx
    00101d0c  mov     ecx, r11d
    00101d0f  xor     ecx, esi
    00101d11  xor     r10d, ecx
    00101d14  xor     ebx, r10d
    00101d17  mov     dword ptr [rdx + 0x2c], r10d
    00101d1b  xor     ebx, r9d
    00101d1e  xor     ebx, 0x50575e65
    00101d24  mov     ecx, ebx
    00101d26  movzx   esi, bl
    00101d29  shr     ecx, 0x18
    00101d2c  movzx   esi, byte ptr [rax + rsi*0x1]
    00101d30  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101d34  shl     ecx, 0x18
    00101d37  xor     ecx, esi
    00101d39  mov     esi, ebx
    00101d3b  movzx   ebx, bh
    00101d3e  shr     esi, 0x10
    00101d41  movzx   esi, sil
    00101d45  movzx   esi, byte ptr [rax + rsi*0x1]
    00101d49  shl     esi, 0x10
    00101d4c  xor     ecx, esi
    00101d4e  movzx   esi, byte ptr [rax + rbx*0x1]
    00101d52  mov     ebx, r9d
    00101d55  shl     esi, 0x8
    00101d58  xor     ecx, esi
    00101d5a  mov     r11d, ecx
    00101d5d  xor     edi, ecx
    00101d5f  mov     esi, ecx
    00101d61  rol     r11d, 0xd
    00101d65  ror     esi, 0x9
    00101d68  mov     ecx, r11d
    00101d6b  xor     ecx, edi
    00101d6d  xor     esi, ecx
    00101d6f  xor     ebx, esi
    00101d71  mov     dword ptr [rdx + 0x30], esi
    00101d74  xor     ebx, r10d
    00101d77  xor     ebx, 0x6c737a81
    00101d7d  mov     ecx, ebx
    00101d7f  movzx   edi, bl
    00101d82  shr     ecx, 0x18
    00101d85  movzx   edi, byte ptr [rax + rdi*0x1]
    00101d89  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101d8d  shl     ecx, 0x18
    00101d90  xor     ecx, edi
    00101d92  mov     edi, ebx
    00101d94  movzx   ebx, bh
    00101d97  shr     edi, 0x10
    00101d9a  movzx   edi, dil
    00101d9e  movzx   edi, byte ptr [rax + rdi*0x1]
    00101da2  shl     edi, 0x10
    00101da5  xor     ecx, edi
    00101da7  movzx   edi, byte ptr [rax + rbx*0x1]
    00101dab  mov     ebx, r10d
    00101dae  shl     edi, 0x8
    00101db1  xor     ecx, edi
    00101db3  mov     edi, ecx
    00101db5  mov     r11d, ecx
    00101db8  ror     edi, 0x9
    00101dbb  rol     r11d, 0xd
    00101dbf  xor     r8d, ecx
    00101dc2  mov     ecx, r11d
    00101dc5  xor     ecx, r8d
    00101dc8  xor     edi, ecx
    00101dca  xor     ebx, edi
    00101dcc  mov     dword ptr [rdx + 0x34], edi
    00101dcf  xor     ebx, esi
    00101dd1  xor     ebx, 0x888f969d
    00101dd7  mov     ecx, ebx
    00101dd9  movzx   r8d, bl
    00101ddd  shr     ecx, 0x18
    00101de0  movzx   r8d, byte ptr [rax + r8*0x1]
    00101de5  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101de9  shl     ecx, 0x18
    00101dec  xor     ecx, r8d
    00101def  mov     r8d, ebx
    00101df2  movzx   ebx, bh
    00101df5  shr     r8d, 0x10
    00101df9  movzx   r8d, r8b
    00101dfd  movzx   r8d, byte ptr [rax + r8*0x1]
    00101e02  shl     r8d, 0x10
    00101e06  xor     ecx, r8d
    00101e09  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101e0e  mov     ebx, esi
    00101e10  shl     r8d, 0x8
    00101e14  xor     ecx, r8d
    00101e17  mov     r11d, ecx
    00101e1a  xor     r9d, ecx
    00101e1d  mov     r8d, ecx
    00101e20  rol     r11d, 0xd
    00101e24  ror     r8d, 0x9
    00101e28  mov     ecx, r11d
    00101e2b  xor     ecx, r9d
    00101e2e  xor     r8d, ecx
    00101e31  xor     ebx, r8d
    00101e34  mov     dword ptr [rdx + 0x38], r8d
    00101e38  xor     ebx, edi
    00101e3a  xor     ebx, 0xa4abb2b9
    00101e40  mov     ecx, ebx
    00101e42  movzx   r9d, bl
    00101e46  shr     ecx, 0x18
    00101e49  movzx   r9d, byte ptr [rax + r9*0x1]
    00101e4e  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101e52  shl     ecx, 0x18
    00101e55  xor     ecx, r9d
    00101e58  mov     r9d, ebx
    00101e5b  movzx   ebx, bh
    00101e5e  shr     r9d, 0x10
    00101e62  movzx   r9d, r9b
    00101e66  movzx   r9d, byte ptr [rax + r9*0x1]
    00101e6b  shl     r9d, 0x10
    00101e6f  xor     ecx, r9d
    00101e72  movzx   r9d, byte ptr [rax + rbx*0x1]
    00101e77  mov     ebx, edi
    00101e79  shl     r9d, 0x8
    00101e7d  xor     ecx, r9d
    00101e80  mov     r9d, ecx
    00101e83  mov     r11d, ecx
    00101e86  ror     r9d, 0x9
    00101e8a  rol     r11d, 0xd
    00101e8e  xor     r10d, ecx
    00101e91  mov     ecx, r11d
    00101e94  xor     ecx, r10d
    00101e97  xor     r9d, ecx
    00101e9a  xor     ebx, r9d
    00101e9d  mov     dword ptr [rdx + 0x3c], r9d
    00101ea1  xor     ebx, r8d
    00101ea4  xor     ebx, 0xc0c7ced5
    00101eaa  mov     ecx, ebx
    00101eac  movzx   r10d, bl
    00101eb0  shr     ecx, 0x18
    00101eb3  movzx   r10d, byte ptr [rax + r10*0x1]
    00101eb8  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101ebc  shl     ecx, 0x18
    00101ebf  xor     ecx, r10d
    00101ec2  mov     r10d, ebx
    00101ec5  movzx   ebx, bh
    00101ec8  shr     r10d, 0x10
    00101ecc  movzx   r10d, r10b
    00101ed0  movzx   r10d, byte ptr [rax + r10*0x1]
    00101ed5  shl     r10d, 0x10
    00101ed9  xor     ecx, r10d
    00101edc  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101ee1  mov     ebx, r8d
    00101ee4  shl     r10d, 0x8
    00101ee8  xor     ecx, r10d
    00101eeb  mov     r11d, ecx
    00101eee  xor     esi, ecx
    00101ef0  mov     r10d, ecx
    00101ef3  rol     r11d, 0xd
    00101ef7  ror     r10d, 0x9
    00101efb  mov     ecx, r11d
    00101efe  xor     ecx, esi
    00101f00  xor     r10d, ecx
    00101f03  xor     ebx, r10d
    00101f06  mov     dword ptr [rdx + 0x40], r10d
    00101f0a  xor     ebx, r9d
    00101f0d  xor     ebx, 0xdce3eaf1
    00101f13  mov     ecx, ebx
    00101f15  movzx   esi, bl
    00101f18  shr     ecx, 0x18
    00101f1b  movzx   esi, byte ptr [rax + rsi*0x1]
    00101f1f  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101f23  shl     ecx, 0x18
    00101f26  xor     ecx, esi
    00101f28  mov     esi, ebx
    00101f2a  movzx   ebx, bh
    00101f2d  shr     esi, 0x10
    00101f30  movzx   esi, sil
    00101f34  movzx   esi, byte ptr [rax + rsi*0x1]
    00101f38  shl     esi, 0x10
    00101f3b  xor     ecx, esi
    00101f3d  movzx   esi, byte ptr [rax + rbx*0x1]
    00101f41  mov     ebx, r9d
    00101f44  shl     esi, 0x8
    00101f47  xor     ecx, esi
    00101f49  mov     esi, ecx
    00101f4b  mov     r11d, ecx
    00101f4e  ror     esi, 0x9
    00101f51  rol     r11d, 0xd
    00101f55  xor     edi, ecx
    00101f57  mov     ecx, r11d
    00101f5a  xor     ecx, edi
    00101f5c  xor     esi, ecx
    00101f5e  xor     ebx, esi
    00101f60  mov     dword ptr [rdx + 0x44], esi
    00101f63  xor     ebx, r10d
    00101f66  xor     ebx, 0xf8ff060d
    00101f6c  mov     ecx, ebx
    00101f6e  movzx   edi, bl
    00101f71  shr     ecx, 0x18
    00101f74  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101f78  movzx   edi, byte ptr [rax + rdi*0x1]
    00101f7c  shl     ecx, 0x18
    00101f7f  xor     ecx, edi
    00101f81  mov     edi, ebx
    00101f83  movzx   ebx, bh
    00101f86  shr     edi, 0x10
    00101f89  movzx   edi, dil
    00101f8d  movzx   edi, byte ptr [rax + rdi*0x1]
    00101f91  shl     edi, 0x10
    00101f94  xor     ecx, edi
    00101f96  movzx   edi, byte ptr [rax + rbx*0x1]
    00101f9a  mov     ebx, r10d
    00101f9d  shl     edi, 0x8
    00101fa0  xor     ecx, edi
    00101fa2  mov     r11d, ecx
    00101fa5  xor     r8d, ecx
    00101fa8  mov     edi, ecx
    00101faa  rol     r11d, 0xd
    00101fae  ror     edi, 0x9
    00101fb1  mov     ecx, r11d
    00101fb4  xor     ecx, r8d
    00101fb7  xor     edi, ecx
    00101fb9  xor     ebx, edi
    00101fbb  mov     dword ptr [rdx + 0x48], edi
    00101fbe  xor     ebx, esi
    00101fc0  xor     ebx, 0x141b2229
    00101fc6  mov     ecx, ebx
    00101fc8  movzx   r8d, bl
    00101fcc  shr     ecx, 0x18
    00101fcf  movzx   r8d, byte ptr [rax + r8*0x1]
    00101fd4  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101fd8  shl     ecx, 0x18
    00101fdb  xor     ecx, r8d
    00101fde  mov     r8d, ebx
    00101fe1  movzx   ebx, bh
    00101fe4  shr     r8d, 0x10
    00101fe8  movzx   r8d, r8b
    00101fec  movzx   r8d, byte ptr [rax + r8*0x1]
    00101ff1  shl     r8d, 0x10
    00101ff5  xor     ecx, r8d
    00101ff8  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101ffd  mov     ebx, esi
    00101fff  shl     r8d, 0x8
    00102003  xor     ecx, r8d
    00102006  mov     r8d, ecx
    00102009  mov     r11d, ecx
    0010200c  ror     r8d, 0x9
    00102010  rol     r11d, 0xd
    00102014  xor     r9d, ecx
    00102017  mov     ecx, r11d
    0010201a  xor     ecx, r9d
    0010201d  xor     r8d, ecx
    00102020  xor     ebx, r8d
    00102023  mov     dword ptr [rdx + 0x4c], r8d
    00102027  xor     ebx, edi
    00102029  xor     ebx, 0x30373e45
    0010202f  mov     ecx, ebx
    00102031  movzx   r9d, bl
    00102035  shr     ecx, 0x18
    00102038  movzx   r9d, byte ptr [rax + r9*0x1]
    0010203d  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102041  shl     ecx, 0x18
    00102044  xor     ecx, r9d
    00102047  mov     r9d, ebx
    0010204a  movzx   ebx, bh
    0010204d  shr     r9d, 0x10
    00102051  movzx   r9d, r9b
    00102055  movzx   r9d, byte ptr [rax + r9*0x1]
    0010205a  shl     r9d, 0x10
    0010205e  xor     ecx, r9d
    00102061  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102066  mov     ebx, edi
    00102068  shl     r9d, 0x8
    0010206c  xor     ecx, r9d
    0010206f  mov     r11d, ecx
    00102072  xor     r10d, ecx
    00102075  mov     r9d, ecx
    00102078  rol     r11d, 0xd
    0010207c  ror     r9d, 0x9
    00102080  mov     ecx, r11d
    00102083  xor     ecx, r10d
    00102086  xor     r9d, ecx
    00102089  xor     ebx, r9d
    0010208c  mov     dword ptr [rdx + 0x50], r9d
    00102090  xor     ebx, r8d
    00102093  xor     ebx, 0x4c535a61
    00102099  mov     ecx, ebx
    0010209b  movzx   r10d, bl
    0010209f  shr     ecx, 0x18
    001020a2  movzx   r10d, byte ptr [rax + r10*0x1]
    001020a7  movzx   ecx, byte ptr [rax + rcx*0x1]
    001020ab  shl     ecx, 0x18
    001020ae  xor     ecx, r10d
    001020b1  mov     r10d, ebx
    001020b4  movzx   ebx, bh
    001020b7  shr     r10d, 0x10
    001020bb  movzx   r10d, r10b
    001020bf  movzx   r10d, byte ptr [rax + r10*0x1]
    001020c4  shl     r10d, 0x10
    001020c8  xor     ecx, r10d
    001020cb  movzx   r10d, byte ptr [rax + rbx*0x1]
    001020d0  mov     ebx, r9d
    001020d3  shl     r10d, 0x8
    001020d7  xor     ecx, r10d
    001020da  mov     r10d, ecx
    001020dd  mov     r11d, ecx
    001020e0  ror     r10d, 0x9
    001020e4  rol     r11d, 0xd
    001020e8  xor     esi, ecx
    001020ea  mov     ecx, r11d
    001020ed  xor     ecx, esi
    001020ef  xor     r10d, ecx
    001020f2  mov     ecx, r8d
    001020f5  xor     ecx, r10d
    001020f8  mov     dword ptr [rdx + 0x54], r10d
    001020fc  xor     ecx, r9d
    001020ff  xor     ecx, 0x686f767d
    00102105  mov     esi, ecx
    00102107  movzx   r11d, cl
    0010210b  shr     esi, 0x18
    0010210e  movzx   r11d, byte ptr [rax + r11*0x1]
    00102113  movzx   esi, byte ptr [rax + rsi*0x1]
    00102117  shl     esi, 0x18
    0010211a  xor     esi, r11d
    0010211d  mov     r11d, ecx
    00102120  movzx   ecx, ch
    00102123  shr     r11d, 0x10
    00102127  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010212b  movzx   r11d, r11b
    0010212f  movzx   r11d, byte ptr [rax + r11*0x1]
    00102134  shl     ecx, 0x8
    00102137  shl     r11d, 0x10
    0010213b  xor     esi, r11d
    0010213e  xor     esi, ecx
    00102140  mov     r11d, esi
    00102143  xor     edi, esi
    00102145  mov     ecx, esi
    00102147  rol     r11d, 0xd
    0010214b  ror     ecx, 0x9
    0010214e  mov     esi, r11d
    00102151  xor     esi, edi
    00102153  xor     ecx, esi
    00102155  xor     ebx, ecx
    00102157  mov     dword ptr [rdx + 0x58], ecx
    0010215a  xor     ebx, r10d
    0010215d  xor     ebx, 0x848b9299
    00102163  mov     esi, ebx
    00102165  movzx   edi, bl
    00102168  shr     esi, 0x18
    0010216b  movzx   edi, byte ptr [rax + rdi*0x1]
    0010216f  movzx   esi, byte ptr [rax + rsi*0x1]
    00102173  shl     esi, 0x18
    00102176  xor     esi, edi
    00102178  mov     edi, ebx
    0010217a  movzx   ebx, bh
    0010217d  shr     edi, 0x10
    00102180  movzx   edi, dil
    00102184  movzx   edi, byte ptr [rax + rdi*0x1]
    00102188  shl     edi, 0x10
    0010218b  xor     esi, edi
    0010218d  movzx   edi, byte ptr [rax + rbx*0x1]
    00102191  mov     ebx, r10d
    00102194  shl     edi, 0x8
    00102197  xor     esi, edi
    00102199  mov     edi, esi
    0010219b  mov     r11d, esi
    0010219e  ror     edi, 0x9
    001021a1  rol     r11d, 0xd
    001021a5  xor     r8d, esi
    001021a8  mov     esi, r11d
    001021ab  xor     esi, r8d
    001021ae  xor     edi, esi
    001021b0  xor     ebx, edi
    001021b2  mov     dword ptr [rdx + 0x5c], edi
    001021b5  xor     ebx, ecx
    001021b7  xor     ebx, 0xa0a7aeb5
    001021bd  mov     esi, ebx
    001021bf  shr     esi, 0x18
    001021c2  movzx   r8d, byte ptr [rax + rsi*0x1]
    001021c7  movzx   esi, bl
    001021ca  movzx   esi, byte ptr [rax + rsi*0x1]
    001021ce  shl     r8d, 0x18
    001021d2  xor     r8d, esi
    001021d5  mov     esi, ebx
    001021d7  movzx   ebx, bh
    001021da  shr     esi, 0x10
    001021dd  movzx   esi, sil
    001021e1  movzx   esi, byte ptr [rax + rsi*0x1]
    001021e5  shl     esi, 0x10
    001021e8  xor     r8d, esi
    001021eb  movzx   esi, byte ptr [rax + rbx*0x1]
    001021ef  mov     ebx, ecx
    001021f1  shl     esi, 0x8
    001021f4  xor     r8d, esi
    001021f7  mov     r11d, r8d
    001021fa  xor     r9d, r8d
    001021fd  mov     esi, r8d
    00102200  rol     r11d, 0xd
    00102204  ror     esi, 0x9
    00102207  xor     r11d, r9d
    0010220a  xor     esi, r11d
    0010220d  xor     ebx, esi
    0010220f  mov     dword ptr [rdx + 0x60], esi
    00102212  xor     ebx, edi
    00102214  xor     ebx, 0xbcc3cad1
    0010221a  mov     r8d, ebx
    0010221d  shr     r8d, 0x18
    00102221  movzx   r9d, byte ptr [rax + r8*0x1]
    00102226  movzx   r8d, bl
    0010222a  movzx   r8d, byte ptr [rax + r8*0x1]
    0010222f  shl     r9d, 0x18
    00102233  xor     r9d, r8d
    00102236  mov     r8d, ebx
    00102239  movzx   ebx, bh
    0010223c  shr     r8d, 0x10
    00102240  movzx   r8d, r8b
    00102244  movzx   r8d, byte ptr [rax + r8*0x1]
    00102249  shl     r8d, 0x10
    0010224d  xor     r9d, r8d
    00102250  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102255  mov     ebx, edi
    00102257  shl     r8d, 0x8
    0010225b  xor     r9d, r8d
    0010225e  mov     r8d, r9d
    00102261  mov     r11d, r9d
    00102264  ror     r8d, 0x9
    00102268  rol     r11d, 0xd
    0010226c  xor     r10d, r9d
    0010226f  xor     r11d, r10d
    00102272  xor     r8d, r11d
    00102275  xor     ebx, r8d
    00102278  mov     dword ptr [rdx + 0x64], r8d
    0010227c  xor     ebx, esi
    0010227e  xor     ebx, 0xd8dfe6ed
    00102284  mov     r9d, ebx
    00102287  movzx   r10d, bl
    0010228b  shr     r9d, 0x18
    0010228f  movzx   r10d, byte ptr [rax + r10*0x1]
    00102294  movzx   r9d, byte ptr [rax + r9*0x1]
    00102299  shl     r9d, 0x18
    0010229d  xor     r9d, r10d
    001022a0  mov     r10d, ebx
    001022a3  movzx   ebx, bh
    001022a6  shr     r10d, 0x10
    001022aa  movzx   r10d, r10b
    001022ae  movzx   r10d, byte ptr [rax + r10*0x1]
    001022b3  shl     r10d, 0x10
    001022b7  xor     r9d, r10d
    001022ba  movzx   r10d, byte ptr [rax + rbx*0x1]
    001022bf  mov     ebx, esi
    001022c1  shl     r10d, 0x8
    001022c5  xor     r9d, r10d
    001022c8  xor     ecx, r9d
    001022cb  mov     r10d, r9d
    001022ce  rol     r9d, 0xd
    001022d2  ror     r10d, 0x9
    001022d6  xor     ecx, r9d
    001022d9  xor     ecx, r10d
    001022dc  xor     ebx, ecx
    001022de  mov     dword ptr [rdx + 0x68], ecx
    001022e1  xor     ebx, r8d
    001022e4  xor     ebx, 0xf4fb0209
    001022ea  mov     r9d, ebx
    001022ed  movzx   r10d, bl
    001022f1  shr     r9d, 0x18
    001022f5  movzx   r10d, byte ptr [rax + r10*0x1]
    001022fa  movzx   r9d, byte ptr [rax + r9*0x1]
    001022ff  shl     r9d, 0x18
    00102303  xor     r9d, r10d
    00102306  mov     r10d, ebx
    00102309  movzx   ebx, bh
    0010230c  shr     r10d, 0x10
    00102310  movzx   r10d, r10b
    00102314  movzx   r10d, byte ptr [rax + r10*0x1]
    00102319  shl     r10d, 0x10
    0010231d  xor     r9d, r10d
    00102320  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102325  mov     ebx, r8d
    00102328  shl     r10d, 0x8
    0010232c  xor     r9d, r10d
    0010232f  mov     r10d, r9d
    00102332  ror     r10d, 0x9
    00102336  xor     edi, r9d
    00102339  rol     r9d, 0xd
    0010233d  xor     edi, r9d
    00102340  xor     edi, r10d
    00102343  xor     ebx, edi
    00102345  mov     dword ptr [rdx + 0x6c], edi
    00102348  xor     ebx, ecx
    0010234a  xor     ebx, 0x10171e25
    00102350  mov     r9d, ebx
    00102353  movzx   r10d, bl
    00102357  shr     r9d, 0x18
    0010235b  movzx   r10d, byte ptr [rax + r10*0x1]
    00102360  movzx   r9d, byte ptr [rax + r9*0x1]
    00102365  shl     r9d, 0x18
    00102369  xor     r9d, r10d
    0010236c  mov     r10d, ebx
    0010236f  movzx   ebx, bh
    00102372  shr     r10d, 0x10
    00102376  movzx   r10d, r10b
    0010237a  movzx   r10d, byte ptr [rax + r10*0x1]
    0010237f  shl     r10d, 0x10
    00102383  xor     r9d, r10d
    00102386  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010238b  mov     ebx, ecx
    0010238d  shl     r10d, 0x8
    00102391  xor     r9d, r10d
    00102394  xor     esi, r9d
    00102397  mov     r10d, r9d
    0010239a  rol     r9d, 0xd
    0010239e  ror     r10d, 0x9
    001023a2  xor     esi, r9d
    001023a5  xor     esi, r10d
    001023a8  xor     ebx, esi
    001023aa  mov     dword ptr [rdx + 0x70], esi
    001023ad  xor     ebx, edi
    001023af  xor     ebx, 0x2c333a41
    001023b5  mov     r9d, ebx
    001023b8  movzx   r10d, bl
    001023bc  shr     r9d, 0x18
    001023c0  movzx   r10d, byte ptr [rax + r10*0x1]
    001023c5  movzx   r9d, byte ptr [rax + r9*0x1]
    001023ca  shl     r9d, 0x18
    001023ce  xor     r9d, r10d
    001023d1  mov     r10d, ebx
    001023d4  movzx   ebx, bh
    001023d7  shr     r10d, 0x10
    001023db  movzx   r10d, r10b
    001023df  movzx   r10d, byte ptr [rax + r10*0x1]
    001023e4  shl     r10d, 0x10
    001023e8  xor     r9d, r10d
    001023eb  movzx   r10d, byte ptr [rax + rbx*0x1]
    001023f0  mov     ebx, edi
    001023f2  shl     r10d, 0x8
    001023f6  xor     r9d, r10d
    001023f9  mov     r10d, r9d
    001023fc  ror     r10d, 0x9
    00102400  xor     r8d, r9d
    00102403  rol     r9d, 0xd
    00102407  xor     r8d, r9d
    0010240a  xor     r8d, r10d
    0010240d  xor     ebx, r8d
    00102410  mov     dword ptr [rdx + 0x74], r8d
    00102414  xor     ebx, esi
    00102416  xor     ebx, 0x484f565d
    0010241c  mov     r9d, ebx
    0010241f  movzx   r10d, bl
    00102423  shr     r9d, 0x18
    00102427  movzx   r10d, byte ptr [rax + r10*0x1]
    0010242c  movzx   r9d, byte ptr [rax + r9*0x1]
    00102431  shl     r9d, 0x18
    00102435  xor     r9d, r10d
    00102438  mov     r10d, ebx
    0010243b  movzx   ebx, bh
    0010243e  shr     r10d, 0x10
    00102442  movzx   r10d, r10b
    00102446  movzx   r10d, byte ptr [rax + r10*0x1]
    0010244b  shl     r10d, 0x10
    0010244f  xor     r9d, r10d
    00102452  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102457  shl     r10d, 0x8
    0010245b  xor     r9d, r10d
    0010245e  xor     ecx, r9d
    00102461  mov     r10d, r9d
    00102464  rol     r9d, 0xd
    00102468  ror     r10d, 0x9
    0010246c  xor     ecx, r9d
    0010246f  xor     ecx, r10d
    00102472  mov     dword ptr [rdx + 0x78], ecx
    00102475  xor     ecx, esi
    00102477  pop     rbx
    00102478  xor     ecx, r8d
    0010247b  xor     ecx, 0x646b7279
    00102481  mov     esi, ecx
    00102483  movzx   r8d, cl
    00102487  shr     esi, 0x18
    0010248a  movzx   r8d, byte ptr [rax + r8*0x1]
    0010248f  movzx   esi, byte ptr [rax + rsi*0x1]
    00102493  shl     esi, 0x18
    00102496  xor     esi, r8d
    00102499  mov     r8d, ecx
    0010249c  movzx   ecx, ch
    0010249f  shr     r8d, 0x10
    001024a3  movzx   r8d, r8b
    001024a7  movzx   r8d, byte ptr [rax + r8*0x1]
    001024ac  movzx   eax, byte ptr [rax + rcx*0x1]
    001024b0  shl     r8d, 0x10
    001024b4  shl     eax, 0x8
    001024b7  xor     esi, r8d
    001024ba  xor     eax, esi
    001024bc  mov     ecx, eax
    001024be  ror     ecx, 0x9
    001024c1  xor     edi, eax
    001024c3  rol     eax, 0xd
    001024c6  xor     edi, eax
    001024c8  xor     edi, ecx
    001024ca  mov     dword ptr [rdx + 0x7c], edi
    001024cd  ret     

sms4_expand_key_rev:
    001024d0  endbr64 
    001024d4  push    rbx
    001024d5  mov     rdx, rdi
    001024d8  mov     edi, dword ptr [rsi + 0x4]
    001024db  lea     rax, [0x107020]
    001024e2  mov     r9d, dword ptr [rsi + 0xc]
    001024e6  mov     r8d, dword ptr [rsi + 0x8]
    001024ea  bswap   edi
    001024ec  xor     edi, 0x56aa3350
    001024f2  mov     r10d, dword ptr [rsi]
    001024f5  bswap   r9d
    001024f8  mov     esi, edi
    001024fa  xor     r9d, 0xb27022dc
    00102501  bswap   r8d
    00102504  xor     esi, r9d
    00102507  xor     r8d, 0x677d9197
    0010250e  bswap   r10d
    00102511  xor     esi, r8d
    00102514  mov     ebx, r8d
    00102517  mov     ecx, esi
    00102519  shr     esi, 0x18
    0010251c  xor     ebx, r9d
    0010251f  xor     ecx, 0x70e15
    00102525  movzx   esi, byte ptr [rax + rsi*0x1]
    00102529  movzx   r11d, cl
    0010252d  movzx   r11d, byte ptr [rax + r11*0x1]
    00102532  shl     esi, 0x18
    00102535  xor     esi, r11d
    00102538  mov     r11d, ecx
    0010253b  movzx   ecx, ch
    0010253e  shr     r11d, 0x10
    00102542  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102546  movzx   r11d, r11b
    0010254a  movzx   r11d, byte ptr [rax + r11*0x1]
    0010254f  shl     ecx, 0x8
    00102552  shl     r11d, 0x10
    00102556  xor     esi, r11d
    00102559  xor     esi, ecx
    0010255b  mov     ecx, esi
    0010255d  ror     ecx, 0x9
    00102560  xor     ecx, r10d
    00102563  xor     ecx, esi
    00102565  rol     esi, 0xd
    00102568  xor     ecx, esi
    0010256a  xor     ecx, 0xa3b1bac6
    00102570  xor     ebx, ecx
    00102572  mov     dword ptr [rdx + 0x7c], ecx
    00102575  xor     ebx, 0x1c232a31
    0010257b  mov     esi, ebx
    0010257d  movzx   r10d, bl
    00102581  shr     esi, 0x18
    00102584  movzx   r10d, byte ptr [rax + r10*0x1]
    00102589  movzx   esi, byte ptr [rax + rsi*0x1]
    0010258d  shl     esi, 0x18
    00102590  xor     esi, r10d
    00102593  mov     r10d, ebx
    00102596  movzx   ebx, bh
    00102599  shr     r10d, 0x10
    0010259d  movzx   r10d, r10b
    001025a1  movzx   r10d, byte ptr [rax + r10*0x1]
    001025a6  shl     r10d, 0x10
    001025aa  xor     esi, r10d
    001025ad  movzx   r10d, byte ptr [rax + rbx*0x1]
    001025b2  mov     ebx, r9d
    001025b5  shl     r10d, 0x8
    001025b9  xor     esi, r10d
    001025bc  mov     r10d, esi
    001025bf  mov     r11d, esi
    001025c2  ror     r10d, 0x9
    001025c6  rol     r11d, 0xd
    001025ca  xor     edi, esi
    001025cc  mov     esi, r11d
    001025cf  xor     esi, edi
    001025d1  xor     r10d, esi
    001025d4  xor     ebx, r10d
    001025d7  mov     dword ptr [rdx + 0x78], r10d
    001025db  xor     ebx, ecx
    001025dd  xor     ebx, 0x383f464d
    001025e3  mov     esi, ebx
    001025e5  movzx   edi, bl
    001025e8  shr     esi, 0x18
    001025eb  movzx   edi, byte ptr [rax + rdi*0x1]
    001025ef  movzx   esi, byte ptr [rax + rsi*0x1]
    001025f3  shl     esi, 0x18
    001025f6  xor     esi, edi
    001025f8  mov     edi, ebx
    001025fa  movzx   ebx, bh
    001025fd  shr     edi, 0x10
    00102600  movzx   edi, dil
    00102604  movzx   edi, byte ptr [rax + rdi*0x1]
    00102608  shl     edi, 0x10
    0010260b  xor     esi, edi
    0010260d  movzx   edi, byte ptr [rax + rbx*0x1]
    00102611  mov     ebx, ecx
    00102613  shl     edi, 0x8
    00102616  xor     esi, edi
    00102618  mov     r11d, esi
    0010261b  xor     r8d, esi
    0010261e  mov     edi, esi
    00102620  rol     r11d, 0xd
    00102624  ror     edi, 0x9
    00102627  mov     esi, r11d
    0010262a  xor     esi, r8d
    0010262d  xor     edi, esi
    0010262f  xor     ebx, edi
    00102631  mov     dword ptr [rdx + 0x74], edi
    00102634  xor     ebx, r10d
    00102637  xor     ebx, 0x545b6269
    0010263d  mov     esi, ebx
    0010263f  movzx   r8d, bl
    00102643  shr     esi, 0x18
    00102646  movzx   r8d, byte ptr [rax + r8*0x1]
    0010264b  movzx   esi, byte ptr [rax + rsi*0x1]
    0010264f  shl     esi, 0x18
    00102652  xor     esi, r8d
    00102655  mov     r8d, ebx
    00102658  movzx   ebx, bh
    0010265b  shr     r8d, 0x10
    0010265f  movzx   r8d, r8b
    00102663  movzx   r8d, byte ptr [rax + r8*0x1]
    00102668  shl     r8d, 0x10
    0010266c  xor     esi, r8d
    0010266f  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102674  mov     ebx, r10d
    00102677  shl     r8d, 0x8
    0010267b  xor     esi, r8d
    0010267e  mov     r8d, esi
    00102681  mov     r11d, esi
    00102684  ror     r8d, 0x9
    00102688  rol     r11d, 0xd
    0010268c  xor     r9d, esi
    0010268f  mov     esi, r11d
    00102692  xor     esi, r9d
    00102695  xor     r8d, esi
    00102698  xor     ebx, r8d
    0010269b  mov     dword ptr [rdx + 0x70], r8d
    0010269f  xor     ebx, edi
    001026a1  xor     ebx, 0x70777e85
    001026a7  mov     esi, ebx
    001026a9  movzx   r9d, bl
    001026ad  shr     esi, 0x18
    001026b0  movzx   r9d, byte ptr [rax + r9*0x1]
    001026b5  movzx   esi, byte ptr [rax + rsi*0x1]
    001026b9  shl     esi, 0x18
    001026bc  xor     esi, r9d
    001026bf  mov     r9d, ebx
    001026c2  movzx   ebx, bh
    001026c5  shr     r9d, 0x10
    001026c9  movzx   r9d, r9b
    001026cd  movzx   r9d, byte ptr [rax + r9*0x1]
    001026d2  shl     r9d, 0x10
    001026d6  xor     esi, r9d
    001026d9  movzx   r9d, byte ptr [rax + rbx*0x1]
    001026de  mov     ebx, edi
    001026e0  shl     r9d, 0x8
    001026e4  xor     esi, r9d
    001026e7  mov     r9d, esi
    001026ea  mov     r11d, esi
    001026ed  xor     ecx, esi
    001026ef  rol     r9d, 0xd
    001026f3  ror     r11d, 0x9
    001026f7  mov     esi, r9d
    001026fa  xor     esi, ecx
    001026fc  mov     ecx, r11d
    001026ff  xor     ecx, esi
    00102701  xor     ebx, ecx
    00102703  mov     dword ptr [rdx + 0x6c], ecx
    00102706  xor     ebx, r8d
    00102709  xor     ebx, 0x8c939aa1
    0010270f  mov     esi, ebx
    00102711  movzx   r9d, bl
    00102715  shr     esi, 0x18
    00102718  movzx   esi, byte ptr [rax + rsi*0x1]
    0010271c  movzx   r9d, byte ptr [rax + r9*0x1]
    00102721  shl     esi, 0x18
    00102724  xor     esi, r9d
    00102727  mov     r9d, ebx
    0010272a  movzx   ebx, bh
    0010272d  shr     r9d, 0x10
    00102731  movzx   r9d, r9b
    00102735  movzx   r9d, byte ptr [rax + r9*0x1]
    0010273a  shl     r9d, 0x10
    0010273e  xor     esi, r9d
    00102741  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102746  mov     ebx, r8d
    00102749  shl     r9d, 0x8
    0010274d  xor     esi, r9d
    00102750  mov     r9d, esi
    00102753  mov     r11d, esi
    00102756  ror     r9d, 0x9
    0010275a  rol     r11d, 0xd
    0010275e  xor     r10d, esi
    00102761  mov     esi, r11d
    00102764  xor     esi, r10d
    00102767  xor     r9d, esi
    0010276a  xor     ebx, r9d
    0010276d  mov     dword ptr [rdx + 0x68], r9d
    00102771  xor     ebx, ecx
    00102773  xor     ebx, 0xa8afb6bd
    00102779  mov     esi, ebx
    0010277b  movzx   r10d, bl
    0010277f  shr     esi, 0x18
    00102782  movzx   r10d, byte ptr [rax + r10*0x1]
    00102787  movzx   esi, byte ptr [rax + rsi*0x1]
    0010278b  shl     esi, 0x18
    0010278e  xor     esi, r10d
    00102791  mov     r10d, ebx
    00102794  movzx   ebx, bh
    00102797  shr     r10d, 0x10
    0010279b  movzx   r10d, r10b
    0010279f  movzx   r10d, byte ptr [rax + r10*0x1]
    001027a4  shl     r10d, 0x10
    001027a8  xor     esi, r10d
    001027ab  movzx   r10d, byte ptr [rax + rbx*0x1]
    001027b0  mov     ebx, ecx
    001027b2  shl     r10d, 0x8
    001027b6  xor     esi, r10d
    001027b9  mov     r11d, esi
    001027bc  xor     edi, esi
    001027be  mov     r10d, esi
    001027c1  rol     r11d, 0xd
    001027c5  ror     r10d, 0x9
    001027c9  mov     esi, r11d
    001027cc  xor     esi, edi
    001027ce  xor     r10d, esi
    001027d1  xor     ebx, r10d
    001027d4  mov     dword ptr [rdx + 0x64], r10d
    001027d8  xor     ebx, r9d
    001027db  xor     ebx, 0xc4cbd2d9
    001027e1  mov     esi, ebx
    001027e3  shr     esi, 0x18
    001027e6  movzx   edi, byte ptr [rax + rsi*0x1]
    001027ea  movzx   esi, bl
    001027ed  movzx   esi, byte ptr [rax + rsi*0x1]
    001027f1  shl     edi, 0x18
    001027f4  xor     edi, esi
    001027f6  mov     esi, ebx
    001027f8  movzx   ebx, bh
    001027fb  shr     esi, 0x10
    001027fe  movzx   esi, sil
    00102802  movzx   esi, byte ptr [rax + rsi*0x1]
    00102806  shl     esi, 0x10
    00102809  xor     edi, esi
    0010280b  movzx   esi, byte ptr [rax + rbx*0x1]
    0010280f  mov     ebx, r9d
    00102812  shl     esi, 0x8
    00102815  xor     edi, esi
    00102817  mov     esi, edi
    00102819  mov     r11d, edi
    0010281c  ror     esi, 0x9
    0010281f  rol     r11d, 0xd
    00102823  xor     r8d, edi
    00102826  mov     edi, r11d
    00102829  xor     edi, r8d
    0010282c  xor     esi, edi
    0010282e  xor     ebx, esi
    00102830  mov     dword ptr [rdx + 0x60], esi
    00102833  xor     ebx, r10d
    00102836  xor     ebx, 0xe0e7eef5
    0010283c  mov     edi, ebx
    0010283e  shr     edi, 0x18
    00102841  movzx   r8d, byte ptr [rax + rdi*0x1]
    00102846  movzx   edi, bl
    00102849  movzx   edi, byte ptr [rax + rdi*0x1]
    0010284d  shl     r8d, 0x18
    00102851  xor     r8d, edi
    00102854  mov     edi, ebx
    00102856  movzx   ebx, bh
    00102859  shr     edi, 0x10
    0010285c  movzx   edi, dil
    00102860  movzx   edi, byte ptr [rax + rdi*0x1]
    00102864  shl     edi, 0x10
    00102867  xor     r8d, edi
    0010286a  movzx   edi, byte ptr [rax + rbx*0x1]
    0010286e  mov     ebx, r10d
    00102871  shl     edi, 0x8
    00102874  xor     r8d, edi
    00102877  mov     r11d, r8d
    0010287a  xor     ecx, r8d
    0010287d  mov     edi, r8d
    00102880  rol     r11d, 0xd
    00102884  ror     edi, 0x9
    00102887  xor     ecx, r11d
    0010288a  xor     edi, ecx
    0010288c  xor     ebx, edi
    0010288e  mov     dword ptr [rdx + 0x5c], edi
    00102891  xor     ebx, esi
    00102893  xor     ebx, 0xfc030a11
    00102899  mov     ecx, ebx
    0010289b  movzx   r8d, bl
    0010289f  shr     ecx, 0x18
    001028a2  movzx   r8d, byte ptr [rax + r8*0x1]
    001028a7  movzx   ecx, byte ptr [rax + rcx*0x1]
    001028ab  shl     ecx, 0x18
    001028ae  xor     ecx, r8d
    001028b1  mov     r8d, ebx
    001028b4  movzx   ebx, bh
    001028b7  shr     r8d, 0x10
    001028bb  movzx   r8d, r8b
    001028bf  movzx   r8d, byte ptr [rax + r8*0x1]
    001028c4  shl     r8d, 0x10
    001028c8  xor     ecx, r8d
    001028cb  movzx   r8d, byte ptr [rax + rbx*0x1]
    001028d0  mov     ebx, esi
    001028d2  shl     r8d, 0x8
    001028d6  xor     ecx, r8d
    001028d9  mov     r8d, ecx
    001028dc  mov     r11d, ecx
    001028df  ror     r8d, 0x9
    001028e3  rol     r11d, 0xd
    001028e7  xor     r9d, ecx
    001028ea  mov     ecx, r11d
    001028ed  xor     ecx, r9d
    001028f0  xor     r8d, ecx
    001028f3  xor     ebx, r8d
    001028f6  mov     dword ptr [rdx + 0x58], r8d
    001028fa  xor     ebx, edi
    001028fc  xor     ebx, 0x181f262d
    00102902  mov     ecx, ebx
    00102904  movzx   r9d, bl
    00102908  shr     ecx, 0x18
    0010290b  movzx   r9d, byte ptr [rax + r9*0x1]
    00102910  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102914  shl     ecx, 0x18
    00102917  xor     ecx, r9d
    0010291a  mov     r9d, ebx
    0010291d  movzx   ebx, bh
    00102920  shr     r9d, 0x10
    00102924  movzx   r9d, r9b
    00102928  movzx   r9d, byte ptr [rax + r9*0x1]
    0010292d  shl     r9d, 0x10
    00102931  xor     ecx, r9d
    00102934  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102939  mov     ebx, edi
    0010293b  shl     r9d, 0x8
    0010293f  xor     ecx, r9d
    00102942  mov     r11d, ecx
    00102945  xor     r10d, ecx
    00102948  mov     r9d, ecx
    0010294b  rol     r11d, 0xd
    0010294f  ror     r9d, 0x9
    00102953  mov     ecx, r11d
    00102956  xor     ecx, r10d
    00102959  xor     r9d, ecx
    0010295c  xor     ebx, r9d
    0010295f  mov     dword ptr [rdx + 0x54], r9d
    00102963  xor     ebx, r8d
    00102966  xor     ebx, 0x343b4249
    0010296c  mov     ecx, ebx
    0010296e  movzx   r10d, bl
    00102972  shr     ecx, 0x18
    00102975  movzx   r10d, byte ptr [rax + r10*0x1]
    0010297a  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010297e  shl     ecx, 0x18
    00102981  xor     ecx, r10d
    00102984  mov     r10d, ebx
    00102987  movzx   ebx, bh
    0010298a  shr     r10d, 0x10
    0010298e  movzx   r10d, r10b
    00102992  movzx   r10d, byte ptr [rax + r10*0x1]
    00102997  shl     r10d, 0x10
    0010299b  xor     ecx, r10d
    0010299e  movzx   r10d, byte ptr [rax + rbx*0x1]
    001029a3  mov     ebx, r8d
    001029a6  shl     r10d, 0x8
    001029aa  xor     ecx, r10d
    001029ad  mov     r10d, ecx
    001029b0  mov     r11d, ecx
    001029b3  ror     r10d, 0x9
    001029b7  rol     r11d, 0xd
    001029bb  xor     esi, ecx
    001029bd  mov     ecx, r11d
    001029c0  xor     ecx, esi
    001029c2  xor     r10d, ecx
    001029c5  xor     ebx, r10d
    001029c8  mov     dword ptr [rdx + 0x50], r10d
    001029cc  xor     ebx, r9d
    001029cf  xor     ebx, 0x50575e65
    001029d5  mov     ecx, ebx
    001029d7  movzx   esi, bl
    001029da  shr     ecx, 0x18
    001029dd  movzx   esi, byte ptr [rax + rsi*0x1]
    001029e1  movzx   ecx, byte ptr [rax + rcx*0x1]
    001029e5  shl     ecx, 0x18
    001029e8  xor     ecx, esi
    001029ea  mov     esi, ebx
    001029ec  movzx   ebx, bh
    001029ef  shr     esi, 0x10
    001029f2  movzx   esi, sil
    001029f6  movzx   esi, byte ptr [rax + rsi*0x1]
    001029fa  shl     esi, 0x10
    001029fd  xor     ecx, esi
    001029ff  movzx   esi, byte ptr [rax + rbx*0x1]
    00102a03  mov     ebx, r9d
    00102a06  shl     esi, 0x8
    00102a09  xor     ecx, esi
    00102a0b  mov     r11d, ecx
    00102a0e  xor     edi, ecx
    00102a10  mov     esi, ecx
    00102a12  rol     r11d, 0xd
    00102a16  ror     esi, 0x9
    00102a19  mov     ecx, r11d
    00102a1c  xor     ecx, edi
    00102a1e  xor     esi, ecx
    00102a20  xor     ebx, esi
    00102a22  mov     dword ptr [rdx + 0x4c], esi
    00102a25  xor     ebx, r10d
    00102a28  xor     ebx, 0x6c737a81
    00102a2e  mov     ecx, ebx
    00102a30  movzx   edi, bl
    00102a33  shr     ecx, 0x18
    00102a36  movzx   edi, byte ptr [rax + rdi*0x1]
    00102a3a  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102a3e  shl     ecx, 0x18
    00102a41  xor     ecx, edi
    00102a43  mov     edi, ebx
    00102a45  movzx   ebx, bh
    00102a48  shr     edi, 0x10
    00102a4b  movzx   edi, dil
    00102a4f  movzx   edi, byte ptr [rax + rdi*0x1]
    00102a53  shl     edi, 0x10
    00102a56  xor     ecx, edi
    00102a58  movzx   edi, byte ptr [rax + rbx*0x1]
    00102a5c  mov     ebx, r10d
    00102a5f  shl     edi, 0x8
    00102a62  xor     ecx, edi
    00102a64  mov     edi, ecx
    00102a66  mov     r11d, ecx
    00102a69  ror     edi, 0x9
    00102a6c  rol     r11d, 0xd
    00102a70  xor     r8d, ecx
    00102a73  mov     ecx, r11d
    00102a76  xor     ecx, r8d
    00102a79  xor     edi, ecx
    00102a7b  xor     ebx, edi
    00102a7d  mov     dword ptr [rdx + 0x48], edi
    00102a80  xor     ebx, esi
    00102a82  xor     ebx, 0x888f969d
    00102a88  mov     ecx, ebx
    00102a8a  movzx   r8d, bl
    00102a8e  shr     ecx, 0x18
    00102a91  movzx   r8d, byte ptr [rax + r8*0x1]
    00102a96  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102a9a  shl     ecx, 0x18
    00102a9d  xor     ecx, r8d
    00102aa0  mov     r8d, ebx
    00102aa3  movzx   ebx, bh
    00102aa6  shr     r8d, 0x10
    00102aaa  movzx   r8d, r8b
    00102aae  movzx   r8d, byte ptr [rax + r8*0x1]
    00102ab3  shl     r8d, 0x10
    00102ab7  xor     ecx, r8d
    00102aba  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102abf  mov     ebx, esi
    00102ac1  shl     r8d, 0x8
    00102ac5  xor     ecx, r8d
    00102ac8  mov     r11d, ecx
    00102acb  xor     r9d, ecx
    00102ace  mov     r8d, ecx
    00102ad1  rol     r11d, 0xd
    00102ad5  ror     r8d, 0x9
    00102ad9  mov     ecx, r11d
    00102adc  xor     ecx, r9d
    00102adf  xor     r8d, ecx
    00102ae2  xor     ebx, r8d
    00102ae5  mov     dword ptr [rdx + 0x44], r8d
    00102ae9  xor     ebx, edi
    00102aeb  xor     ebx, 0xa4abb2b9
    00102af1  mov     ecx, ebx
    00102af3  movzx   r9d, bl
    00102af7  shr     ecx, 0x18
    00102afa  movzx   r9d, byte ptr [rax + r9*0x1]
    00102aff  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102b03  shl     ecx, 0x18
    00102b06  xor     ecx, r9d
    00102b09  mov     r9d, ebx
    00102b0c  movzx   ebx, bh
    00102b0f  shr     r9d, 0x10
    00102b13  movzx   r9d, r9b
    00102b17  movzx   r9d, byte ptr [rax + r9*0x1]
    00102b1c  shl     r9d, 0x10
    00102b20  xor     ecx, r9d
    00102b23  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102b28  mov     ebx, edi
    00102b2a  shl     r9d, 0x8
    00102b2e  xor     ecx, r9d
    00102b31  mov     r9d, ecx
    00102b34  mov     r11d, ecx
    00102b37  ror     r9d, 0x9
    00102b3b  rol     r11d, 0xd
    00102b3f  xor     r10d, ecx
    00102b42  mov     ecx, r11d
    00102b45  xor     ecx, r10d
    00102b48  xor     r9d, ecx
    00102b4b  xor     ebx, r9d
    00102b4e  mov     dword ptr [rdx + 0x40], r9d
    00102b52  xor     ebx, r8d
    00102b55  xor     ebx, 0xc0c7ced5
    00102b5b  mov     ecx, ebx
    00102b5d  movzx   r10d, bl
    00102b61  shr     ecx, 0x18
    00102b64  movzx   r10d, byte ptr [rax + r10*0x1]
    00102b69  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102b6d  shl     ecx, 0x18
    00102b70  xor     ecx, r10d
    00102b73  mov     r10d, ebx
    00102b76  movzx   ebx, bh
    00102b79  shr     r10d, 0x10
    00102b7d  movzx   r10d, r10b
    00102b81  movzx   r10d, byte ptr [rax + r10*0x1]
    00102b86  shl     r10d, 0x10
    00102b8a  xor     ecx, r10d
    00102b8d  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102b92  mov     ebx, r8d
    00102b95  shl     r10d, 0x8
    00102b99  xor     ecx, r10d
    00102b9c  mov     r11d, ecx
    00102b9f  xor     esi, ecx
    00102ba1  mov     r10d, ecx
    00102ba4  rol     r11d, 0xd
    00102ba8  ror     r10d, 0x9
    00102bac  mov     ecx, r11d
    00102baf  xor     ecx, esi
    00102bb1  xor     r10d, ecx
    00102bb4  xor     ebx, r10d
    00102bb7  mov     dword ptr [rdx + 0x3c], r10d
    00102bbb  xor     ebx, r9d
    00102bbe  xor     ebx, 0xdce3eaf1
    00102bc4  mov     ecx, ebx
    00102bc6  movzx   esi, bl
    00102bc9  shr     ecx, 0x18
    00102bcc  movzx   esi, byte ptr [rax + rsi*0x1]
    00102bd0  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102bd4  shl     ecx, 0x18
    00102bd7  xor     ecx, esi
    00102bd9  mov     esi, ebx
    00102bdb  movzx   ebx, bh
    00102bde  shr     esi, 0x10
    00102be1  movzx   esi, sil
    00102be5  movzx   esi, byte ptr [rax + rsi*0x1]
    00102be9  shl     esi, 0x10
    00102bec  xor     ecx, esi
    00102bee  movzx   esi, byte ptr [rax + rbx*0x1]
    00102bf2  mov     ebx, r9d
    00102bf5  shl     esi, 0x8
    00102bf8  xor     ecx, esi
    00102bfa  mov     esi, ecx
    00102bfc  mov     r11d, ecx
    00102bff  ror     esi, 0x9
    00102c02  rol     r11d, 0xd
    00102c06  xor     edi, ecx
    00102c08  mov     ecx, r11d
    00102c0b  xor     ecx, edi
    00102c0d  xor     esi, ecx
    00102c0f  xor     ebx, esi
    00102c11  mov     dword ptr [rdx + 0x38], esi
    00102c14  xor     ebx, r10d
    00102c17  xor     ebx, 0xf8ff060d
    00102c1d  mov     ecx, ebx
    00102c1f  movzx   edi, bl
    00102c22  shr     ecx, 0x18
    00102c25  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102c29  movzx   edi, byte ptr [rax + rdi*0x1]
    00102c2d  shl     ecx, 0x18
    00102c30  xor     ecx, edi
    00102c32  mov     edi, ebx
    00102c34  movzx   ebx, bh
    00102c37  shr     edi, 0x10
    00102c3a  movzx   edi, dil
    00102c3e  movzx   edi, byte ptr [rax + rdi*0x1]
    00102c42  shl     edi, 0x10
    00102c45  xor     ecx, edi
    00102c47  movzx   edi, byte ptr [rax + rbx*0x1]
    00102c4b  mov     ebx, r10d
    00102c4e  shl     edi, 0x8
    00102c51  xor     ecx, edi
    00102c53  mov     r11d, ecx
    00102c56  xor     r8d, ecx
    00102c59  mov     edi, ecx
    00102c5b  rol     r11d, 0xd
    00102c5f  ror     edi, 0x9
    00102c62  mov     ecx, r11d
    00102c65  xor     ecx, r8d
    00102c68  xor     edi, ecx
    00102c6a  xor     ebx, edi
    00102c6c  mov     dword ptr [rdx + 0x34], edi
    00102c6f  xor     ebx, esi
    00102c71  xor     ebx, 0x141b2229
    00102c77  mov     ecx, ebx
    00102c79  movzx   r8d, bl
    00102c7d  shr     ecx, 0x18
    00102c80  movzx   r8d, byte ptr [rax + r8*0x1]
    00102c85  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102c89  shl     ecx, 0x18
    00102c8c  xor     ecx, r8d
    00102c8f  mov     r8d, ebx
    00102c92  movzx   ebx, bh
    00102c95  shr     r8d, 0x10
    00102c99  movzx   r8d, r8b
    00102c9d  movzx   r8d, byte ptr [rax + r8*0x1]
    00102ca2  shl     r8d, 0x10
    00102ca6  xor     ecx, r8d
    00102ca9  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102cae  mov     ebx, esi
    00102cb0  shl     r8d, 0x8
    00102cb4  xor     ecx, r8d
    00102cb7  mov     r8d, ecx
    00102cba  mov     r11d, ecx
    00102cbd  ror     r8d, 0x9
    00102cc1  rol     r11d, 0xd
    00102cc5  xor     r9d, ecx
    00102cc8  mov     ecx, r11d
    00102ccb  xor     ecx, r9d
    00102cce  xor     r8d, ecx
    00102cd1  xor     ebx, r8d
    00102cd4  mov     dword ptr [rdx + 0x30], r8d
    00102cd8  xor     ebx, edi
    00102cda  xor     ebx, 0x30373e45
    00102ce0  mov     ecx, ebx
    00102ce2  movzx   r9d, bl
    00102ce6  shr     ecx, 0x18
    00102ce9  movzx   r9d, byte ptr [rax + r9*0x1]
    00102cee  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102cf2  shl     ecx, 0x18
    00102cf5  xor     ecx, r9d
    00102cf8  mov     r9d, ebx
    00102cfb  movzx   ebx, bh
    00102cfe  shr     r9d, 0x10
    00102d02  movzx   r9d, r9b
    00102d06  movzx   r9d, byte ptr [rax + r9*0x1]
    00102d0b  shl     r9d, 0x10
    00102d0f  xor     ecx, r9d
    00102d12  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102d17  mov     ebx, edi
    00102d19  shl     r9d, 0x8
    00102d1d  xor     ecx, r9d
    00102d20  mov     r11d, ecx
    00102d23  xor     r10d, ecx
    00102d26  mov     r9d, ecx
    00102d29  rol     r11d, 0xd
    00102d2d  ror     r9d, 0x9
    00102d31  mov     ecx, r11d
    00102d34  xor     ecx, r10d
    00102d37  xor     r9d, ecx
    00102d3a  xor     ebx, r9d
    00102d3d  mov     dword ptr [rdx + 0x2c], r9d
    00102d41  xor     ebx, r8d
    00102d44  xor     ebx, 0x4c535a61
    00102d4a  mov     ecx, ebx
    00102d4c  movzx   r10d, bl
    00102d50  shr     ecx, 0x18
    00102d53  movzx   r10d, byte ptr [rax + r10*0x1]
    00102d58  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102d5c  shl     ecx, 0x18
    00102d5f  xor     ecx, r10d
    00102d62  mov     r10d, ebx
    00102d65  movzx   ebx, bh
    00102d68  shr     r10d, 0x10
    00102d6c  movzx   r10d, r10b
    00102d70  movzx   r10d, byte ptr [rax + r10*0x1]
    00102d75  shl     r10d, 0x10
    00102d79  xor     ecx, r10d
    00102d7c  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102d81  mov     ebx, r9d
    00102d84  shl     r10d, 0x8
    00102d88  xor     ecx, r10d
    00102d8b  mov     r10d, ecx
    00102d8e  mov     r11d, ecx
    00102d91  ror     r10d, 0x9
    00102d95  rol     r11d, 0xd
    00102d99  xor     esi, ecx
    00102d9b  mov     ecx, r11d
    00102d9e  xor     ecx, esi
    00102da0  xor     r10d, ecx
    00102da3  mov     ecx, r8d
    00102da6  xor     ecx, r10d
    00102da9  mov     dword ptr [rdx + 0x28], r10d
    00102dad  xor     ecx, r9d
    00102db0  xor     ecx, 0x686f767d
    00102db6  mov     esi, ecx
    00102db8  movzx   r11d, cl
    00102dbc  shr     esi, 0x18
    00102dbf  movzx   r11d, byte ptr [rax + r11*0x1]
    00102dc4  movzx   esi, byte ptr [rax + rsi*0x1]
    00102dc8  shl     esi, 0x18
    00102dcb  xor     esi, r11d
    00102dce  mov     r11d, ecx
    00102dd1  movzx   ecx, ch
    00102dd4  shr     r11d, 0x10
    00102dd8  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102ddc  movzx   r11d, r11b
    00102de0  movzx   r11d, byte ptr [rax + r11*0x1]
    00102de5  shl     ecx, 0x8
    00102de8  shl     r11d, 0x10
    00102dec  xor     esi, r11d
    00102def  xor     esi, ecx
    00102df1  mov     r11d, esi
    00102df4  xor     edi, esi
    00102df6  mov     ecx, esi
    00102df8  rol     r11d, 0xd
    00102dfc  ror     ecx, 0x9
    00102dff  mov     esi, r11d
    00102e02  xor     esi, edi
    00102e04  xor     ecx, esi
    00102e06  xor     ebx, ecx
    00102e08  mov     dword ptr [rdx + 0x24], ecx
    00102e0b  xor     ebx, r10d
    00102e0e  xor     ebx, 0x848b9299
    00102e14  mov     esi, ebx
    00102e16  movzx   edi, bl
    00102e19  shr     esi, 0x18
    00102e1c  movzx   edi, byte ptr [rax + rdi*0x1]
    00102e20  movzx   esi, byte ptr [rax + rsi*0x1]
    00102e24  shl     esi, 0x18
    00102e27  xor     esi, edi
    00102e29  mov     edi, ebx
    00102e2b  movzx   ebx, bh
    00102e2e  shr     edi, 0x10
    00102e31  movzx   edi, dil
    00102e35  movzx   edi, byte ptr [rax + rdi*0x1]
    00102e39  shl     edi, 0x10
    00102e3c  xor     esi, edi
    00102e3e  movzx   edi, byte ptr [rax + rbx*0x1]
    00102e42  mov     ebx, r10d
    00102e45  shl     edi, 0x8
    00102e48  xor     esi, edi
    00102e4a  mov     edi, esi
    00102e4c  mov     r11d, esi
    00102e4f  ror     edi, 0x9
    00102e52  rol     r11d, 0xd
    00102e56  xor     r8d, esi
    00102e59  mov     esi, r11d
    00102e5c  xor     esi, r8d
    00102e5f  xor     edi, esi
    00102e61  xor     ebx, edi
    00102e63  mov     dword ptr [rdx + 0x20], edi
    00102e66  xor     ebx, ecx
    00102e68  xor     ebx, 0xa0a7aeb5
    00102e6e  mov     esi, ebx
    00102e70  shr     esi, 0x18
    00102e73  movzx   r8d, byte ptr [rax + rsi*0x1]
    00102e78  movzx   esi, bl
    00102e7b  movzx   esi, byte ptr [rax + rsi*0x1]
    00102e7f  shl     r8d, 0x18
    00102e83  xor     r8d, esi
    00102e86  mov     esi, ebx
    00102e88  movzx   ebx, bh
    00102e8b  shr     esi, 0x10
    00102e8e  movzx   esi, sil
    00102e92  movzx   esi, byte ptr [rax + rsi*0x1]
    00102e96  shl     esi, 0x10
    00102e99  xor     r8d, esi
    00102e9c  movzx   esi, byte ptr [rax + rbx*0x1]
    00102ea0  mov     ebx, ecx
    00102ea2  shl     esi, 0x8
    00102ea5  xor     r8d, esi
    00102ea8  mov     r11d, r8d
    00102eab  xor     r9d, r8d
    00102eae  mov     esi, r8d
    00102eb1  rol     r11d, 0xd
    00102eb5  ror     esi, 0x9
    00102eb8  xor     r11d, r9d
    00102ebb  xor     esi, r11d
    00102ebe  xor     ebx, esi
    00102ec0  mov     dword ptr [rdx + 0x1c], esi
    00102ec3  xor     ebx, edi
    00102ec5  xor     ebx, 0xbcc3cad1
    00102ecb  mov     r8d, ebx
    00102ece  shr     r8d, 0x18
    00102ed2  movzx   r9d, byte ptr [rax + r8*0x1]
    00102ed7  movzx   r8d, bl
    00102edb  movzx   r8d, byte ptr [rax + r8*0x1]
    00102ee0  shl     r9d, 0x18
    00102ee4  xor     r9d, r8d
    00102ee7  mov     r8d, ebx
    00102eea  movzx   ebx, bh
    00102eed  shr     r8d, 0x10
    00102ef1  movzx   r8d, r8b
    00102ef5  movzx   r8d, byte ptr [rax + r8*0x1]
    00102efa  shl     r8d, 0x10
    00102efe  xor     r9d, r8d
    00102f01  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102f06  mov     ebx, edi
    00102f08  shl     r8d, 0x8
    00102f0c  xor     r9d, r8d
    00102f0f  mov     r8d, r9d
    00102f12  mov     r11d, r9d
    00102f15  ror     r8d, 0x9
    00102f19  rol     r11d, 0xd
    00102f1d  xor     r10d, r9d
    00102f20  xor     r11d, r10d
    00102f23  xor     r8d, r11d
    00102f26  xor     ebx, r8d
    00102f29  mov     dword ptr [rdx + 0x18], r8d
    00102f2d  xor     ebx, esi
    00102f2f  xor     ebx, 0xd8dfe6ed
    00102f35  mov     r9d, ebx
    00102f38  movzx   r10d, bl
    00102f3c  shr     r9d, 0x18
    00102f40  movzx   r10d, byte ptr [rax + r10*0x1]
    00102f45  movzx   r9d, byte ptr [rax + r9*0x1]
    00102f4a  shl     r9d, 0x18
    00102f4e  xor     r9d, r10d
    00102f51  mov     r10d, ebx
    00102f54  movzx   ebx, bh
    00102f57  shr     r10d, 0x10
    00102f5b  movzx   r10d, r10b
    00102f5f  movzx   r10d, byte ptr [rax + r10*0x1]
    00102f64  shl     r10d, 0x10
    00102f68  xor     r9d, r10d
    00102f6b  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102f70  mov     ebx, esi
    00102f72  shl     r10d, 0x8
    00102f76  xor     r9d, r10d
    00102f79  xor     ecx, r9d
    00102f7c  mov     r10d, r9d
    00102f7f  rol     r9d, 0xd
    00102f83  ror     r10d, 0x9
    00102f87  xor     ecx, r9d
    00102f8a  xor     ecx, r10d
    00102f8d  xor     ebx, ecx
    00102f8f  mov     dword ptr [rdx + 0x14], ecx
    00102f92  xor     ebx, r8d
    00102f95  xor     ebx, 0xf4fb0209
    00102f9b  mov     r9d, ebx
    00102f9e  movzx   r10d, bl
    00102fa2  shr     r9d, 0x18
    00102fa6  movzx   r10d, byte ptr [rax + r10*0x1]
    00102fab  movzx   r9d, byte ptr [rax + r9*0x1]
    00102fb0  shl     r9d, 0x18
    00102fb4  xor     r9d, r10d
    00102fb7  mov     r10d, ebx
    00102fba  movzx   ebx, bh
    00102fbd  shr     r10d, 0x10
    00102fc1  movzx   r10d, r10b
    00102fc5  movzx   r10d, byte ptr [rax + r10*0x1]
    00102fca  shl     r10d, 0x10
    00102fce  xor     r9d, r10d
    00102fd1  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102fd6  mov     ebx, r8d
    00102fd9  shl     r10d, 0x8
    00102fdd  xor     r9d, r10d
    00102fe0  mov     r10d, r9d
    00102fe3  ror     r10d, 0x9
    00102fe7  xor     edi, r9d
    00102fea  rol     r9d, 0xd
    00102fee  xor     edi, r9d
    00102ff1  xor     edi, r10d
    00102ff4  xor     ebx, edi
    00102ff6  mov     dword ptr [rdx + 0x10], edi
    00102ff9  xor     ebx, ecx
    00102ffb  xor     ebx, 0x10171e25
    00103001  mov     r9d, ebx
    00103004  movzx   r10d, bl
    00103008  shr     r9d, 0x18
    0010300c  movzx   r10d, byte ptr [rax + r10*0x1]
    00103011  movzx   r9d, byte ptr [rax + r9*0x1]
    00103016  shl     r9d, 0x18
    0010301a  xor     r9d, r10d
    0010301d  mov     r10d, ebx
    00103020  movzx   ebx, bh
    00103023  shr     r10d, 0x10
    00103027  movzx   r10d, r10b
    0010302b  movzx   r10d, byte ptr [rax + r10*0x1]
    00103030  shl     r10d, 0x10
    00103034  xor     r9d, r10d
    00103037  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010303c  mov     ebx, ecx
    0010303e  shl     r10d, 0x8
    00103042  xor     r9d, r10d
    00103045  xor     esi, r9d
    00103048  mov     r10d, r9d
    0010304b  rol     r9d, 0xd
    0010304f  ror     r10d, 0x9
    00103053  xor     esi, r9d
    00103056  xor     esi, r10d
    00103059  xor     ebx, esi
    0010305b  mov     dword ptr [rdx + 0xc], esi
    0010305e  xor     ebx, edi
    00103060  xor     ebx, 0x2c333a41
    00103066  mov     r9d, ebx
    00103069  movzx   r10d, bl
    0010306d  shr     r9d, 0x18
    00103071  movzx   r10d, byte ptr [rax + r10*0x1]
    00103076  movzx   r9d, byte ptr [rax + r9*0x1]
    0010307b  shl     r9d, 0x18
    0010307f  xor     r9d, r10d
    00103082  mov     r10d, ebx
    00103085  movzx   ebx, bh
    00103088  shr     r10d, 0x10
    0010308c  movzx   r10d, r10b
    00103090  movzx   r10d, byte ptr [rax + r10*0x1]
    00103095  shl     r10d, 0x10
    00103099  xor     r9d, r10d
    0010309c  movzx   r10d, byte ptr [rax + rbx*0x1]
    001030a1  mov     ebx, edi
    001030a3  shl     r10d, 0x8
    001030a7  xor     r9d, r10d
    001030aa  mov     r10d, r9d
    001030ad  ror     r10d, 0x9
    001030b1  xor     r8d, r9d
    001030b4  rol     r9d, 0xd
    001030b8  xor     r8d, r9d
    001030bb  xor     r8d, r10d
    001030be  xor     ebx, r8d
    001030c1  mov     dword ptr [rdx + 0x8], r8d
    001030c5  xor     ebx, esi
    001030c7  xor     ebx, 0x484f565d
    001030cd  mov     r9d, ebx
    001030d0  movzx   r10d, bl
    001030d4  shr     r9d, 0x18
    001030d8  movzx   r10d, byte ptr [rax + r10*0x1]
    001030dd  movzx   r9d, byte ptr [rax + r9*0x1]
    001030e2  shl     r9d, 0x18
    001030e6  xor     r9d, r10d
    001030e9  mov     r10d, ebx
    001030ec  movzx   ebx, bh
    001030ef  shr     r10d, 0x10
    001030f3  movzx   r10d, r10b
    001030f7  movzx   r10d, byte ptr [rax + r10*0x1]
    001030fc  shl     r10d, 0x10
    00103100  xor     r9d, r10d
    00103103  movzx   r10d, byte ptr [rax + rbx*0x1]
    00103108  shl     r10d, 0x8
    0010310c  xor     r9d, r10d
    0010310f  xor     ecx, r9d
    00103112  mov     r10d, r9d
    00103115  rol     r9d, 0xd
    00103119  ror     r10d, 0x9
    0010311d  xor     ecx, r9d
    00103120  xor     ecx, r10d
    00103123  mov     dword ptr [rdx + 0x4], ecx
    00103126  xor     ecx, esi
    00103128  pop     rbx
    00103129  xor     ecx, r8d
    0010312c  xor     ecx, 0x646b7279
    00103132  mov     esi, ecx
    00103134  movzx   r8d, cl
    00103138  shr     esi, 0x18
    0010313b  movzx   r8d, byte ptr [rax + r8*0x1]
    00103140  movzx   esi, byte ptr [rax + rsi*0x1]
    00103144  shl     esi, 0x18
    00103147  xor     esi, r8d
    0010314a  mov     r8d, ecx
    0010314d  movzx   ecx, ch
    00103150  shr     r8d, 0x10
    00103154  movzx   r8d, r8b
    00103158  movzx   r8d, byte ptr [rax + r8*0x1]
    0010315d  movzx   eax, byte ptr [rax + rcx*0x1]
    00103161  shl     r8d, 0x10
    00103165  shl     eax, 0x8
    00103168  xor     esi, r8d
    0010316b  xor     eax, esi
    0010316d  mov     ecx, eax
    0010316f  ror     ecx, 0x9
    00103172  xor     edi, eax
    00103174  rol     eax, 0xd
    00103177  xor     edi, eax
    00103179  xor     edi, ecx
    0010317b  mov     dword ptr [rdx], edi
    0010317d  ret     

sms4_encrypt:
    00103180  endbr64 
    00103184  push    r15
    00103186  mov     r15, rdx
    00103189  mov     rax, rdi
    0010318c  push    r14
    0010318e  push    r13
    00103190  push    r12
    00103192  push    rbp
    00103193  push    rbx
    00103194  mov     ecx, dword ptr [rdi]
    00103196  mov     r10d, dword ptr [rsi]
    00103199  mov     edx, dword ptr [rsi + 0x4]
    0010319c  mov     r9d, dword ptr [rsi + 0x8]
    001031a0  mov     r8d, dword ptr [rsi + 0xc]
    001031a4  lea     esi, [rcx + -0x28955b88]
    001031aa  mov     edi, esi
    001031ac  mov     r11d, esi
    001031af  mov     ecx, dword ptr [rax + 0x4]
    001031b2  bswap   edx
    001031b4  rol     r11d, 0xa
    001031b8  rol     edi, 0x2
    001031bb  bswap   r9d
    001031be  bswap   r8d
    001031c1  add     edi, r11d
    001031c4  mov     r11d, esi
    001031c7  bswap   r10d
    001031ca  and     r10d, edx
    001031cd  add     edi, esi
    001031cf  ror     r11d, 0xe
    001031d3  and     edx, r9d
    001031d6  mov     ebx, dword ptr [rax + 0x24]
    001031d9  add     edi, r11d
    001031dc  ror     esi, 0x8
    001031df  add     edi, esi
    001031e1  add     edi, r9d
    001031e4  add     edi, r8d
    001031e7  add     edi, r10d
    001031ea  lea     r10d, [rcx + 0x242070db]
    001031f1  mov     ecx, dword ptr [rax + 0x8]
    001031f4  mov     esi, r10d
    001031f7  mov     r11d, r10d
    001031fa  rol     r11d, 0xa
    001031fe  rol     esi, 0x2
    00103201  add     esi, r11d
    00103204  mov     r11d, r10d
    00103207  add     esi, r10d
    0010320a  ror     r11d, 0xe
    0010320e  add     esi, r11d
    00103211  ror     r10d, 0x8
    00103215  add     esi, r10d
    00103218  lea     r10d, [rcx + -0xa83f051]
    0010321f  mov     ecx, dword ptr [rax + 0xc]
    00103222  add     esi, r8d
    00103225  mov     r11d, r10d
    00103228  add     esi, edx
    0010322a  mov     edx, r10d
    0010322d  rol     r11d, 0xa
    00103231  rol     edx, 0x2
    00103234  add     esi, edi
    00103236  add     edx, r11d
    00103239  mov     r11d, r10d
    0010323c  add     edx, r10d
    0010323f  ror     r11d, 0xe
    00103243  add     edx, r11d
    00103246  ror     r10d, 0x8
    0010324a  add     edx, r10d
    0010324d  and     r9d, r8d
    00103250  lea     r10d, [rcx + -0x57cfb9ed]
    00103257  mov     ecx, dword ptr [rax + 0x10]
    0010325a  add     edx, r9d
    0010325d  mov     r11d, r10d
    00103260  mov     r9d, r10d
    00103263  and     r8d, edi
    00103266  rol     r11d, 0xa
    0010326a  rol     r9d, 0x2
    0010326e  add     edx, edi
    00103270  and     edi, esi
    00103272  add     r9d, r11d
    00103275  mov     r11d, r10d
    00103278  add     edx, esi
    0010327a  add     r9d, r10d
    0010327d  ror     r11d, 0xe
    00103281  add     r9d, r11d
    00103284  ror     r10d, 0x8
    00103288  add     r9d, r10d
    0010328b  lea     r10d, [rcx + 0x698098d8]
    00103292  mov     ecx, dword ptr [rax + 0x14]
    00103295  add     r9d, esi
    00103298  mov     r11d, r10d
    0010329b  add     r9d, r8d
    0010329e  mov     r8d, r10d
    001032a1  rol     r11d, 0xa
    001032a5  rol     r8d, 0x2
    001032a9  add     r9d, edx
    001032ac  add     r8d, r11d
    001032af  mov     r11d, r10d
    001032b2  add     r8d, r10d
    001032b5  ror     r11d, 0xe
    001032b9  add     r8d, r11d
    001032bc  ror     r10d, 0x8
    001032c0  add     r8d, r10d
    001032c3  lea     r10d, [rcx + -0xa44f]
    001032ca  mov     ecx, dword ptr [rax + 0x18]
    001032cd  add     r8d, edx
    001032d0  mov     r11d, r10d
    001032d3  add     r8d, edi
    001032d6  mov     edi, r10d
    001032d9  rol     r11d, 0xa
    001032dd  rol     edi, 0x2
    001032e0  add     r8d, r9d
    001032e3  add     edi, r11d
    001032e6  mov     r11d, r10d
    001032e9  add     edi, r10d
    001032ec  ror     r11d, 0xe
    001032f0  and     esi, edx
    001032f2  and     edx, r9d
    001032f5  add     edi, r11d
    001032f8  ror     r10d, 0x8
    001032fc  add     edi, r10d
    001032ff  lea     r10d, [rcx + 0x6b901122]
    00103306  mov     ecx, dword ptr [rax + 0x1c]
    00103309  add     edi, esi
    0010330b  mov     r11d, r10d
    0010330e  mov     esi, r10d
    00103311  rol     r11d, 0xa
    00103315  rol     esi, 0x2
    00103318  add     edi, r9d
    0010331b  and     r9d, r8d
    0010331e  add     esi, r11d
    00103321  mov     r11d, r10d
    00103324  add     edi, r8d
    00103327  add     esi, r10d
    0010332a  ror     r11d, 0xe
    0010332e  add     esi, r11d
    00103331  ror     r10d, 0x8
    00103335  add     esi, r10d
    00103338  lea     r10d, [rcx + -0x5986bc72]
    0010333f  mov     ecx, dword ptr [rax + 0x20]
    00103342  add     esi, r8d
    00103345  mov     r11d, r10d
    00103348  add     esi, edx
    0010334a  mov     edx, r10d
    0010334d  rol     r11d, 0xa
    00103351  rol     edx, 0x2
    00103354  add     esi, edi
    00103356  add     edx, r11d
    00103359  mov     r11d, r10d
    0010335c  add     edx, r10d
    0010335f  ror     r11d, 0xe
    00103363  add     edx, r11d
    00103366  ror     r10d, 0x8
    0010336a  add     edx, r10d
    0010336d  lea     r10d, [rcx + -0x9e1da9e]
    00103374  mov     ecx, dword ptr [rax + 0x28]
    00103377  add     edx, edi
    00103379  mov     r11d, r10d
    0010337c  add     edx, r9d
    0010337f  mov     r9d, r10d
    00103382  add     edx, esi
    00103384  rol     r9d, 0x2
    00103388  and     r8d, edi
    0010338b  and     edi, esi
    0010338d  rol     r11d, 0xa
    00103391  add     r9d, r11d
    00103394  mov     r11d, r10d
    00103397  add     r9d, r10d
    0010339a  ror     r11d, 0xe
    0010339e  add     r9d, r11d
    001033a1  ror     r10d, 0x8
    001033a5  add     r9d, r10d
    001033a8  lea     r10d, [rbx + 0x265e5a51]
    001033af  mov     ebx, dword ptr [rax + 0x2c]
    001033b2  add     r9d, r8d
    001033b5  mov     r11d, r10d
    001033b8  mov     r8d, r10d
    001033bb  rol     r11d, 0xa
    001033bf  rol     r8d, 0x2
    001033c3  add     r9d, esi
    001033c6  add     r8d, r11d
    001033c9  mov     r11d, r10d
    001033cc  add     r9d, edx
    001033cf  add     r8d, r10d
    001033d2  ror     r11d, 0xe
    001033d6  add     r8d, r11d
    001033d9  ror     r10d, 0x8
    001033dd  add     r8d, r10d
    001033e0  lea     r10d, [rcx + -0x29d0efa3]
    001033e7  mov     ecx, dword ptr [rax + 0x30]
    001033ea  add     r8d, edx
    001033ed  mov     r11d, r10d
    001033f0  add     r8d, edi
    001033f3  mov     edi, r10d
    001033f6  rol     r11d, 0xa
    001033fa  rol     edi, 0x2
    001033fd  add     r8d, r9d
    00103400  add     edi, r11d
    00103403  mov     r11d, r10d
    00103406  add     edi, r10d
    00103409  ror     r11d, 0xe
    0010340d  add     edi, r11d
    00103410  ror     r10d, 0x8
    00103414  add     edi, r10d
    00103417  lea     r10d, [rbx + -0x275e197f]
    0010341e  mov     ebx, dword ptr [rax + 0x34]
    00103421  add     edi, r9d
    00103424  and     esi, edx
    00103426  mov     r11d, r10d
    00103429  and     edx, r9d
    0010342c  add     edi, esi
    0010342e  mov     esi, r10d
    00103431  rol     r11d, 0xa
    00103435  and     r9d, r8d
    00103438  rol     esi, 0x2
    0010343b  add     edi, r8d
    0010343e  add     esi, r11d
    00103441  mov     r11d, r10d
    00103444  add     esi, r10d
    00103447  ror     r11d, 0xe
    0010344b  add     esi, r11d
    0010344e  ror     r10d, 0x8
    00103452  add     esi, r10d
    00103455  lea     r10d, [rcx + 0x21e1cde6]
    0010345c  mov     ecx, dword ptr [rax + 0x38]
    0010345f  add     esi, edx
    00103461  mov     r11d, r10d
    00103464  mov     edx, r10d
    00103467  rol     r11d, 0xa
    0010346b  rol     edx, 0x2
    0010346e  add     esi, r8d
    00103471  add     edx, r11d
    00103474  mov     r11d, r10d
    00103477  add     esi, edi
    00103479  add     edx, r10d
    0010347c  ror     r11d, 0xe
    00103480  add     edx, r11d
    00103483  ror     r10d, 0x8
    00103487  add     edx, r10d
    0010348a  lea     r10d, [rbx + -0xb2af279]
    00103491  mov     ebx, dword ptr [rax + 0x3c]
    00103494  add     edx, edi
    00103496  mov     r11d, r10d
    00103499  add     edx, r9d
    0010349c  mov     r9d, r10d
    0010349f  rol     r11d, 0xa
    001034a3  rol     r9d, 0x2
    001034a7  add     edx, esi
    001034a9  add     r9d, r11d
    001034ac  mov     r11d, r10d
    001034af  add     r9d, r10d
    001034b2  ror     r11d, 0xe
    001034b6  and     r8d, edi
    001034b9  and     edi, esi
    001034bb  add     r9d, r11d
    001034be  ror     r10d, 0x8
    001034c2  add     r9d, r10d
    001034c5  lea     r10d, [rcx + -0x561c16fb]
    001034cc  mov     ecx, dword ptr [rax + 0x40]
    001034cf  add     r9d, esi
    001034d2  mov     r11d, r10d
    001034d5  and     esi, edx
    001034d7  add     r9d, r8d
    001034da  mov     r8d, r10d
    001034dd  rol     r11d, 0xa
    001034e1  rol     r8d, 0x2
    001034e5  add     r9d, edx
    001034e8  add     r8d, r11d
    001034eb  mov     r11d, r10d
    001034ee  add     r8d, r10d
    001034f1  ror     r11d, 0xe
    001034f5  add     r8d, r11d
    001034f8  ror     r10d, 0x8
    001034fc  add     r8d, r10d
    001034ff  lea     r10d, [rbx + 0x676f02d9]
    00103506  mov     ebx, dword ptr [rax + 0x44]
    00103509  add     r8d, edi
    0010350c  mov     r11d, r10d
    0010350f  mov     edi, r10d
    00103512  rol     r11d, 0xa
    00103516  rol     edi, 0x2
    00103519  add     r8d, edx
    0010351c  add     edi, r11d
    0010351f  mov     r11d, r10d
    00103522  add     r8d, r9d
    00103525  add     edi, r10d
    00103528  ror     r11d, 0xe
    0010352c  add     edi, r11d
    0010352f  ror     r10d, 0x8
    00103533  add     edi, r10d
    00103536  lea     r10d, [rcx + -0x5c6be]
    0010353d  mov     ecx, dword ptr [rax + 0x48]
    00103540  add     edi, r9d
    00103543  mov     r11d, r10d
    00103546  add     edi, esi
    00103548  mov     esi, r10d
    0010354b  add     edi, r8d
    0010354e  rol     esi, 0x2
    00103551  and     edx, r9d
    00103554  and     r9d, r8d
    00103557  rol     r11d, 0xa
    0010355b  add     esi, r11d
    0010355e  mov     r11d, r10d
    00103561  add     esi, r10d
    00103564  ror     r11d, 0xe
    00103568  add     esi, r11d
    0010356b  ror     r10d, 0x8
    0010356f  add     esi, r10d
    00103572  lea     r10d, [rbx + 0x6d9d6122]
    00103579  mov     ebx, dword ptr [rax + 0x4c]
    0010357c  add     esi, r8d
    0010357f  mov     r11d, r10d
    00103582  add     esi, edx
    00103584  mov     edx, r10d
    00103587  rol     r11d, 0xa
    0010358b  rol     edx, 0x2
    0010358e  add     esi, edi
    00103590  add     edx, r11d
    00103593  mov     r11d, r10d
    00103596  add     edx, r10d
    00103599  ror     r11d, 0xe
    0010359d  add     edx, r11d
    001035a0  ror     r10d, 0x8
    001035a4  add     edx, r10d
    001035a7  lea     r10d, [rcx + -0x5b4115bc]
    001035ae  mov     ecx, dword ptr [rax + 0x50]
    001035b1  add     edx, r9d
    001035b4  mov     r11d, r10d
    001035b7  mov     r9d, r10d
    001035ba  rol     r11d, 0xa
    001035be  rol     r9d, 0x2
    001035c2  add     edx, edi
    001035c4  add     r9d, r11d
    001035c7  mov     r11d, r10d
    001035ca  add     edx, esi
    001035cc  add     r9d, r10d
    001035cf  ror     r11d, 0xe
    001035d3  add     r9d, r11d
    001035d6  ror     r10d, 0x8
    001035da  add     r9d, r10d
    001035dd  lea     r10d, [rbx + -0x944b4a0]
    001035e4  mov     ebx, dword ptr [rax + 0x54]
    001035e7  add     r9d, esi
    001035ea  and     r8d, edi
    001035ed  mov     r11d, r10d
    001035f0  and     edi, esi
    001035f2  add     r9d, r8d
    001035f5  mov     r8d, r10d
    001035f8  rol     r11d, 0xa
    001035fc  and     esi, edx
    001035fe  rol     r8d, 0x2
    00103602  add     r9d, edx
    00103605  add     r8d, r11d
    00103608  mov     r11d, r10d
    0010360b  add     r8d, r10d
    0010360e  ror     r11d, 0xe
    00103612  add     r8d, r11d
    00103615  ror     r10d, 0x8
    00103619  add     r8d, r10d
    0010361c  lea     r10d, [rcx + 0x289b7ec6]
    00103623  mov     ecx, dword ptr [rax + 0x58]
    00103626  add     r8d, edx
    00103629  mov     r11d, r10d
    0010362c  add     r8d, edi
    0010362f  mov     edi, r10d
    00103632  rol     r11d, 0xa
    00103636  rol     edi, 0x2
    00103639  add     r8d, r9d
    0010363c  add     edi, r11d
    0010363f  mov     r11d, r10d
    00103642  add     edi, r10d
    00103645  ror     r11d, 0xe
    00103649  add     edi, r11d
    0010364c  ror     r10d, 0x8
    00103650  add     edi, r10d
    00103653  lea     r10d, [rbx + -0x2b10cf7b]
    0010365a  mov     ebx, dword ptr [rax + 0x5c]
    0010365d  add     edi, esi
    0010365f  mov     r11d, r10d
    00103662  mov     esi, r10d
    00103665  rol     r11d, 0xa
    00103669  rol     esi, 0x2
    0010366c  add     edi, r9d
    0010366f  add     esi, r11d
    00103672  mov     r11d, r10d
    00103675  add     edi, r8d
    00103678  add     esi, r10d
    0010367b  ror     r11d, 0xe
    0010367f  and     edx, r9d
    00103682  and     r9d, r8d
    00103685  add     esi, r11d
    00103688  ror     r10d, 0x8
    0010368c  add     esi, r10d
    0010368f  lea     r10d, [rcx + -0x262b2fc7]
    00103696  mov     ecx, dword ptr [rax + 0x60]
    00103699  add     esi, r8d
    0010369c  mov     r11d, r10d
    0010369f  and     r8d, edi
    001036a2  add     esi, edx
    001036a4  mov     edx, r10d
    001036a7  rol     r11d, 0xa
    001036ab  rol     edx, 0x2
    001036ae  add     esi, edi
    001036b0  add     edx, r11d
    001036b3  mov     r11d, r10d
    001036b6  add     edx, r10d
    001036b9  ror     r11d, 0xe
    001036bd  add     edx, r11d
    001036c0  ror     r10d, 0x8
    001036c4  add     edx, r10d
    001036c7  lea     r10d, [rbx + 0x1fa27cf8]
    001036ce  mov     ebx, dword ptr [rax + 0x64]
    001036d1  add     edx, edi
    001036d3  mov     r11d, r10d
    001036d6  add     edx, r9d
    001036d9  mov     r9d, r10d
    001036dc  rol     r11d, 0xa
    001036e0  rol     r9d, 0x2
    001036e4  add     edx, esi
    001036e6  add     r9d, r11d
    001036e9  mov     r11d, r10d
    001036ec  add     r9d, r10d
    001036ef  ror     r11d, 0xe
    001036f3  add     r9d, r11d
    001036f6  ror     r10d, 0x8
    001036fa  add     r9d, r10d
    001036fd  lea     r10d, [rcx + -0xbd6ddbc]
    00103704  mov     ecx, dword ptr [rax + 0x68]
    00103707  add     r9d, r8d
    0010370a  mov     r11d, r10d
    0010370d  mov     r8d, r10d
    00103710  add     r9d, esi
    00103713  add     r9d, edx
    00103716  rol     r8d, 0x2
    0010371a  and     edi, esi
    0010371c  and     esi, edx
    0010371e  rol     r11d, 0xa
    00103722  add     r8d, r11d
    00103725  mov     r11d, r10d
    00103728  add     r8d, r10d
    0010372b  ror     r11d, 0xe
    0010372f  add     r8d, r11d
    00103732  ror     r10d, 0x8
    00103736  add     r8d, r10d
    00103739  lea     r10d, [rbx + -0x546bdc59]
    00103740  mov     ebx, dword ptr [rax + 0x6c]
    00103743  add     r8d, edx
    00103746  mov     r11d, r10d
    00103749  add     r8d, edi
    0010374c  mov     edi, r10d
    0010374f  rol     r11d, 0xa
    00103753  rol     edi, 0x2
    00103756  add     r8d, r9d
    00103759  add     edi, r11d
    0010375c  mov     r11d, r10d
    0010375f  add     edi, r10d
    00103762  ror     r11d, 0xe
    00103766  add     edi, r11d
    00103769  ror     r10d, 0x8
    0010376d  add     edi, r10d
    00103770  lea     r10d, [rcx + 0x655b59c3]
    00103777  mov     ecx, dword ptr [rax + 0x70]
    0010377a  add     edi, r9d
    0010377d  mov     r11d, r10d
    00103780  add     edi, esi
    00103782  mov     esi, r10d
    00103785  rol     r11d, 0xa
    00103789  rol     esi, 0x2
    0010378c  add     edi, r8d
    0010378f  add     esi, r11d
    00103792  mov     r11d, r10d
    00103795  add     esi, r10d
    00103798  ror     r11d, 0xe
    0010379c  add     esi, r11d
    0010379f  ror     r10d, 0x8
    001037a3  add     esi, r10d
    001037a6  and     edx, r9d
    001037a9  lea     r10d, [rbx + -0x100b83]
    001037b0  and     r9d, r8d
    001037b3  add     esi, edx
    001037b5  mov     r11d, r10d
    001037b8  mov     edx, r10d
    001037bb  mov     ebx, dword ptr [rax + 0x74]
    001037be  rol     r11d, 0xa
    001037c2  rol     edx, 0x2
    001037c5  add     esi, r8d
    001037c8  and     r8d, edi
    001037cb  add     edx, r11d
    001037ce  mov     r11d, r10d
    001037d1  add     esi, edi
    001037d3  add     edx, r10d
    001037d6  ror     r11d, 0xe
    001037da  add     edx, r11d
    001037dd  ror     r10d, 0x8
    001037e1  add     edx, r10d
    001037e4  add     edx, edi
    001037e6  add     edx, r9d
    001037e9  lea     r9d, [rcx + 0x6fa87e4f]
    001037f0  mov     ecx, dword ptr [rax + 0x78]
    001037f3  mov     eax, dword ptr [rax + 0x7c]
    001037f6  mov     r11d, r9d
    001037f9  mov     r10d, r9d
    001037fc  add     edx, esi
    001037fe  rol     r10d, 0xa
    00103802  rol     r11d, 0x2
    00103806  add     r11d, r10d
    00103809  mov     r10d, r9d
    0010380c  add     r11d, r9d
    0010380f  ror     r10d, 0xe
    00103813  add     r11d, r10d
    00103816  ror     r9d, 0x8
    0010381a  add     r11d, r9d
    0010381d  add     r11d, esi
    00103820  add     r11d, r8d
    00103823  lea     r8d, [rbx + -0x5cfebcec]
    0010382a  mov     ebx, r8d
    0010382d  mov     r9d, r8d
    00103830  add     r11d, edx
    00103833  rol     r9d, 0xa
    00103837  rol     ebx, 0x2
    0010383a  mov     r10d, r11d
    0010383d  add     ebx, r9d
    00103840  mov     r9d, r8d
    00103843  add     ebx, r8d
    00103846  ror     r9d, 0xe
    0010384a  and     edi, esi
    0010384c  add     eax, 0x2ad7d2bb
    00103851  add     ebx, r9d
    00103854  ror     r8d, 0x8
    00103858  and     esi, edx
    0010385a  mov     ebp, eax
    0010385c  add     ebx, r8d
    0010385f  rol     ebp, 0x2
    00103862  mov     r9d, r11d
    00103865  add     ebx, edi
    00103867  lea     edi, [rcx + -0x8ac817e]
    0010386d  mov     r14d, edi
    00103870  mov     r8d, edi
    00103873  add     ebx, edx
    00103875  and     edx, r11d
    00103878  rol     r8d, 0xa
    0010387c  rol     r14d, 0x2
    00103880  add     ebx, r11d
    00103883  add     r14d, r8d
    00103886  mov     r8d, edi
    00103889  add     r14d, edi
    0010388c  ror     r8d, 0xe
    00103890  add     r14d, r8d
    00103893  ror     edi, 0x8
    00103896  mov     r8d, ebx
    00103899  add     r14d, edi
    0010389c  mov     edi, ebx
    0010389e  add     r14d, r11d
    001038a1  add     r14d, esi
    001038a4  mov     esi, eax
    001038a6  rol     esi, 0xa
    001038a9  add     r14d, ebx
    001038ac  add     ebp, esi
    001038ae  mov     esi, eax
    001038b0  mov     ecx, r14d
    001038b3  mov     r13d, r14d
    001038b6  add     ebp, eax
    001038b8  ror     esi, 0xe
    001038bb  movzx   ecx, ch
    001038be  mov     r12d, r14d
    001038c1  add     ebp, esi
    001038c3  ror     eax, 0x8
    001038c6  add     ebp, eax
    001038c8  add     ebp, ebx
    001038ca  add     ebp, edx
    001038cc  movzx   edx, r14b
    001038d0  add     ebp, r14d
    001038d3  shl     rdx, 0x8
    001038d7  or      rdx, rcx
    001038da  shr     r13d, 0x10
    001038de  mov     ecx, ebp
    001038e0  mov     esi, ebp
    001038e2  shl     rdx, 0x8
    001038e6  movzx   r13d, r13b
    001038ea  shr     r12d, 0x18
    001038ee  mov     eax, ebp
    001038f0  shr     eax, 0x10
    001038f3  or      rdx, r13
    001038f6  movzx   r12d, r12b
    001038fa  shr     r10d, 0x10
    001038fe  shl     rdx, 0x8
    00103902  movzx   eax, al
    00103905  movzx   r10d, r10b
    00103909  shr     r9d, 0x18
    0010390d  shr     r8d, 0x10
    00103911  or      rdx, r12
    00103914  movzx   r12d, bpl
    00103918  movzx   ebp, ch
    0010391b  shl     rdx, 0x8
    0010391f  mov     ecx, r11d
    00103922  movzx   r9d, r9b
    00103926  shr     esi, 0x18
    00103929  or      rdx, r12
    0010392c  movzx   ecx, ch
    0010392f  shr     edi, 0x18
    00103932  movzx   r8d, r8b
    00103936  shl     rdx, 0x8
    0010393a  movzx   esi, sil
    0010393e  movzx   edi, dil
    00103942  or      rdx, rbp
    00103945  shl     rdx, 0x8
    00103949  or      rdx, rax
    0010394c  movzx   eax, r11b
    00103950  shl     rax, 0x8
    00103954  shl     rdx, 0x8
    00103958  or      rax, rcx
    0010395b  shl     rax, 0x8
    0010395f  or      rax, r10
    00103962  shl     rax, 0x8
    00103966  or      rax, r9
    00103969  movzx   r9d, bl
    0010396d  movzx   ebx, bh
    00103970  shl     rax, 0x8
    00103974  or      rax, r9
    00103977  shl     rax, 0x8
    0010397b  or      rax, rbx
    0010397e  shl     rax, 0x8
    00103982  or      rdx, rsi
    00103985  or      rax, r8
    00103988  mov     qword ptr [rsp + -0x18], rdx
    0010398d  shl     rax, 0x8
    00103991  or      rax, rdi
    00103994  mov     qword ptr [rsp + -0x10], rax
    00103999  movdqa  xmm0, xmmword ptr [rsp + -0x18]
    0010399f  movups  xmmword ptr [r15], xmm0
    001039a3  pop     rbx
    001039a4  pop     rbp
    001039a5  pop     r12
    001039a7  pop     r13
    001039a9  pop     r14
    001039ab  pop     r15
    001039ad  ret     

sms4_encrypt_block:
    001039b0  endbr64 
    001039b4  push    r15
    001039b6  mov     rcx, rdi
    001039b9  lea     rax, [0x107020]
    001039c0  mov     r15, rdx
    001039c3  push    r14
    001039c5  push    r13
    001039c7  push    r12
    001039c9  push    rbp
    001039ca  push    rbx
    001039cb  mov     r10d, dword ptr [rsi + 0x8]
    001039cf  mov     edi, dword ptr [rsi + 0x4]
    001039d2  mov     r11d, dword ptr [rsi + 0xc]
    001039d6  bswap   r10d
    001039d9  mov     ebx, r10d
    001039dc  mov     ebp, dword ptr [rsi]
    001039de  bswap   edi
    001039e0  xor     ebx, edi
    001039e2  xor     ebx, dword ptr [rcx]
    001039e4  bswap   r11d
    001039e7  xor     ebx, r11d
    001039ea  bswap   ebp
    001039ec  mov     esi, ebx
    001039ee  movzx   r8d, bl
    001039f2  shr     esi, 0x18
    001039f5  movzx   r8d, byte ptr [rax + r8*0x1]
    001039fa  movzx   esi, byte ptr [rax + rsi*0x1]
    001039fe  shl     esi, 0x18
    00103a01  xor     esi, r8d
    00103a04  mov     r8d, ebx
    00103a07  movzx   ebx, bh
    00103a0a  shr     r8d, 0x10
    00103a0e  movzx   r8d, r8b
    00103a12  movzx   r8d, byte ptr [rax + r8*0x1]
    00103a17  shl     r8d, 0x10
    00103a1b  xor     esi, r8d
    00103a1e  movzx   r8d, byte ptr [rax + rbx*0x1]
    00103a23  shl     r8d, 0x8
    00103a27  xor     esi, r8d
    00103a2a  mov     r8d, esi
    00103a2d  xor     ebp, esi
    00103a2f  mov     ebx, esi
    00103a31  mov     r9d, esi
    00103a34  rol     r8d, 0x2
    00103a38  rol     ebx, 0xa
    00103a3b  ror     esi, 0xe
    00103a3e  xor     r8d, ebp
    00103a41  ror     r9d, 0x8
    00103a45  xor     r8d, ebx
    00103a48  mov     ebx, r11d
    00103a4b  xor     esi, r8d
    00103a4e  xor     ebx, r10d
    00103a51  xor     ebx, dword ptr [rcx + 0x4]
    00103a54  xor     r9d, esi
    00103a57  xor     ebx, r9d
    00103a5a  mov     esi, ebx
    00103a5c  movzx   r8d, bl
    00103a60  shr     esi, 0x18
    00103a63  movzx   r8d, byte ptr [rax + r8*0x1]
    00103a68  movzx   esi, byte ptr [rax + rsi*0x1]
    00103a6c  shl     esi, 0x18
    00103a6f  xor     esi, r8d
    00103a72  mov     r8d, ebx
    00103a75  movzx   ebx, bh
    00103a78  shr     r8d, 0x10
    00103a7c  movzx   r8d, r8b
    00103a80  movzx   r8d, byte ptr [rax + r8*0x1]
    00103a85  shl     r8d, 0x10
    00103a89  xor     esi, r8d
    00103a8c  movzx   r8d, byte ptr [rax + rbx*0x1]
    00103a91  shl     r8d, 0x8
    00103a95  xor     esi, r8d
    00103a98  mov     r8d, esi
    00103a9b  mov     ebx, esi
    00103a9d  ror     r8d, 0x8
    00103aa1  rol     ebx, 0x2
    00103aa4  xor     edi, esi
    00103aa6  xor     edi, ebx
    00103aa8  mov     ebx, esi
    00103aaa  ror     esi, 0xe
    00103aad  rol     ebx, 0xa
    00103ab0  xor     edi, ebx
    00103ab2  mov     ebx, dword ptr [rcx + 0x8]
    00103ab5  xor     edi, esi
    00103ab7  xor     ebx, r11d
    00103aba  xor     r8d, edi
    00103abd  xor     ebx, r9d
    00103ac0  xor     ebx, r8d
    00103ac3  mov     esi, ebx
    00103ac5  movzx   edi, bl
    00103ac8  shr     esi, 0x18
    00103acb  movzx   edi, byte ptr [rax + rdi*0x1]
    00103acf  movzx   esi, byte ptr [rax + rsi*0x1]
    00103ad3  shl     esi, 0x18
    00103ad6  xor     esi, edi
    00103ad8  mov     edi, ebx
    00103ada  movzx   ebx, bh
    00103add  shr     edi, 0x10
    00103ae0  movzx   edi, dil
    00103ae4  movzx   edi, byte ptr [rax + rdi*0x1]
    00103ae8  shl     edi, 0x10
    00103aeb  xor     esi, edi
    00103aed  movzx   edi, byte ptr [rax + rbx*0x1]
    00103af1  shl     edi, 0x8
    00103af4  xor     esi, edi
    00103af6  mov     ebx, esi
    00103af8  xor     r10d, esi
    00103afb  mov     edi, esi
    00103afd  rol     ebx, 0x2
    00103b00  ror     edi, 0x8
    00103b03  xor     r10d, ebx
    00103b06  mov     ebx, esi
    00103b08  ror     esi, 0xe
    00103b0b  rol     ebx, 0xa
    00103b0e  xor     r10d, ebx
    00103b11  mov     ebx, dword ptr [rcx + 0xc]
    00103b14  xor     r10d, esi
    00103b17  xor     ebx, r9d
    00103b1a  xor     edi, r10d
    00103b1d  xor     ebx, r8d
    00103b20  xor     ebx, edi
    00103b22  mov     esi, ebx
    00103b24  movzx   r10d, bl
    00103b28  shr     esi, 0x18
    00103b2b  movzx   esi, byte ptr [rax + rsi*0x1]
    00103b2f  movzx   r10d, byte ptr [rax + r10*0x1]
    00103b34  shl     esi, 0x18
    00103b37  xor     esi, r10d
    00103b3a  mov     r10d, ebx
    00103b3d  movzx   ebx, bh
    00103b40  shr     r10d, 0x10
    00103b44  movzx   r10d, r10b
    00103b48  movzx   r10d, byte ptr [rax + r10*0x1]
    00103b4d  shl     r10d, 0x10
    00103b51  xor     esi, r10d
    00103b54  movzx   r10d, byte ptr [rax + rbx*0x1]
    00103b59  shl     r10d, 0x8
    00103b5d  xor     esi, r10d
    00103b60  mov     ebx, esi
    00103b62  xor     r11d, esi
    00103b65  mov     r10d, esi
    00103b68  rol     ebx, 0x2
    00103b6b  ror     r10d, 0x8
    00103b6f  xor     r11d, ebx
    00103b72  mov     ebx, esi
    00103b74  ror     esi, 0xe
    00103b77  rol     ebx, 0xa
    00103b7a  xor     r11d, ebx
    00103b7d  mov     ebx, dword ptr [rcx + 0x10]
    00103b80  xor     r11d, esi
    00103b83  xor     ebx, r8d
    00103b86  xor     r10d, r11d
    00103b89  xor     ebx, edi
    00103b8b  xor     ebx, r10d
    00103b8e  mov     esi, ebx
    00103b90  movzx   r11d, bl
    00103b94  shr     esi, 0x18
    00103b97  movzx   r11d, byte ptr [rax + r11*0x1]
    00103b9c  movzx   esi, byte ptr [rax + rsi*0x1]
    00103ba0  shl     esi, 0x18
    00103ba3  xor     esi, r11d
    00103ba6  mov     r11d, ebx
    00103ba9  movzx   ebx, bh
    00103bac  shr     r11d, 0x10
    00103bb0  movzx   r11d, r11b
    00103bb4  movzx   r11d, byte ptr [rax + r11*0x1]
    00103bb9  shl     r11d, 0x10
    00103bbd  xor     esi, r11d
    00103bc0  movzx   r11d, byte ptr [rax + rbx*0x1]
    00103bc5  shl     r11d, 0x8
    00103bc9  xor     esi, r11d
    00103bcc  mov     ebx, esi
    00103bce  xor     r9d, esi
    00103bd1  mov     r11d, esi
    00103bd4  rol     ebx, 0x2
    00103bd7  ror     r11d, 0x8
    00103bdb  xor     r9d, ebx
    00103bde  mov     ebx, esi
    00103be0  rol     ebx, 0xa
    00103be3  xor     r9d, ebx
    00103be6  mov     ebx, dword ptr [rcx + 0x14]
    00103be9  ror     esi, 0xe
    00103bec  xor     r9d, esi
    00103bef  xor     ebx, edi
    00103bf1  xor     r11d, r9d
    00103bf4  xor     ebx, r10d
    00103bf7  xor     ebx, r11d
    00103bfa  mov     esi, ebx
    00103bfc  movzx   r9d, bl
    00103c00  shr     esi, 0x18
    00103c03  movzx   r9d, byte ptr [rax + r9*0x1]
    00103c08  movzx   esi, byte ptr [rax + rsi*0x1]
    00103c0c  shl     esi, 0x18
    00103c0f  xor     esi, r9d
    00103c12  mov     r9d, ebx
    00103c15  movzx   ebx, bh
    00103c18  shr     r9d, 0x10
    00103c1c  movzx   r9d, r9b
    00103c20  movzx   r9d, byte ptr [rax + r9*0x1]
    00103c25  shl     r9d, 0x10
    00103c29  xor     esi, r9d
    00103c2c  movzx   r9d, byte ptr [rax + rbx*0x1]
    00103c31  shl     r9d, 0x8
    00103c35  xor     esi, r9d
    00103c38  mov     ebx, esi
    00103c3a  xor     r8d, esi
    00103c3d  mov     r9d, esi
    00103c40  rol     ebx, 0x2
    00103c43  ror     r9d, 0x8
    00103c47  xor     r8d, ebx
    00103c4a  mov     ebx, esi
    00103c4c  ror     esi, 0xe
    00103c4f  rol     ebx, 0xa
    00103c52  xor     r8d, ebx
    00103c55  mov     ebx, dword ptr [rcx + 0x18]
    00103c58  xor     r8d, esi
    00103c5b  xor     ebx, r10d
    00103c5e  xor     r9d, r8d
    00103c61  xor     ebx, r11d
    00103c64  xor     ebx, r9d
    00103c67  mov     esi, ebx
    00103c69  movzx   r8d, bl
    00103c6d  shr     esi, 0x18
    00103c70  movzx   r8d, byte ptr [rax + r8*0x1]
    00103c75  movzx   esi, byte ptr [rax + rsi*0x1]
    00103c79  shl     esi, 0x18
    00103c7c  xor     esi, r8d
    00103c7f  mov     r8d, ebx
    00103c82  movzx   ebx, bh
    00103c85  shr     r8d, 0x10
    00103c89  movzx   r8d, r8b
    00103c8d  movzx   r8d, byte ptr [rax + r8*0x1]
    00103c92  shl     r8d, 0x10
    00103c96  xor     esi, r8d
    00103c99  movzx   r8d, byte ptr [rax + rbx*0x1]
    00103c9e  shl     r8d, 0x8
    00103ca2  xor     esi, r8d
    00103ca5  mov     ebx, esi
    00103ca7  xor     edi, esi
    00103ca9  mov     r8d, esi
    00103cac  rol     ebx, 0x2
    00103caf  ror     r8d, 0x8
    00103cb3  xor     edi, ebx
    00103cb5  mov     ebx, esi
    00103cb7  ror     esi, 0xe
    00103cba  rol     ebx, 0xa
    00103cbd  xor     edi, ebx
    00103cbf  mov     ebx, dword ptr [rcx + 0x1c]
    00103cc2  xor     edi, esi
    00103cc4  xor     ebx, r11d
    00103cc7  xor     r8d, edi
    00103cca  xor     ebx, r9d
    00103ccd  xor     ebx, r8d
    00103cd0  mov     esi, ebx
    00103cd2  movzx   edi, bl
    00103cd5  shr     esi, 0x18
    00103cd8  movzx   edi, byte ptr [rax + rdi*0x1]
    00103cdc  movzx   esi, byte ptr [rax + rsi*0x1]
    00103ce0  shl     esi, 0x18
    00103ce3  xor     esi, edi
    00103ce5  mov     edi, ebx
    00103ce7  movzx   ebx, bh
    00103cea  shr     edi, 0x10
    00103ced  movzx   edi, dil
    00103cf1  movzx   edi, byte ptr [rax + rdi*0x1]
    00103cf5  shl     edi, 0x10
    00103cf8  xor     esi, edi
    00103cfa  movzx   edi, byte ptr [rax + rbx*0x1]
    00103cfe  shl     edi, 0x8
    00103d01  xor     esi, edi
    00103d03  mov     ebx, esi
    00103d05  xor     r10d, esi
    00103d08  mov     edi, esi
    00103d0a  rol     ebx, 0x2
    00103d0d  ror     edi, 0x8
    00103d10  xor     r10d, ebx
    00103d13  mov     ebx, esi
    00103d15  ror     esi, 0xe
    00103d18  rol     ebx, 0xa
    00103d1b  xor     r10d, ebx
    00103d1e  mov     ebx, dword ptr [rcx + 0x20]
    00103d21  xor     r10d, esi
    00103d24  xor     edi, r10d
    00103d27  xor     ebx, r9d
    00103d2a  xor     ebx, r8d
    00103d2d  xor     ebx, edi
    00103d2f  mov     esi, ebx
    00103d31  movzx   r10d, bl
    00103d35  shr     esi, 0x18
    00103d38  movzx   r10d, byte ptr [rax + r10*0x1]
    00103d3d  movzx   esi, byte ptr [rax + rsi*0x1]
    00103d41  shl     esi, 0x18
    00103d44  xor     esi, r10d
    00103d47  mov     r10d, ebx
    00103d4a  movzx   ebx, bh
    00103d4d  shr     r10d, 0x10
    00103d51  movzx   r10d, r10b
    00103d55  movzx   r10d, byte ptr [rax + r10*0x1]
    00103d5a  shl     r10d, 0x10
    00103d5e  xor     esi, r10d
    00103d61  movzx   r10d, byte ptr [rax + rbx*0x1]
    00103d66  shl     r10d, 0x8
    00103d6a  xor     esi, r10d
    00103d6d  mov     ebx, esi
    00103d6f  xor     r11d, esi
    00103d72  mov     r10d, esi
    00103d75  rol     ebx, 0x2
    00103d78  ror     r10d, 0x8
    00103d7c  xor     r11d, ebx
    00103d7f  mov     ebx, esi
    00103d81  ror     esi, 0xe
    00103d84  rol     ebx, 0xa
    00103d87  xor     r11d, ebx
    00103d8a  mov     ebx, dword ptr [rcx + 0x24]
    00103d8d  xor     r11d, esi
    00103d90  xor     ebx, r8d
    00103d93  xor     r10d, r11d
    00103d96  xor     ebx, edi
    00103d98  xor     ebx, r10d
    00103d9b  mov     esi, ebx
    00103d9d  movzx   r11d, bl
    00103da1  shr     esi, 0x18
    00103da4  movzx   r11d, byte ptr [rax + r11*0x1]
    00103da9  movzx   esi, byte ptr [rax + rsi*0x1]
    00103dad  shl     esi, 0x18
    00103db0  xor     esi, r11d
    00103db3  mov     r11d, ebx
    00103db6  movzx   ebx, bh
    00103db9  shr     r11d, 0x10
    00103dbd  movzx   r11d, r11b
    00103dc1  movzx   r11d, byte ptr [rax + r11*0x1]
    00103dc6  shl     r11d, 0x10
    00103dca  xor     esi, r11d
    00103dcd  movzx   r11d, byte ptr [rax + rbx*0x1]
    00103dd2  shl     r11d, 0x8
    00103dd6  xor     esi, r11d
    00103dd9  mov     r11d, esi
    00103ddc  mov     ebx, esi
    00103dde  ror     r11d, 0x8
    00103de2  rol     ebx, 0x2
    00103de5  xor     r9d, esi
    00103de8  xor     r9d, ebx
    00103deb  mov     ebx, esi
    00103ded  ror     esi, 0xe
    00103df0  rol     ebx, 0xa
    00103df3  xor     r9d, ebx
    00103df6  mov     ebx, dword ptr [rcx + 0x28]
    00103df9  xor     r9d, esi
    00103dfc  xor     ebx, edi
    00103dfe  xor     r11d, r9d
    00103e01  xor     ebx, r10d
    00103e04  xor     ebx, r11d
    00103e07  mov     esi, ebx
    00103e09  movzx   r9d, bl
    00103e0d  shr     esi, 0x18
    00103e10  movzx   r9d, byte ptr [rax + r9*0x1]
    00103e15  movzx   esi, byte ptr [rax + rsi*0x1]
    00103e19  shl     esi, 0x18
    00103e1c  xor     esi, r9d
    00103e1f  mov     r9d, ebx
    00103e22  movzx   ebx, bh
    00103e25  shr     r9d, 0x10
    00103e29  movzx   r9d, r9b
    00103e2d  movzx   r9d, byte ptr [rax + r9*0x1]
    00103e32  shl     r9d, 0x10
    00103e36  xor     esi, r9d
    00103e39  movzx   r9d, byte ptr [rax + rbx*0x1]
    00103e3e  shl     r9d, 0x8
    00103e42  xor     esi, r9d
    00103e45  mov     ebx, esi
    00103e47  xor     r8d, esi
    00103e4a  mov     r9d, esi
    00103e4d  rol     ebx, 0x2
    00103e50  ror     r9d, 0x8
    00103e54  xor     r8d, ebx
    00103e57  mov     ebx, esi
    00103e59  ror     esi, 0xe
    00103e5c  rol     ebx, 0xa
    00103e5f  xor     r8d, ebx
    00103e62  mov     ebx, dword ptr [rcx + 0x2c]
    00103e65  xor     r8d, esi
    00103e68  xor     ebx, r10d
    00103e6b  xor     r9d, r8d
    00103e6e  xor     ebx, r11d
    00103e71  xor     ebx, r9d
    00103e74  mov     esi, ebx
    00103e76  movzx   r8d, bl
    00103e7a  shr     esi, 0x18
    00103e7d  movzx   r8d, byte ptr [rax + r8*0x1]
    00103e82  movzx   esi, byte ptr [rax + rsi*0x1]
    00103e86  shl     esi, 0x18
    00103e89  xor     esi, r8d
    00103e8c  mov     r8d, ebx
    00103e8f  movzx   ebx, bh
    00103e92  shr     r8d, 0x10
    00103e96  movzx   r8d, r8b
    00103e9a  movzx   r8d, byte ptr [rax + r8*0x1]
    00103e9f  shl     r8d, 0x10
    00103ea3  xor     esi, r8d
    00103ea6  movzx   r8d, byte ptr [rax + rbx*0x1]
    00103eab  shl     r8d, 0x8
    00103eaf  xor     esi, r8d
    00103eb2  mov     ebx, esi
    00103eb4  xor     edi, esi
    00103eb6  mov     r8d, esi
    00103eb9  rol     ebx, 0x2
    00103ebc  ror     r8d, 0x8
    00103ec0  xor     edi, ebx
    00103ec2  mov     ebx, esi
    00103ec4  ror     esi, 0xe
    00103ec7  rol     ebx, 0xa
    00103eca  xor     edi, ebx
    00103ecc  mov     ebx, dword ptr [rcx + 0x30]
    00103ecf  xor     edi, esi
    00103ed1  xor     ebx, r11d
    00103ed4  xor     r8d, edi
    00103ed7  xor     ebx, r9d
    00103eda  xor     ebx, r8d
    00103edd  mov     esi, ebx
    00103edf  movzx   edi, bl
    00103ee2  shr     esi, 0x18
    00103ee5  movzx   edi, byte ptr [rax + rdi*0x1]
    00103ee9  movzx   esi, byte ptr [rax + rsi*0x1]
    00103eed  shl     esi, 0x18
    00103ef0  xor     esi, edi
    00103ef2  mov     edi, ebx
    00103ef4  movzx   ebx, bh
    00103ef7  shr     edi, 0x10
    00103efa  movzx   edi, dil
    00103efe  movzx   edi, byte ptr [rax + rdi*0x1]
    00103f02  shl     edi, 0x10
    00103f05  xor     esi, edi
    00103f07  movzx   edi, byte ptr [rax + rbx*0x1]
    00103f0b  shl     edi, 0x8
    00103f0e  xor     esi, edi
    00103f10  mov     ebx, esi
    00103f12  xor     r10d, esi
    00103f15  mov     edi, esi
    00103f17  rol     ebx, 0x2
    00103f1a  ror     edi, 0x8
    00103f1d  xor     r10d, ebx
    00103f20  mov     ebx, esi
    00103f22  rol     ebx, 0xa
    00103f25  xor     r10d, ebx
    00103f28  mov     ebx, dword ptr [rcx + 0x34]
    00103f2b  ror     esi, 0xe
    00103f2e  xor     r10d, esi
    00103f31  xor     ebx, r9d
    00103f34  xor     edi, r10d
    00103f37  xor     ebx, r8d
    00103f3a  xor     ebx, edi
    00103f3c  mov     esi, ebx
    00103f3e  movzx   r10d, bl
    00103f42  shr     esi, 0x18
    00103f45  movzx   r10d, byte ptr [rax + r10*0x1]
    00103f4a  movzx   esi, byte ptr [rax + rsi*0x1]
    00103f4e  shl     esi, 0x18
    00103f51  xor     esi, r10d
    00103f54  mov     r10d, ebx
    00103f57  movzx   ebx, bh
    00103f5a  shr     r10d, 0x10
    00103f5e  movzx   r10d, r10b
    00103f62  movzx   r10d, byte ptr [rax + r10*0x1]
    00103f67  shl     r10d, 0x10
    00103f6b  xor     esi, r10d
    00103f6e  movzx   r10d, byte ptr [rax + rbx*0x1]
    00103f73  shl     r10d, 0x8
    00103f77  xor     esi, r10d
    00103f7a  mov     ebx, esi
    00103f7c  xor     r11d, esi
    00103f7f  mov     r10d, esi
    00103f82  rol     ebx, 0x2
    00103f85  ror     r10d, 0x8
    00103f89  xor     r11d, ebx
    00103f8c  mov     ebx, esi
    00103f8e  ror     esi, 0xe
    00103f91  rol     ebx, 0xa
    00103f94  xor     r11d, ebx
    00103f97  mov     ebx, dword ptr [rcx + 0x38]
    00103f9a  xor     r11d, esi
    00103f9d  xor     ebx, r8d
    00103fa0  xor     r10d, r11d
    00103fa3  xor     ebx, edi
    00103fa5  xor     ebx, r10d
    00103fa8  mov     esi, ebx
    00103faa  movzx   r11d, bl
    00103fae  shr     esi, 0x18
    00103fb1  movzx   r11d, byte ptr [rax + r11*0x1]
    00103fb6  movzx   esi, byte ptr [rax + rsi*0x1]
    00103fba  shl     esi, 0x18
    00103fbd  xor     esi, r11d
    00103fc0  mov     r11d, ebx
    00103fc3  movzx   ebx, bh
    00103fc6  shr     r11d, 0x10
    00103fca  movzx   r11d, r11b
    00103fce  movzx   r11d, byte ptr [rax + r11*0x1]
    00103fd3  shl     r11d, 0x10
    00103fd7  xor     esi, r11d
    00103fda  movzx   r11d, byte ptr [rax + rbx*0x1]
    00103fdf  shl     r11d, 0x8
    00103fe3  xor     esi, r11d
    00103fe6  mov     ebx, esi
    00103fe8  xor     r9d, esi
    00103feb  mov     r11d, esi
    00103fee  rol     ebx, 0x2
    00103ff1  ror     r11d, 0x8
    00103ff5  xor     r9d, ebx
    00103ff8  mov     ebx, esi
    00103ffa  ror     esi, 0xe
    00103ffd  rol     ebx, 0xa
    00104000  xor     r9d, ebx
    00104003  mov     ebx, dword ptr [rcx + 0x3c]
    00104006  xor     r9d, esi
    00104009  xor     ebx, edi
    0010400b  xor     r11d, r9d
    0010400e  xor     ebx, r10d
    00104011  xor     ebx, r11d
    00104014  mov     esi, ebx
    00104016  movzx   r9d, bl
    0010401a  shr     esi, 0x18
    0010401d  movzx   r9d, byte ptr [rax + r9*0x1]
    00104022  movzx   esi, byte ptr [rax + rsi*0x1]
    00104026  shl     esi, 0x18
    00104029  xor     esi, r9d
    0010402c  mov     r9d, ebx
    0010402f  movzx   ebx, bh
    00104032  shr     r9d, 0x10
    00104036  movzx   r9d, r9b
    0010403a  movzx   r9d, byte ptr [rax + r9*0x1]
    0010403f  shl     r9d, 0x10
    00104043  xor     esi, r9d
    00104046  movzx   r9d, byte ptr [rax + rbx*0x1]
    0010404b  shl     r9d, 0x8
    0010404f  xor     esi, r9d
    00104052  mov     ebx, esi
    00104054  xor     r8d, esi
    00104057  mov     r9d, esi
    0010405a  rol     ebx, 0x2
    0010405d  ror     r9d, 0x8
    00104061  xor     r8d, ebx
    00104064  mov     ebx, esi
    00104066  ror     esi, 0xe
    00104069  rol     ebx, 0xa
    0010406c  xor     r8d, ebx
    0010406f  mov     ebx, dword ptr [rcx + 0x40]
    00104072  xor     r8d, esi
    00104075  xor     r9d, r8d
    00104078  xor     ebx, r10d
    0010407b  xor     ebx, r11d
    0010407e  xor     ebx, r9d
    00104081  mov     esi, ebx
    00104083  movzx   r8d, bl
    00104087  shr     esi, 0x18
    0010408a  movzx   r8d, byte ptr [rax + r8*0x1]
    0010408f  movzx   esi, byte ptr [rax + rsi*0x1]
    00104093  shl     esi, 0x18
    00104096  xor     esi, r8d
    00104099  mov     r8d, ebx
    0010409c  movzx   ebx, bh
    0010409f  shr     r8d, 0x10
    001040a3  movzx   r8d, r8b
    001040a7  movzx   r8d, byte ptr [rax + r8*0x1]
    001040ac  shl     r8d, 0x10
    001040b0  xor     esi, r8d
    001040b3  movzx   r8d, byte ptr [rax + rbx*0x1]
    001040b8  shl     r8d, 0x8
    001040bc  xor     esi, r8d
    001040bf  mov     ebx, esi
    001040c1  xor     edi, esi
    001040c3  mov     r8d, esi
    001040c6  rol     ebx, 0x2
    001040c9  ror     r8d, 0x8
    001040cd  xor     edi, ebx
    001040cf  mov     ebx, esi
    001040d1  ror     esi, 0xe
    001040d4  rol     ebx, 0xa
    001040d7  xor     edi, ebx
    001040d9  mov     ebx, dword ptr [rcx + 0x44]
    001040dc  xor     edi, esi
    001040de  xor     ebx, r11d
    001040e1  xor     r8d, edi
    001040e4  xor     ebx, r9d
    001040e7  xor     ebx, r8d
    001040ea  mov     esi, ebx
    001040ec  movzx   edi, bl
    001040ef  shr     esi, 0x18
    001040f2  movzx   edi, byte ptr [rax + rdi*0x1]
    001040f6  movzx   esi, byte ptr [rax + rsi*0x1]
    001040fa  shl     esi, 0x18
    001040fd  xor     esi, edi
    001040ff  mov     edi, ebx
    00104101  movzx   ebx, bh
    00104104  shr     edi, 0x10
    00104107  movzx   edi, dil
    0010410b  movzx   edi, byte ptr [rax + rdi*0x1]
    0010410f  shl     edi, 0x10
    00104112  xor     esi, edi
    00104114  movzx   edi, byte ptr [rax + rbx*0x1]
    00104118  shl     edi, 0x8
    0010411b  xor     esi, edi
    0010411d  mov     edi, esi
    0010411f  mov     ebx, esi
    00104121  ror     edi, 0x8
    00104124  rol     ebx, 0x2
    00104127  xor     r10d, esi
    0010412a  xor     r10d, ebx
    0010412d  mov     ebx, esi
    0010412f  ror     esi, 0xe
    00104132  rol     ebx, 0xa
    00104135  xor     r10d, ebx
    00104138  mov     ebx, dword ptr [rcx + 0x48]
    0010413b  xor     r10d, esi
    0010413e  xor     ebx, r9d
    00104141  xor     edi, r10d
    00104144  xor     ebx, r8d
    00104147  xor     ebx, edi
    00104149  mov     esi, ebx
    0010414b  movzx   r10d, bl
    0010414f  shr     esi, 0x18
    00104152  movzx   r10d, byte ptr [rax + r10*0x1]
    00104157  movzx   esi, byte ptr [rax + rsi*0x1]
    0010415b  shl     esi, 0x18
    0010415e  xor     esi, r10d
    00104161  mov     r10d, ebx
    00104164  movzx   ebx, bh
    00104167  shr     r10d, 0x10
    0010416b  movzx   r10d, r10b
    0010416f  movzx   r10d, byte ptr [rax + r10*0x1]
    00104174  shl     r10d, 0x10
    00104178  xor     esi, r10d
    0010417b  movzx   r10d, byte ptr [rax + rbx*0x1]
    00104180  shl     r10d, 0x8
    00104184  xor     esi, r10d
    00104187  mov     ebx, esi
    00104189  xor     r11d, esi
    0010418c  mov     r10d, esi
    0010418f  rol     ebx, 0x2
    00104192  ror     r10d, 0x8
    00104196  xor     r11d, ebx
    00104199  mov     ebx, esi
    0010419b  ror     esi, 0xe
    0010419e  rol     ebx, 0xa
    001041a1  xor     r11d, ebx
    001041a4  mov     ebx, dword ptr [rcx + 0x4c]
    001041a7  xor     r11d, esi
    001041aa  xor     ebx, r8d
    001041ad  xor     r10d, r11d
    001041b0  xor     ebx, edi
    001041b2  xor     ebx, r10d
    001041b5  mov     esi, ebx
    001041b7  movzx   r11d, bl
    001041bb  shr     esi, 0x18
    001041be  movzx   r11d, byte ptr [rax + r11*0x1]
    001041c3  movzx   esi, byte ptr [rax + rsi*0x1]
    001041c7  shl     esi, 0x18
    001041ca  xor     esi, r11d
    001041cd  mov     r11d, ebx
    001041d0  movzx   ebx, bh
    001041d3  shr     r11d, 0x10
    001041d7  movzx   r11d, r11b
    001041db  movzx   r11d, byte ptr [rax + r11*0x1]
    001041e0  shl     r11d, 0x10
    001041e4  xor     esi, r11d
    001041e7  movzx   r11d, byte ptr [rax + rbx*0x1]
    001041ec  shl     r11d, 0x8
    001041f0  xor     esi, r11d
    001041f3  mov     ebx, esi
    001041f5  xor     r9d, esi
    001041f8  mov     r11d, esi
    001041fb  rol     ebx, 0x2
    001041fe  ror     r11d, 0x8
    00104202  xor     r9d, ebx
    00104205  mov     ebx, esi
    00104207  ror     esi, 0xe
    0010420a  rol     ebx, 0xa
    0010420d  xor     r9d, ebx
    00104210  mov     ebx, dword ptr [rcx + 0x50]
    00104213  xor     r9d, esi
    00104216  xor     ebx, edi
    00104218  xor     r11d, r9d
    0010421b  xor     ebx, r10d
    0010421e  xor     ebx, r11d
    00104221  mov     esi, ebx
    00104223  movzx   r9d, bl
    00104227  shr     esi, 0x18
    0010422a  movzx   r9d, byte ptr [rax + r9*0x1]
    0010422f  movzx   esi, byte ptr [rax + rsi*0x1]
    00104233  shl     esi, 0x18
    00104236  xor     esi, r9d
    00104239  mov     r9d, ebx
    0010423c  movzx   ebx, bh
    0010423f  shr     r9d, 0x10
    00104243  movzx   r9d, r9b
    00104247  movzx   r9d, byte ptr [rax + r9*0x1]
    0010424c  shl     r9d, 0x10
    00104250  xor     esi, r9d
    00104253  movzx   r9d, byte ptr [rax + rbx*0x1]
    00104258  shl     r9d, 0x8
    0010425c  xor     esi, r9d
    0010425f  mov     ebx, esi
    00104261  xor     r8d, esi
    00104264  mov     r9d, esi
    00104267  rol     ebx, 0x2
    0010426a  ror     r9d, 0x8
    0010426e  xor     r8d, ebx
    00104271  mov     ebx, esi
    00104273  rol     ebx, 0xa
    00104276  xor     r8d, ebx
    00104279  mov     ebx, dword ptr [rcx + 0x54]
    0010427c  ror     esi, 0xe
    0010427f  xor     r8d, esi
    00104282  xor     ebx, r10d
    00104285  xor     r9d, r8d
    00104288  xor     ebx, r11d
    0010428b  xor     ebx, r9d
    0010428e  mov     esi, ebx
    00104290  movzx   r8d, bl
    00104294  shr     esi, 0x18
    00104297  movzx   r8d, byte ptr [rax + r8*0x1]
    0010429c  movzx   esi, byte ptr [rax + rsi*0x1]
    001042a0  shl     esi, 0x18
    001042a3  xor     esi, r8d
    001042a6  mov     r8d, ebx
    001042a9  movzx   ebx, bh
    001042ac  shr     r8d, 0x10
    001042b0  movzx   r8d, r8b
    001042b4  movzx   r8d, byte ptr [rax + r8*0x1]
    001042b9  shl     r8d, 0x10
    001042bd  xor     esi, r8d
    001042c0  movzx   r8d, byte ptr [rax + rbx*0x1]
    001042c5  shl     r8d, 0x8
    001042c9  xor     esi, r8d
    001042cc  mov     ebx, esi
    001042ce  xor     edi, esi
    001042d0  mov     r8d, esi
    001042d3  rol     ebx, 0x2
    001042d6  ror     r8d, 0x8
    001042da  xor     edi, ebx
    001042dc  mov     ebx, esi
    001042de  ror     esi, 0xe
    001042e1  rol     ebx, 0xa
    001042e4  xor     edi, ebx
    001042e6  mov     ebx, dword ptr [rcx + 0x58]
    001042e9  xor     edi, esi
    001042eb  xor     ebx, r11d
    001042ee  xor     r8d, edi
    001042f1  xor     ebx, r9d
    001042f4  xor     ebx, r8d
    001042f7  mov     esi, ebx
    001042f9  movzx   edi, bl
    001042fc  shr     esi, 0x18
    001042ff  movzx   esi, byte ptr [rax + rsi*0x1]
    00104303  movzx   edi, byte ptr [rax + rdi*0x1]
    00104307  shl     esi, 0x18
    0010430a  xor     esi, edi
    0010430c  mov     edi, ebx
    0010430e  movzx   ebx, bh
    00104311  shr     edi, 0x10
    00104314  movzx   edi, dil
    00104318  movzx   edi, byte ptr [rax + rdi*0x1]
    0010431c  shl     edi, 0x10
    0010431f  xor     esi, edi
    00104321  movzx   edi, byte ptr [rax + rbx*0x1]
    00104325  shl     edi, 0x8
    00104328  xor     esi, edi
    0010432a  mov     ebx, esi
    0010432c  xor     r10d, esi
    0010432f  mov     edi, esi
    00104331  rol     ebx, 0x2
    00104334  ror     edi, 0x8
    00104337  xor     r10d, ebx
    0010433a  mov     ebx, esi
    0010433c  ror     esi, 0xe
    0010433f  rol     ebx, 0xa
    00104342  xor     r10d, ebx
    00104345  mov     ebx, dword ptr [rcx + 0x5c]
    00104348  xor     r10d, esi
    0010434b  xor     ebx, r9d
    0010434e  xor     edi, r10d
    00104351  xor     ebx, r8d
    00104354  xor     ebx, edi
    00104356  mov     esi, ebx
    00104358  movzx   r10d, bl
    0010435c  shr     esi, 0x18
    0010435f  movzx   r10d, byte ptr [rax + r10*0x1]
    00104364  movzx   esi, byte ptr [rax + rsi*0x1]
    00104368  shl     esi, 0x18
    0010436b  xor     esi, r10d
    0010436e  mov     r10d, ebx
    00104371  movzx   ebx, bh
    00104374  shr     r10d, 0x10
    00104378  movzx   r10d, r10b
    0010437c  movzx   r10d, byte ptr [rax + r10*0x1]
    00104381  shl     r10d, 0x10
    00104385  xor     esi, r10d
    00104388  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010438d  shl     r10d, 0x8
    00104391  xor     esi, r10d
    00104394  mov     ebx, esi
    00104396  xor     r11d, esi
    00104399  mov     r10d, esi
    0010439c  rol     ebx, 0x2
    0010439f  ror     r10d, 0x8
    001043a3  xor     r11d, ebx
    001043a6  mov     ebx, esi
    001043a8  ror     esi, 0xe
    001043ab  rol     ebx, 0xa
    001043ae  xor     r11d, ebx
    001043b1  mov     ebx, dword ptr [rcx + 0x60]
    001043b4  xor     r11d, esi
    001043b7  xor     r10d, r11d
    001043ba  xor     ebx, r8d
    001043bd  xor     ebx, edi
    001043bf  xor     ebx, r10d
    001043c2  mov     esi, ebx
    001043c4  movzx   r11d, bl
    001043c8  shr     esi, 0x18
    001043cb  movzx   r11d, byte ptr [rax + r11*0x1]
    001043d0  movzx   esi, byte ptr [rax + rsi*0x1]
    001043d4  shl     esi, 0x18
    001043d7  xor     esi, r11d
    001043da  mov     r11d, ebx
    001043dd  movzx   ebx, bh
    001043e0  shr     r11d, 0x10
    001043e4  movzx   r11d, r11b
    001043e8  movzx   r11d, byte ptr [rax + r11*0x1]
    001043ed  shl     r11d, 0x10
    001043f1  xor     esi, r11d
    001043f4  movzx   r11d, byte ptr [rax + rbx*0x1]
    001043f9  shl     r11d, 0x8
    001043fd  xor     esi, r11d
    00104400  mov     ebx, esi
    00104402  xor     r9d, esi
    00104405  mov     r11d, esi
    00104408  rol     ebx, 0x2
    0010440b  ror     r11d, 0x8
    0010440f  xor     r9d, ebx
    00104412  mov     ebx, esi
    00104414  ror     esi, 0xe
    00104417  rol     ebx, 0xa
    0010441a  xor     r9d, ebx
    0010441d  mov     ebx, dword ptr [rcx + 0x64]
    00104420  xor     r9d, esi
    00104423  xor     ebx, edi
    00104425  xor     r11d, r9d
    00104428  xor     ebx, r10d
    0010442b  xor     ebx, r11d
    0010442e  mov     esi, ebx
    00104430  movzx   r9d, bl
    00104434  shr     esi, 0x18
    00104437  movzx   r9d, byte ptr [rax + r9*0x1]
    0010443c  movzx   esi, byte ptr [rax + rsi*0x1]
    00104440  shl     esi, 0x18
    00104443  xor     esi, r9d
    00104446  mov     r9d, ebx
    00104449  movzx   ebx, bh
    0010444c  shr     r9d, 0x10
    00104450  movzx   r9d, r9b
    00104454  movzx   r9d, byte ptr [rax + r9*0x1]
    00104459  shl     r9d, 0x10
    0010445d  xor     esi, r9d
    00104460  movzx   r9d, byte ptr [rax + rbx*0x1]
    00104465  shl     r9d, 0x8
    00104469  xor     esi, r9d
    0010446c  mov     r9d, esi
    0010446f  mov     ebx, esi
    00104471  ror     r9d, 0x8
    00104475  rol     ebx, 0x2
    00104478  xor     r8d, esi
    0010447b  xor     r8d, ebx
    0010447e  mov     ebx, esi
    00104480  ror     esi, 0xe
    00104483  rol     ebx, 0xa
    00104486  xor     r8d, ebx
    00104489  mov     ebx, dword ptr [rcx + 0x68]
    0010448c  xor     r8d, esi
    0010448f  xor     ebx, r10d
    00104492  xor     r9d, r8d
    00104495  xor     ebx, r11d
    00104498  xor     ebx, r9d
    0010449b  mov     esi, ebx
    0010449d  movzx   r8d, bl
    001044a1  shr     esi, 0x18
    001044a4  movzx   r8d, byte ptr [rax + r8*0x1]
    001044a9  movzx   esi, byte ptr [rax + rsi*0x1]
    001044ad  shl     esi, 0x18
    001044b0  xor     esi, r8d
    001044b3  mov     r8d, ebx
    001044b6  movzx   ebx, bh
    001044b9  shr     r8d, 0x10
    001044bd  movzx   r8d, r8b
    001044c1  movzx   r8d, byte ptr [rax + r8*0x1]
    001044c6  shl     r8d, 0x10
    001044ca  xor     esi, r8d
    001044cd  movzx   r8d, byte ptr [rax + rbx*0x1]
    001044d2  shl     r8d, 0x8
    001044d6  xor     esi, r8d
    001044d9  mov     ebx, esi
    001044db  xor     edi, esi
    001044dd  mov     r8d, esi
    001044e0  rol     ebx, 0x2
    001044e3  ror     r8d, 0x8
    001044e7  xor     edi, ebx
    001044e9  mov     ebx, esi
    001044eb  ror     esi, 0xe
    001044ee  rol     ebx, 0xa
    001044f1  xor     edi, ebx
    001044f3  mov     ebx, dword ptr [rcx + 0x6c]
    001044f6  xor     edi, esi
    001044f8  xor     ebx, r11d
    001044fb  xor     r8d, edi
    001044fe  xor     ebx, r9d
    00104501  xor     ebx, r8d
    00104504  mov     esi, ebx
    00104506  movzx   edi, bl
    00104509  shr     esi, 0x18
    0010450c  movzx   edi, byte ptr [rax + rdi*0x1]
    00104510  movzx   esi, byte ptr [rax + rsi*0x1]
    00104514  shl     esi, 0x18
    00104517  xor     esi, edi
    00104519  mov     edi, ebx
    0010451b  movzx   ebx, bh
    0010451e  shr     edi, 0x10
    00104521  movzx   edi, dil
    00104525  movzx   edi, byte ptr [rax + rdi*0x1]
    00104529  shl     edi, 0x10
    0010452c  xor     esi, edi
    0010452e  movzx   edi, byte ptr [rax + rbx*0x1]
    00104532  shl     edi, 0x8
    00104535  xor     esi, edi
    00104537  mov     ebx, esi
    00104539  xor     r10d, esi
    0010453c  mov     edi, esi
    0010453e  rol     ebx, 0x2
    00104541  ror     edi, 0x8
    00104544  xor     r10d, ebx
    00104547  mov     ebx, esi
    00104549  ror     esi, 0xe
    0010454c  rol     ebx, 0xa
    0010454f  xor     r10d, ebx
    00104552  mov     ebx, dword ptr [rcx + 0x70]
    00104555  xor     r10d, esi
    00104558  xor     ebx, r9d
    0010455b  xor     edi, r10d
    0010455e  xor     ebx, r8d
    00104561  xor     ebx, edi
    00104563  mov     esi, ebx
    00104565  movzx   r10d, bl
    00104569  shr     esi, 0x18
    0010456c  movzx   r10d, byte ptr [rax + r10*0x1]
    00104571  movzx   esi, byte ptr [rax + rsi*0x1]
    00104575  shl     esi, 0x18
    00104578  xor     esi, r10d
    0010457b  mov     r10d, ebx
    0010457e  movzx   ebx, bh
    00104581  shr     r10d, 0x10
    00104585  movzx   r10d, r10b
    00104589  movzx   r10d, byte ptr [rax + r10*0x1]
    0010458e  shl     r10d, 0x10
    00104592  xor     esi, r10d
    00104595  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010459a  shl     r10d, 0x8
    0010459e  xor     esi, r10d
    001045a1  mov     ebx, esi
    001045a3  xor     r11d, esi
    001045a6  mov     r10d, esi
    001045a9  rol     ebx, 0x2
    001045ac  ror     r10d, 0x8
    001045b0  xor     r11d, ebx
    001045b3  mov     ebx, esi
    001045b5  rol     ebx, 0xa
    001045b8  xor     r11d, ebx
    001045bb  mov     ebx, dword ptr [rcx + 0x74]
    001045be  ror     esi, 0xe
    001045c1  xor     r11d, esi
    001045c4  xor     ebx, r8d
    001045c7  xor     r10d, r11d
    001045ca  xor     ebx, edi
    001045cc  xor     ebx, r10d
    001045cf  mov     esi, ebx
    001045d1  movzx   r11d, bl
    001045d5  shr     esi, 0x18
    001045d8  movzx   r11d, byte ptr [rax + r11*0x1]
    001045dd  movzx   esi, byte ptr [rax + rsi*0x1]
    001045e1  shl     esi, 0x18
    001045e4  xor     esi, r11d
    001045e7  mov     r11d, ebx
    001045ea  movzx   ebx, bh
    001045ed  shr     r11d, 0x10
    001045f1  movzx   r11d, r11b
    001045f5  movzx   r11d, byte ptr [rax + r11*0x1]
    001045fa  shl     r11d, 0x10
    001045fe  xor     esi, r11d
    00104601  movzx   r11d, byte ptr [rax + rbx*0x1]
    00104606  shl     r11d, 0x8
    0010460a  xor     esi, r11d
    0010460d  mov     r11d, esi
    00104610  xor     r9d, esi
    00104613  mov     ebx, esi
    00104615  rol     r11d, 0x2
    00104619  ror     ebx, 0x8
    0010461c  xor     r9d, r11d
    0010461f  mov     r11d, esi
    00104622  ror     esi, 0xe
    00104625  rol     r11d, 0xa
    00104629  xor     r9d, r11d
    0010462c  xor     r9d, esi
    0010462f  xor     ebx, r9d
    00104632  mov     r9d, dword ptr [rcx + 0x78]
    00104636  xor     r9d, edi
    00104639  xor     r9d, r10d
    0010463c  xor     r9d, ebx
    0010463f  mov     esi, r9d
    00104642  movzx   r11d, r9b
    00104646  mov     edx, r9d
    00104649  shr     esi, 0x18
    0010464c  movzx   r11d, byte ptr [rax + r11*0x1]
    00104651  movzx   edx, dh
    00104654  movzx   esi, byte ptr [rax + rsi*0x1]
    00104658  shl     esi, 0x18
    0010465b  xor     esi, r11d
    0010465e  mov     r11d, r9d
    00104661  movzx   r9d, byte ptr [rax + rdx*0x1]
    00104666  shr     r11d, 0x10
    0010466a  movzx   r11d, r11b
    0010466e  movzx   r11d, byte ptr [rax + r11*0x1]
    00104673  shl     r11d, 0x10
    00104677  xor     esi, r11d
    0010467a  shl     r9d, 0x8
    0010467e  mov     r11d, r10d
    00104681  xor     esi, r9d
    00104684  mov     r9d, esi
    00104687  xor     r8d, esi
    0010468a  mov     r13d, esi
    0010468d  rol     r9d, 0x2
    00104691  ror     r13d, 0x8
    00104695  xor     r8d, r9d
    00104698  mov     r9d, esi
    0010469b  ror     esi, 0xe
    0010469e  rol     r9d, 0xa
    001046a2  xor     r8d, r9d
    001046a5  mov     r9d, r10d
    001046a8  xor     r8d, esi
    001046ab  mov     esi, dword ptr [rcx + 0x7c]
    001046ae  xor     r13d, r8d
    001046b1  xor     esi, r10d
    001046b4  mov     r14d, r13d
    001046b7  mov     r12d, r13d
    001046ba  xor     esi, ebx
    001046bc  xor     esi, r13d
    001046bf  mov     ecx, esi
    001046c1  movzx   r8d, sil
    001046c5  mov     edx, esi
    001046c7  shr     ecx, 0x18
    001046ca  movzx   r8d, byte ptr [rax + r8*0x1]
    001046cf  movzx   ecx, byte ptr [rax + rcx*0x1]
    001046d3  shl     ecx, 0x18
    001046d6  xor     ecx, r8d
    001046d9  mov     r8d, esi
    001046dc  movzx   esi, dh
    001046df  mov     edx, r13d
    001046e2  shr     r8d, 0x10
    001046e6  movzx   edx, dh
    001046e9  movzx   r8d, r8b
    001046ed  movzx   r8d, byte ptr [rax + r8*0x1]
    001046f2  movzx   eax, byte ptr [rax + rsi*0x1]
    001046f6  shl     r8d, 0x10
    001046fa  shl     eax, 0x8
    001046fd  xor     ecx, r8d
    00104700  mov     r8d, ebx
    00104703  xor     eax, ecx
    00104705  mov     ecx, eax
    00104707  xor     edi, eax
    00104709  mov     ebp, eax
    0010470b  rol     ecx, 0x2
    0010470e  ror     ebp, 0x8
    00104711  xor     edi, ecx
    00104713  mov     ecx, eax
    00104715  ror     eax, 0xe
    00104718  rol     ecx, 0xa
    0010471b  xor     edi, ecx
    0010471d  movzx   ecx, r13b
    00104721  xor     edi, eax
    00104723  xor     ebp, edi
    00104725  mov     edi, ebx
    00104727  mov     esi, ebp
    00104729  mov     eax, ebp
    0010472b  shr     esi, 0x18
    0010472e  shl     rcx, 0x8
    00104732  shr     r14d, 0x10
    00104736  or      rcx, rdx
    00104739  shr     r12d, 0x18
    0010473d  mov     edx, ebp
    0010473f  movzx   r14d, r14b
    00104743  shl     rcx, 0x8
    00104747  movzx   r12d, r12b
    0010474b  movzx   esi, sil
    0010474f  shr     eax, 0x10
    00104752  or      rcx, r14
    00104755  shr     r11d, 0x10
    00104759  shl     rcx, 0x8
    0010475d  movzx   eax, al
    00104760  movzx   r11d, r11b
    00104764  shr     r9d, 0x18
    00104768  shr     r8d, 0x10
    0010476c  or      rcx, r12
    0010476f  movzx   r12d, bpl
    00104773  movzx   ebp, dh
    00104776  shl     rcx, 0x8
    0010477a  mov     edx, r10d
    0010477d  movzx   r9d, r9b
    00104781  movzx   r8d, r8b
    00104785  or      rcx, r12
    00104788  movzx   edx, dh
    0010478b  shr     edi, 0x18
    0010478e  shl     rcx, 0x8
    00104792  movzx   edi, dil
    00104796  or      rcx, rbp
    00104799  shl     rcx, 0x8
    0010479d  or      rcx, rax
    001047a0  movzx   eax, r10b
    001047a4  shl     rax, 0x8
    001047a8  shl     rcx, 0x8
    001047ac  or      rax, rdx
    001047af  shl     rax, 0x8
    001047b3  or      rax, r11
    001047b6  shl     rax, 0x8
    001047ba  or      rax, r9
    001047bd  movzx   r9d, bl
    001047c1  movzx   ebx, bh
    001047c4  shl     rax, 0x8
    001047c8  or      rax, r9
    001047cb  shl     rax, 0x8
    001047cf  or      rax, rbx
    001047d2  shl     rax, 0x8
    001047d6  or      rax, r8
    001047d9  or      rcx, rsi
    001047dc  shl     rax, 0x8
    001047e0  mov     qword ptr [rsp + -0x18], rcx
    001047e5  or      rax, rdi
    001047e8  mov     qword ptr [rsp + -0x10], rax
    001047ed  movdqa  xmm0, xmmword ptr [rsp + -0x18]
    001047f3  movups  xmmword ptr [r15], xmm0
    001047f7  pop     rbx
    001047f8  pop     rbp
    001047f9  pop     r12
    001047fb  pop     r13
    001047fd  pop     r14
    001047ff  pop     r15
    00104801  ret     
