main:
    001010a0  endbr64 
    001010a4  push    rbx
    001010a5  sub     rsp, 0x150
    001010ac  movdqa  xmm1, xmmword ptr [0x00105010]
    001010b4  movdqa  xmm0, xmmword ptr [0x00105090]
    001010bc  mov     rax, qword ptr fs:[0x28]
    001010c5  mov     qword ptr [rsp + 0x148], rax
    001010cd  xor     eax, eax
    001010cf  movaps  xmmword ptr [rsp + 0x80], xmm1
    001010d7  movdqa  xmm1, xmmword ptr [0x00105020]
    001010df  movaps  xmmword ptr [rsp + 0x110], xmm0
    001010e7  movaps  xmmword ptr [rsp + 0x90], xmm1
    001010ef  movdqa  xmm1, xmmword ptr [0x00105030]
    001010f7  movaps  xmmword ptr [rsp + 0x120], xmm0
    001010ff  movdqa  xmm0, xmmword ptr [0x001050a0]
    00101107  movaps  xmmword ptr [rsp + 0xa0], xmm1
    0010110f  movdqa  xmm1, xmmword ptr [0x00105040]
    00101117  movaps  xmmword ptr [rsp + 0x130], xmm0
    0010111f  movaps  xmmword ptr [rsp + 0xb0], xmm1
    00101127  movdqa  xmm1, xmmword ptr [0x00105050]
    0010112f  movaps  xmmword ptr [rsp + 0xc0], xmm1
    00101137  movdqa  xmm1, xmmword ptr [0x00105060]
    0010113f  movaps  xmmword ptr [rsp + 0xd0], xmm1
    00101147  movdqa  xmm1, xmmword ptr [0x00105070]
    0010114f  movaps  xmmword ptr [rsp + 0xe0], xmm1
    00101157  movdqa  xmm1, xmmword ptr [0x00105080]
    0010115f  movaps  xmmword ptr [rsp + 0xf0], xmm1
    00101167  cmp     edi, 0x1
    0010116a  jle     0x00101182
    0010116c  mov     rdi, qword ptr [rsi + 0x8]
    00101170  mov     edx, 0xa
    00101175  xor     esi, esi
    00101177  call    0x00101090
    0010117c  mov     dword ptr [0x00187240], eax
    00101182  mov     rbx, rsp
    00101185  lea     rsi, [rsp + 0x110]
    0010118d  mov     rdi, rbx
    00101190  call    0x001013f0
    00101195  lea     rsi, [rsp + 0x80]
    0010119d  mov     edx, 0x80
    001011a2  mov     rdi, rbx
    001011a5  call    0x00101080
    001011aa  test    eax, eax
    001011ac  jnz     0x0010120d
    001011ae  lea     rdx, [rsp + 0x100]
    001011b6  lea     rsi, [rsp + 0x120]
    001011be  mov     rdi, rbx
    001011c1  call    0x001032f0
    001011c6  mov     rax, qword ptr [rsp + 0x100]
    001011ce  mov     rdx, qword ptr [rsp + 0x108]
    001011d6  xor     rax, qword ptr [rsp + 0x130]
    001011de  xor     rdx, qword ptr [rsp + 0x138]
    001011e6  or      rax, rdx
    001011e9  setnz   al
    001011ec  movzx   eax, al
    001011ef  neg     eax
    001011f1  mov     rdx, qword ptr [rsp + 0x148]
    001011f9  sub     rdx, qword ptr fs:[0x28]
    00101202  jnz     0x00101212
    00101204  add     rsp, 0x150
    0010120b  pop     rbx
    0010120c  ret     
    0010120d  or      eax, 0xffffffff
    00101210  jmp     0x001011f1
    00101212  call    0x00101070

sms4_init_sbox32:
    00101310  endbr64 
    00101314  lea     rsi, [0x187140]
    0010131b  lea     rdx, [0x147140]
    00101322  pxor    xmm6, xmm6
    00101326  mov     rdi, rsi
    00101329  lea     rcx, [0x107140]
    00101330  lea     r8, [rdx + 0x40000]
    00101337  pxor    xmm4, xmm4
    0010133b  nop     dword ptr [rax + rax*0x1]
    00101340  movzx   eax, byte ptr [rdi]
    00101343  shl     eax, 0x8
    00101346  movd    xmm5, eax
    0010134a  xor     eax, eax
    0010134c  punpcklwdxmm5, xmm5
    00101350  pshufd  xmm5, xmm5, 0x0
    00101355  nop     dword ptr [rax]
    00101358  movdqa  xmm0, xmmword ptr [rsi + rax*0x1]
    0010135d  movdqa  xmm1, xmm0
    00101361  punpckhbwxmm0, xmm6
    00101365  punpcklbwxmm1, xmm6
    00101369  por     xmm0, xmm5
    0010136d  por     xmm1, xmm5
    00101371  movdqa  xmm2, xmm0
    00101375  punpckhwdxmm0, xmm4
    00101379  movdqa  xmm3, xmm1
    0010137d  punpcklwdxmm2, xmm4
    00101381  punpckhwdxmm1, xmm4
    00101385  movaps  xmmword ptr [rdx + rax*0x4 + 0x30], xmm0
    0010138a  punpcklwdxmm3, xmm4
    0010138e  movaps  xmmword ptr [rdx + rax*0x4 + 0x10], xmm1
    00101393  pslld   xmm0, 0x10
    00101398  movaps  xmmword ptr [rdx + rax*0x4], xmm3
    0010139c  pslld   xmm1, 0x10
    001013a1  pslld   xmm3, 0x10
    001013a6  movaps  xmmword ptr [rdx + rax*0x4 + 0x20], xmm2
    001013ab  pslld   xmm2, 0x10
    001013b0  movaps  xmmword ptr [rcx + rax*0x4], xmm3
    001013b4  movaps  xmmword ptr [rcx + rax*0x4 + 0x10], xmm1
    001013b9  movaps  xmmword ptr [rcx + rax*0x4 + 0x20], xmm2
    001013be  movaps  xmmword ptr [rcx + rax*0x4 + 0x30], xmm0
    001013c3  add     rax, 0x10
    001013c7  cmp     rax, 0x100
    001013cd  jnz     0x00101358
    001013cf  add     rdx, 0x400
    001013d6  add     rdi, 0x1
    001013da  add     rcx, 0x400
    001013e1  cmp     rdx, r8
    001013e4  jnz     0x00101340
    001013ea  ret     

sms4_set_encrypt_key:
    001013f0  endbr64 
    001013f4  push    r15
    001013f6  mov     rdx, rsi
    001013f9  cmp     dword ptr [0x00187240], 0x0
    00101400  mov     rax, rdi
    00101403  push    r14
    00101405  push    r13
    00101407  push    r12
    00101409  push    rbp
    0010140a  push    rbx
    0010140b  movzx   ebx, byte ptr [rsi + 0x1]
    0010140f  movzx   r11d, byte ptr [rsi]
    00101413  movzx   r15d, byte ptr [rsi + 0x4]
    00101418  movzx   ecx, byte ptr [rsi + 0x5]
    0010141c  movzx   r10d, byte ptr [rsi + 0x6]
    00101421  movzx   r14d, byte ptr [rsi + 0x7]
    00101426  movzx   r13d, byte ptr [rsi + 0x8]
    0010142b  mov     byte ptr [rsp + -0x3], bl
    0010142f  movzx   ebx, byte ptr [rsi + 0x2]
    00101433  movzx   r9d, byte ptr [rsi + 0x9]
    00101438  movzx   r8d, byte ptr [rsi + 0xa]
    0010143d  movzx   r12d, byte ptr [rsi + 0xb]
    00101442  movzx   ebp, byte ptr [rsi + 0xc]
    00101446  movzx   edi, byte ptr [rsi + 0xd]
    0010144a  mov     byte ptr [rsp + -0x2], bl
    0010144e  movzx   ebx, byte ptr [rsi + 0x3]
    00101452  movzx   esi, byte ptr [rsi + 0xe]
    00101456  mov     byte ptr [rsp + -0x1], bl
    0010145a  movzx   ebx, byte ptr [rdx + 0xf]
    0010145e  jz      0x001021a8
    00101464  mov     ecx, dword ptr [rdx + 0x4]
    00101467  mov     esi, dword ptr [rdx + 0xc]
    0010146a  lea     rdi, [0x107020]
    00101471  mov     r8d, dword ptr [rdx + 0x8]
    00101475  mov     r9d, dword ptr [rdx]
    00101478  bswap   ecx
    0010147a  xor     ecx, 0x56aa3350
    00101480  bswap   esi
    00101482  xor     esi, 0xb27022dc
    00101488  mov     edx, ecx
    0010148a  bswap   r8d
    0010148d  xor     r8d, 0x677d9197
    00101494  bswap   r9d
    00101497  xor     edx, esi
    00101499  xor     edx, r8d
    0010149c  mov     ebx, edx
    0010149e  shr     edx, 0x18
    001014a1  xor     ebx, 0x70e15
    001014a7  movzx   edx, byte ptr [rdi + rdx*0x1]
    001014ab  movzx   r10d, bl
    001014af  movzx   r10d, byte ptr [rdi + r10*0x1]
    001014b4  shl     edx, 0x18
    001014b7  xor     edx, r10d
    001014ba  mov     r10d, ebx
    001014bd  movzx   ebx, bh
    001014c0  shr     r10d, 0x10
    001014c4  movzx   r10d, r10b
    001014c8  movzx   r10d, byte ptr [rdi + r10*0x1]
    001014cd  movzx   edi, byte ptr [rdi + rbx*0x1]
    001014d1  shl     r10d, 0x10
    001014d5  shl     edi, 0x8
    001014d8  xor     edx, r10d
    001014db  xor     edx, edi
    001014dd  mov     edi, edx
    001014df  ror     edi, 0x9
    001014e2  xor     edi, r9d
    001014e5  xor     edi, edx
    001014e7  rol     edx, 0xd
    001014ea  xor     edi, edx
    001014ec  xor     edi, 0xa3b1bac6
    001014f2  mov     dword ptr [rax], edi
    001014f4  mov     edx, dword ptr [0x00187240]
    001014fa  test    edx, edx
    001014fc  jz      0x00102225
    00101502  mov     ebx, edi
    00101504  lea     rdx, [0x107020]
    0010150b  xor     ebx, esi
    0010150d  mov     r14d, ebx
    00101510  xor     ebx, r8d
    00101513  mov     r9d, ebx
    00101516  xor     r9d, 0x1c232a31
    0010151d  mov     r10d, r9d
    00101520  movzx   r11d, r9b
    00101524  mov     ebx, r9d
    00101527  shr     r10d, 0x18
    0010152b  movzx   r11d, byte ptr [rdx + r11*0x1]
    00101530  movzx   ebx, bh
    00101533  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101538  shl     r10d, 0x18
    0010153c  xor     r10d, r11d
    0010153f  mov     r11d, r9d
    00101542  movzx   r9d, byte ptr [rdx + rbx*0x1]
    00101547  mov     ebx, r14d
    0010154a  shr     r11d, 0x10
    0010154e  movzx   r11d, r11b
    00101552  shl     r9d, 0x8
    00101556  movzx   r11d, byte ptr [rdx + r11*0x1]
    0010155b  shl     r11d, 0x10
    0010155f  xor     r10d, r11d
    00101562  xor     r10d, r9d
    00101565  mov     r11d, r10d
    00101568  mov     r9d, r10d
    0010156b  xor     r10d, ecx
    0010156e  rol     r11d, 0xd
    00101572  ror     r9d, 0x9
    00101576  mov     ecx, r11d
    00101579  xor     ecx, r10d
    0010157c  xor     r9d, ecx
    0010157f  xor     ebx, r9d
    00101582  mov     dword ptr [rax + 0x4], r9d
    00101586  xor     ebx, 0x383f464d
    0010158c  mov     ecx, ebx
    0010158e  movzx   r10d, bl
    00101592  shr     ecx, 0x18
    00101595  movzx   r10d, byte ptr [rdx + r10*0x1]
    0010159a  movzx   ecx, byte ptr [rdx + rcx*0x1]
    0010159e  shl     ecx, 0x18
    001015a1  xor     ecx, r10d
    001015a4  mov     r10d, ebx
    001015a7  movzx   ebx, bh
    001015aa  shr     r10d, 0x10
    001015ae  movzx   r10d, r10b
    001015b2  movzx   r10d, byte ptr [rdx + r10*0x1]
    001015b7  shl     r10d, 0x10
    001015bb  xor     ecx, r10d
    001015be  movzx   r10d, byte ptr [rdx + rbx*0x1]
    001015c3  shl     r10d, 0x8
    001015c7  xor     ecx, r10d
    001015ca  mov     r10d, ecx
    001015cd  mov     r11d, ecx
    001015d0  xor     ecx, r8d
    001015d3  rol     r10d, 0xd
    001015d7  ror     r11d, 0x9
    001015db  xor     ecx, r10d
    001015de  mov     r10d, edi
    001015e1  xor     r11d, ecx
    001015e4  xor     r10d, r11d
    001015e7  mov     dword ptr [rax + 0x8], r11d
    001015eb  mov     r8d, r11d
    001015ee  xor     r10d, r9d
    001015f1  mov     ebx, r10d
    001015f4  xor     ebx, 0x545b6269
    001015fa  mov     ecx, ebx
    001015fc  movzx   r10d, bl
    00101600  shr     ecx, 0x18
    00101603  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101608  movzx   ecx, byte ptr [rdx + rcx*0x1]
    0010160c  shl     ecx, 0x18
    0010160f  xor     ecx, r10d
    00101612  mov     r10d, ebx
    00101615  movzx   ebx, bh
    00101618  shr     r10d, 0x10
    0010161c  movzx   r10d, r10b
    00101620  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101625  shl     r10d, 0x10
    00101629  xor     ecx, r10d
    0010162c  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00101631  shl     r10d, 0x8
    00101635  xor     ecx, r10d
    00101638  mov     r11d, ecx
    0010163b  mov     r10d, ecx
    0010163e  xor     ecx, esi
    00101640  ror     r11d, 0x9
    00101644  rol     r10d, 0xd
    00101648  xor     ecx, r10d
    0010164b  mov     esi, r11d
    0010164e  mov     r10d, r9d
    00101651  xor     esi, ecx
    00101653  xor     r10d, esi
    00101656  mov     dword ptr [rax + 0xc], esi
    00101659  xor     r10d, r8d
    0010165c  mov     ebx, r10d
    0010165f  xor     ebx, 0x70777e85
    00101665  mov     ecx, ebx
    00101667  movzx   r10d, bl
    0010166b  shr     ecx, 0x18
    0010166e  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101673  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00101677  shl     ecx, 0x18
    0010167a  xor     ecx, r10d
    0010167d  mov     r10d, ebx
    00101680  movzx   ebx, bh
    00101683  shr     r10d, 0x10
    00101687  movzx   r10d, r10b
    0010168b  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101690  shl     r10d, 0x10
    00101694  xor     ecx, r10d
    00101697  movzx   r10d, byte ptr [rdx + rbx*0x1]
    0010169c  shl     r10d, 0x8
    001016a0  xor     ecx, r10d
    001016a3  mov     r11d, ecx
    001016a6  mov     r10d, ecx
    001016a9  xor     ecx, edi
    001016ab  ror     r11d, 0x9
    001016af  rol     r10d, 0xd
    001016b3  xor     ecx, r10d
    001016b6  mov     edi, r11d
    001016b9  mov     r10d, r8d
    001016bc  xor     edi, ecx
    001016be  xor     r10d, edi
    001016c1  mov     dword ptr [rax + 0x10], edi
    001016c4  xor     r10d, esi
    001016c7  mov     ebx, r10d
    001016ca  xor     ebx, 0x8c939aa1
    001016d0  mov     ecx, ebx
    001016d2  movzx   r10d, bl
    001016d6  shr     ecx, 0x18
    001016d9  movzx   r10d, byte ptr [rdx + r10*0x1]
    001016de  movzx   ecx, byte ptr [rdx + rcx*0x1]
    001016e2  shl     ecx, 0x18
    001016e5  xor     ecx, r10d
    001016e8  mov     r10d, ebx
    001016eb  movzx   ebx, bh
    001016ee  shr     r10d, 0x10
    001016f2  movzx   r10d, r10b
    001016f6  movzx   r10d, byte ptr [rdx + r10*0x1]
    001016fb  shl     r10d, 0x10
    001016ff  xor     ecx, r10d
    00101702  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00101707  shl     r10d, 0x8
    0010170b  xor     ecx, r10d
    0010170e  mov     r10d, ecx
    00101711  xor     r9d, ecx
    00101714  mov     r11d, ecx
    00101717  rol     r10d, 0xd
    0010171b  ror     r11d, 0x9
    0010171f  mov     ecx, r10d
    00101722  mov     r10d, esi
    00101725  xor     ecx, r9d
    00101728  xor     r11d, ecx
    0010172b  xor     r10d, r11d
    0010172e  mov     dword ptr [rax + 0x14], r11d
    00101732  mov     r9d, r11d
    00101735  xor     r10d, edi
    00101738  mov     ebx, r10d
    0010173b  xor     ebx, 0xa8afb6bd
    00101741  mov     ecx, ebx
    00101743  movzx   r10d, bl
    00101747  shr     ecx, 0x18
    0010174a  movzx   r10d, byte ptr [rdx + r10*0x1]
    0010174f  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00101753  shl     ecx, 0x18
    00101756  xor     ecx, r10d
    00101759  mov     r10d, ebx
    0010175c  movzx   ebx, bh
    0010175f  shr     r10d, 0x10
    00101763  movzx   r10d, r10b
    00101767  movzx   r10d, byte ptr [rdx + r10*0x1]
    0010176c  shl     r10d, 0x10
    00101770  xor     ecx, r10d
    00101773  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00101778  shl     r10d, 0x8
    0010177c  xor     ecx, r10d
    0010177f  mov     r10d, ecx
    00101782  xor     r8d, ecx
    00101785  mov     r11d, ecx
    00101788  rol     r10d, 0xd
    0010178c  ror     r11d, 0x9
    00101790  mov     ecx, r10d
    00101793  mov     r10d, edi
    00101796  xor     ecx, r8d
    00101799  xor     r11d, ecx
    0010179c  xor     r10d, r11d
    0010179f  mov     dword ptr [rax + 0x18], r11d
    001017a3  mov     r8d, r11d
    001017a6  xor     r10d, r9d
    001017a9  mov     ebx, r10d
    001017ac  xor     ebx, 0xc4cbd2d9
    001017b2  mov     ecx, ebx
    001017b4  movzx   r10d, bl
    001017b8  shr     ecx, 0x18
    001017bb  movzx   r10d, byte ptr [rdx + r10*0x1]
    001017c0  movzx   ecx, byte ptr [rdx + rcx*0x1]
    001017c4  shl     ecx, 0x18
    001017c7  xor     ecx, r10d
    001017ca  mov     r10d, ebx
    001017cd  movzx   ebx, bh
    001017d0  shr     r10d, 0x10
    001017d4  movzx   r10d, r10b
    001017d8  movzx   r10d, byte ptr [rdx + r10*0x1]
    001017dd  shl     r10d, 0x10
    001017e1  xor     ecx, r10d
    001017e4  movzx   r10d, byte ptr [rdx + rbx*0x1]
    001017e9  shl     r10d, 0x8
    001017ed  xor     ecx, r10d
    001017f0  mov     r10d, ecx
    001017f3  xor     esi, ecx
    001017f5  mov     r11d, ecx
    001017f8  rol     r10d, 0xd
    001017fc  ror     r11d, 0x9
    00101800  mov     ecx, r10d
    00101803  xor     ecx, esi
    00101805  mov     esi, r9d
    00101808  xor     r11d, ecx
    0010180b  xor     esi, r11d
    0010180e  mov     dword ptr [rax + 0x1c], r11d
    00101812  xor     esi, r8d
    00101815  mov     ebx, esi
    00101817  xor     ebx, 0xe0e7eef5
    0010181d  mov     ecx, ebx
    0010181f  movzx   esi, bl
    00101822  shr     ecx, 0x18
    00101825  movzx   esi, byte ptr [rdx + rsi*0x1]
    00101829  movzx   ecx, byte ptr [rdx + rcx*0x1]
    0010182d  shl     ecx, 0x18
    00101830  xor     ecx, esi
    00101832  mov     esi, ebx
    00101834  shr     esi, 0x10
    00101837  movzx   esi, sil
    0010183b  movzx   esi, byte ptr [rdx + rsi*0x1]
    0010183f  shl     esi, 0x10
    00101842  xor     ecx, esi
    00101844  movzx   esi, bh
    00101847  movzx   esi, byte ptr [rdx + rsi*0x1]
    0010184b  shl     esi, 0x8
    0010184e  xor     ecx, esi
    00101850  mov     esi, ecx
    00101852  xor     edi, ecx
    00101854  mov     r10d, ecx
    00101857  mov     ecx, r8d
    0010185a  rol     esi, 0xd
    0010185d  ror     r10d, 0x9
    00101861  xor     esi, edi
    00101863  xor     r10d, esi
    00101866  xor     ecx, r10d
    00101869  mov     dword ptr [rax + 0x20], r10d
    0010186d  xor     ecx, r11d
    00101870  xor     ecx, 0xfc030a11
    00101876  mov     esi, ecx
    00101878  movzx   edi, cl
    0010187b  shr     esi, 0x18
    0010187e  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101882  movzx   esi, byte ptr [rdx + rsi*0x1]
    00101886  shl     esi, 0x18
    00101889  xor     esi, edi
    0010188b  mov     edi, ecx
    0010188d  movzx   ecx, ch
    00101890  shr     edi, 0x10
    00101893  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00101897  movzx   edi, dil
    0010189b  movzx   edi, byte ptr [rdx + rdi*0x1]
    0010189f  shl     ecx, 0x8
    001018a2  shl     edi, 0x10
    001018a5  xor     esi, edi
    001018a7  xor     esi, ecx
    001018a9  mov     edi, esi
    001018ab  xor     r9d, esi
    001018ae  mov     ecx, esi
    001018b0  rol     edi, 0xd
    001018b3  ror     ecx, 0x9
    001018b6  mov     esi, edi
    001018b8  xor     esi, r9d
    001018bb  xor     ecx, esi
    001018bd  mov     esi, r11d
    001018c0  xor     esi, ecx
    001018c2  mov     dword ptr [rax + 0x24], ecx
    001018c5  xor     esi, r10d
    001018c8  mov     ebx, esi
    001018ca  xor     ebx, 0x181f262d
    001018d0  mov     esi, ebx
    001018d2  shr     esi, 0x18
    001018d5  movzx   edi, byte ptr [rdx + rsi*0x1]
    001018d9  movzx   esi, bl
    001018dc  movzx   esi, byte ptr [rdx + rsi*0x1]
    001018e0  shl     edi, 0x18
    001018e3  xor     edi, esi
    001018e5  mov     esi, ebx
    001018e7  shr     esi, 0x10
    001018ea  movzx   esi, sil
    001018ee  movzx   esi, byte ptr [rdx + rsi*0x1]
    001018f2  shl     esi, 0x10
    001018f5  xor     edi, esi
    001018f7  movzx   esi, bh
    001018fa  movzx   esi, byte ptr [rdx + rsi*0x1]
    001018fe  shl     esi, 0x8
    00101901  xor     edi, esi
    00101903  mov     r9d, edi
    00101906  xor     r8d, edi
    00101909  mov     esi, edi
    0010190b  rol     r9d, 0xd
    0010190f  ror     esi, 0x9
    00101912  mov     edi, r9d
    00101915  xor     edi, r8d
    00101918  mov     r8d, r10d
    0010191b  xor     esi, edi
    0010191d  xor     r8d, esi
    00101920  mov     dword ptr [rax + 0x28], esi
    00101923  xor     r8d, ecx
    00101926  mov     ebx, r8d
    00101929  xor     ebx, 0x343b4249
    0010192f  mov     edi, ebx
    00101931  movzx   r8d, bl
    00101935  shr     edi, 0x18
    00101938  movzx   r8d, byte ptr [rdx + r8*0x1]
    0010193d  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101941  shl     edi, 0x18
    00101944  xor     edi, r8d
    00101947  mov     r8d, ebx
    0010194a  movzx   ebx, bh
    0010194d  shr     r8d, 0x10
    00101951  movzx   r8d, r8b
    00101955  movzx   r8d, byte ptr [rdx + r8*0x1]
    0010195a  shl     r8d, 0x10
    0010195e  xor     edi, r8d
    00101961  movzx   r8d, byte ptr [rdx + rbx*0x1]
    00101966  shl     r8d, 0x8
    0010196a  xor     edi, r8d
    0010196d  mov     r8d, edi
    00101970  xor     r11d, edi
    00101973  mov     r9d, edi
    00101976  rol     r8d, 0xd
    0010197a  ror     r9d, 0x9
    0010197e  mov     edi, r8d
    00101981  mov     r8d, ecx
    00101984  xor     edi, r11d
    00101987  xor     r9d, edi
    0010198a  xor     r8d, r9d
    0010198d  mov     dword ptr [rax + 0x2c], r9d
    00101991  xor     r8d, esi
    00101994  mov     ebx, r8d
    00101997  xor     ebx, 0x50575e65
    0010199d  mov     edi, ebx
    0010199f  movzx   r8d, bl
    001019a3  shr     edi, 0x18
    001019a6  movzx   r8d, byte ptr [rdx + r8*0x1]
    001019ab  movzx   edi, byte ptr [rdx + rdi*0x1]
    001019af  shl     edi, 0x18
    001019b2  xor     edi, r8d
    001019b5  mov     r8d, ebx
    001019b8  movzx   ebx, bh
    001019bb  shr     r8d, 0x10
    001019bf  movzx   r8d, r8b
    001019c3  movzx   r8d, byte ptr [rdx + r8*0x1]
    001019c8  shl     r8d, 0x10
    001019cc  xor     edi, r8d
    001019cf  movzx   r8d, byte ptr [rdx + rbx*0x1]
    001019d4  shl     r8d, 0x8
    001019d8  xor     edi, r8d
    001019db  mov     r11d, edi
    001019de  xor     r10d, edi
    001019e1  mov     r8d, edi
    001019e4  rol     r11d, 0xd
    001019e8  ror     r8d, 0x9
    001019ec  mov     edi, r11d
    001019ef  xor     edi, r10d
    001019f2  mov     r10d, esi
    001019f5  xor     r8d, edi
    001019f8  xor     r10d, r8d
    001019fb  mov     dword ptr [rax + 0x30], r8d
    001019ff  xor     r10d, r9d
    00101a02  mov     ebx, r10d
    00101a05  xor     ebx, 0x6c737a81
    00101a0b  mov     edi, ebx
    00101a0d  movzx   r10d, bl
    00101a11  shr     edi, 0x18
    00101a14  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101a19  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101a1d  shl     edi, 0x18
    00101a20  xor     edi, r10d
    00101a23  mov     r10d, ebx
    00101a26  movzx   ebx, bh
    00101a29  shr     r10d, 0x10
    00101a2d  movzx   r10d, r10b
    00101a31  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101a36  shl     r10d, 0x10
    00101a3a  xor     edi, r10d
    00101a3d  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00101a42  shl     r10d, 0x8
    00101a46  xor     edi, r10d
    00101a49  xor     ecx, edi
    00101a4b  mov     r10d, edi
    00101a4e  rol     edi, 0xd
    00101a51  ror     r10d, 0x9
    00101a55  xor     ecx, edi
    00101a57  xor     ecx, r10d
    00101a5a  mov     r10d, r9d
    00101a5d  xor     r10d, ecx
    00101a60  mov     dword ptr [rax + 0x34], ecx
    00101a63  xor     r10d, r8d
    00101a66  mov     ebx, r10d
    00101a69  xor     ebx, 0x888f969d
    00101a6f  mov     edi, ebx
    00101a71  movzx   r10d, bl
    00101a75  shr     edi, 0x18
    00101a78  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101a7d  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101a81  shl     edi, 0x18
    00101a84  xor     edi, r10d
    00101a87  mov     r10d, ebx
    00101a8a  movzx   ebx, bh
    00101a8d  shr     r10d, 0x10
    00101a91  movzx   r10d, r10b
    00101a95  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101a9a  shl     r10d, 0x10
    00101a9e  xor     edi, r10d
    00101aa1  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00101aa6  shl     r10d, 0x8
    00101aaa  xor     edi, r10d
    00101aad  xor     esi, edi
    00101aaf  mov     r10d, edi
    00101ab2  rol     edi, 0xd
    00101ab5  ror     r10d, 0x9
    00101ab9  xor     esi, edi
    00101abb  xor     esi, r10d
    00101abe  mov     r10d, r8d
    00101ac1  xor     r10d, esi
    00101ac4  mov     dword ptr [rax + 0x38], esi
    00101ac7  xor     r10d, ecx
    00101aca  mov     ebx, r10d
    00101acd  xor     ebx, 0xa4abb2b9
    00101ad3  mov     edi, ebx
    00101ad5  movzx   r10d, bl
    00101ad9  shr     edi, 0x18
    00101adc  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101ae1  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101ae5  shl     edi, 0x18
    00101ae8  xor     edi, r10d
    00101aeb  mov     r10d, ebx
    00101aee  movzx   ebx, bh
    00101af1  shr     r10d, 0x10
    00101af5  movzx   r10d, r10b
    00101af9  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101afe  shl     r10d, 0x10
    00101b02  xor     edi, r10d
    00101b05  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00101b0a  shl     r10d, 0x8
    00101b0e  xor     edi, r10d
    00101b11  mov     r10d, edi
    00101b14  xor     r9d, edi
    00101b17  mov     r11d, edi
    00101b1a  rol     r10d, 0xd
    00101b1e  ror     r11d, 0x9
    00101b22  xor     r9d, r10d
    00101b25  mov     r10d, ecx
    00101b28  xor     r9d, r11d
    00101b2b  xor     r10d, r9d
    00101b2e  mov     dword ptr [rax + 0x3c], r9d
    00101b32  xor     r10d, esi
    00101b35  mov     ebx, r10d
    00101b38  xor     ebx, 0xc0c7ced5
    00101b3e  mov     edi, ebx
    00101b40  movzx   r10d, bl
    00101b44  shr     edi, 0x18
    00101b47  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101b4c  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101b50  shl     edi, 0x18
    00101b53  xor     edi, r10d
    00101b56  mov     r10d, ebx
    00101b59  movzx   ebx, bh
    00101b5c  shr     r10d, 0x10
    00101b60  movzx   r10d, r10b
    00101b64  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101b69  shl     r10d, 0x10
    00101b6d  xor     edi, r10d
    00101b70  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00101b75  shl     r10d, 0x8
    00101b79  xor     edi, r10d
    00101b7c  mov     r10d, edi
    00101b7f  xor     r8d, edi
    00101b82  mov     r11d, edi
    00101b85  rol     r10d, 0xd
    00101b89  ror     r11d, 0x9
    00101b8d  mov     edi, r10d
    00101b90  xor     edi, r8d
    00101b93  mov     r8d, esi
    00101b96  xor     r11d, edi
    00101b99  xor     r8d, r11d
    00101b9c  mov     dword ptr [rax + 0x40], r11d
    00101ba0  xor     r8d, r9d
    00101ba3  mov     ebx, r8d
    00101ba6  xor     ebx, 0xdce3eaf1
    00101bac  mov     edi, ebx
    00101bae  movzx   r8d, bl
    00101bb2  shr     edi, 0x18
    00101bb5  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101bba  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101bbe  shl     edi, 0x18
    00101bc1  xor     edi, r8d
    00101bc4  mov     r8d, ebx
    00101bc7  movzx   ebx, bh
    00101bca  shr     r8d, 0x10
    00101bce  movzx   r8d, r8b
    00101bd2  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101bd7  shl     r8d, 0x10
    00101bdb  xor     edi, r8d
    00101bde  movzx   r8d, byte ptr [rdx + rbx*0x1]
    00101be3  shl     r8d, 0x8
    00101be7  xor     edi, r8d
    00101bea  mov     r8d, edi
    00101bed  mov     r10d, edi
    00101bf0  xor     ecx, edi
    00101bf2  rol     r8d, 0xd
    00101bf6  ror     r10d, 0x9
    00101bfa  mov     edi, r8d
    00101bfd  mov     r8d, r9d
    00101c00  xor     edi, ecx
    00101c02  mov     ecx, r10d
    00101c05  xor     ecx, edi
    00101c07  xor     r8d, ecx
    00101c0a  mov     dword ptr [rax + 0x44], ecx
    00101c0d  xor     r8d, r11d
    00101c10  mov     ebx, r8d
    00101c13  xor     ebx, 0xf8ff060d
    00101c19  mov     edi, ebx
    00101c1b  movzx   r8d, bl
    00101c1f  shr     edi, 0x18
    00101c22  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101c27  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101c2b  shl     edi, 0x18
    00101c2e  xor     edi, r8d
    00101c31  mov     r8d, ebx
    00101c34  movzx   ebx, bh
    00101c37  shr     r8d, 0x10
    00101c3b  movzx   r8d, r8b
    00101c3f  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101c44  shl     r8d, 0x10
    00101c48  xor     edi, r8d
    00101c4b  movzx   r8d, byte ptr [rdx + rbx*0x1]
    00101c50  shl     r8d, 0x8
    00101c54  xor     edi, r8d
    00101c57  mov     r8d, edi
    00101c5a  mov     r10d, edi
    00101c5d  xor     esi, edi
    00101c5f  rol     r8d, 0xd
    00101c63  ror     r10d, 0x9
    00101c67  mov     edi, r8d
    00101c6a  mov     r8d, r11d
    00101c6d  xor     edi, esi
    00101c6f  mov     esi, r10d
    00101c72  xor     esi, edi
    00101c74  xor     r8d, esi
    00101c77  mov     dword ptr [rax + 0x48], esi
    00101c7a  xor     r8d, ecx
    00101c7d  mov     ebx, r8d
    00101c80  xor     ebx, 0x141b2229
    00101c86  mov     edi, ebx
    00101c88  movzx   r8d, bl
    00101c8c  shr     edi, 0x18
    00101c8f  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101c94  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101c98  shl     edi, 0x18
    00101c9b  xor     edi, r8d
    00101c9e  mov     r8d, ebx
    00101ca1  movzx   ebx, bh
    00101ca4  shr     r8d, 0x10
    00101ca8  movzx   r8d, r8b
    00101cac  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101cb1  shl     r8d, 0x10
    00101cb5  xor     edi, r8d
    00101cb8  movzx   r8d, byte ptr [rdx + rbx*0x1]
    00101cbd  shl     r8d, 0x8
    00101cc1  xor     edi, r8d
    00101cc4  mov     r8d, edi
    00101cc7  xor     r9d, edi
    00101cca  mov     r10d, edi
    00101ccd  rol     r8d, 0xd
    00101cd1  ror     r10d, 0x9
    00101cd5  mov     edi, r8d
    00101cd8  mov     r8d, ecx
    00101cdb  xor     edi, r9d
    00101cde  xor     r10d, edi
    00101ce1  xor     r8d, r10d
    00101ce4  mov     dword ptr [rax + 0x4c], r10d
    00101ce8  xor     r8d, esi
    00101ceb  mov     ebx, r8d
    00101cee  xor     ebx, 0x30373e45
    00101cf4  mov     edi, ebx
    00101cf6  movzx   r8d, bl
    00101cfa  shr     edi, 0x18
    00101cfd  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101d02  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101d06  shl     edi, 0x18
    00101d09  xor     edi, r8d
    00101d0c  mov     r8d, ebx
    00101d0f  movzx   ebx, bh
    00101d12  shr     r8d, 0x10
    00101d16  movzx   r8d, r8b
    00101d1a  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101d1f  shl     r8d, 0x10
    00101d23  xor     edi, r8d
    00101d26  movzx   r8d, byte ptr [rdx + rbx*0x1]
    00101d2b  shl     r8d, 0x8
    00101d2f  xor     edi, r8d
    00101d32  mov     r9d, edi
    00101d35  xor     r11d, edi
    00101d38  mov     r8d, edi
    00101d3b  rol     r9d, 0xd
    00101d3f  ror     r8d, 0x9
    00101d43  mov     edi, r9d
    00101d46  mov     r9d, esi
    00101d49  xor     edi, r11d
    00101d4c  xor     r8d, edi
    00101d4f  xor     r9d, r8d
    00101d52  mov     dword ptr [rax + 0x50], r8d
    00101d56  xor     r9d, r10d
    00101d59  mov     ebx, r9d
    00101d5c  xor     ebx, 0x4c535a61
    00101d62  mov     edi, ebx
    00101d64  movzx   r9d, bl
    00101d68  shr     edi, 0x18
    00101d6b  movzx   r9d, byte ptr [rdx + r9*0x1]
    00101d70  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101d74  shl     edi, 0x18
    00101d77  xor     edi, r9d
    00101d7a  mov     r9d, ebx
    00101d7d  movzx   ebx, bh
    00101d80  shr     r9d, 0x10
    00101d84  movzx   r9d, r9b
    00101d88  movzx   r9d, byte ptr [rdx + r9*0x1]
    00101d8d  shl     r9d, 0x10
    00101d91  xor     edi, r9d
    00101d94  movzx   r9d, byte ptr [rdx + rbx*0x1]
    00101d99  shl     r9d, 0x8
    00101d9d  xor     edi, r9d
    00101da0  mov     r11d, edi
    00101da3  xor     ecx, edi
    00101da5  mov     r9d, edi
    00101da8  mov     edi, r10d
    00101dab  rol     r11d, 0xd
    00101daf  ror     r9d, 0x9
    00101db3  xor     ecx, r11d
    00101db6  xor     r9d, ecx
    00101db9  xor     edi, r9d
    00101dbc  mov     dword ptr [rax + 0x54], r9d
    00101dc0  xor     edi, r8d
    00101dc3  mov     ebx, edi
    00101dc5  xor     ebx, 0x686f767d
    00101dcb  mov     ecx, ebx
    00101dcd  movzx   edi, bl
    00101dd0  shr     ecx, 0x18
    00101dd3  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101dd7  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00101ddb  shl     ecx, 0x18
    00101dde  xor     ecx, edi
    00101de0  mov     edi, ebx
    00101de2  shr     edi, 0x10
    00101de5  movzx   edi, dil
    00101de9  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101ded  shl     edi, 0x10
    00101df0  xor     ecx, edi
    00101df2  movzx   edi, bh
    00101df5  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101df9  shl     edi, 0x8
    00101dfc  xor     ecx, edi
    00101dfe  mov     r11d, ecx
    00101e01  xor     esi, ecx
    00101e03  mov     edi, ecx
    00101e05  rol     r11d, 0xd
    00101e09  ror     edi, 0x9
    00101e0c  mov     ecx, r11d
    00101e0f  xor     ecx, esi
    00101e11  mov     esi, r8d
    00101e14  xor     edi, ecx
    00101e16  xor     esi, edi
    00101e18  mov     dword ptr [rax + 0x58], edi
    00101e1b  xor     esi, r9d
    00101e1e  xor     esi, 0x848b9299
    00101e24  mov     ecx, esi
    00101e26  mov     ebx, esi
    00101e28  movzx   esi, sil
    00101e2c  shr     ecx, 0x18
    00101e2f  movzx   esi, byte ptr [rdx + rsi*0x1]
    00101e33  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00101e37  shl     ecx, 0x18
    00101e3a  xor     ecx, esi
    00101e3c  mov     esi, ebx
    00101e3e  shr     esi, 0x10
    00101e41  movzx   esi, sil
    00101e45  movzx   esi, byte ptr [rdx + rsi*0x1]
    00101e49  shl     esi, 0x10
    00101e4c  xor     ecx, esi
    00101e4e  movzx   esi, bh
    00101e51  movzx   esi, byte ptr [rdx + rsi*0x1]
    00101e55  shl     esi, 0x8
    00101e58  xor     ecx, esi
    00101e5a  mov     r11d, ecx
    00101e5d  xor     r10d, ecx
    00101e60  mov     esi, ecx
    00101e62  rol     r11d, 0xd
    00101e66  ror     esi, 0x9
    00101e69  mov     ecx, r11d
    00101e6c  xor     ecx, r10d
    00101e6f  mov     r10d, r9d
    00101e72  xor     esi, ecx
    00101e74  xor     r10d, esi
    00101e77  mov     dword ptr [rax + 0x5c], esi
    00101e7a  xor     r10d, edi
    00101e7d  mov     ebx, r10d
    00101e80  xor     ebx, 0xa0a7aeb5
    00101e86  mov     ecx, ebx
    00101e88  movzx   r10d, bl
    00101e8c  shr     ecx, 0x18
    00101e8f  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101e94  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00101e98  shl     ecx, 0x18
    00101e9b  xor     ecx, r10d
    00101e9e  mov     r10d, ebx
    00101ea1  movzx   ebx, bh
    00101ea4  shr     r10d, 0x10
    00101ea8  movzx   r10d, r10b
    00101eac  movzx   r10d, byte ptr [rdx + r10*0x1]
    00101eb1  shl     r10d, 0x10
    00101eb5  xor     ecx, r10d
    00101eb8  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00101ebd  shl     r10d, 0x8
    00101ec1  xor     ecx, r10d
    00101ec4  mov     r10d, ecx
    00101ec7  xor     r8d, ecx
    00101eca  mov     r11d, ecx
    00101ecd  rol     r10d, 0xd
    00101ed1  ror     r11d, 0x9
    00101ed5  mov     ecx, r10d
    00101ed8  xor     ecx, r8d
    00101edb  mov     r8d, edi
    00101ede  xor     r11d, ecx
    00101ee1  xor     r8d, r11d
    00101ee4  mov     dword ptr [rax + 0x60], r11d
    00101ee8  xor     r8d, esi
    00101eeb  mov     ebx, r8d
    00101eee  xor     ebx, 0xbcc3cad1
    00101ef4  mov     ecx, ebx
    00101ef6  movzx   r8d, bl
    00101efa  shr     ecx, 0x18
    00101efd  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101f02  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00101f06  shl     ecx, 0x18
    00101f09  xor     ecx, r8d
    00101f0c  mov     r8d, ebx
    00101f0f  movzx   ebx, bh
    00101f12  shr     r8d, 0x10
    00101f16  movzx   r8d, r8b
    00101f1a  movzx   r8d, byte ptr [rdx + r8*0x1]
    00101f1f  shl     r8d, 0x10
    00101f23  xor     ecx, r8d
    00101f26  movzx   r8d, byte ptr [rdx + rbx*0x1]
    00101f2b  shl     r8d, 0x8
    00101f2f  xor     ecx, r8d
    00101f32  mov     r10d, ecx
    00101f35  xor     r9d, ecx
    00101f38  mov     r8d, ecx
    00101f3b  rol     r10d, 0xd
    00101f3f  ror     r8d, 0x9
    00101f43  mov     ecx, r10d
    00101f46  xor     ecx, r9d
    00101f49  mov     r9d, esi
    00101f4c  xor     r8d, ecx
    00101f4f  xor     r9d, r8d
    00101f52  mov     dword ptr [rax + 0x64], r8d
    00101f56  xor     r9d, r11d
    00101f59  mov     ebx, r9d
    00101f5c  xor     ebx, 0xd8dfe6ed
    00101f62  mov     ecx, ebx
    00101f64  movzx   r9d, bl
    00101f68  shr     ecx, 0x18
    00101f6b  movzx   r9d, byte ptr [rdx + r9*0x1]
    00101f70  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00101f74  shl     ecx, 0x18
    00101f77  xor     ecx, r9d
    00101f7a  mov     r9d, ebx
    00101f7d  movzx   ebx, bh
    00101f80  shr     r9d, 0x10
    00101f84  movzx   r9d, r9b
    00101f88  movzx   r9d, byte ptr [rdx + r9*0x1]
    00101f8d  shl     r9d, 0x10
    00101f91  xor     ecx, r9d
    00101f94  movzx   r9d, byte ptr [rdx + rbx*0x1]
    00101f99  shl     r9d, 0x8
    00101f9d  xor     ecx, r9d
    00101fa0  mov     r10d, ecx
    00101fa3  xor     edi, ecx
    00101fa5  mov     r9d, ecx
    00101fa8  rol     r10d, 0xd
    00101fac  ror     r9d, 0x9
    00101fb0  mov     ecx, r10d
    00101fb3  xor     ecx, edi
    00101fb5  mov     edi, r11d
    00101fb8  xor     r9d, ecx
    00101fbb  xor     edi, r9d
    00101fbe  mov     dword ptr [rax + 0x68], r9d
    00101fc2  xor     edi, r8d
    00101fc5  mov     ebx, edi
    00101fc7  xor     ebx, 0xf4fb0209
    00101fcd  mov     ecx, ebx
    00101fcf  movzx   edi, bl
    00101fd2  shr     ecx, 0x18
    00101fd5  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101fd9  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00101fdd  shl     ecx, 0x18
    00101fe0  xor     ecx, edi
    00101fe2  mov     edi, ebx
    00101fe4  shr     edi, 0x10
    00101fe7  movzx   edi, dil
    00101feb  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101fef  shl     edi, 0x10
    00101ff2  xor     ecx, edi
    00101ff4  movzx   edi, bh
    00101ff7  movzx   edi, byte ptr [rdx + rdi*0x1]
    00101ffb  shl     edi, 0x8
    00101ffe  xor     ecx, edi
    00102000  mov     r10d, ecx
    00102003  xor     esi, ecx
    00102005  mov     edi, ecx
    00102007  rol     r10d, 0xd
    0010200b  ror     edi, 0x9
    0010200e  mov     ecx, r10d
    00102011  xor     ecx, esi
    00102013  xor     edi, ecx
    00102015  mov     ecx, r8d
    00102018  xor     ecx, edi
    0010201a  mov     dword ptr [rax + 0x6c], edi
    0010201d  xor     ecx, r9d
    00102020  xor     ecx, 0x10171e25
    00102026  mov     esi, ecx
    00102028  shr     esi, 0x18
    0010202b  movzx   r10d, byte ptr [rdx + rsi*0x1]
    00102030  movzx   esi, cl
    00102033  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102037  shl     r10d, 0x18
    0010203b  xor     r10d, esi
    0010203e  mov     esi, ecx
    00102040  movzx   ecx, ch
    00102043  shr     esi, 0x10
    00102046  movzx   ecx, byte ptr [rdx + rcx*0x1]
    0010204a  movzx   esi, sil
    0010204e  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102052  shl     ecx, 0x8
    00102055  shl     esi, 0x10
    00102058  xor     r10d, esi
    0010205b  xor     r10d, ecx
    0010205e  mov     ecx, r9d
    00102061  mov     ebx, r10d
    00102064  xor     r11d, r10d
    00102067  mov     esi, r10d
    0010206a  rol     ebx, 0xd
    0010206d  ror     esi, 0x9
    00102070  xor     ebx, r11d
    00102073  xor     esi, ebx
    00102075  pop     rbx
    00102076  pop     rbp
    00102077  xor     ecx, esi
    00102079  mov     dword ptr [rax + 0x70], esi
    0010207c  pop     r12
    0010207e  xor     ecx, edi
    00102080  xor     ecx, 0x2c333a41
    00102086  mov     r10d, ecx
    00102089  movzx   r11d, cl
    0010208d  shr     r10d, 0x18
    00102091  movzx   r11d, byte ptr [rdx + r11*0x1]
    00102096  movzx   r10d, byte ptr [rdx + r10*0x1]
    0010209b  shl     r10d, 0x18
    0010209f  xor     r10d, r11d
    001020a2  mov     r11d, ecx
    001020a5  movzx   ecx, ch
    001020a8  shr     r11d, 0x10
    001020ac  movzx   ecx, byte ptr [rdx + rcx*0x1]
    001020b0  movzx   r11d, r11b
    001020b4  movzx   r11d, byte ptr [rdx + r11*0x1]
    001020b9  shl     ecx, 0x8
    001020bc  shl     r11d, 0x10
    001020c0  xor     r10d, r11d
    001020c3  xor     r10d, ecx
    001020c6  xor     r8d, r10d
    001020c9  mov     ecx, r10d
    001020cc  rol     r10d, 0xd
    001020d0  ror     ecx, 0x9
    001020d3  xor     r8d, r10d
    001020d6  xor     r8d, ecx
    001020d9  mov     ecx, edi
    001020db  xor     ecx, r8d
    001020de  mov     dword ptr [rax + 0x74], r8d
    001020e2  xor     ecx, esi
    001020e4  xor     ecx, 0x484f565d
    001020ea  mov     r10d, ecx
    001020ed  movzx   r11d, cl
    001020f1  shr     r10d, 0x18
    001020f5  movzx   r11d, byte ptr [rdx + r11*0x1]
    001020fa  movzx   r10d, byte ptr [rdx + r10*0x1]
    001020ff  shl     r10d, 0x18
    00102103  xor     r10d, r11d
    00102106  mov     r11d, ecx
    00102109  movzx   ecx, ch
    0010210c  shr     r11d, 0x10
    00102110  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00102114  movzx   r11d, r11b
    00102118  movzx   r11d, byte ptr [rdx + r11*0x1]
    0010211d  shl     ecx, 0x8
    00102120  shl     r11d, 0x10
    00102124  xor     r10d, r11d
    00102127  xor     r10d, ecx
    0010212a  xor     r9d, r10d
    0010212d  mov     ecx, r10d
    00102130  rol     r10d, 0xd
    00102134  ror     ecx, 0x9
    00102137  xor     r9d, r10d
    0010213a  xor     r9d, ecx
    0010213d  xor     esi, r9d
    00102140  mov     dword ptr [rax + 0x78], r9d
    00102144  mov     ecx, esi
    00102146  xor     ecx, r8d
    00102149  xor     ecx, 0x646b7279
    0010214f  mov     esi, ecx
    00102151  movzx   r8d, cl
    00102155  shr     esi, 0x18
    00102158  movzx   r8d, byte ptr [rdx + r8*0x1]
    0010215d  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102161  shl     esi, 0x18
    00102164  xor     esi, r8d
    00102167  mov     r8d, ecx
    0010216a  movzx   ecx, ch
    0010216d  shr     r8d, 0x10
    00102171  movzx   r8d, r8b
    00102175  movzx   r8d, byte ptr [rdx + r8*0x1]
    0010217a  movzx   edx, byte ptr [rdx + rcx*0x1]
    0010217e  shl     r8d, 0x10
    00102182  shl     edx, 0x8
    00102185  xor     esi, r8d
    00102188  xor     edx, esi
    0010218a  mov     ecx, edx
    0010218c  xor     edi, edx
    0010218e  rol     edx, 0xd
    00102191  ror     ecx, 0x9
    00102194  xor     edi, edx
    00102196  xor     edi, ecx
    00102198  mov     dword ptr [rax + 0x7c], edi
    0010219b  pop     r13
    0010219d  pop     r14
    0010219f  pop     r15
    001021a1  ret     
    001021a8  shl     r15d, 0x18
    001021ac  shl     ecx, 0x10
    001021af  lea     edx, [r15 + r14*0x1 + -0x10325477]
    001021b7  shl     r13d, 0x18
    001021bb  shl     r9d, 0x10
    001021bf  shl     r8d, 0x8
    001021c3  add     ecx, edx
    001021c5  lea     edx, [r13 + r12*0x1 + -0x67452302]
    001021cd  shl     ebp, 0x18
    001021d0  shl     edi, 0x10
    001021d3  add     edx, r9d
    001021d6  shl     esi, 0x8
    001021d9  shl     r11d, 0x18
    001021dd  add     r8d, edx
    001021e0  lea     edx, [rbp + rbx*0x1 + 0x10325476]
    001021e7  shl     r10d, 0x8
    001021eb  add     edx, edi
    001021ed  add     ecx, r10d
    001021f0  add     esi, edx
    001021f2  movzx   edx, byte ptr [rsp + -0x1]
    001021f7  lea     edi, [r11 + rdx*0x1 + 0x500cda57]
    001021ff  movzx   edx, byte ptr [rsp + -0x3]
    00102204  shl     edx, 0x10
    00102207  add     edi, edx
    00102209  movzx   edx, byte ptr [rsp + -0x2]
    0010220e  shl     edx, 0x8
    00102211  add     edi, edx
    00102213  add     edi, ecx
    00102215  mov     dword ptr [rax], edi
    00102217  mov     edx, dword ptr [0x00187240]
    0010221d  test    edx, edx
    0010221f  jnz     0x00101502
    00102225  lea     edx, [rcx + r8*0x1 + -0x3e423112]
    0010222d  lea     ecx, [r8 + rsi*0x1 + 0x4787c62a]
    00102235  add     esi, edi
    00102237  lea     r9d, [rsi + -0x2b96aff]
    0010223e  lea     r8d, [rdi + rdx*0x1 + -0x74bb0851]
    00102246  mov     dword ptr [rax + 0x4], edx
    00102249  lea     edi, [rcx + r9*0x1]
    0010224d  lea     edx, [rdx + rcx*0x1 + -0x76a32842]
    00102254  mov     dword ptr [rax + 0x8], ecx
    00102257  lea     r10d, [rdi + -0x2678e6d]
    0010225e  lea     ecx, [r8 + rdx*0x1 + -0x3fbf4cc0]
    00102266  mov     dword ptr [rax + 0xc], r9d
    0010226a  mov     dword ptr [rax + 0x10], r8d
    0010226e  lea     r9d, [rsi + r8*0x1 + 0x46fa9d22]
    00102276  lea     r8d, [rdx + r10*0x1]
    0010227a  mov     dword ptr [rax + 0x18], r10d
    0010227e  lea     r10d, [r8 + -0x16493856]
    00102285  lea     esi, [rdi + r9*0x1 + -0x237a1a]
    0010228d  lea     edi, [rcx + r10*0x1]
    00102291  add     r8d, esi
    00102294  mov     dword ptr [rax + 0x14], edx
    00102297  lea     edx, [r9 + rcx*0x1 + -0x182c0438]
    0010229f  mov     dword ptr [rax + 0x24], r10d
    001022a3  lea     r10d, [rdi + -0x3cc8f82a]
    001022aa  mov     dword ptr [rax + 0x1c], r9d
    001022ae  lea     r9d, [r8 + 0x2f10dc97]
    001022b5  mov     dword ptr [rax + 0x20], ecx
    001022b8  lea     ecx, [rsi + rdx*0x1 + -0x3105c08]
    001022bf  add     edi, r9d
    001022c2  mov     dword ptr [rax + 0x28], esi
    001022c5  lea     esi, [rdx + r10*0x1]
    001022c9  mov     dword ptr [rax + 0x30], r10d
    001022cd  lea     r10d, [rsi + -0x72d5b376]
    001022d4  mov     dword ptr [rax + 0x2c], edx
    001022d7  lea     edx, [rcx + r8*0x1 + 0x2cf614a3]
    001022df  mov     dword ptr [rax + 0x34], r9d
    001022e3  lea     r9d, [rdi + 0x4aa8fe57]
    001022ea  lea     edi, [rdx + rdi*0x1 + 0x354a2651]
    001022f1  mov     dword ptr [rax + 0x38], ecx
    001022f4  add     ecx, r10d
    001022f7  add     esi, r9d
    001022fa  lea     r8d, [rcx + 0x4bdecfa9]
    00102301  mov     dword ptr [rax + 0x40], r9d
    00102305  lea     r9d, [rsi + 0x4bea08fa]
    0010230c  mov     dword ptr [rax + 0x44], edx
    0010230f  add     edx, r8d
    00102312  add     ecx, r9d
    00102315  lea     esi, [rdi + rsi*0x1 + 0x10965f5f]
    0010231c  mov     dword ptr [rax + 0x48], r8d
    00102320  lea     r8d, [rdx + 0x4881d05]
    00102327  mov     dword ptr [rax + 0x4c], r9d
    0010232b  lea     r9d, [rcx + 0x32ba698e]
    00102332  lea     ecx, [rsi + rcx*0x1 + -0x3e38c9e0]
    00102339  mov     dword ptr [rax + 0x50], edi
    0010233c  add     edi, r8d
    0010233f  add     edx, r9d
    00102342  mov     dword ptr [rax + 0x54], r8d
    00102346  lea     r8d, [rdi + 0x432aff97]
    0010234d  mov     dword ptr [rax + 0x58], r9d
    00102351  lea     r9d, [rdx + 0x11bbd3e]
    00102358  lea     edx, [rcx + rdx*0x1 + 0x4f23cedf]
    0010235f  mov     dword ptr [rax + 0x5c], esi
    00102362  add     esi, r8d
    00102365  lea     edi, [rdi + r9*0x1 + 0x4157e677]
    0010236d  mov     dword ptr [rax + 0x60], r8d
    00102371  lea     r8d, [rsi + -0x7a7ba22f]
    00102378  mov     dword ptr [rax + 0x70], edi
    0010237b  lea     edi, [rsi + rdi*0x1 + 0x710b3162]
    00102382  mov     dword ptr [rax + 0x74], edx
    00102385  lea     edx, [rcx + r8*0x1 + -0x42c50dcb]
    0010238d  mov     dword ptr [rax + 0x3c], r10d
    00102391  mov     dword ptr [rax + 0x64], r9d
    00102395  mov     dword ptr [rax + 0x68], ecx
    00102398  mov     dword ptr [rax + 0x6c], r8d
    0010239c  mov     dword ptr [rax + 0x78], edx
    0010239f  mov     dword ptr [rax + 0x7c], edi
    001023a2  pop     rbx
    001023a3  pop     rbp
    001023a4  pop     r12
    001023a6  pop     r13
    001023a8  pop     r14
    001023aa  pop     r15
    001023ac  ret     

sms4_set_decrypt_key:
    001023b0  endbr64 
    001023b4  push    r15
    001023b6  mov     rdx, rsi
    001023b9  cmp     dword ptr [0x00187240], 0x0
    001023c0  mov     rax, rdi
    001023c3  push    r14
    001023c5  push    r13
    001023c7  push    r12
    001023c9  push    rbp
    001023ca  push    rbx
    001023cb  movzx   ecx, byte ptr [rsi + 0x1]
    001023cf  movzx   ebx, byte ptr [rsi + 0x3]
    001023d3  movzx   r11d, byte ptr [rsi]
    001023d7  movzx   r15d, byte ptr [rsi + 0x4]
    001023dc  movzx   r10d, byte ptr [rsi + 0x6]
    001023e1  movzx   r14d, byte ptr [rsi + 0x7]
    001023e6  movzx   r13d, byte ptr [rsi + 0x8]
    001023eb  mov     byte ptr [rsp + -0xb], cl
    001023ef  movzx   ecx, byte ptr [rsi + 0x2]
    001023f3  movzx   r9d, byte ptr [rsi + 0x9]
    001023f8  mov     byte ptr [rsp + -0x9], bl
    001023fc  movzx   r8d, byte ptr [rsi + 0xa]
    00102401  movzx   r12d, byte ptr [rsi + 0xb]
    00102406  movzx   ebp, byte ptr [rsi + 0xc]
    0010240a  movzx   edi, byte ptr [rsi + 0xd]
    0010240e  mov     byte ptr [rsp + -0xa], cl
    00102412  movzx   ebx, byte ptr [rdx + 0xf]
    00102416  movzx   ecx, byte ptr [rsi + 0x5]
    0010241a  movzx   esi, byte ptr [rsi + 0xe]
    0010241e  jz      0x001030e0
    00102424  mov     r8d, dword ptr [rdx + 0x4]
    00102428  mov     r10d, dword ptr [rdx + 0xc]
    0010242c  mov     r9d, dword ptr [rdx + 0x8]
    00102430  mov     edi, dword ptr [rdx]
    00102432  lea     rdx, [0x107020]
    00102439  bswap   r8d
    0010243c  xor     r8d, 0x56aa3350
    00102443  bswap   r10d
    00102446  xor     r10d, 0xb27022dc
    0010244d  mov     esi, r8d
    00102450  bswap   r9d
    00102453  xor     r9d, 0x677d9197
    0010245a  bswap   edi
    0010245c  xor     esi, r10d
    0010245f  mov     ebx, r9d
    00102462  xor     esi, r9d
    00102465  xor     ebx, r10d
    00102468  mov     ecx, esi
    0010246a  shr     esi, 0x18
    0010246d  xor     ecx, 0x70e15
    00102473  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102477  movzx   r11d, cl
    0010247b  movzx   r11d, byte ptr [rdx + r11*0x1]
    00102480  shl     esi, 0x18
    00102483  xor     esi, r11d
    00102486  mov     r11d, ecx
    00102489  movzx   ecx, ch
    0010248c  shr     r11d, 0x10
    00102490  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00102494  movzx   r11d, r11b
    00102498  movzx   r11d, byte ptr [rdx + r11*0x1]
    0010249d  shl     ecx, 0x8
    001024a0  shl     r11d, 0x10
    001024a4  xor     esi, r11d
    001024a7  xor     esi, ecx
    001024a9  mov     ecx, esi
    001024ab  ror     ecx, 0x9
    001024ae  xor     ecx, edi
    001024b0  xor     ecx, esi
    001024b2  rol     esi, 0xd
    001024b5  xor     ecx, esi
    001024b7  xor     ecx, 0xa3b1bac6
    001024bd  xor     ebx, ecx
    001024bf  mov     dword ptr [rax + 0x7c], ecx
    001024c2  xor     ebx, 0x1c232a31
    001024c8  mov     esi, ebx
    001024ca  movzx   edi, bl
    001024cd  shr     esi, 0x18
    001024d0  movzx   edi, byte ptr [rdx + rdi*0x1]
    001024d4  movzx   esi, byte ptr [rdx + rsi*0x1]
    001024d8  shl     esi, 0x18
    001024db  xor     esi, edi
    001024dd  mov     edi, ebx
    001024df  movzx   ebx, bh
    001024e2  shr     edi, 0x10
    001024e5  movzx   edi, dil
    001024e9  movzx   edi, byte ptr [rdx + rdi*0x1]
    001024ed  shl     edi, 0x10
    001024f0  xor     esi, edi
    001024f2  movzx   edi, byte ptr [rdx + rbx*0x1]
    001024f6  mov     ebx, r10d
    001024f9  shl     edi, 0x8
    001024fc  xor     esi, edi
    001024fe  mov     edi, esi
    00102500  mov     r11d, esi
    00102503  ror     edi, 0x9
    00102506  rol     r11d, 0xd
    0010250a  xor     r8d, esi
    0010250d  mov     esi, r11d
    00102510  xor     esi, r8d
    00102513  xor     edi, esi
    00102515  xor     ebx, edi
    00102517  mov     dword ptr [rax + 0x78], edi
    0010251a  xor     ebx, ecx
    0010251c  xor     ebx, 0x383f464d
    00102522  mov     esi, ebx
    00102524  movzx   r8d, bl
    00102528  shr     esi, 0x18
    0010252b  movzx   r8d, byte ptr [rdx + r8*0x1]
    00102530  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102534  shl     esi, 0x18
    00102537  xor     esi, r8d
    0010253a  mov     r8d, ebx
    0010253d  movzx   ebx, bh
    00102540  shr     r8d, 0x10
    00102544  movzx   r8d, r8b
    00102548  movzx   r8d, byte ptr [rdx + r8*0x1]
    0010254d  shl     r8d, 0x10
    00102551  xor     esi, r8d
    00102554  movzx   r8d, byte ptr [rdx + rbx*0x1]
    00102559  mov     ebx, ecx
    0010255b  shl     r8d, 0x8
    0010255f  xor     esi, r8d
    00102562  mov     r11d, esi
    00102565  xor     r9d, esi
    00102568  mov     r8d, esi
    0010256b  rol     r11d, 0xd
    0010256f  ror     r8d, 0x9
    00102573  mov     esi, r11d
    00102576  xor     esi, r9d
    00102579  xor     r8d, esi
    0010257c  xor     ebx, r8d
    0010257f  mov     dword ptr [rax + 0x74], r8d
    00102583  xor     ebx, edi
    00102585  xor     ebx, 0x545b6269
    0010258b  mov     esi, ebx
    0010258d  movzx   r9d, bl
    00102591  shr     esi, 0x18
    00102594  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102599  movzx   esi, byte ptr [rdx + rsi*0x1]
    0010259d  shl     esi, 0x18
    001025a0  xor     esi, r9d
    001025a3  mov     r9d, ebx
    001025a6  movzx   ebx, bh
    001025a9  shr     r9d, 0x10
    001025ad  movzx   r9d, r9b
    001025b1  movzx   r9d, byte ptr [rdx + r9*0x1]
    001025b6  shl     r9d, 0x10
    001025ba  xor     esi, r9d
    001025bd  movzx   r9d, byte ptr [rdx + rbx*0x1]
    001025c2  mov     ebx, edi
    001025c4  shl     r9d, 0x8
    001025c8  xor     esi, r9d
    001025cb  mov     r9d, esi
    001025ce  mov     r11d, esi
    001025d1  ror     r9d, 0x9
    001025d5  rol     r11d, 0xd
    001025d9  xor     r10d, esi
    001025dc  mov     esi, r11d
    001025df  xor     esi, r10d
    001025e2  xor     r9d, esi
    001025e5  xor     ebx, r9d
    001025e8  mov     dword ptr [rax + 0x70], r9d
    001025ec  xor     ebx, r8d
    001025ef  xor     ebx, 0x70777e85
    001025f5  mov     esi, ebx
    001025f7  movzx   r10d, bl
    001025fb  shr     esi, 0x18
    001025fe  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102603  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102607  shl     esi, 0x18
    0010260a  xor     esi, r10d
    0010260d  mov     r10d, ebx
    00102610  movzx   ebx, bh
    00102613  shr     r10d, 0x10
    00102617  movzx   r10d, r10b
    0010261b  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102620  shl     r10d, 0x10
    00102624  xor     esi, r10d
    00102627  movzx   r10d, byte ptr [rdx + rbx*0x1]
    0010262c  mov     ebx, r8d
    0010262f  shl     r10d, 0x8
    00102633  xor     esi, r10d
    00102636  mov     r10d, esi
    00102639  mov     r11d, esi
    0010263c  xor     ecx, esi
    0010263e  rol     r10d, 0xd
    00102642  ror     r11d, 0x9
    00102646  mov     esi, r10d
    00102649  xor     esi, ecx
    0010264b  mov     ecx, r11d
    0010264e  xor     ecx, esi
    00102650  xor     ebx, ecx
    00102652  mov     dword ptr [rax + 0x6c], ecx
    00102655  xor     ebx, r9d
    00102658  xor     ebx, 0x8c939aa1
    0010265e  mov     esi, ebx
    00102660  movzx   r10d, bl
    00102664  shr     esi, 0x18
    00102667  movzx   r10d, byte ptr [rdx + r10*0x1]
    0010266c  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102670  shl     esi, 0x18
    00102673  xor     esi, r10d
    00102676  mov     r10d, ebx
    00102679  movzx   ebx, bh
    0010267c  shr     r10d, 0x10
    00102680  movzx   r10d, r10b
    00102684  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102689  shl     r10d, 0x10
    0010268d  xor     esi, r10d
    00102690  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00102695  mov     ebx, r9d
    00102698  shl     r10d, 0x8
    0010269c  xor     esi, r10d
    0010269f  mov     r10d, esi
    001026a2  mov     r11d, esi
    001026a5  ror     r10d, 0x9
    001026a9  rol     r11d, 0xd
    001026ad  xor     edi, esi
    001026af  mov     esi, r11d
    001026b2  xor     esi, edi
    001026b4  xor     r10d, esi
    001026b7  xor     ebx, r10d
    001026ba  mov     dword ptr [rax + 0x68], r10d
    001026be  xor     ebx, ecx
    001026c0  xor     ebx, 0xa8afb6bd
    001026c6  mov     esi, ebx
    001026c8  shr     esi, 0x18
    001026cb  movzx   edi, byte ptr [rdx + rsi*0x1]
    001026cf  movzx   esi, bl
    001026d2  movzx   esi, byte ptr [rdx + rsi*0x1]
    001026d6  shl     edi, 0x18
    001026d9  xor     edi, esi
    001026db  mov     esi, ebx
    001026dd  movzx   ebx, bh
    001026e0  shr     esi, 0x10
    001026e3  movzx   esi, sil
    001026e7  movzx   esi, byte ptr [rdx + rsi*0x1]
    001026eb  shl     esi, 0x10
    001026ee  xor     edi, esi
    001026f0  movzx   esi, byte ptr [rdx + rbx*0x1]
    001026f4  mov     ebx, ecx
    001026f6  shl     esi, 0x8
    001026f9  xor     edi, esi
    001026fb  mov     r11d, edi
    001026fe  xor     r8d, edi
    00102701  mov     esi, edi
    00102703  rol     r11d, 0xd
    00102707  ror     esi, 0x9
    0010270a  mov     edi, r11d
    0010270d  xor     edi, r8d
    00102710  xor     esi, edi
    00102712  xor     ebx, esi
    00102714  mov     dword ptr [rax + 0x64], esi
    00102717  xor     ebx, r10d
    0010271a  xor     ebx, 0xc4cbd2d9
    00102720  mov     edi, ebx
    00102722  shr     edi, 0x18
    00102725  movzx   r8d, byte ptr [rdx + rdi*0x1]
    0010272a  movzx   edi, bl
    0010272d  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102731  shl     r8d, 0x18
    00102735  xor     r8d, edi
    00102738  mov     edi, ebx
    0010273a  movzx   ebx, bh
    0010273d  shr     edi, 0x10
    00102740  movzx   edi, dil
    00102744  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102748  shl     edi, 0x10
    0010274b  xor     r8d, edi
    0010274e  movzx   edi, byte ptr [rdx + rbx*0x1]
    00102752  mov     ebx, r10d
    00102755  shl     edi, 0x8
    00102758  xor     r8d, edi
    0010275b  mov     edi, r8d
    0010275e  mov     r11d, r8d
    00102761  ror     edi, 0x9
    00102764  rol     r11d, 0xd
    00102768  xor     r9d, r8d
    0010276b  xor     r11d, r9d
    0010276e  xor     edi, r11d
    00102771  xor     ebx, edi
    00102773  mov     dword ptr [rax + 0x60], edi
    00102776  xor     ebx, esi
    00102778  xor     ebx, 0xe0e7eef5
    0010277e  mov     r8d, ebx
    00102781  movzx   r9d, bl
    00102785  shr     r8d, 0x18
    00102789  movzx   r9d, byte ptr [rdx + r9*0x1]
    0010278e  movzx   r8d, byte ptr [rdx + r8*0x1]
    00102793  shl     r8d, 0x18
    00102797  xor     r8d, r9d
    0010279a  mov     r9d, ebx
    0010279d  movzx   ebx, bh
    001027a0  shr     r9d, 0x10
    001027a4  movzx   r9d, r9b
    001027a8  movzx   r9d, byte ptr [rdx + r9*0x1]
    001027ad  shl     r9d, 0x10
    001027b1  xor     r8d, r9d
    001027b4  movzx   r9d, byte ptr [rdx + rbx*0x1]
    001027b9  mov     ebx, esi
    001027bb  shl     r9d, 0x8
    001027bf  xor     r8d, r9d
    001027c2  mov     r11d, r8d
    001027c5  xor     ecx, r8d
    001027c8  mov     r9d, r8d
    001027cb  rol     r11d, 0xd
    001027cf  ror     r9d, 0x9
    001027d3  xor     ecx, r11d
    001027d6  xor     r9d, ecx
    001027d9  xor     ebx, r9d
    001027dc  mov     dword ptr [rax + 0x5c], r9d
    001027e0  xor     ebx, edi
    001027e2  xor     ebx, 0xfc030a11
    001027e8  mov     ecx, ebx
    001027ea  movzx   r8d, bl
    001027ee  shr     ecx, 0x18
    001027f1  movzx   r8d, byte ptr [rdx + r8*0x1]
    001027f6  movzx   ecx, byte ptr [rdx + rcx*0x1]
    001027fa  shl     ecx, 0x18
    001027fd  xor     ecx, r8d
    00102800  mov     r8d, ebx
    00102803  movzx   ebx, bh
    00102806  shr     r8d, 0x10
    0010280a  movzx   r8d, r8b
    0010280e  movzx   r8d, byte ptr [rdx + r8*0x1]
    00102813  shl     r8d, 0x10
    00102817  xor     ecx, r8d
    0010281a  movzx   r8d, byte ptr [rdx + rbx*0x1]
    0010281f  mov     ebx, edi
    00102821  shl     r8d, 0x8
    00102825  xor     ecx, r8d
    00102828  mov     r8d, ecx
    0010282b  mov     r11d, ecx
    0010282e  ror     r8d, 0x9
    00102832  rol     r11d, 0xd
    00102836  xor     r10d, ecx
    00102839  mov     ecx, r11d
    0010283c  xor     ecx, r10d
    0010283f  xor     r8d, ecx
    00102842  xor     ebx, r8d
    00102845  mov     dword ptr [rax + 0x58], r8d
    00102849  xor     ebx, r9d
    0010284c  xor     ebx, 0x181f262d
    00102852  mov     ecx, ebx
    00102854  movzx   r10d, bl
    00102858  shr     ecx, 0x18
    0010285b  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102860  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00102864  shl     ecx, 0x18
    00102867  xor     ecx, r10d
    0010286a  mov     r10d, ebx
    0010286d  movzx   ebx, bh
    00102870  shr     r10d, 0x10
    00102874  movzx   r10d, r10b
    00102878  movzx   r10d, byte ptr [rdx + r10*0x1]
    0010287d  shl     r10d, 0x10
    00102881  xor     ecx, r10d
    00102884  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00102889  mov     ebx, r8d
    0010288c  shl     r10d, 0x8
    00102890  xor     ecx, r10d
    00102893  mov     r11d, ecx
    00102896  xor     esi, ecx
    00102898  mov     r10d, ecx
    0010289b  rol     r11d, 0xd
    0010289f  ror     r10d, 0x9
    001028a3  mov     ecx, r11d
    001028a6  xor     ecx, esi
    001028a8  xor     r10d, ecx
    001028ab  mov     ecx, r9d
    001028ae  xor     ecx, r10d
    001028b1  mov     dword ptr [rax + 0x54], r10d
    001028b5  xor     ecx, r8d
    001028b8  xor     ecx, 0x343b4249
    001028be  mov     esi, ecx
    001028c0  movzx   r11d, cl
    001028c4  shr     esi, 0x18
    001028c7  movzx   r11d, byte ptr [rdx + r11*0x1]
    001028cc  movzx   esi, byte ptr [rdx + rsi*0x1]
    001028d0  shl     esi, 0x18
    001028d3  xor     esi, r11d
    001028d6  mov     r11d, ecx
    001028d9  movzx   ecx, ch
    001028dc  shr     r11d, 0x10
    001028e0  movzx   ecx, byte ptr [rdx + rcx*0x1]
    001028e4  movzx   r11d, r11b
    001028e8  movzx   r11d, byte ptr [rdx + r11*0x1]
    001028ed  shl     ecx, 0x8
    001028f0  shl     r11d, 0x10
    001028f4  xor     esi, r11d
    001028f7  xor     esi, ecx
    001028f9  mov     ecx, esi
    001028fb  mov     r11d, esi
    001028fe  ror     ecx, 0x9
    00102901  rol     r11d, 0xd
    00102905  xor     edi, esi
    00102907  mov     esi, r11d
    0010290a  xor     esi, edi
    0010290c  xor     ecx, esi
    0010290e  xor     ebx, ecx
    00102910  mov     dword ptr [rax + 0x50], ecx
    00102913  xor     ebx, r10d
    00102916  xor     ebx, 0x50575e65
    0010291c  mov     esi, ebx
    0010291e  shr     esi, 0x18
    00102921  movzx   edi, byte ptr [rdx + rsi*0x1]
    00102925  movzx   esi, bl
    00102928  movzx   esi, byte ptr [rdx + rsi*0x1]
    0010292c  shl     edi, 0x18
    0010292f  xor     edi, esi
    00102931  mov     esi, ebx
    00102933  movzx   ebx, bh
    00102936  shr     esi, 0x10
    00102939  movzx   esi, sil
    0010293d  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102941  shl     esi, 0x10
    00102944  xor     edi, esi
    00102946  movzx   esi, byte ptr [rdx + rbx*0x1]
    0010294a  mov     ebx, r10d
    0010294d  shl     esi, 0x8
    00102950  xor     edi, esi
    00102952  mov     r11d, edi
    00102955  xor     r9d, edi
    00102958  mov     esi, edi
    0010295a  rol     r11d, 0xd
    0010295e  ror     esi, 0x9
    00102961  mov     edi, r11d
    00102964  xor     edi, r9d
    00102967  xor     esi, edi
    00102969  xor     ebx, esi
    0010296b  mov     dword ptr [rax + 0x4c], esi
    0010296e  xor     ebx, ecx
    00102970  xor     ebx, 0x6c737a81
    00102976  mov     edi, ebx
    00102978  movzx   r9d, bl
    0010297c  shr     edi, 0x18
    0010297f  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102984  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102988  shl     edi, 0x18
    0010298b  xor     edi, r9d
    0010298e  mov     r9d, ebx
    00102991  movzx   ebx, bh
    00102994  shr     r9d, 0x10
    00102998  movzx   r9d, r9b
    0010299c  movzx   r9d, byte ptr [rdx + r9*0x1]
    001029a1  shl     r9d, 0x10
    001029a5  xor     edi, r9d
    001029a8  movzx   r9d, byte ptr [rdx + rbx*0x1]
    001029ad  mov     ebx, ecx
    001029af  shl     r9d, 0x8
    001029b3  xor     edi, r9d
    001029b6  mov     r9d, edi
    001029b9  mov     r11d, edi
    001029bc  ror     r9d, 0x9
    001029c0  rol     r11d, 0xd
    001029c4  xor     r8d, edi
    001029c7  mov     edi, r11d
    001029ca  xor     edi, r8d
    001029cd  xor     r9d, edi
    001029d0  xor     ebx, r9d
    001029d3  mov     dword ptr [rax + 0x48], r9d
    001029d7  xor     ebx, esi
    001029d9  xor     ebx, 0x888f969d
    001029df  mov     edi, ebx
    001029e1  movzx   r8d, bl
    001029e5  shr     edi, 0x18
    001029e8  movzx   r8d, byte ptr [rdx + r8*0x1]
    001029ed  movzx   edi, byte ptr [rdx + rdi*0x1]
    001029f1  shl     edi, 0x18
    001029f4  xor     edi, r8d
    001029f7  mov     r8d, ebx
    001029fa  movzx   ebx, bh
    001029fd  shr     r8d, 0x10
    00102a01  movzx   r8d, r8b
    00102a05  movzx   r8d, byte ptr [rdx + r8*0x1]
    00102a0a  shl     r8d, 0x10
    00102a0e  xor     edi, r8d
    00102a11  movzx   r8d, byte ptr [rdx + rbx*0x1]
    00102a16  mov     ebx, esi
    00102a18  shl     r8d, 0x8
    00102a1c  xor     edi, r8d
    00102a1f  mov     r11d, edi
    00102a22  xor     r10d, edi
    00102a25  mov     r8d, edi
    00102a28  rol     r11d, 0xd
    00102a2c  ror     r8d, 0x9
    00102a30  mov     edi, r11d
    00102a33  xor     edi, r10d
    00102a36  xor     r8d, edi
    00102a39  xor     ebx, r8d
    00102a3c  mov     dword ptr [rax + 0x44], r8d
    00102a40  xor     ebx, r9d
    00102a43  xor     ebx, 0xa4abb2b9
    00102a49  mov     edi, ebx
    00102a4b  movzx   r10d, bl
    00102a4f  shr     edi, 0x18
    00102a52  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102a57  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102a5b  shl     edi, 0x18
    00102a5e  xor     edi, r10d
    00102a61  mov     r10d, ebx
    00102a64  movzx   ebx, bh
    00102a67  shr     r10d, 0x10
    00102a6b  movzx   r10d, r10b
    00102a6f  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102a74  shl     r10d, 0x10
    00102a78  xor     edi, r10d
    00102a7b  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00102a80  mov     ebx, r9d
    00102a83  shl     r10d, 0x8
    00102a87  xor     edi, r10d
    00102a8a  mov     r10d, edi
    00102a8d  ror     r10d, 0x9
    00102a91  xor     ecx, edi
    00102a93  rol     edi, 0xd
    00102a96  xor     ecx, edi
    00102a98  xor     ecx, r10d
    00102a9b  xor     ebx, ecx
    00102a9d  mov     dword ptr [rax + 0x40], ecx
    00102aa0  xor     ebx, r8d
    00102aa3  xor     ebx, 0xc0c7ced5
    00102aa9  mov     edi, ebx
    00102aab  movzx   r10d, bl
    00102aaf  shr     edi, 0x18
    00102ab2  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102ab7  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102abb  shl     edi, 0x18
    00102abe  xor     edi, r10d
    00102ac1  mov     r10d, ebx
    00102ac4  movzx   ebx, bh
    00102ac7  shr     r10d, 0x10
    00102acb  movzx   r10d, r10b
    00102acf  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102ad4  shl     r10d, 0x10
    00102ad8  xor     edi, r10d
    00102adb  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00102ae0  mov     ebx, r8d
    00102ae3  shl     r10d, 0x8
    00102ae7  xor     edi, r10d
    00102aea  xor     esi, edi
    00102aec  mov     r10d, edi
    00102aef  rol     edi, 0xd
    00102af2  ror     r10d, 0x9
    00102af6  xor     esi, edi
    00102af8  xor     esi, r10d
    00102afb  xor     ebx, esi
    00102afd  mov     dword ptr [rax + 0x3c], esi
    00102b00  xor     ebx, ecx
    00102b02  xor     ebx, 0xdce3eaf1
    00102b08  mov     edi, ebx
    00102b0a  movzx   r10d, bl
    00102b0e  shr     edi, 0x18
    00102b11  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102b16  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102b1a  shl     edi, 0x18
    00102b1d  xor     edi, r10d
    00102b20  mov     r10d, ebx
    00102b23  movzx   ebx, bh
    00102b26  shr     r10d, 0x10
    00102b2a  movzx   r10d, r10b
    00102b2e  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102b33  shl     r10d, 0x10
    00102b37  xor     edi, r10d
    00102b3a  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00102b3f  mov     ebx, ecx
    00102b41  shl     r10d, 0x8
    00102b45  xor     edi, r10d
    00102b48  mov     r10d, edi
    00102b4b  mov     r11d, edi
    00102b4e  ror     r10d, 0x9
    00102b52  rol     r11d, 0xd
    00102b56  xor     r9d, edi
    00102b59  mov     edi, r11d
    00102b5c  xor     edi, r9d
    00102b5f  xor     r10d, edi
    00102b62  xor     ebx, r10d
    00102b65  mov     dword ptr [rax + 0x38], r10d
    00102b69  xor     ebx, esi
    00102b6b  xor     ebx, 0xf8ff060d
    00102b71  mov     edi, ebx
    00102b73  movzx   r9d, bl
    00102b77  shr     edi, 0x18
    00102b7a  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102b7f  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102b83  shl     edi, 0x18
    00102b86  xor     edi, r9d
    00102b89  mov     r9d, ebx
    00102b8c  movzx   ebx, bh
    00102b8f  shr     r9d, 0x10
    00102b93  movzx   r9d, r9b
    00102b97  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102b9c  shl     r9d, 0x10
    00102ba0  xor     edi, r9d
    00102ba3  movzx   r9d, byte ptr [rdx + rbx*0x1]
    00102ba8  mov     ebx, esi
    00102baa  shl     r9d, 0x8
    00102bae  xor     edi, r9d
    00102bb1  mov     r9d, edi
    00102bb4  xor     r8d, edi
    00102bb7  mov     r11d, edi
    00102bba  rol     r9d, 0xd
    00102bbe  ror     r11d, 0x9
    00102bc2  mov     edi, r9d
    00102bc5  xor     edi, r8d
    00102bc8  xor     r11d, edi
    00102bcb  xor     ebx, r11d
    00102bce  mov     dword ptr [rax + 0x34], r11d
    00102bd2  mov     r8d, r11d
    00102bd5  xor     ebx, r10d
    00102bd8  xor     ebx, 0x141b2229
    00102bde  mov     edi, ebx
    00102be0  movzx   r9d, bl
    00102be4  shr     edi, 0x18
    00102be7  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102bec  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102bf0  shl     edi, 0x18
    00102bf3  xor     edi, r9d
    00102bf6  mov     r9d, ebx
    00102bf9  movzx   ebx, bh
    00102bfc  shr     r9d, 0x10
    00102c00  movzx   r9d, r9b
    00102c04  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102c09  shl     r9d, 0x10
    00102c0d  xor     edi, r9d
    00102c10  movzx   r9d, byte ptr [rdx + rbx*0x1]
    00102c15  mov     ebx, r10d
    00102c18  shl     r9d, 0x8
    00102c1c  xor     edi, r9d
    00102c1f  mov     r11d, edi
    00102c22  mov     r9d, edi
    00102c25  ror     r11d, 0x9
    00102c29  rol     r9d, 0xd
    00102c2d  xor     ecx, edi
    00102c2f  mov     edi, r9d
    00102c32  xor     edi, ecx
    00102c34  mov     ecx, r11d
    00102c37  xor     ecx, edi
    00102c39  xor     ebx, ecx
    00102c3b  mov     dword ptr [rax + 0x30], ecx
    00102c3e  xor     ebx, r8d
    00102c41  xor     ebx, 0x30373e45
    00102c47  mov     edi, ebx
    00102c49  movzx   r9d, bl
    00102c4d  shr     edi, 0x18
    00102c50  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102c55  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102c59  shl     edi, 0x18
    00102c5c  xor     edi, r9d
    00102c5f  mov     r9d, ebx
    00102c62  movzx   ebx, bh
    00102c65  shr     r9d, 0x10
    00102c69  movzx   r9d, r9b
    00102c6d  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102c72  shl     r9d, 0x10
    00102c76  xor     edi, r9d
    00102c79  movzx   r9d, byte ptr [rdx + rbx*0x1]
    00102c7e  mov     ebx, r8d
    00102c81  shl     r9d, 0x8
    00102c85  xor     edi, r9d
    00102c88  mov     r9d, edi
    00102c8b  mov     r11d, edi
    00102c8e  xor     esi, edi
    00102c90  rol     r9d, 0xd
    00102c94  ror     r11d, 0x9
    00102c98  mov     edi, r9d
    00102c9b  xor     edi, esi
    00102c9d  mov     esi, r11d
    00102ca0  xor     esi, edi
    00102ca2  xor     ebx, esi
    00102ca4  mov     dword ptr [rax + 0x2c], esi
    00102ca7  xor     ebx, ecx
    00102ca9  xor     ebx, 0x4c535a61
    00102caf  mov     edi, ebx
    00102cb1  movzx   r9d, bl
    00102cb5  shr     edi, 0x18
    00102cb8  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102cbd  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102cc1  shl     edi, 0x18
    00102cc4  xor     edi, r9d
    00102cc7  mov     r9d, ebx
    00102cca  movzx   ebx, bh
    00102ccd  shr     r9d, 0x10
    00102cd1  movzx   r9d, r9b
    00102cd5  movzx   r9d, byte ptr [rdx + r9*0x1]
    00102cda  shl     r9d, 0x10
    00102cde  xor     edi, r9d
    00102ce1  movzx   r9d, byte ptr [rdx + rbx*0x1]
    00102ce6  mov     ebx, ecx
    00102ce8  shl     r9d, 0x8
    00102cec  xor     edi, r9d
    00102cef  mov     r9d, edi
    00102cf2  mov     r11d, edi
    00102cf5  ror     r9d, 0x9
    00102cf9  rol     r11d, 0xd
    00102cfd  xor     r10d, edi
    00102d00  mov     edi, r11d
    00102d03  xor     edi, r10d
    00102d06  xor     r9d, edi
    00102d09  xor     ebx, r9d
    00102d0c  mov     dword ptr [rax + 0x28], r9d
    00102d10  xor     ebx, esi
    00102d12  xor     ebx, 0x686f767d
    00102d18  mov     edi, ebx
    00102d1a  shr     edi, 0x18
    00102d1d  movzx   r10d, byte ptr [rdx + rdi*0x1]
    00102d22  movzx   edi, bl
    00102d25  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102d29  shl     r10d, 0x18
    00102d2d  xor     r10d, edi
    00102d30  mov     edi, ebx
    00102d32  movzx   ebx, bh
    00102d35  shr     edi, 0x10
    00102d38  movzx   edi, dil
    00102d3c  movzx   edi, byte ptr [rdx + rdi*0x1]
    00102d40  shl     edi, 0x10
    00102d43  xor     r10d, edi
    00102d46  movzx   edi, byte ptr [rdx + rbx*0x1]
    00102d4a  mov     ebx, esi
    00102d4c  shl     edi, 0x8
    00102d4f  xor     r10d, edi
    00102d52  mov     r11d, r10d
    00102d55  xor     r8d, r10d
    00102d58  mov     edi, r10d
    00102d5b  rol     r11d, 0xd
    00102d5f  ror     edi, 0x9
    00102d62  xor     r8d, r11d
    00102d65  xor     edi, r8d
    00102d68  xor     ebx, edi
    00102d6a  mov     dword ptr [rax + 0x24], edi
    00102d6d  xor     ebx, r9d
    00102d70  xor     ebx, 0x848b9299
    00102d76  mov     r8d, ebx
    00102d79  shr     r8d, 0x18
    00102d7d  movzx   r10d, byte ptr [rdx + r8*0x1]
    00102d82  movzx   r8d, bl
    00102d86  movzx   r8d, byte ptr [rdx + r8*0x1]
    00102d8b  shl     r10d, 0x18
    00102d8f  xor     r10d, r8d
    00102d92  mov     r8d, ebx
    00102d95  movzx   ebx, bh
    00102d98  shr     r8d, 0x10
    00102d9c  movzx   r8d, r8b
    00102da0  movzx   r8d, byte ptr [rdx + r8*0x1]
    00102da5  shl     r8d, 0x10
    00102da9  xor     r10d, r8d
    00102dac  movzx   r8d, byte ptr [rdx + rbx*0x1]
    00102db1  mov     ebx, r9d
    00102db4  shl     r8d, 0x8
    00102db8  xor     r10d, r8d
    00102dbb  mov     r8d, r10d
    00102dbe  mov     r11d, r10d
    00102dc1  ror     r8d, 0x9
    00102dc5  rol     r11d, 0xd
    00102dc9  xor     ecx, r10d
    00102dcc  xor     ecx, r11d
    00102dcf  xor     r8d, ecx
    00102dd2  xor     ebx, r8d
    00102dd5  mov     dword ptr [rax + 0x20], r8d
    00102dd9  xor     ebx, edi
    00102ddb  xor     ebx, 0xa0a7aeb5
    00102de1  mov     ecx, ebx
    00102de3  movzx   r10d, bl
    00102de7  shr     ecx, 0x18
    00102dea  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102def  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00102df3  shl     ecx, 0x18
    00102df6  xor     ecx, r10d
    00102df9  mov     r10d, ebx
    00102dfc  movzx   ebx, bh
    00102dff  shr     r10d, 0x10
    00102e03  movzx   r10d, r10b
    00102e07  movzx   r10d, byte ptr [rdx + r10*0x1]
    00102e0c  shl     r10d, 0x10
    00102e10  xor     ecx, r10d
    00102e13  movzx   r10d, byte ptr [rdx + rbx*0x1]
    00102e18  mov     ebx, edi
    00102e1a  shl     r10d, 0x8
    00102e1e  xor     ecx, r10d
    00102e21  mov     r10d, ecx
    00102e24  xor     esi, ecx
    00102e26  mov     r11d, ecx
    00102e29  rol     r10d, 0xd
    00102e2d  ror     r11d, 0x9
    00102e31  mov     ecx, r10d
    00102e34  xor     ecx, esi
    00102e36  xor     r11d, ecx
    00102e39  xor     ebx, r11d
    00102e3c  mov     dword ptr [rax + 0x1c], r11d
    00102e40  xor     ebx, r8d
    00102e43  xor     ebx, 0xbcc3cad1
    00102e49  mov     ecx, ebx
    00102e4b  movzx   esi, bl
    00102e4e  shr     ecx, 0x18
    00102e51  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102e55  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00102e59  shl     ecx, 0x18
    00102e5c  xor     ecx, esi
    00102e5e  mov     esi, ebx
    00102e60  movzx   ebx, bh
    00102e63  shr     esi, 0x10
    00102e66  movzx   esi, sil
    00102e6a  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102e6e  shl     esi, 0x10
    00102e71  xor     ecx, esi
    00102e73  movzx   esi, byte ptr [rdx + rbx*0x1]
    00102e77  mov     ebx, r8d
    00102e7a  shl     esi, 0x8
    00102e7d  xor     ecx, esi
    00102e7f  mov     r10d, ecx
    00102e82  mov     esi, ecx
    00102e84  ror     r10d, 0x9
    00102e88  rol     esi, 0xd
    00102e8b  xor     r9d, ecx
    00102e8e  mov     ecx, esi
    00102e90  xor     ecx, r9d
    00102e93  xor     r10d, ecx
    00102e96  xor     ebx, r10d
    00102e99  mov     dword ptr [rax + 0x18], r10d
    00102e9d  xor     ebx, r11d
    00102ea0  xor     ebx, 0xd8dfe6ed
    00102ea6  mov     ecx, ebx
    00102ea8  movzx   esi, bl
    00102eab  shr     ecx, 0x18
    00102eae  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102eb2  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00102eb6  shl     ecx, 0x18
    00102eb9  xor     ecx, esi
    00102ebb  mov     esi, ebx
    00102ebd  movzx   ebx, bh
    00102ec0  shr     esi, 0x10
    00102ec3  movzx   esi, sil
    00102ec7  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102ecb  shl     esi, 0x10
    00102ece  xor     ecx, esi
    00102ed0  movzx   esi, byte ptr [rdx + rbx*0x1]
    00102ed4  mov     ebx, r11d
    00102ed7  shl     esi, 0x8
    00102eda  xor     ecx, esi
    00102edc  mov     esi, ecx
    00102ede  xor     edi, ecx
    00102ee0  mov     r9d, ecx
    00102ee3  rol     esi, 0xd
    00102ee6  ror     r9d, 0x9
    00102eea  mov     ecx, esi
    00102eec  xor     ecx, edi
    00102eee  xor     r9d, ecx
    00102ef1  xor     ebx, r9d
    00102ef4  mov     dword ptr [rax + 0x14], r9d
    00102ef8  xor     ebx, r10d
    00102efb  xor     ebx, 0xf4fb0209
    00102f01  mov     ecx, ebx
    00102f03  movzx   esi, bl
    00102f06  shr     ecx, 0x18
    00102f09  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102f0d  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00102f11  shl     ecx, 0x18
    00102f14  xor     ecx, esi
    00102f16  mov     esi, ebx
    00102f18  movzx   ebx, bh
    00102f1b  shr     esi, 0x10
    00102f1e  movzx   esi, sil
    00102f22  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102f26  shl     esi, 0x10
    00102f29  xor     ecx, esi
    00102f2b  movzx   esi, byte ptr [rdx + rbx*0x1]
    00102f2f  shl     esi, 0x8
    00102f32  xor     ecx, esi
    00102f34  mov     edi, ecx
    00102f36  mov     esi, ecx
    00102f38  ror     edi, 0x9
    00102f3b  rol     esi, 0xd
    00102f3e  xor     r8d, ecx
    00102f41  mov     ecx, esi
    00102f43  xor     ecx, r8d
    00102f46  xor     edi, ecx
    00102f48  mov     ecx, r10d
    00102f4b  xor     ecx, edi
    00102f4d  mov     dword ptr [rax + 0x10], edi
    00102f50  xor     ecx, r9d
    00102f53  xor     ecx, 0x10171e25
    00102f59  mov     esi, ecx
    00102f5b  shr     esi, 0x18
    00102f5e  movzx   r8d, byte ptr [rdx + rsi*0x1]
    00102f63  movzx   esi, cl
    00102f66  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102f6a  shl     r8d, 0x18
    00102f6e  xor     r8d, esi
    00102f71  mov     esi, ecx
    00102f73  movzx   ecx, ch
    00102f76  shr     esi, 0x10
    00102f79  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00102f7d  movzx   esi, sil
    00102f81  movzx   esi, byte ptr [rdx + rsi*0x1]
    00102f85  shl     ecx, 0x8
    00102f88  shl     esi, 0x10
    00102f8b  xor     r8d, esi
    00102f8e  xor     r8d, ecx
    00102f91  mov     ecx, r9d
    00102f94  mov     ebx, r8d
    00102f97  xor     r11d, r8d
    00102f9a  mov     esi, r8d
    00102f9d  rol     ebx, 0xd
    00102fa0  ror     esi, 0x9
    00102fa3  xor     ebx, r11d
    00102fa6  xor     esi, ebx
    00102fa8  xor     ecx, esi
    00102faa  mov     dword ptr [rax + 0xc], esi
    00102fad  xor     ecx, edi
    00102faf  xor     ecx, 0x2c333a41
    00102fb5  mov     r8d, ecx
    00102fb8  movzx   r11d, cl
    00102fbc  shr     r8d, 0x18
    00102fc0  movzx   r11d, byte ptr [rdx + r11*0x1]
    00102fc5  movzx   r8d, byte ptr [rdx + r8*0x1]
    00102fca  shl     r8d, 0x18
    00102fce  xor     r8d, r11d
    00102fd1  mov     r11d, ecx
    00102fd4  movzx   ecx, ch
    00102fd7  shr     r11d, 0x10
    00102fdb  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00102fdf  movzx   r11d, r11b
    00102fe3  movzx   r11d, byte ptr [rdx + r11*0x1]
    00102fe8  shl     ecx, 0x8
    00102feb  shl     r11d, 0x10
    00102fef  xor     r8d, r11d
    00102ff2  xor     r8d, ecx
    00102ff5  mov     r11d, r8d
    00102ff8  mov     ecx, r8d
    00102ffb  ror     r11d, 0x9
    00102fff  rol     ecx, 0xd
    00103002  xor     r10d, r8d
    00103005  xor     ecx, r10d
    00103008  xor     r11d, ecx
    0010300b  mov     ecx, edi
    0010300d  xor     ecx, r11d
    00103010  mov     dword ptr [rax + 0x8], r11d
    00103014  mov     r10d, r11d
    00103017  xor     ecx, esi
    00103019  xor     ecx, 0x484f565d
    0010301f  mov     r8d, ecx
    00103022  movzx   r11d, cl
    00103026  shr     r8d, 0x18
    0010302a  movzx   r11d, byte ptr [rdx + r11*0x1]
    0010302f  movzx   r8d, byte ptr [rdx + r8*0x1]
    00103034  shl     r8d, 0x18
    00103038  xor     r8d, r11d
    0010303b  mov     r11d, ecx
    0010303e  movzx   ecx, ch
    00103041  shr     r11d, 0x10
    00103045  movzx   ecx, byte ptr [rdx + rcx*0x1]
    00103049  movzx   r11d, r11b
    0010304d  movzx   r11d, byte ptr [rdx + r11*0x1]
    00103052  shl     ecx, 0x8
    00103055  shl     r11d, 0x10
    00103059  xor     r8d, r11d
    0010305c  xor     r8d, ecx
    0010305f  mov     r11d, r8d
    00103062  xor     r9d, r8d
    00103065  mov     ecx, r8d
    00103068  rol     r11d, 0xd
    0010306c  ror     ecx, 0x9
    0010306f  xor     r11d, r9d
    00103072  xor     ecx, r11d
    00103075  mov     dword ptr [rax + 0x4], ecx
    00103078  xor     ecx, esi
    0010307a  xor     ecx, r10d
    0010307d  xor     ecx, 0x646b7279
    00103083  mov     esi, ecx
    00103085  movzx   r8d, cl
    00103089  shr     esi, 0x18
    0010308c  movzx   r8d, byte ptr [rdx + r8*0x1]
    00103091  movzx   esi, byte ptr [rdx + rsi*0x1]
    00103095  shl     esi, 0x18
    00103098  xor     esi, r8d
    0010309b  mov     r8d, ecx
    0010309e  movzx   ecx, ch
    001030a1  shr     r8d, 0x10
    001030a5  movzx   r8d, r8b
    001030a9  movzx   r8d, byte ptr [rdx + r8*0x1]
    001030ae  movzx   edx, byte ptr [rdx + rcx*0x1]
    001030b2  pop     rbx
    001030b3  pop     rbp
    001030b4  shl     r8d, 0x10
    001030b8  shl     edx, 0x8
    001030bb  pop     r12
    001030bd  pop     r13
    001030bf  xor     esi, r8d
    001030c2  pop     r14
    001030c4  pop     r15
    001030c6  xor     edx, esi
    001030c8  mov     ecx, edx
    001030ca  ror     ecx, 0x9
    001030cd  xor     edi, edx
    001030cf  rol     edx, 0xd
    001030d2  xor     edi, edx
    001030d4  xor     edi, ecx
    001030d6  mov     dword ptr [rax], edi
    001030d8  ret     
    001030e0  shl     r15d, 0x18
    001030e4  shl     r13d, 0x18
    001030e8  lea     edx, [r15 + r14*0x1 + -0x10325477]
    001030f0  shl     ecx, 0x10
    001030f3  shl     r9d, 0x10
    001030f7  shl     ebp, 0x18
    001030fa  add     ecx, edx
    001030fc  lea     edx, [r13 + r12*0x1 + -0x67452302]
    00103104  shl     r8d, 0x8
    00103108  shl     edi, 0x10
    0010310b  add     edx, r9d
    0010310e  shl     esi, 0x8
    00103111  shl     r11d, 0x18
    00103115  add     r8d, edx
    00103118  lea     edx, [rbp + rbx*0x1 + 0x10325476]
    0010311f  shl     r10d, 0x8
    00103123  add     edx, edi
    00103125  add     ecx, r10d
    00103128  add     esi, edx
    0010312a  movzx   edx, byte ptr [rsp + -0x9]
    0010312f  lea     edi, [r11 + rdx*0x1 + 0x500cda57]
    00103137  movzx   edx, byte ptr [rsp + -0xb]
    0010313c  shl     edx, 0x10
    0010313f  add     edi, edx
    00103141  movzx   edx, byte ptr [rsp + -0xa]
    00103146  shl     edx, 0x8
    00103149  add     edi, edx
    0010314b  lea     edx, [rcx + r8*0x1 + -0x3e423112]
    00103153  add     r8d, esi
    00103156  add     edi, ecx
    00103158  lea     r9d, [r8 + 0x4787c62a]
    0010315f  mov     dword ptr [rax + 0x78], edx
    00103162  lea     esi, [rsi + rdi*0x1 + -0x2b96aff]
    00103169  lea     ecx, [rdi + rdx*0x1 + -0x74bb0851]
    00103170  mov     dword ptr [rax + 0x7c], edi
    00103173  lea     edi, [rdx + r9*0x1]
    00103177  mov     dword ptr [rax + 0x74], r9d
    0010317b  lea     r8d, [r8 + rsi*0x1 + 0x452037bd]
    00103183  lea     r9d, [rdi + -0x76a32842]
    0010318a  lea     edx, [rsi + rcx*0x1 + 0x49b40821]
    00103191  mov     dword ptr [rax + 0x70], esi
    00103194  add     edi, r8d
    00103197  lea     esi, [rcx + r9*0x1]
    0010319b  mov     dword ptr [rax + 0x6c], ecx
    0010319e  lea     ecx, [r8 + rdx*0x1 + 0x2441453]
    001031a6  lea     r10d, [rsi + -0x3fbf4cc0]
    001031ad  mov     dword ptr [rax + 0x68], r9d
    001031b1  lea     r9d, [rdi + 0x73139f68]
    001031b8  mov     dword ptr [rax + 0x64], r8d
    001031bc  lea     r8d, [rdx + r10*0x1]
    001031c0  add     esi, r9d
    001031c3  mov     dword ptr [rax + 0x5c], r10d
    001031c7  lea     r10d, [r8 + -0x182c0438]
    001031ce  mov     dword ptr [rax + 0x60], edx
    001031d1  lea     edx, [rdi + rcx*0x1 + -0x47924bab]
    001031d8  lea     edi, [rcx + r10*0x1]
    001031dc  mov     dword ptr [rax + 0x58], r9d
    001031e0  lea     r9d, [rsi + -0x7c8844ea]
    001031e7  add     r8d, r9d
    001031ea  mov     dword ptr [rax + 0x50], r10d
    001031ee  lea     r10d, [rdi + -0x3105c08]
    001031f5  mov     dword ptr [rax + 0x54], ecx
    001031f8  lea     ecx, [rsi + rdx*0x1 + 0xae9b197]
    001031ff  lea     esi, [rdx + r10*0x1]
    00103203  mov     dword ptr [rax + 0x4c], r9d
    00103207  lea     r9d, [r8 + 0x74fe4852]
    0010320e  mov     dword ptr [rax + 0x44], r10d
    00103212  add     edi, r9d
    00103215  lea     r10d, [rsi + -0x21ac7f4]
    0010321c  mov     dword ptr [rax + 0x48], edx
    0010321f  lea     edx, [r8 + rcx*0x1 + 0x33be04c2]
    00103227  mov     dword ptr [rax + 0x40], r9d
    0010322b  lea     r9d, [rdi + 0x48ce73a1]
    00103232  lea     edi, [rdi + rdx*0x1 + 0x2faa0d86]
    00103239  mov     dword ptr [rax + 0x3c], ecx
    0010323c  add     ecx, r10d
    0010323f  add     esi, r9d
    00103242  lea     r8d, [rcx + -0x155ed806]
    00103249  mov     dword ptr [rax + 0x34], r9d
    0010324d  lea     r9d, [rsi + 0x26d5511]
    00103254  mov     dword ptr [rax + 0x30], edx
    00103257  add     edx, r8d
    0010325a  add     ecx, r9d
    0010325d  lea     esi, [rsi + rdi*0x1 + -0xff0ab6]
    00103264  mov     dword ptr [rax + 0x2c], r8d
    00103268  lea     r8d, [rdx + -0x3b53a99b]
    0010326f  mov     dword ptr [rax + 0x28], r9d
    00103273  lea     r9d, [rcx + 0x2dcc2791]
    0010327a  lea     ecx, [rcx + rsi*0x1 + 0x2bf90e71]
    00103281  mov     dword ptr [rax + 0x24], edi
    00103284  add     edi, r8d
    00103287  add     edx, r9d
    0010328a  movd    xmm1, ecx
    0010328e  mov     dword ptr [rax + 0x20], r8d
    00103292  lea     r8d, [rdi + -0x70f3336e]
    00103299  lea     ebx, [rdi + rdx*0x1 + -0x69878d03]
    001032a0  mov     dword ptr [rax + 0x1c], r9d
    001032a4  lea     r9d, [rdx + 0x4a30b436]
    001032ab  movd    xmm0, ebx
    001032af  lea     edi, [rdx + rcx*0x1 + 0x35b787c7]
    001032b6  mov     dword ptr [rax + 0x18], esi
    001032b9  lea     esi, [rsi + r8*0x1 + 0x4e0811a1]
    001032c1  movd    xmm2, r9d
    001032c6  movd    xmm3, esi
    001032ca  punpckldqxmm1, xmm2
    001032ce  mov     dword ptr [rax + 0x38], r10d
    001032d2  punpckldqxmm0, xmm3
    001032d6  mov     dword ptr [rax + 0x14], r8d
    001032da  punpcklqdqxmm0, xmm1
    001032de  mov     dword ptr [rax], edi
    001032e0  movups  xmmword ptr [rax + 0x4], xmm0
    001032e4  pop     rbx
    001032e5  pop     rbp
    001032e6  pop     r12
    001032e8  pop     r13
    001032ea  pop     r14
    001032ec  pop     r15
    001032ee  ret     

sms4_encrypt:
    001032f0  endbr64 
    001032f4  push    r15
    001032f6  mov     rax, rdi
    001032f9  push    r14
    001032fb  push    r13
    001032fd  push    r12
    001032ff  push    rbp
    00103300  push    rbx
    00103301  sub     rsp, 0x10
    00103305  mov     r15d, dword ptr [rax + 0x24]
    00103309  mov     r10d, dword ptr [rsi]
    0010330c  mov     ebp, dword ptr [rsi + 0x4]
    0010330f  mov     ebx, dword ptr [rsi + 0x8]
    00103312  mov     qword ptr [rsp], rdx
    00103316  mov     edx, dword ptr [rdi + 0x14]
    00103319  mov     r11d, dword ptr [rsi + 0xc]
    0010331d  mov     dword ptr [rsp + -0x5c], r15d
    00103322  bswap   r10d
    00103325  mov     r13d, dword ptr [rdi]
    00103328  mov     r14d, dword ptr [rdi + 0x4]
    0010332c  bswap   ebp
    0010332e  bswap   ebx
    00103330  mov     ecx, dword ptr [rdi + 0x8]
    00103333  mov     r9d, dword ptr [rdi + 0xc]
    00103337  mov     dword ptr [rsp + -0x78], edx
    0010333b  bswap   r11d
    0010333e  mov     edx, dword ptr [rax + 0x20]
    00103341  mov     r8d, dword ptr [rdi + 0x10]
    00103345  mov     esi, dword ptr [rax + 0x1c]
    00103348  mov     edi, dword ptr [rdi + 0x18]
    0010334b  mov     dword ptr [rsp + -0x60], edx
    0010334f  mov     r12d, dword ptr [rax + 0x28]
    00103353  mov     r15d, dword ptr [rax + 0x2c]
    00103357  mov     edx, dword ptr [rax + 0x34]
    0010335a  mov     dword ptr [rsp + -0x58], r12d
    0010335f  mov     r12d, dword ptr [rax + 0x30]
    00103363  mov     dword ptr [rsp + -0x54], r15d
    00103368  mov     r15d, dword ptr [rax + 0x38]
    0010336c  mov     dword ptr [rsp + -0x50], r12d
    00103371  mov     r12d, dword ptr [rax + 0x3c]
    00103375  mov     dword ptr [rsp + -0x48], r15d
    0010337a  mov     r15d, dword ptr [rax + 0x44]
    0010337e  mov     dword ptr [rsp + -0x4c], edx
    00103382  mov     edx, dword ptr [rax + 0x40]
    00103385  mov     dword ptr [rsp + -0x44], r12d
    0010338a  mov     r12d, dword ptr [rax + 0x48]
    0010338e  mov     dword ptr [rsp + -0x3c], r15d
    00103393  mov     r15d, dword ptr [rax + 0x50]
    00103397  mov     dword ptr [rsp + -0x40], edx
    0010339b  mov     edx, dword ptr [rax + 0x4c]
    0010339e  mov     dword ptr [rsp + -0x38], r12d
    001033a3  mov     r12d, dword ptr [rax + 0x54]
    001033a7  mov     dword ptr [rsp + -0x30], r15d
    001033ac  mov     r15d, dword ptr [rax + 0x58]
    001033b0  mov     dword ptr [rsp + -0x34], edx
    001033b4  mov     edx, dword ptr [rax + 0x60]
    001033b7  mov     dword ptr [rsp + -0x2c], r12d
    001033bc  mov     r12d, dword ptr [rax + 0x5c]
    001033c0  mov     dword ptr [rsp + -0x28], r15d
    001033c5  mov     r15d, dword ptr [rax + 0x64]
    001033c9  mov     dword ptr [rsp + -0x20], edx
    001033cd  mov     dword ptr [rsp + -0x1c], r15d
    001033d2  mov     dword ptr [rsp + -0x24], r12d
    001033d7  mov     r12d, dword ptr [rax + 0x68]
    001033db  mov     r15d, dword ptr [rax + 0x6c]
    001033df  mov     edx, dword ptr [rax + 0x74]
    001033e2  mov     dword ptr [rsp + -0x18], r12d
    001033e7  mov     r12d, dword ptr [rax + 0x70]
    001033eb  mov     dword ptr [rsp + -0x14], r15d
    001033f0  mov     r15d, dword ptr [rax + 0x78]
    001033f4  mov     eax, dword ptr [rax + 0x7c]
    001033f7  mov     dword ptr [rsp + -0x10], r12d
    001033fc  mov     dword ptr [rsp + -0xc], edx
    00103400  mov     dword ptr [rsp + -0x4], eax
    00103404  mov     eax, dword ptr [0x00187240]
    0010340a  mov     dword ptr [rsp + -0x8], r15d
    0010340f  test    eax, eax
    00103411  jz      0x001042b0
    00103417  mov     eax, ebx
    00103419  xor     eax, ebp
    0010341b  mov     r12d, eax
    0010341e  lea     rax, [0x107020]
    00103425  xor     r12d, r13d
    00103428  xor     r12d, r11d
    0010342b  mov     r13d, r12d
    0010342e  mov     edx, r12d
    00103431  shr     r13d, 0x18
    00103435  movzx   edx, dh
    00103438  movzx   r15d, byte ptr [rax + r13*0x1]
    0010343d  movzx   r13d, r12b
    00103441  movzx   r13d, byte ptr [rax + r13*0x1]
    00103446  shl     r15d, 0x18
    0010344a  xor     r15d, r13d
    0010344d  mov     r13d, r12d
    00103450  movzx   r12d, byte ptr [rax + rdx*0x1]
    00103455  shr     r13d, 0x10
    00103459  movzx   r13d, r13b
    0010345d  shl     r12d, 0x8
    00103461  movzx   r13d, byte ptr [rax + r13*0x1]
    00103466  shl     r13d, 0x10
    0010346a  xor     r13d, r15d
    0010346d  xor     r13d, r12d
    00103470  mov     r12d, r13d
    00103473  xor     r10d, r13d
    00103476  ror     r12d, 0x8
    0010347a  mov     r15d, r12d
    0010347d  mov     r12d, r13d
    00103480  rol     r12d, 0x2
    00103484  xor     r10d, r12d
    00103487  mov     r12d, r13d
    0010348a  ror     r13d, 0xe
    0010348e  rol     r12d, 0xa
    00103492  xor     r12d, r10d
    00103495  mov     r10d, r11d
    00103498  xor     r12d, r13d
    0010349b  xor     r10d, ebx
    0010349e  xor     r12d, r15d
    001034a1  xor     r10d, r14d
    001034a4  xor     r10d, r12d
    001034a7  mov     r13d, r10d
    001034aa  movzx   r14d, r10b
    001034ae  mov     edx, r10d
    001034b1  shr     r13d, 0x18
    001034b5  movzx   r14d, byte ptr [rax + r14*0x1]
    001034ba  movzx   edx, dh
    001034bd  movzx   r13d, byte ptr [rax + r13*0x1]
    001034c2  shl     r13d, 0x18
    001034c6  xor     r13d, r14d
    001034c9  mov     r14d, r10d
    001034cc  movzx   r10d, byte ptr [rax + rdx*0x1]
    001034d1  shr     r14d, 0x10
    001034d5  movzx   r14d, r14b
    001034d9  shl     r10d, 0x8
    001034dd  movzx   r14d, byte ptr [rax + r14*0x1]
    001034e2  shl     r14d, 0x10
    001034e6  xor     r14d, r13d
    001034e9  xor     r14d, r10d
    001034ec  mov     r13d, r14d
    001034ef  mov     r10d, r14d
    001034f2  ror     r13d, 0x8
    001034f6  rol     r10d, 0x2
    001034fa  xor     ebp, r14d
    001034fd  xor     ecx, r11d
    00103500  xor     ebp, r10d
    00103503  mov     r10d, r14d
    00103506  ror     r14d, 0xe
    0010350a  xor     ecx, r12d
    0010350d  rol     r10d, 0xa
    00103511  xor     r9d, r12d
    00103514  xor     r10d, ebp
    00103517  xor     r10d, r14d
    0010351a  xor     r10d, r13d
    0010351d  xor     ecx, r10d
    00103520  xor     r9d, r10d
    00103523  mov     ebp, ecx
    00103525  shr     ebp, 0x18
    00103528  movzx   r13d, byte ptr [rax + rbp*0x1]
    0010352d  movzx   ebp, cl
    00103530  movzx   ebp, byte ptr [rax + rbp*0x1]
    00103534  shl     r13d, 0x18
    00103538  xor     r13d, ebp
    0010353b  mov     ebp, ecx
    0010353d  movzx   ecx, ch
    00103540  shr     ebp, 0x10
    00103543  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103547  movzx   ebp, bpl
    0010354b  movzx   ebp, byte ptr [rax + rbp*0x1]
    0010354f  shl     ecx, 0x8
    00103552  shl     ebp, 0x10
    00103555  xor     ebp, r13d
    00103558  xor     ebp, ecx
    0010355a  mov     r14d, ebp
    0010355d  xor     ebx, ebp
    0010355f  mov     r13d, ebp
    00103562  rol     r14d, 0x2
    00103566  ror     r13d, 0x8
    0010356a  xor     ebx, r14d
    0010356d  mov     r14d, ebp
    00103570  ror     ebp, 0xe
    00103573  rol     r14d, 0xa
    00103577  mov     ecx, r14d
    0010357a  xor     ecx, ebx
    0010357c  xor     ecx, ebp
    0010357e  xor     ecx, r13d
    00103581  xor     r9d, ecx
    00103584  mov     r14d, r9d
    00103587  mov     edx, r9d
    0010358a  shr     r14d, 0x18
    0010358e  movzx   edx, dh
    00103591  mov     ebx, r14d
    00103594  mov     r14d, r9d
    00103597  movzx   ebp, byte ptr [rax + rbx*0x1]
    0010359b  movzx   ebx, r9b
    0010359f  movzx   r9d, byte ptr [rax + rdx*0x1]
    001035a4  movzx   ebx, byte ptr [rax + rbx*0x1]
    001035a8  mov     edx, dword ptr [rsp + -0x78]
    001035ac  shl     ebp, 0x18
    001035af  shr     r14d, 0x10
    001035b3  xor     r8d, r10d
    001035b6  xor     ebp, ebx
    001035b8  movzx   ebx, r14b
    001035bc  shl     r9d, 0x8
    001035c0  movzx   ebx, byte ptr [rax + rbx*0x1]
    001035c4  shl     ebx, 0x10
    001035c7  xor     ebx, ebp
    001035c9  xor     ebx, r9d
    001035cc  mov     r9d, ebx
    001035cf  xor     r11d, ebx
    001035d2  mov     ebp, ebx
    001035d4  rol     r9d, 0x2
    001035d8  ror     ebp, 0x8
    001035db  xor     r11d, r9d
    001035de  mov     r9d, ebx
    001035e1  ror     ebx, 0xe
    001035e4  rol     r9d, 0xa
    001035e8  xor     r9d, r11d
    001035eb  xor     r9d, ebx
    001035ee  mov     ebx, r8d
    001035f1  xor     r9d, ebp
    001035f4  xor     ebx, ecx
    001035f6  xor     ebx, r9d
    001035f9  mov     r8d, ebx
    001035fc  movzx   r11d, bl
    00103600  shr     r8d, 0x18
    00103604  movzx   r11d, byte ptr [rax + r11*0x1]
    00103609  movzx   r8d, byte ptr [rax + r8*0x1]
    0010360e  shl     r8d, 0x18
    00103612  xor     r8d, r11d
    00103615  mov     r11d, ebx
    00103618  movzx   ebx, bh
    0010361b  shr     r11d, 0x10
    0010361f  movzx   r11d, r11b
    00103623  movzx   r11d, byte ptr [rax + r11*0x1]
    00103628  shl     r11d, 0x10
    0010362c  xor     r11d, r8d
    0010362f  movzx   r8d, byte ptr [rax + rbx*0x1]
    00103634  shl     r8d, 0x8
    00103638  xor     r11d, r8d
    0010363b  mov     r8d, r11d
    0010363e  xor     r12d, r11d
    00103641  mov     r14d, r11d
    00103644  rol     r8d, 0x2
    00103648  ror     r14d, 0x8
    0010364c  xor     r12d, r8d
    0010364f  mov     r8d, r11d
    00103652  rol     r8d, 0xa
    00103656  xor     r8d, r12d
    00103659  ror     r11d, 0xe
    0010365d  xor     edx, ecx
    0010365f  xor     edi, r9d
    00103662  xor     r8d, r11d
    00103665  xor     edx, r9d
    00103668  xor     r8d, r14d
    0010366b  xor     edx, r8d
    0010366e  mov     r11d, edx
    00103671  movzx   ebx, dl
    00103674  mov     r14d, edx
    00103677  movzx   edx, dh
    0010367a  shr     r11d, 0x18
    0010367e  movzx   ebx, byte ptr [rax + rbx*0x1]
    00103682  shr     r14d, 0x10
    00103686  movzx   edx, byte ptr [rax + rdx*0x1]
    0010368a  movzx   r11d, byte ptr [rax + r11*0x1]
    0010368f  shl     edx, 0x8
    00103692  shl     r11d, 0x18
    00103696  xor     r11d, ebx
    00103699  movzx   ebx, r14b
    0010369d  movzx   ebx, byte ptr [rax + rbx*0x1]
    001036a1  shl     ebx, 0x10
    001036a4  xor     ebx, r11d
    001036a7  xor     ebx, edx
    001036a9  mov     r14d, ebx
    001036ac  xor     r10d, ebx
    001036af  mov     r11d, ebx
    001036b2  rol     r14d, 0x2
    001036b6  ror     r11d, 0x8
    001036ba  xor     r10d, r14d
    001036bd  mov     r14d, ebx
    001036c0  ror     ebx, 0xe
    001036c3  rol     r14d, 0xa
    001036c7  mov     edx, r14d
    001036ca  xor     edx, r10d
    001036cd  xor     edx, ebx
    001036cf  mov     ebx, edi
    001036d1  xor     edx, r11d
    001036d4  xor     ebx, r8d
    001036d7  xor     ebx, edx
    001036d9  mov     edi, ebx
    001036db  movzx   r10d, bl
    001036df  shr     edi, 0x18
    001036e2  movzx   r10d, byte ptr [rax + r10*0x1]
    001036e7  movzx   edi, byte ptr [rax + rdi*0x1]
    001036eb  shl     edi, 0x18
    001036ee  xor     edi, r10d
    001036f1  mov     r10d, ebx
    001036f4  movzx   ebx, bh
    001036f7  shr     r10d, 0x10
    001036fb  movzx   r10d, r10b
    001036ff  movzx   r10d, byte ptr [rax + r10*0x1]
    00103704  shl     r10d, 0x10
    00103708  xor     r10d, edi
    0010370b  movzx   edi, byte ptr [rax + rbx*0x1]
    0010370f  xor     esi, r8d
    00103712  shl     edi, 0x8
    00103715  xor     r10d, edi
    00103718  mov     edi, r10d
    0010371b  xor     ecx, r10d
    0010371e  mov     r11d, r10d
    00103721  rol     edi, 0x2
    00103724  ror     r11d, 0x8
    00103728  xor     ecx, edi
    0010372a  mov     edi, r10d
    0010372d  ror     r10d, 0xe
    00103731  rol     edi, 0xa
    00103734  xor     edi, ecx
    00103736  mov     ecx, esi
    00103738  xor     edi, r10d
    0010373b  xor     ecx, edx
    0010373d  xor     edi, r11d
    00103740  xor     ecx, edi
    00103742  mov     esi, ecx
    00103744  shr     esi, 0x18
    00103747  movzx   r10d, byte ptr [rax + rsi*0x1]
    0010374c  movzx   esi, cl
    0010374f  movzx   esi, byte ptr [rax + rsi*0x1]
    00103753  shl     r10d, 0x18
    00103757  xor     r10d, esi
    0010375a  mov     esi, ecx
    0010375c  movzx   ecx, ch
    0010375f  shr     esi, 0x10
    00103762  movzx   esi, sil
    00103766  movzx   esi, byte ptr [rax + rsi*0x1]
    0010376a  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010376e  mov     ebx, dword ptr [rsp + -0x60]
    00103772  shl     esi, 0x10
    00103775  shl     ecx, 0x8
    00103778  xor     esi, r10d
    0010377b  xor     esi, ecx
    0010377d  mov     r14d, esi
    00103780  xor     r9d, esi
    00103783  mov     r10d, esi
    00103786  rol     r14d, 0x2
    0010378a  ror     r10d, 0x8
    0010378e  xor     r9d, r14d
    00103791  mov     r14d, esi
    00103794  ror     esi, 0xe
    00103797  rol     r14d, 0xa
    0010379b  mov     ecx, r14d
    0010379e  xor     ecx, r9d
    001037a1  xor     ecx, esi
    001037a3  xor     ecx, r10d
    001037a6  xor     ebx, edx
    001037a8  xor     ebx, edi
    001037aa  xor     ebx, ecx
    001037ac  mov     esi, ebx
    001037ae  movzx   r9d, bl
    001037b2  shr     esi, 0x18
    001037b5  movzx   r9d, byte ptr [rax + r9*0x1]
    001037ba  movzx   esi, byte ptr [rax + rsi*0x1]
    001037be  shl     esi, 0x18
    001037c1  xor     esi, r9d
    001037c4  mov     r9d, ebx
    001037c7  movzx   ebx, bh
    001037ca  shr     r9d, 0x10
    001037ce  movzx   r9d, r9b
    001037d2  movzx   r10d, byte ptr [rax + r9*0x1]
    001037d7  shl     r10d, 0x10
    001037db  xor     r10d, esi
    001037de  movzx   esi, byte ptr [rax + rbx*0x1]
    001037e2  mov     ebx, dword ptr [rsp + -0x5c]
    001037e6  shl     esi, 0x8
    001037e9  xor     ebx, edi
    001037eb  xor     r10d, esi
    001037ee  xor     ebx, ecx
    001037f0  mov     r9d, r10d
    001037f3  xor     r8d, r10d
    001037f6  mov     esi, r10d
    001037f9  rol     r9d, 0x2
    001037fd  ror     esi, 0x8
    00103800  xor     r8d, r9d
    00103803  mov     r9d, r10d
    00103806  ror     r10d, 0xe
    0010380a  rol     r9d, 0xa
    0010380e  xor     r9d, r8d
    00103811  xor     r9d, r10d
    00103814  xor     r9d, esi
    00103817  xor     ebx, r9d
    0010381a  mov     esi, ebx
    0010381c  movzx   r8d, bl
    00103820  shr     esi, 0x18
    00103823  movzx   r8d, byte ptr [rax + r8*0x1]
    00103828  movzx   esi, byte ptr [rax + rsi*0x1]
    0010382c  shl     esi, 0x18
    0010382f  xor     esi, r8d
    00103832  mov     r8d, ebx
    00103835  movzx   ebx, bh
    00103838  shr     r8d, 0x10
    0010383c  movzx   r8d, r8b
    00103840  movzx   r8d, byte ptr [rax + r8*0x1]
    00103845  shl     r8d, 0x10
    00103849  xor     r8d, esi
    0010384c  movzx   esi, byte ptr [rax + rbx*0x1]
    00103850  mov     ebx, dword ptr [rsp + -0x54]
    00103854  shl     esi, 0x8
    00103857  xor     r8d, esi
    0010385a  mov     r10d, r8d
    0010385d  mov     esi, r8d
    00103860  ror     r10d, 0x8
    00103864  rol     esi, 0x2
    00103867  xor     edx, r8d
    0010386a  xor     ebx, r9d
    0010386d  xor     edx, esi
    0010386f  mov     esi, r8d
    00103872  ror     r8d, 0xe
    00103876  rol     esi, 0xa
    00103879  xor     esi, edx
    0010387b  mov     edx, dword ptr [rsp + -0x58]
    0010387f  xor     esi, r8d
    00103882  xor     edx, ecx
    00103884  xor     esi, r10d
    00103887  xor     edx, r9d
    0010388a  xor     ebx, esi
    0010388c  xor     edx, esi
    0010388e  mov     r8d, edx
    00103891  movzx   r10d, dl
    00103895  shr     r8d, 0x18
    00103899  movzx   r10d, byte ptr [rax + r10*0x1]
    0010389e  movzx   r8d, byte ptr [rax + r8*0x1]
    001038a3  shl     r8d, 0x18
    001038a7  xor     r8d, r10d
    001038aa  mov     r10d, edx
    001038ad  movzx   edx, dh
    001038b0  shr     r10d, 0x10
    001038b4  movzx   edx, byte ptr [rax + rdx*0x1]
    001038b8  movzx   r10d, r10b
    001038bc  movzx   r10d, byte ptr [rax + r10*0x1]
    001038c1  shl     edx, 0x8
    001038c4  shl     r10d, 0x10
    001038c8  xor     r10d, r8d
    001038cb  xor     r10d, edx
    001038ce  mov     r14d, r10d
    001038d1  xor     edi, r10d
    001038d4  mov     r8d, r10d
    001038d7  rol     r14d, 0x2
    001038db  ror     r8d, 0x8
    001038df  xor     edi, r14d
    001038e2  mov     r14d, r10d
    001038e5  ror     r10d, 0xe
    001038e9  rol     r14d, 0xa
    001038ed  mov     edx, r14d
    001038f0  xor     edx, edi
    001038f2  xor     edx, r10d
    001038f5  xor     edx, r8d
    001038f8  xor     ebx, edx
    001038fa  mov     edi, ebx
    001038fc  movzx   r8d, bl
    00103900  shr     edi, 0x18
    00103903  movzx   r8d, byte ptr [rax + r8*0x1]
    00103908  movzx   edi, byte ptr [rax + rdi*0x1]
    0010390c  shl     edi, 0x18
    0010390f  xor     edi, r8d
    00103912  mov     r8d, ebx
    00103915  movzx   ebx, bh
    00103918  shr     r8d, 0x10
    0010391c  movzx   r8d, r8b
    00103920  movzx   r8d, byte ptr [rax + r8*0x1]
    00103925  shl     r8d, 0x10
    00103929  xor     r8d, edi
    0010392c  movzx   edi, byte ptr [rax + rbx*0x1]
    00103930  mov     ebx, dword ptr [rsp + -0x4c]
    00103934  shl     edi, 0x8
    00103937  xor     r8d, edi
    0010393a  mov     edi, r8d
    0010393d  xor     ecx, r8d
    00103940  mov     r10d, r8d
    00103943  rol     edi, 0x2
    00103946  ror     r10d, 0x8
    0010394a  xor     ecx, edi
    0010394c  mov     edi, r8d
    0010394f  ror     r8d, 0xe
    00103953  rol     edi, 0xa
    00103956  xor     edi, ecx
    00103958  mov     ecx, dword ptr [rsp + -0x50]
    0010395c  xor     edi, r8d
    0010395f  xor     ecx, esi
    00103961  xor     edi, r10d
    00103964  xor     ecx, edx
    00103966  xor     ecx, edi
    00103968  mov     r8d, ecx
    0010396b  movzx   r10d, cl
    0010396f  shr     r8d, 0x18
    00103973  movzx   r10d, byte ptr [rax + r10*0x1]
    00103978  movzx   r8d, byte ptr [rax + r8*0x1]
    0010397d  shl     r8d, 0x18
    00103981  xor     r8d, r10d
    00103984  mov     r10d, ecx
    00103987  movzx   ecx, ch
    0010398a  shr     r10d, 0x10
    0010398e  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103992  movzx   r10d, r10b
    00103996  movzx   r10d, byte ptr [rax + r10*0x1]
    0010399b  shl     ecx, 0x8
    0010399e  shl     r10d, 0x10
    001039a2  xor     r10d, r8d
    001039a5  xor     r10d, ecx
    001039a8  mov     r14d, r10d
    001039ab  xor     r9d, r10d
    001039ae  mov     r8d, r10d
    001039b1  rol     r14d, 0x2
    001039b5  ror     r8d, 0x8
    001039b9  xor     r9d, r14d
    001039bc  mov     r14d, r10d
    001039bf  rol     r14d, 0xa
    001039c3  mov     ecx, r14d
    001039c6  xor     ecx, r9d
    001039c9  ror     r10d, 0xe
    001039cd  xor     ebx, edx
    001039cf  xor     ecx, r10d
    001039d2  xor     ebx, edi
    001039d4  xor     ecx, r8d
    001039d7  xor     ebx, ecx
    001039d9  mov     r8d, ebx
    001039dc  movzx   r9d, bl
    001039e0  shr     r8d, 0x18
    001039e4  movzx   r9d, byte ptr [rax + r9*0x1]
    001039e9  movzx   r8d, byte ptr [rax + r8*0x1]
    001039ee  shl     r8d, 0x18
    001039f2  xor     r8d, r9d
    001039f5  mov     r9d, ebx
    001039f8  movzx   ebx, bh
    001039fb  shr     r9d, 0x10
    001039ff  movzx   r9d, r9b
    00103a03  movzx   r9d, byte ptr [rax + r9*0x1]
    00103a08  shl     r9d, 0x10
    00103a0c  xor     r9d, r8d
    00103a0f  movzx   r8d, byte ptr [rax + rbx*0x1]
    00103a14  mov     ebx, dword ptr [rsp + -0x48]
    00103a18  shl     r8d, 0x8
    00103a1c  xor     ebx, edi
    00103a1e  xor     r9d, r8d
    00103a21  xor     ebx, ecx
    00103a23  mov     r8d, r9d
    00103a26  xor     esi, r9d
    00103a29  mov     r10d, r9d
    00103a2c  rol     r8d, 0x2
    00103a30  ror     r10d, 0x8
    00103a34  xor     esi, r8d
    00103a37  mov     r8d, r9d
    00103a3a  ror     r9d, 0xe
    00103a3e  rol     r8d, 0xa
    00103a42  xor     r8d, esi
    00103a45  xor     r8d, r9d
    00103a48  xor     r8d, r10d
    00103a4b  xor     ebx, r8d
    00103a4e  mov     esi, ebx
    00103a50  movzx   r9d, bl
    00103a54  shr     esi, 0x18
    00103a57  movzx   esi, byte ptr [rax + rsi*0x1]
    00103a5b  movzx   r9d, byte ptr [rax + r9*0x1]
    00103a60  shl     esi, 0x18
    00103a63  xor     esi, r9d
    00103a66  mov     r9d, ebx
    00103a69  movzx   ebx, bh
    00103a6c  shr     r9d, 0x10
    00103a70  movzx   r9d, r9b
    00103a74  movzx   r10d, byte ptr [rax + r9*0x1]
    00103a79  shl     r10d, 0x10
    00103a7d  xor     r10d, esi
    00103a80  movzx   esi, byte ptr [rax + rbx*0x1]
    00103a84  mov     ebx, dword ptr [rsp + -0x40]
    00103a88  shl     esi, 0x8
    00103a8b  xor     r10d, esi
    00103a8e  mov     esi, r10d
    00103a91  xor     edx, r10d
    00103a94  mov     r9d, r10d
    00103a97  rol     esi, 0x2
    00103a9a  ror     r9d, 0x8
    00103a9e  xor     edx, esi
    00103aa0  mov     esi, r10d
    00103aa3  ror     r10d, 0xe
    00103aa7  rol     esi, 0xa
    00103aaa  xor     esi, edx
    00103aac  mov     edx, dword ptr [rsp + -0x44]
    00103ab0  xor     esi, r10d
    00103ab3  xor     edx, ecx
    00103ab5  xor     esi, r9d
    00103ab8  xor     edx, r8d
    00103abb  xor     edx, esi
    00103abd  mov     r9d, edx
    00103ac0  shr     r9d, 0x18
    00103ac4  movzx   r10d, byte ptr [rax + r9*0x1]
    00103ac9  movzx   r9d, dl
    00103acd  movzx   r9d, byte ptr [rax + r9*0x1]
    00103ad2  shl     r10d, 0x18
    00103ad6  xor     r10d, r9d
    00103ad9  mov     r9d, edx
    00103adc  movzx   edx, dh
    00103adf  shr     r9d, 0x10
    00103ae3  movzx   edx, byte ptr [rax + rdx*0x1]
    00103ae7  movzx   r9d, r9b
    00103aeb  movzx   r9d, byte ptr [rax + r9*0x1]
    00103af0  shl     edx, 0x8
    00103af3  shl     r9d, 0x10
    00103af7  xor     r9d, r10d
    00103afa  xor     r9d, edx
    00103afd  mov     r14d, r9d
    00103b00  xor     edi, r9d
    00103b03  mov     r10d, r9d
    00103b06  rol     r14d, 0x2
    00103b0a  ror     r10d, 0x8
    00103b0e  xor     edi, r14d
    00103b11  mov     r14d, r9d
    00103b14  ror     r9d, 0xe
    00103b18  rol     r14d, 0xa
    00103b1c  mov     edx, r14d
    00103b1f  xor     edx, edi
    00103b21  xor     edx, r9d
    00103b24  xor     edx, r10d
    00103b27  xor     ebx, r8d
    00103b2a  xor     ebx, esi
    00103b2c  xor     ebx, edx
    00103b2e  mov     edi, ebx
    00103b30  movzx   r9d, bl
    00103b34  shr     edi, 0x18
    00103b37  movzx   r9d, byte ptr [rax + r9*0x1]
    00103b3c  movzx   edi, byte ptr [rax + rdi*0x1]
    00103b40  shl     edi, 0x18
    00103b43  xor     edi, r9d
    00103b46  mov     r9d, ebx
    00103b49  movzx   ebx, bh
    00103b4c  shr     r9d, 0x10
    00103b50  movzx   r9d, r9b
    00103b54  movzx   r10d, byte ptr [rax + r9*0x1]
    00103b59  shl     r10d, 0x10
    00103b5d  xor     r10d, edi
    00103b60  movzx   edi, byte ptr [rax + rbx*0x1]
    00103b64  mov     ebx, dword ptr [rsp + -0x38]
    00103b68  shl     edi, 0x8
    00103b6b  xor     r10d, edi
    00103b6e  mov     edi, r10d
    00103b71  xor     ecx, r10d
    00103b74  mov     r9d, r10d
    00103b77  rol     edi, 0x2
    00103b7a  ror     r9d, 0x8
    00103b7e  xor     ecx, edi
    00103b80  mov     edi, r10d
    00103b83  ror     r10d, 0xe
    00103b87  rol     edi, 0xa
    00103b8a  xor     edi, ecx
    00103b8c  mov     ecx, dword ptr [rsp + -0x3c]
    00103b90  xor     edi, r10d
    00103b93  xor     ecx, esi
    00103b95  xor     edi, r9d
    00103b98  xor     ecx, edx
    00103b9a  xor     ecx, edi
    00103b9c  mov     r9d, ecx
    00103b9f  shr     r9d, 0x18
    00103ba3  movzx   r10d, byte ptr [rax + r9*0x1]
    00103ba8  movzx   r9d, cl
    00103bac  movzx   r9d, byte ptr [rax + r9*0x1]
    00103bb1  shl     r10d, 0x18
    00103bb5  xor     r10d, r9d
    00103bb8  mov     r9d, ecx
    00103bbb  movzx   ecx, ch
    00103bbe  shr     r9d, 0x10
    00103bc2  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103bc6  movzx   r9d, r9b
    00103bca  movzx   r9d, byte ptr [rax + r9*0x1]
    00103bcf  shl     ecx, 0x8
    00103bd2  shl     r9d, 0x10
    00103bd6  xor     r9d, r10d
    00103bd9  xor     r9d, ecx
    00103bdc  mov     r10d, r9d
    00103bdf  mov     r14d, r9d
    00103be2  ror     r10d, 0x8
    00103be6  rol     r14d, 0x2
    00103bea  xor     r8d, r9d
    00103bed  xor     ebx, edx
    00103bef  xor     r8d, r14d
    00103bf2  mov     r14d, r9d
    00103bf5  ror     r9d, 0xe
    00103bf9  xor     ebx, edi
    00103bfb  rol     r14d, 0xa
    00103bff  mov     ecx, r14d
    00103c02  xor     ecx, r8d
    00103c05  xor     ecx, r9d
    00103c08  xor     ecx, r10d
    00103c0b  xor     ebx, ecx
    00103c0d  mov     r8d, ebx
    00103c10  movzx   r9d, bl
    00103c14  shr     r8d, 0x18
    00103c18  movzx   r9d, byte ptr [rax + r9*0x1]
    00103c1d  movzx   r8d, byte ptr [rax + r8*0x1]
    00103c22  shl     r8d, 0x18
    00103c26  xor     r8d, r9d
    00103c29  mov     r9d, ebx
    00103c2c  movzx   ebx, bh
    00103c2f  shr     r9d, 0x10
    00103c33  movzx   r9d, r9b
    00103c37  movzx   r10d, byte ptr [rax + r9*0x1]
    00103c3c  shl     r10d, 0x10
    00103c40  xor     r10d, r8d
    00103c43  movzx   r8d, byte ptr [rax + rbx*0x1]
    00103c48  mov     ebx, dword ptr [rsp + -0x34]
    00103c4c  shl     r8d, 0x8
    00103c50  xor     ebx, edi
    00103c52  xor     r10d, r8d
    00103c55  xor     ebx, ecx
    00103c57  mov     r8d, r10d
    00103c5a  xor     esi, r10d
    00103c5d  mov     r9d, r10d
    00103c60  rol     r8d, 0x2
    00103c64  ror     r9d, 0x8
    00103c68  xor     esi, r8d
    00103c6b  mov     r8d, r10d
    00103c6e  ror     r10d, 0xe
    00103c72  rol     r8d, 0xa
    00103c76  xor     r8d, esi
    00103c79  xor     r8d, r10d
    00103c7c  xor     r8d, r9d
    00103c7f  xor     ebx, r8d
    00103c82  mov     esi, ebx
    00103c84  movzx   r9d, bl
    00103c88  shr     esi, 0x18
    00103c8b  movzx   r9d, byte ptr [rax + r9*0x1]
    00103c90  movzx   esi, byte ptr [rax + rsi*0x1]
    00103c94  shl     esi, 0x18
    00103c97  xor     esi, r9d
    00103c9a  mov     r9d, ebx
    00103c9d  movzx   ebx, bh
    00103ca0  shr     r9d, 0x10
    00103ca4  movzx   r9d, r9b
    00103ca8  movzx   r9d, byte ptr [rax + r9*0x1]
    00103cad  shl     r9d, 0x10
    00103cb1  xor     r9d, esi
    00103cb4  movzx   esi, byte ptr [rax + rbx*0x1]
    00103cb8  shl     esi, 0x8
    00103cbb  xor     r9d, esi
    00103cbe  mov     esi, r9d
    00103cc1  xor     edx, r9d
    00103cc4  mov     r10d, r9d
    00103cc7  rol     esi, 0x2
    00103cca  ror     r10d, 0x8
    00103cce  xor     edx, esi
    00103cd0  mov     esi, r9d
    00103cd3  ror     r9d, 0xe
    00103cd7  rol     esi, 0xa
    00103cda  xor     esi, edx
    00103cdc  mov     edx, dword ptr [rsp + -0x30]
    00103ce0  xor     esi, r9d
    00103ce3  xor     edx, ecx
    00103ce5  xor     esi, r10d
    00103ce8  xor     edx, r8d
    00103ceb  xor     edx, esi
    00103ced  mov     r9d, edx
    00103cf0  movzx   r10d, dl
    00103cf4  shr     r9d, 0x18
    00103cf8  movzx   r10d, byte ptr [rax + r10*0x1]
    00103cfd  movzx   r9d, byte ptr [rax + r9*0x1]
    00103d02  shl     r9d, 0x18
    00103d06  xor     r9d, r10d
    00103d09  mov     r10d, edx
    00103d0c  movzx   edx, dh
    00103d0f  shr     r10d, 0x10
    00103d13  movzx   r10d, r10b
    00103d17  movzx   r10d, byte ptr [rax + r10*0x1]
    00103d1c  movzx   edx, byte ptr [rax + rdx*0x1]
    00103d20  mov     ebx, dword ptr [rsp + -0x2c]
    00103d24  shl     r10d, 0x10
    00103d28  shl     edx, 0x8
    00103d2b  xor     r10d, r9d
    00103d2e  xor     r10d, edx
    00103d31  mov     r14d, r10d
    00103d34  xor     edi, r10d
    00103d37  mov     r9d, r10d
    00103d3a  rol     r14d, 0x2
    00103d3e  ror     r9d, 0x8
    00103d42  xor     edi, r14d
    00103d45  mov     r14d, r10d
    00103d48  rol     r14d, 0xa
    00103d4c  mov     edx, r14d
    00103d4f  xor     edx, edi
    00103d51  ror     r10d, 0xe
    00103d55  xor     ebx, r8d
    00103d58  xor     edx, r10d
    00103d5b  xor     ebx, esi
    00103d5d  xor     edx, r9d
    00103d60  xor     ebx, edx
    00103d62  mov     edi, ebx
    00103d64  shr     edi, 0x18
    00103d67  movzx   r9d, byte ptr [rax + rdi*0x1]
    00103d6c  movzx   edi, bl
    00103d6f  movzx   edi, byte ptr [rax + rdi*0x1]
    00103d73  shl     r9d, 0x18
    00103d77  xor     r9d, edi
    00103d7a  mov     edi, ebx
    00103d7c  movzx   ebx, bh
    00103d7f  shr     edi, 0x10
    00103d82  movzx   edi, dil
    00103d86  movzx   edi, byte ptr [rax + rdi*0x1]
    00103d8a  shl     edi, 0x10
    00103d8d  xor     edi, r9d
    00103d90  movzx   r9d, byte ptr [rax + rbx*0x1]
    00103d95  mov     ebx, dword ptr [rsp + -0x28]
    00103d99  shl     r9d, 0x8
    00103d9d  xor     ebx, esi
    00103d9f  xor     edi, r9d
    00103da2  xor     ebx, edx
    00103da4  mov     r9d, edi
    00103da7  xor     ecx, edi
    00103da9  mov     r10d, edi
    00103dac  rol     r9d, 0x2
    00103db0  ror     r10d, 0x8
    00103db4  xor     ecx, r9d
    00103db7  mov     r9d, edi
    00103dba  ror     edi, 0xe
    00103dbd  rol     r9d, 0xa
    00103dc1  xor     r9d, ecx
    00103dc4  xor     r9d, edi
    00103dc7  xor     r9d, r10d
    00103dca  xor     ebx, r9d
    00103dcd  mov     edi, ebx
    00103dcf  mov     r14d, ebx
    00103dd2  shr     edi, 0x18
    00103dd5  shr     r14d, 0x10
    00103dd9  mov     ecx, edi
    00103ddb  movzx   edi, byte ptr [rax + rcx*0x1]
    00103ddf  movzx   ecx, bl
    00103de2  movzx   ebx, bh
    00103de5  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103de9  shl     edi, 0x18
    00103dec  xor     edi, ecx
    00103dee  movzx   ecx, r14b
    00103df2  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103df6  shl     ecx, 0x10
    00103df9  xor     ecx, edi
    00103dfb  movzx   edi, byte ptr [rax + rbx*0x1]
    00103dff  mov     ebx, dword ptr [rsp + -0x20]
    00103e03  shl     edi, 0x8
    00103e06  xor     ecx, edi
    00103e08  mov     r10d, ecx
    00103e0b  xor     r8d, ecx
    00103e0e  mov     edi, ecx
    00103e10  rol     r10d, 0x2
    00103e14  ror     edi, 0x8
    00103e17  xor     r8d, r10d
    00103e1a  mov     r10d, ecx
    00103e1d  ror     ecx, 0xe
    00103e20  rol     r10d, 0xa
    00103e24  xor     r10d, r8d
    00103e27  xor     r10d, ecx
    00103e2a  mov     ecx, dword ptr [rsp + -0x24]
    00103e2e  xor     r10d, edi
    00103e31  xor     ecx, edx
    00103e33  xor     ecx, r9d
    00103e36  xor     ecx, r10d
    00103e39  mov     edi, ecx
    00103e3b  shr     edi, 0x18
    00103e3e  movzx   r8d, byte ptr [rax + rdi*0x1]
    00103e43  movzx   edi, cl
    00103e46  movzx   edi, byte ptr [rax + rdi*0x1]
    00103e4a  shl     r8d, 0x18
    00103e4e  xor     r8d, edi
    00103e51  mov     edi, ecx
    00103e53  movzx   ecx, ch
    00103e56  shr     edi, 0x10
    00103e59  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103e5d  movzx   edi, dil
    00103e61  movzx   edi, byte ptr [rax + rdi*0x1]
    00103e65  shl     ecx, 0x8
    00103e68  shl     edi, 0x10
    00103e6b  xor     edi, r8d
    00103e6e  xor     edi, ecx
    00103e70  mov     r8d, edi
    00103e73  xor     esi, edi
    00103e75  mov     r14d, edi
    00103e78  rol     r8d, 0x2
    00103e7c  ror     r14d, 0x8
    00103e80  xor     esi, r8d
    00103e83  mov     r8d, edi
    00103e86  ror     edi, 0xe
    00103e89  rol     r8d, 0xa
    00103e8d  xor     r8d, esi
    00103e90  xor     r8d, edi
    00103e93  xor     r8d, r14d
    00103e96  xor     ebx, r9d
    00103e99  xor     ebx, r10d
    00103e9c  xor     ebx, r8d
    00103e9f  mov     esi, ebx
    00103ea1  mov     edi, ebx
    00103ea3  shr     esi, 0x18
    00103ea6  shr     edi, 0x10
    00103ea9  mov     ecx, esi
    00103eab  movzx   esi, byte ptr [rax + rcx*0x1]
    00103eaf  movzx   ecx, bl
    00103eb2  movzx   ebx, bh
    00103eb5  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103eb9  shl     esi, 0x18
    00103ebc  xor     esi, ecx
    00103ebe  movzx   ecx, dil
    00103ec2  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103ec6  shl     ecx, 0x10
    00103ec9  xor     ecx, esi
    00103ecb  movzx   esi, byte ptr [rax + rbx*0x1]
    00103ecf  shl     esi, 0x8
    00103ed2  xor     ecx, esi
    00103ed4  mov     esi, ecx
    00103ed6  xor     edx, ecx
    00103ed8  mov     edi, ecx
    00103eda  rol     esi, 0x2
    00103edd  ror     edi, 0x8
    00103ee0  xor     edx, esi
    00103ee2  mov     esi, ecx
    00103ee4  ror     ecx, 0xe
    00103ee7  rol     esi, 0xa
    00103eea  xor     esi, edx
    00103eec  mov     edx, dword ptr [rsp + -0x1c]
    00103ef0  xor     esi, ecx
    00103ef2  xor     edx, r10d
    00103ef5  xor     esi, edi
    00103ef7  xor     edx, r8d
    00103efa  xor     edx, esi
    00103efc  mov     ebx, edx
    00103efe  shr     ebx, 0x18
    00103f01  mov     ecx, ebx
    00103f03  mov     ebx, edx
    00103f05  movzx   edi, byte ptr [rax + rcx*0x1]
    00103f09  movzx   ecx, dl
    00103f0c  shr     ebx, 0x10
    00103f0f  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103f13  shl     edi, 0x18
    00103f16  xor     edi, ecx
    00103f18  movzx   ecx, bl
    00103f1b  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103f1f  shl     ecx, 0x10
    00103f22  xor     edi, ecx
    00103f24  movzx   ecx, dh
    00103f27  movzx   edx, byte ptr [rax + rcx*0x1]
    00103f2b  shl     edx, 0x8
    00103f2e  xor     edx, edi
    00103f30  mov     ebx, edx
    00103f32  mov     edi, edx
    00103f34  ror     ebx, 0x8
    00103f37  rol     edi, 0x2
    00103f3a  xor     r9d, edx
    00103f3d  xor     r9d, edi
    00103f40  mov     edi, edx
    00103f42  ror     edx, 0xe
    00103f45  rol     edi, 0xa
    00103f48  xor     r9d, edi
    00103f4b  xor     edx, r9d
    00103f4e  mov     r9d, ebx
    00103f51  xor     r9d, edx
    00103f54  mov     edx, dword ptr [rsp + -0x18]
    00103f58  xor     edx, r8d
    00103f5b  xor     edx, esi
    00103f5d  xor     edx, r9d
    00103f60  mov     ebx, edx
    00103f62  shr     ebx, 0x18
    00103f65  mov     ecx, ebx
    00103f67  mov     ebx, edx
    00103f69  movzx   edi, byte ptr [rax + rcx*0x1]
    00103f6d  movzx   ecx, dl
    00103f70  shr     ebx, 0x10
    00103f73  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103f77  shl     edi, 0x18
    00103f7a  xor     edi, ecx
    00103f7c  movzx   ecx, bl
    00103f7f  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103f83  shl     ecx, 0x10
    00103f86  xor     edi, ecx
    00103f88  movzx   ecx, dh
    00103f8b  movzx   edx, byte ptr [rax + rcx*0x1]
    00103f8f  shl     edx, 0x8
    00103f92  xor     edx, edi
    00103f94  mov     ebx, edx
    00103f96  xor     r10d, edx
    00103f99  mov     edi, edx
    00103f9b  rol     ebx, 0x2
    00103f9e  ror     edi, 0x8
    00103fa1  mov     ecx, ebx
    00103fa3  xor     ecx, r10d
    00103fa6  mov     r10d, edx
    00103fa9  ror     edx, 0xe
    00103fac  rol     r10d, 0xa
    00103fb0  xor     ecx, r10d
    00103fb3  xor     edx, ecx
    00103fb5  mov     ecx, dword ptr [rsp + -0x14]
    00103fb9  xor     edi, edx
    00103fbb  xor     ecx, esi
    00103fbd  mov     r10d, edi
    00103fc0  xor     ecx, r9d
    00103fc3  xor     ecx, edi
    00103fc5  mov     ebx, ecx
    00103fc7  movzx   edi, cl
    00103fca  shr     ebx, 0x18
    00103fcd  movzx   edi, byte ptr [rax + rdi*0x1]
    00103fd1  mov     edx, ebx
    00103fd3  movzx   edx, byte ptr [rax + rdx*0x1]
    00103fd7  shl     edx, 0x18
    00103fda  xor     edx, edi
    00103fdc  mov     edi, ecx
    00103fde  movzx   ecx, ch
    00103fe1  shr     edi, 0x10
    00103fe4  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103fe8  movzx   edi, dil
    00103fec  movzx   edi, byte ptr [rax + rdi*0x1]
    00103ff0  shl     ecx, 0x8
    00103ff3  shl     edi, 0x10
    00103ff6  xor     edx, edi
    00103ff8  xor     edx, ecx
    00103ffa  mov     ebx, edx
    00103ffc  xor     r8d, edx
    00103fff  mov     edi, edx
    00104001  rol     ebx, 0x2
    00104004  ror     edi, 0x8
    00104007  mov     ecx, ebx
    00104009  xor     ecx, r8d
    0010400c  mov     r8d, edx
    0010400f  ror     edx, 0xe
    00104012  rol     r8d, 0xa
    00104016  xor     ecx, r8d
    00104019  xor     edx, ecx
    0010401b  mov     ecx, dword ptr [rsp + -0x10]
    0010401f  xor     edi, edx
    00104021  xor     ecx, r9d
    00104024  mov     r8d, edi
    00104027  xor     ecx, r10d
    0010402a  xor     ecx, edi
    0010402c  mov     ebx, ecx
    0010402e  movzx   edi, cl
    00104031  shr     ebx, 0x18
    00104034  movzx   edi, byte ptr [rax + rdi*0x1]
    00104038  mov     edx, ebx
    0010403a  movzx   edx, byte ptr [rax + rdx*0x1]
    0010403e  shl     edx, 0x18
    00104041  xor     edx, edi
    00104043  mov     edi, ecx
    00104045  movzx   ecx, ch
    00104048  shr     edi, 0x10
    0010404b  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010404f  movzx   edi, dil
    00104053  movzx   edi, byte ptr [rax + rdi*0x1]
    00104057  shl     ecx, 0x8
    0010405a  shl     edi, 0x10
    0010405d  xor     edx, edi
    0010405f  xor     edx, ecx
    00104061  mov     ecx, dword ptr [rsp + -0xc]
    00104065  mov     ebx, edx
    00104067  xor     esi, edx
    00104069  mov     r11d, edx
    0010406c  rol     ebx, 0x2
    0010406f  ror     r11d, 0x8
    00104073  xor     esi, ebx
    00104075  mov     ebx, edx
    00104077  rol     ebx, 0xa
    0010407a  xor     esi, ebx
    0010407c  ror     edx, 0xe
    0010407f  xor     ecx, r10d
    00104082  xor     edx, esi
    00104084  xor     ecx, r8d
    00104087  xor     r11d, edx
    0010408a  xor     ecx, r11d
    0010408d  mov     edx, ecx
    0010408f  movzx   esi, cl
    00104092  shr     edx, 0x18
    00104095  movzx   esi, byte ptr [rax + rsi*0x1]
    00104099  movzx   edx, byte ptr [rax + rdx*0x1]
    0010409d  shl     edx, 0x18
    001040a0  xor     edx, esi
    001040a2  mov     esi, ecx
    001040a4  movzx   ecx, ch
    001040a7  shr     esi, 0x10
    001040aa  movzx   ecx, byte ptr [rax + rcx*0x1]
    001040ae  movzx   esi, sil
    001040b2  movzx   esi, byte ptr [rax + rsi*0x1]
    001040b6  shl     ecx, 0x8
    001040b9  shl     esi, 0x10
    001040bc  xor     edx, esi
    001040be  xor     edx, ecx
    001040c0  mov     ecx, dword ptr [rsp + -0x8]
    001040c4  mov     esi, edx
    001040c6  xor     r9d, edx
    001040c9  mov     ebx, edx
    001040cb  rol     esi, 0x2
    001040ce  xor     ecx, r8d
    001040d1  ror     ebx, 0x8
    001040d4  xor     r9d, esi
    001040d7  mov     esi, edx
    001040d9  ror     edx, 0xe
    001040dc  xor     ecx, r11d
    001040df  rol     esi, 0xa
    001040e2  xor     r9d, esi
    001040e5  xor     r9d, edx
    001040e8  xor     ebx, r9d
    001040eb  xor     ecx, ebx
    001040ed  mov     edx, ecx
    001040ef  movzx   esi, cl
    001040f2  shr     edx, 0x18
    001040f5  movzx   esi, byte ptr [rax + rsi*0x1]
    001040f9  movzx   edx, byte ptr [rax + rdx*0x1]
    001040fd  shl     edx, 0x18
    00104100  xor     edx, esi
    00104102  mov     esi, ecx
    00104104  movzx   ecx, ch
    00104107  shr     esi, 0x10
    0010410a  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010410e  movzx   esi, sil
    00104112  movzx   esi, byte ptr [rax + rsi*0x1]
    00104116  shl     esi, 0x10
    00104119  xor     edx, esi
    0010411b  shl     ecx, 0x8
    0010411e  xor     edx, ecx
    00104120  mov     ecx, dword ptr [rsp + -0x4]
    00104124  mov     esi, edx
    00104126  xor     r10d, edx
    00104129  mov     r12d, edx
    0010412c  rol     esi, 0x2
    0010412f  ror     r12d, 0x8
    00104133  xor     ecx, r11d
    00104136  xor     r10d, esi
    00104139  mov     esi, edx
    0010413b  ror     edx, 0xe
    0010413e  xor     ecx, ebx
    00104140  rol     esi, 0xa
    00104143  xor     r10d, esi
    00104146  xor     r10d, edx
    00104149  xor     r12d, r10d
    0010414c  xor     ecx, r12d
    0010414f  mov     edx, ecx
    00104151  movzx   esi, cl
    00104154  shr     edx, 0x18
    00104157  movzx   esi, byte ptr [rax + rsi*0x1]
    0010415b  movzx   edx, byte ptr [rax + rdx*0x1]
    0010415f  shl     edx, 0x18
    00104162  xor     edx, esi
    00104164  mov     esi, ecx
    00104166  movzx   ecx, ch
    00104169  shr     esi, 0x10
    0010416c  movzx   esi, sil
    00104170  movzx   esi, byte ptr [rax + rsi*0x1]
    00104174  movzx   eax, byte ptr [rax + rcx*0x1]
    00104178  shl     esi, 0x10
    0010417b  shl     eax, 0x8
    0010417e  xor     edx, esi
    00104180  xor     eax, edx
    00104182  mov     edx, eax
    00104184  xor     r8d, eax
    00104187  mov     r10d, eax
    0010418a  rol     edx, 0x2
    0010418d  ror     r10d, 0x8
    00104191  xor     r8d, edx
    00104194  mov     edx, eax
    00104196  ror     eax, 0xe
    00104199  rol     edx, 0xa
    0010419c  xor     r8d, edx
    0010419f  xor     r8d, eax
    001041a2  xor     r10d, r8d
    001041a5  mov     eax, r10d
    001041a8  movzx   edx, r12b
    001041ac  mov     r13d, r12d
    001041af  mov     ebp, r12d
    001041b2  shr     eax, 0x10
    001041b5  shl     rdx, 0x8
    001041b9  mov     r8d, r11d
    001041bc  mov     r9d, r11d
    001041bf  mov     r15d, eax
    001041c2  mov     eax, r12d
    001041c5  shr     r13d, 0x10
    001041c9  mov     esi, ebx
    001041cb  movzx   eax, ah
    001041ce  movzx   r13d, r13b
    001041d2  shr     ebp, 0x18
    001041d5  mov     edi, ebx
    001041d7  or      rdx, rax
    001041da  movzx   ebp, bpl
    001041de  mov     eax, r10d
    001041e1  shr     r9d, 0x10
    001041e5  shl     rdx, 0x8
    001041e9  movzx   eax, ah
    001041ec  movzx   r9d, r9b
    001041f0  shr     r8d, 0x18
    001041f4  or      rdx, r13
    001041f7  movzx   r8d, r8b
    001041fb  shr     edi, 0x10
    001041fe  mov     ecx, r10d
    00104201  shl     rdx, 0x8
    00104205  movzx   edi, dil
    00104209  shr     ecx, 0x18
    0010420c  or      rdx, rbp
    0010420f  movzx   ebp, r10b
    00104213  shr     esi, 0x18
    00104216  movzx   ecx, cl
    00104219  shl     rdx, 0x8
    0010421d  movzx   esi, sil
    00104221  or      rdx, rbp
    00104224  shl     rdx, 0x8
    00104228  or      rdx, rax
    0010422b  movzx   eax, r15b
    0010422f  movzx   r15d, r11b
    00104233  shl     rdx, 0x8
    00104237  or      rdx, rax
    0010423a  mov     eax, r11d
    0010423d  movzx   eax, ah
    00104240  shl     rdx, 0x8
    00104244  mov     r11, rax
    00104247  mov     rax, r15
    0010424a  shl     rax, 0x8
    0010424e  or      rax, r11
    00104251  shl     rax, 0x8
    00104255  or      rax, r9
    00104258  shl     rax, 0x8
    0010425c  or      rax, r8
    0010425f  movzx   r8d, bl
    00104263  movzx   ebx, bh
    00104266  shl     rax, 0x8
    0010426a  or      rax, r8
    0010426d  shl     rax, 0x8
    00104271  or      rax, rbx
    00104274  shl     rax, 0x8
    00104278  or      rax, rdi
    0010427b  or      rdx, rcx
    0010427e  shl     rax, 0x8
    00104282  mov     qword ptr [rsp + -0x78], rdx
    00104287  or      rax, rsi
    0010428a  mov     qword ptr [rsp + -0x70], rax
    0010428f  mov     rax, qword ptr [rsp]
    00104293  movdqa  xmm0, xmmword ptr [rsp + -0x78]
    00104299  movups  xmmword ptr [rax], xmm0
    0010429c  add     rsp, 0x10
    001042a0  pop     rbx
    001042a1  pop     rbp
    001042a2  pop     r12
    001042a4  pop     r13
    001042a6  pop     r14
    001042a8  pop     r15
    001042aa  ret     
    001042b0  lea     r12d, [r13 + -0x28955b88]
    001042b7  add     r14d, 0x242070db
    001042be  and     r10d, ebp
    001042c1  and     ebp, ebx
    001042c3  mov     r13d, r12d
    001042c6  mov     eax, r12d
    001042c9  sub     ecx, 0xa83f051
    001042cf  mov     edx, dword ptr [rsp + -0x78]
    001042d3  rol     eax, 0xa
    001042d6  rol     r13d, 0x2
    001042da  add     r13d, eax
    001042dd  mov     eax, r12d
    001042e0  add     r13d, r12d
    001042e3  ror     eax, 0xe
    001042e6  ror     r12d, 0x8
    001042ea  add     eax, r13d
    001042ed  add     eax, r12d
    001042f0  mov     r12d, r14d
    001042f3  add     eax, ebx
    001042f5  rol     r12d, 0x2
    001042f9  add     eax, r11d
    001042fc  add     r10d, eax
    001042ff  mov     eax, r14d
    00104302  rol     eax, 0xa
    00104305  add     r12d, eax
    00104308  mov     eax, r14d
    0010430b  add     r12d, r14d
    0010430e  ror     eax, 0xe
    00104311  add     eax, r12d
    00104314  ror     r14d, 0x8
    00104318  mov     r12d, ecx
    0010431b  add     eax, r14d
    0010431e  rol     r12d, 0xa
    00104322  add     eax, r11d
    00104325  add     eax, ebp
    00104327  mov     ebp, ecx
    00104329  rol     ebp, 0x2
    0010432c  add     eax, r10d
    0010432f  add     ebp, r12d
    00104332  mov     r12d, ecx
    00104335  add     ebp, ecx
    00104337  ror     r12d, 0xe
    0010433b  add     r12d, ebp
    0010433e  ror     ecx, 0x8
    00104341  sub     r9d, 0x57cfb9ed
    00104348  and     ebx, r11d
    0010434b  add     ecx, r12d
    0010434e  mov     ebp, r9d
    00104351  and     r11d, r10d
    00104354  add     r8d, 0x698098d8
    0010435b  add     ecx, ebx
    0010435d  mov     ebx, r9d
    00104360  rol     ebp, 0x2
    00104363  sub     edx, 0xa44f
    00104369  rol     ebx, 0xa
    0010436c  add     ecx, r10d
    0010436f  and     r10d, eax
    00104372  add     ebp, ebx
    00104374  mov     ebx, r9d
    00104377  add     ecx, eax
    00104379  add     ebp, r9d
    0010437c  ror     ebx, 0xe
    0010437f  ror     r9d, 0x8
    00104383  add     ebx, ebp
    00104385  add     ebx, r9d
    00104388  mov     r9d, r8d
    0010438b  add     ebx, eax
    0010438d  rol     r9d, 0xa
    00104391  add     ebx, r11d
    00104394  lea     r11d, [rcx + rbx*0x1]
    00104398  mov     ebx, r8d
    0010439b  rol     ebx, 0x2
    0010439e  add     ebx, r9d
    001043a1  mov     r9d, r8d
    001043a4  add     ebx, r8d
    001043a7  ror     r9d, 0xe
    001043ab  add     r9d, ebx
    001043ae  ror     r8d, 0x8
    001043b2  add     r9d, r8d
    001043b5  add     r9d, ecx
    001043b8  add     r9d, r10d
    001043bb  mov     r10d, edx
    001043be  lea     r8d, [r9 + r11*0x1]
    001043c2  mov     r9d, edx
    001043c5  rol     r9d, 0x2
    001043c9  rol     r10d, 0xa
    001043cd  and     eax, ecx
    001043cf  add     edi, 0x6b901122
    001043d5  add     r9d, r10d
    001043d8  mov     r10d, edx
    001043db  and     ecx, r11d
    001043de  sub     esi, 0x5986bc72
    001043e4  add     r9d, edx
    001043e7  ror     r10d, 0xe
    001043eb  add     r10d, r9d
    001043ee  ror     edx, 0x8
    001043f1  mov     r9d, edi
    001043f4  add     edx, r10d
    001043f7  rol     r9d, 0x2
    001043fb  add     edx, eax
    001043fd  lea     eax, [rdx + r11*0x1]
    00104401  mov     edx, edi
    00104403  rol     edx, 0xa
    00104406  add     eax, r8d
    00104409  add     r9d, edx
    0010440c  mov     edx, edi
    0010440e  add     r9d, edi
    00104411  ror     edx, 0xe
    00104414  add     edx, r9d
    00104417  ror     edi, 0x8
    0010441a  add     edx, edi
    0010441c  mov     edi, esi
    0010441e  add     edx, r8d
    00104421  rol     edi, 0x2
    00104424  add     edx, ecx
    00104426  lea     ecx, [rdx + rax*0x1]
    00104429  mov     edx, esi
    0010442b  rol     edx, 0xa
    0010442e  add     edi, edx
    00104430  mov     edx, esi
    00104432  add     edi, esi
    00104434  ror     edx, 0xe
    00104437  add     edx, edi
    00104439  ror     esi, 0x8
    0010443c  add     edx, esi
    0010443e  add     edx, eax
    00104440  and     r11d, r8d
    00104443  and     r8d, eax
    00104446  and     eax, ecx
    00104448  add     edx, r11d
    0010444b  lea     esi, [rdx + rcx*0x1]
    0010444e  mov     edx, dword ptr [rsp + -0x60]
    00104452  sub     edx, 0x9e1da9e
    00104458  mov     edi, edx
    0010445a  mov     r9d, edx
    0010445d  rol     r9d, 0xa
    00104461  rol     edi, 0x2
    00104464  add     edi, r9d
    00104467  mov     r9d, edx
    0010446a  add     edi, edx
    0010446c  ror     r9d, 0xe
    00104470  add     r9d, edi
    00104473  ror     edx, 0x8
    00104476  add     edx, r9d
    00104479  add     edx, r8d
    0010447c  mov     r8d, dword ptr [rsp + -0x5c]
    00104481  add     edx, ecx
    00104483  add     r8d, 0x265e5a51
    0010448a  add     edx, esi
    0010448c  mov     r9d, r8d
    0010448f  mov     edi, r8d
    00104492  rol     edi, 0xa
    00104495  rol     r9d, 0x2
    00104499  add     r9d, edi
    0010449c  mov     edi, r8d
    0010449f  add     r9d, r8d
    001044a2  ror     edi, 0xe
    001044a5  add     edi, r9d
    001044a8  ror     r8d, 0x8
    001044ac  add     edi, r8d
    001044af  mov     r8d, dword ptr [rsp + -0x58]
    001044b4  add     edi, esi
    001044b6  sub     r8d, 0x29d0efa3
    001044bd  add     edi, eax
    001044bf  mov     r9d, r8d
    001044c2  mov     eax, r8d
    001044c5  add     edi, edx
    001044c7  rol     eax, 0xa
    001044ca  rol     r9d, 0x2
    001044ce  add     r9d, eax
    001044d1  mov     eax, r8d
    001044d4  add     r9d, r8d
    001044d7  ror     eax, 0xe
    001044da  and     ecx, esi
    001044dc  and     esi, edx
    001044de  add     eax, r9d
    001044e1  ror     r8d, 0x8
    001044e5  add     eax, r8d
    001044e8  add     eax, edx
    001044ea  and     edx, edi
    001044ec  add     eax, ecx
    001044ee  lea     ecx, [rax + rdi*0x1]
    001044f1  mov     eax, dword ptr [rsp + -0x54]
    001044f5  sub     eax, 0x275e197f
    001044fa  mov     r8d, eax
    001044fd  mov     r9d, eax
    00104500  rol     r9d, 0xa
    00104504  rol     r8d, 0x2
    00104508  add     r8d, r9d
    0010450b  mov     r9d, eax
    0010450e  add     r8d, eax
    00104511  ror     r9d, 0xe
    00104515  add     r9d, r8d
    00104518  mov     r8d, dword ptr [rsp + -0x50]
    0010451d  ror     eax, 0x8
    00104520  add     eax, r9d
    00104523  add     r8d, 0x21e1cde6
    0010452a  add     eax, esi
    0010452c  mov     r9d, r8d
    0010452f  mov     esi, r8d
    00104532  add     eax, edi
    00104534  rol     esi, 0xa
    00104537  rol     r9d, 0x2
    0010453b  add     eax, ecx
    0010453d  add     r9d, esi
    00104540  mov     esi, r8d
    00104543  add     r9d, r8d
    00104546  ror     esi, 0xe
    00104549  add     esi, r9d
    0010454c  ror     r8d, 0x8
    00104550  add     esi, r8d
    00104553  mov     r8d, dword ptr [rsp + -0x4c]
    00104558  add     esi, ecx
    0010455a  add     esi, edx
    0010455c  sub     r8d, 0xb2af279
    00104563  and     edi, ecx
    00104565  and     ecx, eax
    00104567  mov     r9d, r8d
    0010456a  mov     edx, r8d
    0010456d  add     esi, eax
    0010456f  rol     edx, 0xa
    00104572  rol     r9d, 0x2
    00104576  add     r9d, edx
    00104579  mov     edx, r8d
    0010457c  add     r9d, r8d
    0010457f  ror     edx, 0xe
    00104582  add     edx, r9d
    00104585  ror     r8d, 0x8
    00104589  add     edx, r8d
    0010458c  add     edx, eax
    0010458e  add     edx, edi
    00104590  lea     edi, [rsi + rdx*0x1]
    00104593  mov     edx, dword ptr [rsp + -0x48]
    00104597  sub     edx, 0x561c16fb
    0010459d  mov     r8d, edx
    001045a0  mov     r9d, edx
    001045a3  rol     r9d, 0xa
    001045a7  rol     r8d, 0x2
    001045ab  add     r8d, r9d
    001045ae  mov     r9d, edx
    001045b1  add     r8d, edx
    001045b4  ror     r9d, 0xe
    001045b8  add     r9d, r8d
    001045bb  mov     r8d, dword ptr [rsp + -0x44]
    001045c0  ror     edx, 0x8
    001045c3  add     edx, r9d
    001045c6  add     r8d, 0x676f02d9
    001045cd  add     edx, ecx
    001045cf  mov     r9d, r8d
    001045d2  mov     ecx, r8d
    001045d5  add     edx, esi
    001045d7  rol     ecx, 0xa
    001045da  rol     r9d, 0x2
    001045de  add     edx, edi
    001045e0  add     r9d, ecx
    001045e3  mov     ecx, r8d
    001045e6  add     r9d, r8d
    001045e9  ror     ecx, 0xe
    001045ec  and     eax, esi
    001045ee  and     esi, edi
    001045f0  add     ecx, r9d
    001045f3  ror     r8d, 0x8
    001045f7  add     ecx, r8d
    001045fa  mov     r8d, dword ptr [rsp + -0x40]
    001045ff  add     ecx, edi
    00104601  and     edi, edx
    00104603  sub     r8d, 0x5c6be
    0010460a  add     ecx, eax
    0010460c  mov     r9d, r8d
    0010460f  mov     eax, r8d
    00104612  add     ecx, edx
    00104614  rol     eax, 0xa
    00104617  rol     r9d, 0x2
    0010461b  add     r9d, eax
    0010461e  mov     eax, r8d
    00104621  add     r9d, r8d
    00104624  ror     eax, 0xe
    00104627  add     eax, r9d
    0010462a  ror     r8d, 0x8
    0010462e  add     eax, r8d
    00104631  add     eax, edx
    00104633  add     eax, esi
    00104635  lea     esi, [rcx + rax*0x1]
    00104638  mov     eax, dword ptr [rsp + -0x3c]
    0010463c  add     eax, 0x6d9d6122
    00104641  mov     r8d, eax
    00104644  mov     r9d, eax
    00104647  rol     r9d, 0xa
    0010464b  rol     r8d, 0x2
    0010464f  add     r8d, r9d
    00104652  mov     r9d, eax
    00104655  add     r8d, eax
    00104658  ror     r9d, 0xe
    0010465c  add     r9d, r8d
    0010465f  ror     eax, 0x8
    00104662  mov     r8d, dword ptr [rsp + -0x38]
    00104667  add     eax, r9d
    0010466a  add     eax, edi
    0010466c  add     eax, ecx
    0010466e  add     eax, esi
    00104670  sub     r8d, 0x5b4115bc
    00104677  and     edx, ecx
    00104679  and     ecx, esi
    0010467b  mov     r9d, r8d
    0010467e  mov     edi, r8d
    00104681  rol     edi, 0xa
    00104684  rol     r9d, 0x2
    00104688  add     r9d, edi
    0010468b  mov     edi, r8d
    0010468e  add     r9d, r8d
    00104691  ror     edi, 0xe
    00104694  add     edi, r9d
    00104697  ror     r8d, 0x8
    0010469b  add     edi, r8d
    0010469e  mov     r8d, dword ptr [rsp + -0x34]
    001046a3  add     edi, esi
    001046a5  sub     r8d, 0x944b4a0
    001046ac  add     edi, edx
    001046ae  mov     r9d, r8d
    001046b1  mov     edx, r8d
    001046b4  add     edi, eax
    001046b6  rol     edx, 0xa
    001046b9  rol     r9d, 0x2
    001046bd  add     r9d, edx
    001046c0  mov     edx, r8d
    001046c3  add     r9d, r8d
    001046c6  ror     edx, 0xe
    001046c9  add     edx, r9d
    001046cc  ror     r8d, 0x8
    001046d0  add     edx, r8d
    001046d3  add     edx, eax
    001046d5  add     edx, ecx
    001046d7  lea     ecx, [rdi + rdx*0x1]
    001046da  mov     edx, dword ptr [rsp + -0x30]
    001046de  add     edx, 0x289b7ec6
    001046e4  mov     r8d, edx
    001046e7  mov     r9d, edx
    001046ea  rol     r9d, 0xa
    001046ee  rol     r8d, 0x2
    001046f2  add     r8d, r9d
    001046f5  mov     r9d, edx
    001046f8  add     r8d, edx
    001046fb  ror     r9d, 0xe
    001046ff  add     r9d, r8d
    00104702  mov     r8d, dword ptr [rsp + -0x2c]
    00104707  ror     edx, 0x8
    0010470a  and     esi, eax
    0010470c  add     edx, r9d
    0010470f  and     eax, edi
    00104711  sub     r8d, 0x2b10cf7b
    00104718  add     edx, esi
    0010471a  mov     r9d, r8d
    0010471d  mov     esi, r8d
    00104720  add     edx, edi
    00104722  and     edi, ecx
    00104724  rol     esi, 0xa
    00104727  rol     r9d, 0x2
    0010472b  add     edx, ecx
    0010472d  add     r9d, esi
    00104730  mov     esi, r8d
    00104733  add     r9d, r8d
    00104736  ror     esi, 0xe
    00104739  add     esi, r9d
    0010473c  ror     r8d, 0x8
    00104740  add     esi, r8d
    00104743  mov     r8d, dword ptr [rsp + -0x28]
    00104748  add     esi, ecx
    0010474a  sub     r8d, 0x262b2fc7
    00104751  add     esi, eax
    00104753  mov     r9d, r8d
    00104756  mov     eax, r8d
    00104759  add     esi, edx
    0010475b  rol     eax, 0xa
    0010475e  rol     r9d, 0x2
    00104762  add     r9d, eax
    00104765  mov     eax, r8d
    00104768  add     r9d, r8d
    0010476b  ror     eax, 0xe
    0010476e  add     eax, r9d
    00104771  ror     r8d, 0x8
    00104775  add     eax, r8d
    00104778  mov     r8d, dword ptr [rsp + -0x24]
    0010477d  add     eax, edx
    0010477f  add     eax, edi
    00104781  add     r8d, 0x1fa27cf8
    00104788  and     ecx, edx
    0010478a  and     edx, esi
    0010478c  lea     edi, [rsi + rax*0x1]
    0010478f  mov     r9d, r8d
    00104792  mov     eax, r8d
    00104795  rol     eax, 0xa
    00104798  rol     r9d, 0x2
    0010479c  add     r9d, eax
    0010479f  mov     eax, r8d
    001047a2  add     r9d, r8d
    001047a5  ror     eax, 0xe
    001047a8  add     eax, r9d
    001047ab  ror     r8d, 0x8
    001047af  add     r8d, eax
    001047b2  add     r8d, ecx
    001047b5  mov     ecx, dword ptr [rsp + -0x20]
    001047b9  add     r8d, esi
    001047bc  sub     ecx, 0xbd6ddbc
    001047c2  add     r8d, edi
    001047c5  mov     eax, ecx
    001047c7  mov     r9d, ecx
    001047ca  rol     r9d, 0xa
    001047ce  rol     eax, 0x2
    001047d1  add     eax, r9d
    001047d4  mov     r9d, ecx
    001047d7  add     eax, ecx
    001047d9  ror     r9d, 0xe
    001047dd  add     eax, r9d
    001047e0  ror     ecx, 0x8
    001047e3  add     eax, ecx
    001047e5  mov     ecx, dword ptr [rsp + -0x1c]
    001047e9  add     eax, edi
    001047eb  sub     ecx, 0x546bdc59
    001047f1  add     edx, eax
    001047f3  mov     r9d, ecx
    001047f6  mov     eax, ecx
    001047f8  add     edx, r8d
    001047fb  rol     r9d, 0xa
    001047ff  rol     eax, 0x2
    00104802  add     eax, r9d
    00104805  mov     r9d, ecx
    00104808  add     eax, ecx
    0010480a  ror     r9d, 0xe
    0010480e  add     eax, r9d
    00104811  ror     ecx, 0x8
    00104814  and     esi, edi
    00104816  and     edi, r8d
    00104819  add     eax, ecx
    0010481b  add     eax, r8d
    0010481e  and     r8d, edx
    00104821  add     esi, eax
    00104823  mov     eax, dword ptr [rsp + -0x18]
    00104827  add     esi, edx
    00104829  add     eax, 0x655b59c3
    0010482e  mov     ecx, eax
    00104830  mov     r9d, eax
    00104833  rol     r9d, 0xa
    00104837  rol     ecx, 0x2
    0010483a  add     ecx, r9d
    0010483d  mov     r9d, eax
    00104840  add     ecx, eax
    00104842  ror     r9d, 0xe
    00104846  add     ecx, r9d
    00104849  ror     eax, 0x8
    0010484c  add     ecx, eax
    0010484e  add     ecx, edi
    00104850  mov     edi, dword ptr [rsp + -0x14]
    00104854  add     ecx, edx
    00104856  sub     edi, 0x100b83
    0010485c  add     ecx, esi
    0010485e  mov     eax, edi
    00104860  mov     r9d, edi
    00104863  rol     r9d, 0xa
    00104867  rol     eax, 0x2
    0010486a  add     eax, r9d
    0010486d  mov     r9d, edi
    00104870  add     eax, edi
    00104872  ror     r9d, 0xe
    00104876  ror     edi, 0x8
    00104879  add     eax, r9d
    0010487c  add     eax, edi
    0010487e  mov     edi, dword ptr [rsp + -0x10]
    00104882  add     eax, esi
    00104884  add     eax, r8d
    00104887  add     eax, ecx
    00104889  add     edi, 0x6fa87e4f
    0010488f  and     edx, esi
    00104891  and     esi, ecx
    00104893  mov     r11d, edi
    00104896  mov     r8d, edi
    00104899  rol     r8d, 0xa
    0010489d  rol     r11d, 0x2
    001048a1  add     r11d, r8d
    001048a4  mov     r8d, edi
    001048a7  add     r11d, edi
    001048aa  ror     r8d, 0xe
    001048ae  ror     edi, 0x8
    001048b1  add     r11d, r8d
    001048b4  add     r11d, edi
    001048b7  add     r11d, ecx
    001048ba  add     r11d, edx
    001048bd  mov     edx, dword ptr [rsp + -0xc]
    001048c1  add     r11d, eax
    001048c4  sub     edx, 0x5cfebcec
    001048ca  mov     ebx, edx
    001048cc  mov     edi, edx
    001048ce  rol     edi, 0xa
    001048d1  rol     ebx, 0x2
    001048d4  add     ebx, edi
    001048d6  mov     edi, edx
    001048d8  add     ebx, edx
    001048da  ror     edi, 0xe
    001048dd  ror     edx, 0x8
    001048e0  add     ebx, edi
    001048e2  add     ebx, edx
    001048e4  mov     edx, dword ptr [rsp + -0x8]
    001048e8  add     ebx, esi
    001048ea  sub     edx, 0x8ac817e
    001048f0  add     ebx, eax
    001048f2  mov     r12d, edx
    001048f5  mov     esi, edx
    001048f7  add     ebx, r11d
    001048fa  rol     esi, 0xa
    001048fd  rol     r12d, 0x2
    00104901  add     r12d, esi
    00104904  mov     esi, edx
    00104906  add     r12d, edx
    00104909  ror     esi, 0xe
    0010490c  and     ecx, eax
    0010490e  and     eax, r11d
    00104911  ror     edx, 0x8
    00104914  add     r12d, esi
    00104917  add     r12d, edx
    0010491a  mov     edx, dword ptr [rsp + -0x4]
    0010491e  add     r12d, r11d
    00104921  add     edx, 0x2ad7d2bb
    00104927  add     r12d, ecx
    0010492a  mov     r10d, edx
    0010492d  mov     ecx, edx
    0010492f  add     r12d, ebx
    00104932  rol     ecx, 0xa
    00104935  rol     r10d, 0x2
    00104939  add     r10d, ecx
    0010493c  mov     ecx, edx
    0010493e  add     r10d, edx
    00104941  ror     ecx, 0xe
    00104944  add     r10d, ecx
    00104947  ror     edx, 0x8
    0010494a  add     r10d, edx
    0010494d  add     r10d, ebx
    00104950  add     r10d, eax
    00104953  add     r10d, r12d
    00104956  jmp     0x001041a5
