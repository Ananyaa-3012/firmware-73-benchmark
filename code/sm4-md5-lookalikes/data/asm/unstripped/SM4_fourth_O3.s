main:
    00101080  endbr64 
    00101084  push    rbx
    00101085  sub     rsp, 0x150
    0010108c  movdqa  xmm1, xmmword ptr [0x00104010]
    00101094  movdqa  xmm0, xmmword ptr [0x00104090]
    0010109c  mov     rax, qword ptr fs:[0x28]
    001010a5  mov     qword ptr [rsp + 0x148], rax
    001010ad  xor     eax, eax
    001010af  mov     rbx, rsp
    001010b2  lea     rsi, [rsp + 0x110]
    001010ba  movaps  xmmword ptr [rsp + 0x80], xmm1
    001010c2  movdqa  xmm1, xmmword ptr [0x00104020]
    001010ca  mov     rdi, rbx
    001010cd  movaps  xmmword ptr [rsp + 0x110], xmm0
    001010d5  movaps  xmmword ptr [rsp + 0x90], xmm1
    001010dd  movdqa  xmm1, xmmword ptr [0x00104030]
    001010e5  movaps  xmmword ptr [rsp + 0x120], xmm0
    001010ed  movdqa  xmm0, xmmword ptr [0x001040a0]
    001010f5  movaps  xmmword ptr [rsp + 0xa0], xmm1
    001010fd  movdqa  xmm1, xmmword ptr [0x00104040]
    00101105  movaps  xmmword ptr [rsp + 0x130], xmm0
    0010110d  movaps  xmmword ptr [rsp + 0xb0], xmm1
    00101115  movdqa  xmm1, xmmword ptr [0x00104050]
    0010111d  movaps  xmmword ptr [rsp + 0xc0], xmm1
    00101125  movdqa  xmm1, xmmword ptr [0x00104060]
    0010112d  movaps  xmmword ptr [rsp + 0xd0], xmm1
    00101135  movdqa  xmm1, xmmword ptr [0x00104070]
    0010113d  movaps  xmmword ptr [rsp + 0xe0], xmm1
    00101145  movdqa  xmm1, xmmword ptr [0x00104080]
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
    00101186  call    0x00102cb0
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
    001012d4  lea     rsi, [0x106020]
    001012db  lea     rdx, [0x146140]
    001012e2  pxor    xmm6, xmm6
    001012e6  mov     rdi, rsi
    001012e9  lea     rcx, [0x106140]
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
    001013b4  push    rbp
    001013b5  lea     rax, [0x106020]
    001013bc  push    rbx
    001013bd  mov     r9d, dword ptr [rsi + 0x4]
    001013c1  mov     r10d, dword ptr [rsi + 0xc]
    001013c5  mov     r11d, dword ptr [rsi + 0x8]
    001013c9  bswap   r9d
    001013cc  xor     r9d, 0x56aa3350
    001013d3  mov     r8d, dword ptr [rsi]
    001013d6  mov     ebx, r9d
    001013d9  bswap   r10d
    001013dc  xor     r10d, 0xb27022dc
    001013e3  bswap   r11d
    001013e6  xor     ebx, r10d
    001013e9  xor     r11d, 0x677d9197
    001013f0  bswap   r8d
    001013f3  xor     ebx, r11d
    001013f6  xor     ebx, 0x70e15
    001013fc  mov     edx, ebx
    001013fe  shr     edx, 0x10
    00101401  movzx   edx, dl
    00101404  movzx   ecx, byte ptr [rax + rdx*0x1]
    00101408  mov     edx, ebx
    0010140a  shr     edx, 0x18
    0010140d  movzx   edx, byte ptr [rax + rdx*0x1]
    00101411  shl     ecx, 0x10
    00101414  shl     edx, 0x18
    00101417  add     ecx, edx
    00101419  movzx   edx, bh
    0010141c  movzx   ebx, bl
    0010141f  movzx   edx, byte ptr [rax + rdx*0x1]
    00101423  shl     edx, 0x8
    00101426  add     ecx, edx
    00101428  movzx   edx, byte ptr [rax + rbx*0x1]
    0010142c  mov     ebx, r11d
    0010142f  xor     ebx, r10d
    00101432  add     ecx, edx
    00101434  mov     edx, ecx
    00101436  ror     edx, 0x9
    00101439  xor     edx, r8d
    0010143c  xor     edx, ecx
    0010143e  rol     ecx, 0xd
    00101441  xor     edx, ecx
    00101443  xor     edx, 0xa3b1bac6
    00101449  xor     ebx, edx
    0010144b  mov     dword ptr [rdi], edx
    0010144d  xor     ebx, 0x1c232a31
    00101453  mov     ecx, ebx
    00101455  mov     esi, ebx
    00101457  shr     ecx, 0x10
    0010145a  shr     esi, 0x18
    0010145d  movzx   ecx, cl
    00101460  movzx   esi, byte ptr [rax + rsi*0x1]
    00101464  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101468  shl     esi, 0x18
    0010146b  shl     ecx, 0x10
    0010146e  add     ecx, esi
    00101470  movzx   esi, bh
    00101473  movzx   ebx, bl
    00101476  movzx   esi, byte ptr [rax + rsi*0x1]
    0010147a  shl     esi, 0x8
    0010147d  add     ecx, esi
    0010147f  movzx   esi, byte ptr [rax + rbx*0x1]
    00101483  mov     ebx, r10d
    00101486  add     ecx, esi
    00101488  mov     r8d, ecx
    0010148b  mov     esi, ecx
    0010148d  ror     r8d, 0x9
    00101491  rol     esi, 0xd
    00101494  xor     r9d, ecx
    00101497  xor     esi, r9d
    0010149a  xor     r8d, esi
    0010149d  xor     ebx, r8d
    001014a0  mov     dword ptr [rdi + 0x4], r8d
    001014a4  xor     ebx, edx
    001014a6  xor     ebx, 0x383f464d
    001014ac  mov     ecx, ebx
    001014ae  mov     esi, ebx
    001014b0  shr     ecx, 0x10
    001014b3  shr     esi, 0x18
    001014b6  movzx   ecx, cl
    001014b9  movzx   esi, byte ptr [rax + rsi*0x1]
    001014bd  movzx   ecx, byte ptr [rax + rcx*0x1]
    001014c1  shl     esi, 0x18
    001014c4  shl     ecx, 0x10
    001014c7  add     ecx, esi
    001014c9  movzx   esi, bh
    001014cc  movzx   ebx, bl
    001014cf  movzx   esi, byte ptr [rax + rsi*0x1]
    001014d3  shl     esi, 0x8
    001014d6  add     ecx, esi
    001014d8  movzx   esi, byte ptr [rax + rbx*0x1]
    001014dc  mov     ebx, edx
    001014de  add     ecx, esi
    001014e0  mov     esi, ecx
    001014e2  xor     r11d, ecx
    001014e5  mov     r9d, ecx
    001014e8  rol     esi, 0xd
    001014eb  ror     r9d, 0x9
    001014ef  xor     esi, r11d
    001014f2  xor     r9d, esi
    001014f5  xor     ebx, r9d
    001014f8  mov     dword ptr [rdi + 0x8], r9d
    001014fc  xor     ebx, r8d
    001014ff  xor     ebx, 0x545b6269
    00101505  mov     ecx, ebx
    00101507  mov     esi, ebx
    00101509  shr     ecx, 0x10
    0010150c  shr     esi, 0x18
    0010150f  movzx   ecx, cl
    00101512  movzx   esi, byte ptr [rax + rsi*0x1]
    00101516  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010151a  shl     esi, 0x18
    0010151d  shl     ecx, 0x10
    00101520  add     ecx, esi
    00101522  movzx   esi, bh
    00101525  movzx   ebx, bl
    00101528  movzx   esi, byte ptr [rax + rsi*0x1]
    0010152c  shl     esi, 0x8
    0010152f  add     ecx, esi
    00101531  movzx   esi, byte ptr [rax + rbx*0x1]
    00101535  mov     ebx, r8d
    00101538  add     ecx, esi
    0010153a  mov     esi, ecx
    0010153c  mov     r11d, ecx
    0010153f  ror     esi, 0x9
    00101542  rol     r11d, 0xd
    00101546  xor     r10d, ecx
    00101549  mov     ecx, r11d
    0010154c  xor     ecx, r10d
    0010154f  xor     esi, ecx
    00101551  xor     ebx, esi
    00101553  mov     dword ptr [rdi + 0xc], esi
    00101556  xor     ebx, r9d
    00101559  xor     ebx, 0x70777e85
    0010155f  mov     ecx, ebx
    00101561  mov     r10d, ebx
    00101564  movzx   ebp, bh
    00101567  movzx   ebx, bl
    0010156a  shr     ecx, 0x10
    0010156d  shr     r10d, 0x18
    00101571  movzx   ecx, cl
    00101574  movzx   r10d, byte ptr [rax + r10*0x1]
    00101579  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010157d  shl     r10d, 0x18
    00101581  shl     ecx, 0x10
    00101584  add     ecx, r10d
    00101587  movzx   r10d, byte ptr [rax + rbp*0x1]
    0010158c  shl     r10d, 0x8
    00101590  add     ecx, r10d
    00101593  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101598  mov     ebx, r9d
    0010159b  add     ecx, r10d
    0010159e  mov     r10d, ecx
    001015a1  mov     r11d, ecx
    001015a4  xor     edx, ecx
    001015a6  rol     r10d, 0xd
    001015aa  ror     r11d, 0x9
    001015ae  mov     ecx, r10d
    001015b1  xor     ecx, edx
    001015b3  mov     edx, r11d
    001015b6  xor     edx, ecx
    001015b8  xor     ebx, edx
    001015ba  mov     dword ptr [rdi + 0x10], edx
    001015bd  xor     ebx, esi
    001015bf  xor     ebx, 0x8c939aa1
    001015c5  mov     ecx, ebx
    001015c7  mov     r10d, ebx
    001015ca  movzx   ebp, bh
    001015cd  movzx   ebx, bl
    001015d0  shr     ecx, 0x10
    001015d3  shr     r10d, 0x18
    001015d7  movzx   ecx, cl
    001015da  movzx   r10d, byte ptr [rax + r10*0x1]
    001015df  movzx   ecx, byte ptr [rax + rcx*0x1]
    001015e3  shl     r10d, 0x18
    001015e7  shl     ecx, 0x10
    001015ea  add     ecx, r10d
    001015ed  movzx   r10d, byte ptr [rax + rbp*0x1]
    001015f2  shl     r10d, 0x8
    001015f6  add     ecx, r10d
    001015f9  movzx   r10d, byte ptr [rax + rbx*0x1]
    001015fe  mov     ebx, esi
    00101600  add     ecx, r10d
    00101603  mov     r11d, ecx
    00101606  mov     r10d, ecx
    00101609  ror     r11d, 0x9
    0010160d  rol     r10d, 0xd
    00101611  xor     r8d, ecx
    00101614  mov     ecx, r10d
    00101617  xor     ecx, r8d
    0010161a  xor     r11d, ecx
    0010161d  xor     ebx, r11d
    00101620  mov     dword ptr [rdi + 0x14], r11d
    00101624  xor     ebx, edx
    00101626  xor     ebx, 0xa8afb6bd
    0010162c  mov     ecx, ebx
    0010162e  mov     r8d, ebx
    00101631  movzx   ebp, bh
    00101634  movzx   ebx, bl
    00101637  shr     ecx, 0x10
    0010163a  shr     r8d, 0x18
    0010163e  movzx   ecx, cl
    00101641  movzx   r8d, byte ptr [rax + r8*0x1]
    00101646  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010164a  shl     r8d, 0x18
    0010164e  shl     ecx, 0x10
    00101651  add     ecx, r8d
    00101654  movzx   r8d, byte ptr [rax + rbp*0x1]
    00101659  shl     r8d, 0x8
    0010165d  add     ecx, r8d
    00101660  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101665  mov     ebx, edx
    00101667  add     ecx, r8d
    0010166a  mov     r10d, ecx
    0010166d  xor     r9d, ecx
    00101670  mov     r8d, ecx
    00101673  rol     r10d, 0xd
    00101677  ror     r8d, 0x9
    0010167b  mov     ecx, r10d
    0010167e  xor     ecx, r9d
    00101681  xor     r8d, ecx
    00101684  xor     ebx, r8d
    00101687  mov     dword ptr [rdi + 0x18], r8d
    0010168b  xor     ebx, r11d
    0010168e  xor     ebx, 0xc4cbd2d9
    00101694  mov     ecx, ebx
    00101696  mov     r9d, ebx
    00101699  movzx   ebp, bh
    0010169c  movzx   ebx, bl
    0010169f  shr     ecx, 0x10
    001016a2  shr     r9d, 0x18
    001016a6  movzx   ecx, cl
    001016a9  movzx   r9d, byte ptr [rax + r9*0x1]
    001016ae  movzx   ecx, byte ptr [rax + rcx*0x1]
    001016b2  shl     r9d, 0x18
    001016b6  shl     ecx, 0x10
    001016b9  add     ecx, r9d
    001016bc  movzx   r9d, byte ptr [rax + rbp*0x1]
    001016c1  shl     r9d, 0x8
    001016c5  add     ecx, r9d
    001016c8  movzx   r9d, byte ptr [rax + rbx*0x1]
    001016cd  mov     ebx, r11d
    001016d0  add     ecx, r9d
    001016d3  mov     r9d, ecx
    001016d6  mov     r10d, ecx
    001016d9  ror     r9d, 0x9
    001016dd  rol     r10d, 0xd
    001016e1  xor     esi, ecx
    001016e3  mov     ecx, r10d
    001016e6  xor     ecx, esi
    001016e8  xor     r9d, ecx
    001016eb  xor     ebx, r9d
    001016ee  mov     dword ptr [rdi + 0x1c], r9d
    001016f2  xor     ebx, r8d
    001016f5  xor     ebx, 0xe0e7eef5
    001016fb  mov     ecx, ebx
    001016fd  mov     esi, ebx
    001016ff  shr     ecx, 0x10
    00101702  shr     esi, 0x18
    00101705  movzx   ecx, cl
    00101708  movzx   esi, byte ptr [rax + rsi*0x1]
    0010170c  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101710  shl     esi, 0x18
    00101713  shl     ecx, 0x10
    00101716  add     ecx, esi
    00101718  movzx   esi, bh
    0010171b  movzx   ebx, bl
    0010171e  movzx   esi, byte ptr [rax + rsi*0x1]
    00101722  shl     esi, 0x8
    00101725  add     ecx, esi
    00101727  movzx   esi, byte ptr [rax + rbx*0x1]
    0010172b  add     ecx, esi
    0010172d  mov     esi, ecx
    0010172f  xor     edx, ecx
    00101731  mov     r10d, ecx
    00101734  mov     ecx, r8d
    00101737  rol     esi, 0xd
    0010173a  ror     r10d, 0x9
    0010173e  xor     edx, esi
    00101740  xor     r10d, edx
    00101743  xor     ecx, r10d
    00101746  mov     dword ptr [rdi + 0x20], r10d
    0010174a  xor     ecx, r9d
    0010174d  xor     ecx, 0xfc030a11
    00101753  mov     edx, ecx
    00101755  mov     esi, ecx
    00101757  shr     edx, 0x10
    0010175a  shr     esi, 0x18
    0010175d  movzx   edx, dl
    00101760  movzx   esi, byte ptr [rax + rsi*0x1]
    00101764  movzx   edx, byte ptr [rax + rdx*0x1]
    00101768  shl     esi, 0x18
    0010176b  shl     edx, 0x10
    0010176e  add     edx, esi
    00101770  movzx   esi, ch
    00101773  movzx   ecx, cl
    00101776  movzx   esi, byte ptr [rax + rsi*0x1]
    0010177a  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010177e  shl     esi, 0x8
    00101781  add     edx, esi
    00101783  add     edx, ecx
    00101785  mov     esi, edx
    00101787  mov     ecx, edx
    00101789  ror     esi, 0x9
    0010178c  rol     ecx, 0xd
    0010178f  xor     r11d, edx
    00101792  xor     ecx, r11d
    00101795  xor     esi, ecx
    00101797  mov     ecx, r9d
    0010179a  xor     ecx, esi
    0010179c  mov     dword ptr [rdi + 0x24], esi
    0010179f  xor     ecx, r10d
    001017a2  xor     ecx, 0x181f262d
    001017a8  mov     edx, ecx
    001017aa  mov     r11d, ecx
    001017ad  movzx   ebx, ch
    001017b0  movzx   ecx, cl
    001017b3  shr     edx, 0x10
    001017b6  shr     r11d, 0x18
    001017ba  movzx   ecx, byte ptr [rax + rcx*0x1]
    001017be  movzx   edx, dl
    001017c1  movzx   r11d, byte ptr [rax + r11*0x1]
    001017c6  movzx   edx, byte ptr [rax + rdx*0x1]
    001017ca  shl     r11d, 0x18
    001017ce  shl     edx, 0x10
    001017d1  add     edx, r11d
    001017d4  movzx   r11d, byte ptr [rax + rbx*0x1]
    001017d9  mov     ebx, r10d
    001017dc  shl     r11d, 0x8
    001017e0  add     edx, r11d
    001017e3  add     edx, ecx
    001017e5  mov     r11d, edx
    001017e8  xor     r8d, edx
    001017eb  mov     ecx, edx
    001017ed  rol     r11d, 0xd
    001017f1  ror     ecx, 0x9
    001017f4  mov     edx, r11d
    001017f7  xor     edx, r8d
    001017fa  xor     ecx, edx
    001017fc  xor     ebx, ecx
    001017fe  mov     dword ptr [rdi + 0x28], ecx
    00101801  xor     ebx, esi
    00101803  xor     ebx, 0x343b4249
    00101809  mov     edx, ebx
    0010180b  mov     r8d, ebx
    0010180e  movzx   ebp, bh
    00101811  movzx   ebx, bl
    00101814  shr     edx, 0x10
    00101817  shr     r8d, 0x18
    0010181b  movzx   edx, dl
    0010181e  movzx   r8d, byte ptr [rax + r8*0x1]
    00101823  movzx   edx, byte ptr [rax + rdx*0x1]
    00101827  shl     r8d, 0x18
    0010182b  shl     edx, 0x10
    0010182e  add     edx, r8d
    00101831  movzx   r8d, byte ptr [rax + rbp*0x1]
    00101836  shl     r8d, 0x8
    0010183a  add     edx, r8d
    0010183d  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101842  mov     ebx, esi
    00101844  add     edx, r8d
    00101847  mov     r8d, edx
    0010184a  mov     r11d, edx
    0010184d  ror     r8d, 0x9
    00101851  rol     r11d, 0xd
    00101855  xor     r9d, edx
    00101858  mov     edx, r11d
    0010185b  xor     edx, r9d
    0010185e  xor     r8d, edx
    00101861  xor     ebx, r8d
    00101864  mov     dword ptr [rdi + 0x2c], r8d
    00101868  xor     ebx, ecx
    0010186a  xor     ebx, 0x50575e65
    00101870  mov     edx, ebx
    00101872  mov     r9d, ebx
    00101875  movzx   ebp, bh
    00101878  movzx   ebx, bl
    0010187b  shr     edx, 0x10
    0010187e  shr     r9d, 0x18
    00101882  movzx   edx, dl
    00101885  movzx   r9d, byte ptr [rax + r9*0x1]
    0010188a  movzx   edx, byte ptr [rax + rdx*0x1]
    0010188e  shl     r9d, 0x18
    00101892  shl     edx, 0x10
    00101895  add     edx, r9d
    00101898  movzx   r9d, byte ptr [rax + rbp*0x1]
    0010189d  shl     r9d, 0x8
    001018a1  add     edx, r9d
    001018a4  movzx   r9d, byte ptr [rax + rbx*0x1]
    001018a9  mov     ebx, ecx
    001018ab  add     edx, r9d
    001018ae  mov     r11d, edx
    001018b1  xor     r10d, edx
    001018b4  mov     r9d, edx
    001018b7  rol     r11d, 0xd
    001018bb  ror     r9d, 0x9
    001018bf  mov     edx, r11d
    001018c2  xor     edx, r10d
    001018c5  xor     r9d, edx
    001018c8  xor     ebx, r9d
    001018cb  mov     dword ptr [rdi + 0x30], r9d
    001018cf  xor     ebx, r8d
    001018d2  xor     ebx, 0x6c737a81
    001018d8  mov     edx, ebx
    001018da  mov     r10d, ebx
    001018dd  movzx   ebp, bh
    001018e0  movzx   ebx, bl
    001018e3  shr     edx, 0x10
    001018e6  shr     r10d, 0x18
    001018ea  movzx   edx, dl
    001018ed  movzx   r10d, byte ptr [rax + r10*0x1]
    001018f2  movzx   edx, byte ptr [rax + rdx*0x1]
    001018f6  shl     r10d, 0x18
    001018fa  shl     edx, 0x10
    001018fd  add     edx, r10d
    00101900  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101905  shl     r10d, 0x8
    00101909  add     edx, r10d
    0010190c  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101911  mov     ebx, r8d
    00101914  add     edx, r10d
    00101917  mov     r10d, edx
    0010191a  mov     r11d, edx
    0010191d  ror     r10d, 0x9
    00101921  rol     r11d, 0xd
    00101925  xor     esi, edx
    00101927  mov     edx, r11d
    0010192a  xor     edx, esi
    0010192c  xor     r10d, edx
    0010192f  xor     ebx, r10d
    00101932  mov     dword ptr [rdi + 0x34], r10d
    00101936  xor     ebx, r9d
    00101939  xor     ebx, 0x888f969d
    0010193f  mov     edx, ebx
    00101941  mov     esi, ebx
    00101943  shr     edx, 0x10
    00101946  shr     esi, 0x18
    00101949  movzx   edx, dl
    0010194c  movzx   esi, byte ptr [rax + rsi*0x1]
    00101950  movzx   edx, byte ptr [rax + rdx*0x1]
    00101954  shl     esi, 0x18
    00101957  shl     edx, 0x10
    0010195a  add     edx, esi
    0010195c  movzx   esi, bh
    0010195f  movzx   ebx, bl
    00101962  movzx   esi, byte ptr [rax + rsi*0x1]
    00101966  shl     esi, 0x8
    00101969  add     edx, esi
    0010196b  movzx   esi, byte ptr [rax + rbx*0x1]
    0010196f  add     edx, esi
    00101971  mov     r11d, edx
    00101974  xor     ecx, edx
    00101976  mov     esi, edx
    00101978  rol     r11d, 0xd
    0010197c  ror     esi, 0x9
    0010197f  mov     edx, r11d
    00101982  xor     edx, ecx
    00101984  mov     ecx, r9d
    00101987  xor     esi, edx
    00101989  xor     ecx, esi
    0010198b  mov     dword ptr [rdi + 0x38], esi
    0010198e  xor     ecx, r10d
    00101991  xor     ecx, 0xa4abb2b9
    00101997  mov     edx, ecx
    00101999  mov     r11d, ecx
    0010199c  movzx   ebx, ch
    0010199f  movzx   ecx, cl
    001019a2  shr     edx, 0x10
    001019a5  shr     r11d, 0x18
    001019a9  movzx   ecx, byte ptr [rax + rcx*0x1]
    001019ad  movzx   edx, dl
    001019b0  movzx   r11d, byte ptr [rax + r11*0x1]
    001019b5  movzx   edx, byte ptr [rax + rdx*0x1]
    001019b9  shl     r11d, 0x18
    001019bd  shl     edx, 0x10
    001019c0  add     edx, r11d
    001019c3  movzx   r11d, byte ptr [rax + rbx*0x1]
    001019c8  mov     ebx, r10d
    001019cb  shl     r11d, 0x8
    001019cf  add     edx, r11d
    001019d2  add     edx, ecx
    001019d4  mov     ecx, edx
    001019d6  mov     r11d, edx
    001019d9  ror     ecx, 0x9
    001019dc  rol     r11d, 0xd
    001019e0  xor     r8d, edx
    001019e3  mov     edx, r11d
    001019e6  xor     edx, r8d
    001019e9  xor     ecx, edx
    001019eb  xor     ebx, ecx
    001019ed  mov     dword ptr [rdi + 0x3c], ecx
    001019f0  xor     ebx, esi
    001019f2  xor     ebx, 0xc0c7ced5
    001019f8  mov     edx, ebx
    001019fa  mov     r8d, ebx
    001019fd  movzx   ebp, bh
    00101a00  movzx   ebx, bl
    00101a03  shr     edx, 0x10
    00101a06  shr     r8d, 0x18
    00101a0a  movzx   edx, dl
    00101a0d  movzx   r8d, byte ptr [rax + r8*0x1]
    00101a12  movzx   edx, byte ptr [rax + rdx*0x1]
    00101a16  shl     r8d, 0x18
    00101a1a  shl     edx, 0x10
    00101a1d  add     edx, r8d
    00101a20  movzx   r8d, byte ptr [rax + rbp*0x1]
    00101a25  shl     r8d, 0x8
    00101a29  add     edx, r8d
    00101a2c  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101a31  mov     ebx, esi
    00101a33  add     edx, r8d
    00101a36  mov     r11d, edx
    00101a39  xor     r9d, edx
    00101a3c  mov     r8d, edx
    00101a3f  rol     r11d, 0xd
    00101a43  ror     r8d, 0x9
    00101a47  mov     edx, r11d
    00101a4a  xor     edx, r9d
    00101a4d  xor     r8d, edx
    00101a50  xor     ebx, r8d
    00101a53  mov     dword ptr [rdi + 0x40], r8d
    00101a57  xor     ebx, ecx
    00101a59  xor     ebx, 0xdce3eaf1
    00101a5f  mov     edx, ebx
    00101a61  mov     r9d, ebx
    00101a64  movzx   ebp, bh
    00101a67  movzx   ebx, bl
    00101a6a  shr     edx, 0x10
    00101a6d  shr     r9d, 0x18
    00101a71  movzx   edx, dl
    00101a74  movzx   r9d, byte ptr [rax + r9*0x1]
    00101a79  movzx   edx, byte ptr [rax + rdx*0x1]
    00101a7d  shl     r9d, 0x18
    00101a81  shl     edx, 0x10
    00101a84  add     edx, r9d
    00101a87  movzx   r9d, byte ptr [rax + rbp*0x1]
    00101a8c  shl     r9d, 0x8
    00101a90  add     edx, r9d
    00101a93  movzx   r9d, byte ptr [rax + rbx*0x1]
    00101a98  mov     ebx, ecx
    00101a9a  add     edx, r9d
    00101a9d  mov     r9d, edx
    00101aa0  mov     r11d, edx
    00101aa3  ror     r9d, 0x9
    00101aa7  rol     r11d, 0xd
    00101aab  xor     r10d, edx
    00101aae  mov     edx, r11d
    00101ab1  xor     edx, r10d
    00101ab4  xor     r9d, edx
    00101ab7  xor     ebx, r9d
    00101aba  mov     dword ptr [rdi + 0x44], r9d
    00101abe  xor     ebx, r8d
    00101ac1  xor     ebx, 0xf8ff060d
    00101ac7  mov     edx, ebx
    00101ac9  mov     r10d, ebx
    00101acc  movzx   ebp, bh
    00101acf  movzx   ebx, bl
    00101ad2  shr     edx, 0x10
    00101ad5  shr     r10d, 0x18
    00101ad9  movzx   edx, dl
    00101adc  movzx   r10d, byte ptr [rax + r10*0x1]
    00101ae1  movzx   edx, byte ptr [rax + rdx*0x1]
    00101ae5  shl     r10d, 0x18
    00101ae9  shl     edx, 0x10
    00101aec  add     edx, r10d
    00101aef  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101af4  shl     r10d, 0x8
    00101af8  add     edx, r10d
    00101afb  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101b00  mov     ebx, r8d
    00101b03  add     edx, r10d
    00101b06  mov     r11d, edx
    00101b09  xor     esi, edx
    00101b0b  mov     r10d, edx
    00101b0e  rol     r11d, 0xd
    00101b12  ror     r10d, 0x9
    00101b16  mov     edx, r11d
    00101b19  xor     edx, esi
    00101b1b  xor     r10d, edx
    00101b1e  xor     ebx, r10d
    00101b21  mov     dword ptr [rdi + 0x48], r10d
    00101b25  xor     ebx, r9d
    00101b28  xor     ebx, 0x141b2229
    00101b2e  mov     edx, ebx
    00101b30  mov     esi, ebx
    00101b32  shr     edx, 0x10
    00101b35  shr     esi, 0x18
    00101b38  movzx   edx, dl
    00101b3b  movzx   esi, byte ptr [rax + rsi*0x1]
    00101b3f  movzx   edx, byte ptr [rax + rdx*0x1]
    00101b43  shl     esi, 0x18
    00101b46  shl     edx, 0x10
    00101b49  add     edx, esi
    00101b4b  movzx   esi, bh
    00101b4e  movzx   ebx, bl
    00101b51  movzx   esi, byte ptr [rax + rsi*0x1]
    00101b55  shl     esi, 0x8
    00101b58  add     edx, esi
    00101b5a  movzx   esi, byte ptr [rax + rbx*0x1]
    00101b5e  add     edx, esi
    00101b60  mov     esi, edx
    00101b62  mov     r11d, edx
    00101b65  ror     esi, 0x9
    00101b68  rol     r11d, 0xd
    00101b6c  xor     ecx, edx
    00101b6e  mov     edx, r11d
    00101b71  xor     edx, ecx
    00101b73  mov     ecx, r9d
    00101b76  xor     esi, edx
    00101b78  xor     ecx, esi
    00101b7a  mov     dword ptr [rdi + 0x4c], esi
    00101b7d  xor     ecx, r10d
    00101b80  xor     ecx, 0x30373e45
    00101b86  mov     edx, ecx
    00101b88  mov     r11d, ecx
    00101b8b  movzx   ebx, ch
    00101b8e  movzx   ecx, cl
    00101b91  shr     edx, 0x10
    00101b94  shr     r11d, 0x18
    00101b98  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101b9c  movzx   edx, dl
    00101b9f  movzx   r11d, byte ptr [rax + r11*0x1]
    00101ba4  movzx   edx, byte ptr [rax + rdx*0x1]
    00101ba8  shl     r11d, 0x18
    00101bac  shl     edx, 0x10
    00101baf  add     edx, r11d
    00101bb2  movzx   r11d, byte ptr [rax + rbx*0x1]
    00101bb7  shl     r11d, 0x8
    00101bbb  add     edx, r11d
    00101bbe  add     edx, ecx
    00101bc0  mov     r11d, edx
    00101bc3  xor     r8d, edx
    00101bc6  mov     ecx, edx
    00101bc8  rol     r11d, 0xd
    00101bcc  ror     ecx, 0x9
    00101bcf  mov     edx, r11d
    00101bd2  xor     edx, r8d
    00101bd5  xor     ecx, edx
    00101bd7  mov     edx, r10d
    00101bda  xor     edx, ecx
    00101bdc  mov     dword ptr [rdi + 0x50], ecx
    00101bdf  xor     edx, esi
    00101be1  xor     edx, 0x4c535a61
    00101be7  mov     r8d, edx
    00101bea  mov     r11d, edx
    00101bed  movzx   ebx, dh
    00101bf0  movzx   edx, dl
    00101bf3  shr     r8d, 0x10
    00101bf7  shr     r11d, 0x18
    00101bfb  movzx   edx, byte ptr [rax + rdx*0x1]
    00101bff  movzx   r8d, r8b
    00101c03  movzx   r11d, byte ptr [rax + r11*0x1]
    00101c08  movzx   r8d, byte ptr [rax + r8*0x1]
    00101c0d  shl     r11d, 0x18
    00101c11  shl     r8d, 0x10
    00101c15  add     r8d, r11d
    00101c18  movzx   r11d, byte ptr [rax + rbx*0x1]
    00101c1d  mov     ebx, esi
    00101c1f  shl     r11d, 0x8
    00101c23  add     r8d, r11d
    00101c26  add     r8d, edx
    00101c29  mov     edx, r8d
    00101c2c  mov     r11d, r8d
    00101c2f  ror     edx, 0x9
    00101c32  rol     r11d, 0xd
    00101c36  xor     r9d, r8d
    00101c39  xor     r11d, r9d
    00101c3c  xor     edx, r11d
    00101c3f  xor     ebx, edx
    00101c41  mov     dword ptr [rdi + 0x54], edx
    00101c44  xor     ebx, ecx
    00101c46  xor     ebx, 0x686f767d
    00101c4c  mov     r8d, ebx
    00101c4f  movzx   ebp, bh
    00101c52  shr     r8d, 0x10
    00101c56  movzx   r8d, r8b
    00101c5a  movzx   r9d, byte ptr [rax + r8*0x1]
    00101c5f  mov     r8d, ebx
    00101c62  movzx   ebx, bl
    00101c65  shr     r8d, 0x18
    00101c69  movzx   r8d, byte ptr [rax + r8*0x1]
    00101c6e  shl     r9d, 0x10
    00101c72  shl     r8d, 0x18
    00101c76  add     r9d, r8d
    00101c79  movzx   r8d, byte ptr [rax + rbp*0x1]
    00101c7e  shl     r8d, 0x8
    00101c82  add     r9d, r8d
    00101c85  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101c8a  mov     ebx, ecx
    00101c8c  add     r9d, r8d
    00101c8f  mov     r11d, r9d
    00101c92  xor     r10d, r9d
    00101c95  mov     r8d, r9d
    00101c98  rol     r11d, 0xd
    00101c9c  ror     r8d, 0x9
    00101ca0  xor     r11d, r10d
    00101ca3  xor     r8d, r11d
    00101ca6  xor     ebx, r8d
    00101ca9  mov     dword ptr [rdi + 0x58], r8d
    00101cad  xor     ebx, edx
    00101caf  xor     ebx, 0x848b9299
    00101cb5  mov     r9d, ebx
    00101cb8  mov     r10d, ebx
    00101cbb  movzx   ebp, bh
    00101cbe  movzx   ebx, bl
    00101cc1  shr     r9d, 0x10
    00101cc5  shr     r10d, 0x18
    00101cc9  movzx   r9d, r9b
    00101ccd  movzx   r10d, byte ptr [rax + r10*0x1]
    00101cd2  movzx   r9d, byte ptr [rax + r9*0x1]
    00101cd7  shl     r10d, 0x18
    00101cdb  shl     r9d, 0x10
    00101cdf  add     r9d, r10d
    00101ce2  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101ce7  shl     r10d, 0x8
    00101ceb  add     r9d, r10d
    00101cee  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101cf3  mov     ebx, edx
    00101cf5  add     r9d, r10d
    00101cf8  mov     r10d, r9d
    00101cfb  ror     r10d, 0x9
    00101cff  xor     esi, r9d
    00101d02  rol     r9d, 0xd
    00101d06  xor     esi, r9d
    00101d09  xor     esi, r10d
    00101d0c  xor     ebx, esi
    00101d0e  mov     dword ptr [rdi + 0x5c], esi
    00101d11  xor     ebx, r8d
    00101d14  xor     ebx, 0xa0a7aeb5
    00101d1a  mov     r9d, ebx
    00101d1d  mov     r10d, ebx
    00101d20  movzx   ebp, bh
    00101d23  movzx   ebx, bl
    00101d26  shr     r9d, 0x10
    00101d2a  shr     r10d, 0x18
    00101d2e  movzx   r9d, r9b
    00101d32  movzx   r10d, byte ptr [rax + r10*0x1]
    00101d37  movzx   r9d, byte ptr [rax + r9*0x1]
    00101d3c  shl     r10d, 0x18
    00101d40  shl     r9d, 0x10
    00101d44  add     r9d, r10d
    00101d47  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101d4c  shl     r10d, 0x8
    00101d50  add     r9d, r10d
    00101d53  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101d58  mov     ebx, r8d
    00101d5b  add     r9d, r10d
    00101d5e  xor     ecx, r9d
    00101d61  mov     r10d, r9d
    00101d64  rol     r9d, 0xd
    00101d68  ror     r10d, 0x9
    00101d6c  xor     ecx, r9d
    00101d6f  xor     ecx, r10d
    00101d72  xor     ebx, ecx
    00101d74  mov     dword ptr [rdi + 0x60], ecx
    00101d77  xor     ebx, esi
    00101d79  xor     ebx, 0xbcc3cad1
    00101d7f  mov     r9d, ebx
    00101d82  mov     r10d, ebx
    00101d85  movzx   ebp, bh
    00101d88  movzx   ebx, bl
    00101d8b  shr     r9d, 0x10
    00101d8f  shr     r10d, 0x18
    00101d93  movzx   r9d, r9b
    00101d97  movzx   r10d, byte ptr [rax + r10*0x1]
    00101d9c  movzx   r9d, byte ptr [rax + r9*0x1]
    00101da1  shl     r10d, 0x18
    00101da5  shl     r9d, 0x10
    00101da9  add     r9d, r10d
    00101dac  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101db1  shl     r10d, 0x8
    00101db5  add     r9d, r10d
    00101db8  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101dbd  mov     ebx, esi
    00101dbf  add     r9d, r10d
    00101dc2  mov     r10d, r9d
    00101dc5  ror     r10d, 0x9
    00101dc9  xor     edx, r9d
    00101dcc  rol     r9d, 0xd
    00101dd0  xor     edx, r9d
    00101dd3  xor     edx, r10d
    00101dd6  xor     ebx, edx
    00101dd8  mov     dword ptr [rdi + 0x64], edx
    00101ddb  xor     ebx, ecx
    00101ddd  xor     ebx, 0xd8dfe6ed
    00101de3  mov     r9d, ebx
    00101de6  mov     r10d, ebx
    00101de9  movzx   ebp, bh
    00101dec  movzx   ebx, bl
    00101def  shr     r9d, 0x10
    00101df3  shr     r10d, 0x18
    00101df7  movzx   r9d, r9b
    00101dfb  movzx   r10d, byte ptr [rax + r10*0x1]
    00101e00  movzx   r9d, byte ptr [rax + r9*0x1]
    00101e05  shl     r10d, 0x18
    00101e09  shl     r9d, 0x10
    00101e0d  add     r9d, r10d
    00101e10  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101e15  shl     r10d, 0x8
    00101e19  add     r9d, r10d
    00101e1c  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101e21  mov     ebx, ecx
    00101e23  add     r9d, r10d
    00101e26  xor     r8d, r9d
    00101e29  mov     r10d, r9d
    00101e2c  rol     r9d, 0xd
    00101e30  ror     r10d, 0x9
    00101e34  xor     r8d, r9d
    00101e37  xor     r8d, r10d
    00101e3a  xor     ebx, r8d
    00101e3d  mov     dword ptr [rdi + 0x68], r8d
    00101e41  xor     ebx, edx
    00101e43  xor     ebx, 0xf4fb0209
    00101e49  mov     r9d, ebx
    00101e4c  mov     r10d, ebx
    00101e4f  movzx   ebp, bh
    00101e52  movzx   ebx, bl
    00101e55  shr     r9d, 0x10
    00101e59  shr     r10d, 0x18
    00101e5d  movzx   r9d, r9b
    00101e61  movzx   r10d, byte ptr [rax + r10*0x1]
    00101e66  movzx   r9d, byte ptr [rax + r9*0x1]
    00101e6b  shl     r10d, 0x18
    00101e6f  shl     r9d, 0x10
    00101e73  add     r9d, r10d
    00101e76  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101e7b  shl     r10d, 0x8
    00101e7f  add     r9d, r10d
    00101e82  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101e87  mov     ebx, edx
    00101e89  add     r9d, r10d
    00101e8c  mov     r10d, r9d
    00101e8f  ror     r10d, 0x9
    00101e93  xor     esi, r9d
    00101e96  rol     r9d, 0xd
    00101e9a  xor     esi, r9d
    00101e9d  xor     esi, r10d
    00101ea0  xor     ebx, esi
    00101ea2  mov     dword ptr [rdi + 0x6c], esi
    00101ea5  xor     ebx, r8d
    00101ea8  xor     ebx, 0x10171e25
    00101eae  mov     r9d, ebx
    00101eb1  mov     r10d, ebx
    00101eb4  movzx   ebp, bh
    00101eb7  movzx   ebx, bl
    00101eba  shr     r9d, 0x10
    00101ebe  shr     r10d, 0x18
    00101ec2  movzx   r9d, r9b
    00101ec6  movzx   r10d, byte ptr [rax + r10*0x1]
    00101ecb  movzx   r9d, byte ptr [rax + r9*0x1]
    00101ed0  shl     r10d, 0x18
    00101ed4  shl     r9d, 0x10
    00101ed8  add     r9d, r10d
    00101edb  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101ee0  shl     r10d, 0x8
    00101ee4  add     r9d, r10d
    00101ee7  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101eec  mov     ebx, r8d
    00101eef  add     r9d, r10d
    00101ef2  xor     ecx, r9d
    00101ef5  mov     r10d, r9d
    00101ef8  rol     r9d, 0xd
    00101efc  ror     r10d, 0x9
    00101f00  xor     ecx, r9d
    00101f03  xor     ecx, r10d
    00101f06  xor     ebx, ecx
    00101f08  mov     dword ptr [rdi + 0x70], ecx
    00101f0b  xor     ebx, esi
    00101f0d  xor     ebx, 0x2c333a41
    00101f13  mov     r9d, ebx
    00101f16  mov     r10d, ebx
    00101f19  movzx   ebp, bh
    00101f1c  movzx   ebx, bl
    00101f1f  shr     r9d, 0x10
    00101f23  shr     r10d, 0x18
    00101f27  movzx   r9d, r9b
    00101f2b  movzx   r10d, byte ptr [rax + r10*0x1]
    00101f30  movzx   r9d, byte ptr [rax + r9*0x1]
    00101f35  shl     r10d, 0x18
    00101f39  shl     r9d, 0x10
    00101f3d  add     r9d, r10d
    00101f40  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101f45  shl     r10d, 0x8
    00101f49  add     r9d, r10d
    00101f4c  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101f51  mov     ebx, esi
    00101f53  add     r9d, r10d
    00101f56  mov     r10d, r9d
    00101f59  ror     r10d, 0x9
    00101f5d  xor     edx, r9d
    00101f60  rol     r9d, 0xd
    00101f64  xor     edx, r9d
    00101f67  xor     edx, r10d
    00101f6a  xor     ebx, edx
    00101f6c  mov     dword ptr [rdi + 0x74], edx
    00101f6f  xor     ebx, ecx
    00101f71  xor     ebx, 0x484f565d
    00101f77  mov     r9d, ebx
    00101f7a  mov     r10d, ebx
    00101f7d  movzx   ebp, bh
    00101f80  movzx   ebx, bl
    00101f83  shr     r9d, 0x10
    00101f87  shr     r10d, 0x18
    00101f8b  movzx   r9d, r9b
    00101f8f  movzx   r10d, byte ptr [rax + r10*0x1]
    00101f94  movzx   r9d, byte ptr [rax + r9*0x1]
    00101f99  shl     r10d, 0x18
    00101f9d  shl     r9d, 0x10
    00101fa1  add     r9d, r10d
    00101fa4  movzx   r10d, byte ptr [rax + rbp*0x1]
    00101fa9  shl     r10d, 0x8
    00101fad  add     r9d, r10d
    00101fb0  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101fb5  add     r9d, r10d
    00101fb8  xor     r8d, r9d
    00101fbb  mov     r10d, r9d
    00101fbe  rol     r9d, 0xd
    00101fc2  ror     r10d, 0x9
    00101fc6  xor     r8d, r9d
    00101fc9  xor     r8d, r10d
    00101fcc  xor     ecx, r8d
    00101fcf  mov     dword ptr [rdi + 0x78], r8d
    00101fd3  xor     ecx, edx
    00101fd5  xor     ecx, 0x646b7279
    00101fdb  mov     edx, ecx
    00101fdd  mov     r8d, ecx
    00101fe0  movzx   ebx, ch
    00101fe3  movzx   ecx, cl
    00101fe6  shr     edx, 0x10
    00101fe9  shr     r8d, 0x18
    00101fed  movzx   edx, dl
    00101ff0  movzx   r8d, byte ptr [rax + r8*0x1]
    00101ff5  movzx   edx, byte ptr [rax + rdx*0x1]
    00101ff9  shl     r8d, 0x18
    00101ffd  shl     edx, 0x10
    00102000  add     edx, r8d
    00102003  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102008  movzx   eax, byte ptr [rax + rcx*0x1]
    0010200c  pop     rbx
    0010200d  pop     rbp
    0010200e  shl     r8d, 0x8
    00102012  add     edx, r8d
    00102015  add     eax, edx
    00102017  mov     edx, eax
    00102019  ror     edx, 0x9
    0010201c  xor     esi, eax
    0010201e  rol     eax, 0xd
    00102021  xor     esi, eax
    00102023  xor     esi, edx
    00102025  mov     dword ptr [rdi + 0x7c], esi
    00102028  ret     

sms4_set_decrypt_key:
    00102030  endbr64 
    00102034  push    rbp
    00102035  lea     rax, [0x106020]
    0010203c  push    rbx
    0010203d  mov     r9d, dword ptr [rsi + 0x4]
    00102041  mov     r10d, dword ptr [rsi + 0xc]
    00102045  mov     r11d, dword ptr [rsi + 0x8]
    00102049  bswap   r9d
    0010204c  xor     r9d, 0x56aa3350
    00102053  mov     r8d, dword ptr [rsi]
    00102056  mov     ebx, r9d
    00102059  bswap   r10d
    0010205c  xor     r10d, 0xb27022dc
    00102063  bswap   r11d
    00102066  xor     ebx, r10d
    00102069  xor     r11d, 0x677d9197
    00102070  bswap   r8d
    00102073  xor     ebx, r11d
    00102076  xor     ebx, 0x70e15
    0010207c  mov     edx, ebx
    0010207e  shr     edx, 0x10
    00102081  movzx   edx, dl
    00102084  movzx   ecx, byte ptr [rax + rdx*0x1]
    00102088  mov     edx, ebx
    0010208a  shr     edx, 0x18
    0010208d  movzx   edx, byte ptr [rax + rdx*0x1]
    00102091  shl     ecx, 0x10
    00102094  shl     edx, 0x18
    00102097  add     ecx, edx
    00102099  movzx   edx, bh
    0010209c  movzx   ebx, bl
    0010209f  movzx   edx, byte ptr [rax + rdx*0x1]
    001020a3  shl     edx, 0x8
    001020a6  add     ecx, edx
    001020a8  movzx   edx, byte ptr [rax + rbx*0x1]
    001020ac  mov     ebx, r11d
    001020af  xor     ebx, r10d
    001020b2  add     ecx, edx
    001020b4  mov     edx, ecx
    001020b6  ror     edx, 0x9
    001020b9  xor     edx, r8d
    001020bc  xor     edx, ecx
    001020be  rol     ecx, 0xd
    001020c1  xor     edx, ecx
    001020c3  xor     edx, 0xa3b1bac6
    001020c9  xor     ebx, edx
    001020cb  mov     dword ptr [rdi + 0x7c], edx
    001020ce  xor     ebx, 0x1c232a31
    001020d4  mov     ecx, ebx
    001020d6  mov     esi, ebx
    001020d8  shr     ecx, 0x10
    001020db  shr     esi, 0x18
    001020de  movzx   ecx, cl
    001020e1  movzx   esi, byte ptr [rax + rsi*0x1]
    001020e5  movzx   ecx, byte ptr [rax + rcx*0x1]
    001020e9  shl     esi, 0x18
    001020ec  shl     ecx, 0x10
    001020ef  add     ecx, esi
    001020f1  movzx   esi, bh
    001020f4  movzx   ebx, bl
    001020f7  movzx   esi, byte ptr [rax + rsi*0x1]
    001020fb  shl     esi, 0x8
    001020fe  add     ecx, esi
    00102100  movzx   esi, byte ptr [rax + rbx*0x1]
    00102104  mov     ebx, r10d
    00102107  add     ecx, esi
    00102109  mov     r8d, ecx
    0010210c  mov     esi, ecx
    0010210e  ror     r8d, 0x9
    00102112  rol     esi, 0xd
    00102115  xor     r9d, ecx
    00102118  xor     esi, r9d
    0010211b  xor     r8d, esi
    0010211e  xor     ebx, r8d
    00102121  mov     dword ptr [rdi + 0x78], r8d
    00102125  xor     ebx, edx
    00102127  xor     ebx, 0x383f464d
    0010212d  mov     ecx, ebx
    0010212f  mov     esi, ebx
    00102131  shr     ecx, 0x10
    00102134  shr     esi, 0x18
    00102137  movzx   ecx, cl
    0010213a  movzx   esi, byte ptr [rax + rsi*0x1]
    0010213e  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102142  shl     esi, 0x18
    00102145  shl     ecx, 0x10
    00102148  add     ecx, esi
    0010214a  movzx   esi, bh
    0010214d  movzx   ebx, bl
    00102150  movzx   esi, byte ptr [rax + rsi*0x1]
    00102154  shl     esi, 0x8
    00102157  add     ecx, esi
    00102159  movzx   esi, byte ptr [rax + rbx*0x1]
    0010215d  mov     ebx, edx
    0010215f  add     ecx, esi
    00102161  mov     esi, ecx
    00102163  xor     r11d, ecx
    00102166  mov     r9d, ecx
    00102169  rol     esi, 0xd
    0010216c  ror     r9d, 0x9
    00102170  xor     esi, r11d
    00102173  xor     r9d, esi
    00102176  xor     ebx, r9d
    00102179  mov     dword ptr [rdi + 0x74], r9d
    0010217d  xor     ebx, r8d
    00102180  xor     ebx, 0x545b6269
    00102186  mov     ecx, ebx
    00102188  mov     esi, ebx
    0010218a  shr     ecx, 0x10
    0010218d  shr     esi, 0x18
    00102190  movzx   ecx, cl
    00102193  movzx   esi, byte ptr [rax + rsi*0x1]
    00102197  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010219b  shl     esi, 0x18
    0010219e  shl     ecx, 0x10
    001021a1  add     ecx, esi
    001021a3  movzx   esi, bh
    001021a6  movzx   ebx, bl
    001021a9  movzx   esi, byte ptr [rax + rsi*0x1]
    001021ad  shl     esi, 0x8
    001021b0  add     ecx, esi
    001021b2  movzx   esi, byte ptr [rax + rbx*0x1]
    001021b6  mov     ebx, r8d
    001021b9  add     ecx, esi
    001021bb  mov     esi, ecx
    001021bd  mov     r11d, ecx
    001021c0  ror     esi, 0x9
    001021c3  rol     r11d, 0xd
    001021c7  xor     r10d, ecx
    001021ca  mov     ecx, r11d
    001021cd  xor     ecx, r10d
    001021d0  xor     esi, ecx
    001021d2  xor     ebx, esi
    001021d4  mov     dword ptr [rdi + 0x70], esi
    001021d7  xor     ebx, r9d
    001021da  xor     ebx, 0x70777e85
    001021e0  mov     ecx, ebx
    001021e2  mov     r10d, ebx
    001021e5  movzx   ebp, bh
    001021e8  movzx   ebx, bl
    001021eb  shr     ecx, 0x10
    001021ee  shr     r10d, 0x18
    001021f2  movzx   ecx, cl
    001021f5  movzx   r10d, byte ptr [rax + r10*0x1]
    001021fa  movzx   ecx, byte ptr [rax + rcx*0x1]
    001021fe  shl     r10d, 0x18
    00102202  shl     ecx, 0x10
    00102205  add     ecx, r10d
    00102208  movzx   r10d, byte ptr [rax + rbp*0x1]
    0010220d  shl     r10d, 0x8
    00102211  add     ecx, r10d
    00102214  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102219  mov     ebx, r9d
    0010221c  add     ecx, r10d
    0010221f  mov     r10d, ecx
    00102222  mov     r11d, ecx
    00102225  xor     edx, ecx
    00102227  rol     r10d, 0xd
    0010222b  ror     r11d, 0x9
    0010222f  mov     ecx, r10d
    00102232  xor     ecx, edx
    00102234  mov     edx, r11d
    00102237  xor     edx, ecx
    00102239  xor     ebx, edx
    0010223b  mov     dword ptr [rdi + 0x6c], edx
    0010223e  xor     ebx, esi
    00102240  xor     ebx, 0x8c939aa1
    00102246  mov     ecx, ebx
    00102248  mov     r10d, ebx
    0010224b  movzx   ebp, bh
    0010224e  movzx   ebx, bl
    00102251  shr     ecx, 0x10
    00102254  shr     r10d, 0x18
    00102258  movzx   ecx, cl
    0010225b  movzx   r10d, byte ptr [rax + r10*0x1]
    00102260  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102264  shl     r10d, 0x18
    00102268  shl     ecx, 0x10
    0010226b  add     ecx, r10d
    0010226e  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102273  shl     r10d, 0x8
    00102277  add     ecx, r10d
    0010227a  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010227f  mov     ebx, esi
    00102281  add     ecx, r10d
    00102284  mov     r11d, ecx
    00102287  mov     r10d, ecx
    0010228a  ror     r11d, 0x9
    0010228e  rol     r10d, 0xd
    00102292  xor     r8d, ecx
    00102295  mov     ecx, r10d
    00102298  xor     ecx, r8d
    0010229b  xor     r11d, ecx
    0010229e  xor     ebx, r11d
    001022a1  mov     dword ptr [rdi + 0x68], r11d
    001022a5  xor     ebx, edx
    001022a7  xor     ebx, 0xa8afb6bd
    001022ad  mov     ecx, ebx
    001022af  mov     r8d, ebx
    001022b2  movzx   ebp, bh
    001022b5  movzx   ebx, bl
    001022b8  shr     ecx, 0x10
    001022bb  shr     r8d, 0x18
    001022bf  movzx   ecx, cl
    001022c2  movzx   r8d, byte ptr [rax + r8*0x1]
    001022c7  movzx   ecx, byte ptr [rax + rcx*0x1]
    001022cb  shl     r8d, 0x18
    001022cf  shl     ecx, 0x10
    001022d2  add     ecx, r8d
    001022d5  movzx   r8d, byte ptr [rax + rbp*0x1]
    001022da  shl     r8d, 0x8
    001022de  add     ecx, r8d
    001022e1  movzx   r8d, byte ptr [rax + rbx*0x1]
    001022e6  mov     ebx, edx
    001022e8  add     ecx, r8d
    001022eb  mov     r10d, ecx
    001022ee  xor     r9d, ecx
    001022f1  mov     r8d, ecx
    001022f4  rol     r10d, 0xd
    001022f8  ror     r8d, 0x9
    001022fc  mov     ecx, r10d
    001022ff  xor     ecx, r9d
    00102302  xor     r8d, ecx
    00102305  xor     ebx, r8d
    00102308  mov     dword ptr [rdi + 0x64], r8d
    0010230c  xor     ebx, r11d
    0010230f  xor     ebx, 0xc4cbd2d9
    00102315  mov     ecx, ebx
    00102317  mov     r9d, ebx
    0010231a  movzx   ebp, bh
    0010231d  movzx   ebx, bl
    00102320  shr     ecx, 0x10
    00102323  shr     r9d, 0x18
    00102327  movzx   ecx, cl
    0010232a  movzx   r9d, byte ptr [rax + r9*0x1]
    0010232f  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102333  shl     r9d, 0x18
    00102337  shl     ecx, 0x10
    0010233a  add     ecx, r9d
    0010233d  movzx   r9d, byte ptr [rax + rbp*0x1]
    00102342  shl     r9d, 0x8
    00102346  add     ecx, r9d
    00102349  movzx   r9d, byte ptr [rax + rbx*0x1]
    0010234e  mov     ebx, r11d
    00102351  add     ecx, r9d
    00102354  mov     r9d, ecx
    00102357  mov     r10d, ecx
    0010235a  ror     r9d, 0x9
    0010235e  rol     r10d, 0xd
    00102362  xor     esi, ecx
    00102364  mov     ecx, r10d
    00102367  xor     ecx, esi
    00102369  xor     r9d, ecx
    0010236c  xor     ebx, r9d
    0010236f  mov     dword ptr [rdi + 0x60], r9d
    00102373  xor     ebx, r8d
    00102376  xor     ebx, 0xe0e7eef5
    0010237c  mov     ecx, ebx
    0010237e  mov     esi, ebx
    00102380  shr     ecx, 0x10
    00102383  shr     esi, 0x18
    00102386  movzx   ecx, cl
    00102389  movzx   esi, byte ptr [rax + rsi*0x1]
    0010238d  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102391  shl     esi, 0x18
    00102394  shl     ecx, 0x10
    00102397  add     ecx, esi
    00102399  movzx   esi, bh
    0010239c  movzx   ebx, bl
    0010239f  movzx   esi, byte ptr [rax + rsi*0x1]
    001023a3  shl     esi, 0x8
    001023a6  add     ecx, esi
    001023a8  movzx   esi, byte ptr [rax + rbx*0x1]
    001023ac  add     ecx, esi
    001023ae  mov     esi, ecx
    001023b0  xor     edx, ecx
    001023b2  mov     r10d, ecx
    001023b5  mov     ecx, r8d
    001023b8  rol     esi, 0xd
    001023bb  ror     r10d, 0x9
    001023bf  xor     edx, esi
    001023c1  xor     r10d, edx
    001023c4  xor     ecx, r10d
    001023c7  mov     dword ptr [rdi + 0x5c], r10d
    001023cb  xor     ecx, r9d
    001023ce  xor     ecx, 0xfc030a11
    001023d4  mov     edx, ecx
    001023d6  mov     esi, ecx
    001023d8  shr     edx, 0x10
    001023db  shr     esi, 0x18
    001023de  movzx   edx, dl
    001023e1  movzx   esi, byte ptr [rax + rsi*0x1]
    001023e5  movzx   edx, byte ptr [rax + rdx*0x1]
    001023e9  shl     esi, 0x18
    001023ec  shl     edx, 0x10
    001023ef  add     edx, esi
    001023f1  movzx   esi, ch
    001023f4  movzx   ecx, cl
    001023f7  movzx   esi, byte ptr [rax + rsi*0x1]
    001023fb  movzx   ecx, byte ptr [rax + rcx*0x1]
    001023ff  shl     esi, 0x8
    00102402  add     edx, esi
    00102404  add     edx, ecx
    00102406  mov     esi, edx
    00102408  mov     ecx, edx
    0010240a  ror     esi, 0x9
    0010240d  rol     ecx, 0xd
    00102410  xor     r11d, edx
    00102413  xor     ecx, r11d
    00102416  xor     esi, ecx
    00102418  mov     ecx, r9d
    0010241b  xor     ecx, esi
    0010241d  mov     dword ptr [rdi + 0x58], esi
    00102420  xor     ecx, r10d
    00102423  xor     ecx, 0x181f262d
    00102429  mov     edx, ecx
    0010242b  mov     r11d, ecx
    0010242e  movzx   ebx, ch
    00102431  movzx   ecx, cl
    00102434  shr     edx, 0x10
    00102437  shr     r11d, 0x18
    0010243b  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010243f  movzx   edx, dl
    00102442  movzx   r11d, byte ptr [rax + r11*0x1]
    00102447  movzx   edx, byte ptr [rax + rdx*0x1]
    0010244b  shl     r11d, 0x18
    0010244f  shl     edx, 0x10
    00102452  add     edx, r11d
    00102455  movzx   r11d, byte ptr [rax + rbx*0x1]
    0010245a  mov     ebx, r10d
    0010245d  shl     r11d, 0x8
    00102461  add     edx, r11d
    00102464  add     edx, ecx
    00102466  mov     r11d, edx
    00102469  xor     r8d, edx
    0010246c  mov     ecx, edx
    0010246e  rol     r11d, 0xd
    00102472  ror     ecx, 0x9
    00102475  mov     edx, r11d
    00102478  xor     edx, r8d
    0010247b  xor     ecx, edx
    0010247d  xor     ebx, ecx
    0010247f  mov     dword ptr [rdi + 0x54], ecx
    00102482  xor     ebx, esi
    00102484  xor     ebx, 0x343b4249
    0010248a  mov     edx, ebx
    0010248c  mov     r8d, ebx
    0010248f  movzx   ebp, bh
    00102492  movzx   ebx, bl
    00102495  shr     edx, 0x10
    00102498  shr     r8d, 0x18
    0010249c  movzx   edx, dl
    0010249f  movzx   r8d, byte ptr [rax + r8*0x1]
    001024a4  movzx   edx, byte ptr [rax + rdx*0x1]
    001024a8  shl     r8d, 0x18
    001024ac  shl     edx, 0x10
    001024af  add     edx, r8d
    001024b2  movzx   r8d, byte ptr [rax + rbp*0x1]
    001024b7  shl     r8d, 0x8
    001024bb  add     edx, r8d
    001024be  movzx   r8d, byte ptr [rax + rbx*0x1]
    001024c3  mov     ebx, esi
    001024c5  add     edx, r8d
    001024c8  mov     r8d, edx
    001024cb  mov     r11d, edx
    001024ce  ror     r8d, 0x9
    001024d2  rol     r11d, 0xd
    001024d6  xor     r9d, edx
    001024d9  mov     edx, r11d
    001024dc  xor     edx, r9d
    001024df  xor     r8d, edx
    001024e2  xor     ebx, r8d
    001024e5  mov     dword ptr [rdi + 0x50], r8d
    001024e9  xor     ebx, ecx
    001024eb  xor     ebx, 0x50575e65
    001024f1  mov     edx, ebx
    001024f3  mov     r9d, ebx
    001024f6  movzx   ebp, bh
    001024f9  movzx   ebx, bl
    001024fc  shr     edx, 0x10
    001024ff  shr     r9d, 0x18
    00102503  movzx   edx, dl
    00102506  movzx   r9d, byte ptr [rax + r9*0x1]
    0010250b  movzx   edx, byte ptr [rax + rdx*0x1]
    0010250f  shl     r9d, 0x18
    00102513  shl     edx, 0x10
    00102516  add     edx, r9d
    00102519  movzx   r9d, byte ptr [rax + rbp*0x1]
    0010251e  shl     r9d, 0x8
    00102522  add     edx, r9d
    00102525  movzx   r9d, byte ptr [rax + rbx*0x1]
    0010252a  mov     ebx, ecx
    0010252c  add     edx, r9d
    0010252f  mov     r11d, edx
    00102532  xor     r10d, edx
    00102535  mov     r9d, edx
    00102538  rol     r11d, 0xd
    0010253c  ror     r9d, 0x9
    00102540  mov     edx, r11d
    00102543  xor     edx, r10d
    00102546  xor     r9d, edx
    00102549  xor     ebx, r9d
    0010254c  mov     dword ptr [rdi + 0x4c], r9d
    00102550  xor     ebx, r8d
    00102553  xor     ebx, 0x6c737a81
    00102559  mov     edx, ebx
    0010255b  mov     r10d, ebx
    0010255e  movzx   ebp, bh
    00102561  movzx   ebx, bl
    00102564  shr     edx, 0x10
    00102567  shr     r10d, 0x18
    0010256b  movzx   edx, dl
    0010256e  movzx   r10d, byte ptr [rax + r10*0x1]
    00102573  movzx   edx, byte ptr [rax + rdx*0x1]
    00102577  shl     r10d, 0x18
    0010257b  shl     edx, 0x10
    0010257e  add     edx, r10d
    00102581  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102586  shl     r10d, 0x8
    0010258a  add     edx, r10d
    0010258d  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102592  mov     ebx, r8d
    00102595  add     edx, r10d
    00102598  mov     r10d, edx
    0010259b  mov     r11d, edx
    0010259e  ror     r10d, 0x9
    001025a2  rol     r11d, 0xd
    001025a6  xor     esi, edx
    001025a8  mov     edx, r11d
    001025ab  xor     edx, esi
    001025ad  xor     r10d, edx
    001025b0  xor     ebx, r10d
    001025b3  mov     dword ptr [rdi + 0x48], r10d
    001025b7  xor     ebx, r9d
    001025ba  xor     ebx, 0x888f969d
    001025c0  mov     edx, ebx
    001025c2  mov     esi, ebx
    001025c4  shr     edx, 0x10
    001025c7  shr     esi, 0x18
    001025ca  movzx   edx, dl
    001025cd  movzx   esi, byte ptr [rax + rsi*0x1]
    001025d1  movzx   edx, byte ptr [rax + rdx*0x1]
    001025d5  shl     esi, 0x18
    001025d8  shl     edx, 0x10
    001025db  add     edx, esi
    001025dd  movzx   esi, bh
    001025e0  movzx   ebx, bl
    001025e3  movzx   esi, byte ptr [rax + rsi*0x1]
    001025e7  shl     esi, 0x8
    001025ea  add     edx, esi
    001025ec  movzx   esi, byte ptr [rax + rbx*0x1]
    001025f0  add     edx, esi
    001025f2  mov     r11d, edx
    001025f5  xor     ecx, edx
    001025f7  mov     esi, edx
    001025f9  rol     r11d, 0xd
    001025fd  ror     esi, 0x9
    00102600  mov     edx, r11d
    00102603  xor     edx, ecx
    00102605  mov     ecx, r9d
    00102608  xor     esi, edx
    0010260a  xor     ecx, esi
    0010260c  mov     dword ptr [rdi + 0x44], esi
    0010260f  xor     ecx, r10d
    00102612  xor     ecx, 0xa4abb2b9
    00102618  mov     edx, ecx
    0010261a  mov     r11d, ecx
    0010261d  movzx   ebx, ch
    00102620  movzx   ecx, cl
    00102623  shr     edx, 0x10
    00102626  shr     r11d, 0x18
    0010262a  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010262e  movzx   edx, dl
    00102631  movzx   r11d, byte ptr [rax + r11*0x1]
    00102636  movzx   edx, byte ptr [rax + rdx*0x1]
    0010263a  shl     r11d, 0x18
    0010263e  shl     edx, 0x10
    00102641  add     edx, r11d
    00102644  movzx   r11d, byte ptr [rax + rbx*0x1]
    00102649  mov     ebx, r10d
    0010264c  shl     r11d, 0x8
    00102650  add     edx, r11d
    00102653  add     edx, ecx
    00102655  mov     ecx, edx
    00102657  mov     r11d, edx
    0010265a  ror     ecx, 0x9
    0010265d  rol     r11d, 0xd
    00102661  xor     r8d, edx
    00102664  mov     edx, r11d
    00102667  xor     edx, r8d
    0010266a  xor     ecx, edx
    0010266c  xor     ebx, ecx
    0010266e  mov     dword ptr [rdi + 0x40], ecx
    00102671  xor     ebx, esi
    00102673  xor     ebx, 0xc0c7ced5
    00102679  mov     edx, ebx
    0010267b  mov     r8d, ebx
    0010267e  movzx   ebp, bh
    00102681  movzx   ebx, bl
    00102684  shr     edx, 0x10
    00102687  shr     r8d, 0x18
    0010268b  movzx   edx, dl
    0010268e  movzx   r8d, byte ptr [rax + r8*0x1]
    00102693  movzx   edx, byte ptr [rax + rdx*0x1]
    00102697  shl     r8d, 0x18
    0010269b  shl     edx, 0x10
    0010269e  add     edx, r8d
    001026a1  movzx   r8d, byte ptr [rax + rbp*0x1]
    001026a6  shl     r8d, 0x8
    001026aa  add     edx, r8d
    001026ad  movzx   r8d, byte ptr [rax + rbx*0x1]
    001026b2  mov     ebx, esi
    001026b4  add     edx, r8d
    001026b7  mov     r11d, edx
    001026ba  xor     r9d, edx
    001026bd  mov     r8d, edx
    001026c0  rol     r11d, 0xd
    001026c4  ror     r8d, 0x9
    001026c8  mov     edx, r11d
    001026cb  xor     edx, r9d
    001026ce  xor     r8d, edx
    001026d1  xor     ebx, r8d
    001026d4  mov     dword ptr [rdi + 0x3c], r8d
    001026d8  xor     ebx, ecx
    001026da  xor     ebx, 0xdce3eaf1
    001026e0  mov     edx, ebx
    001026e2  mov     r9d, ebx
    001026e5  movzx   ebp, bh
    001026e8  movzx   ebx, bl
    001026eb  shr     edx, 0x10
    001026ee  shr     r9d, 0x18
    001026f2  movzx   edx, dl
    001026f5  movzx   r9d, byte ptr [rax + r9*0x1]
    001026fa  movzx   edx, byte ptr [rax + rdx*0x1]
    001026fe  shl     r9d, 0x18
    00102702  shl     edx, 0x10
    00102705  add     edx, r9d
    00102708  movzx   r9d, byte ptr [rax + rbp*0x1]
    0010270d  shl     r9d, 0x8
    00102711  add     edx, r9d
    00102714  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102719  mov     ebx, ecx
    0010271b  add     edx, r9d
    0010271e  mov     r9d, edx
    00102721  mov     r11d, edx
    00102724  ror     r9d, 0x9
    00102728  rol     r11d, 0xd
    0010272c  xor     r10d, edx
    0010272f  mov     edx, r11d
    00102732  xor     edx, r10d
    00102735  xor     r9d, edx
    00102738  xor     ebx, r9d
    0010273b  mov     dword ptr [rdi + 0x38], r9d
    0010273f  xor     ebx, r8d
    00102742  xor     ebx, 0xf8ff060d
    00102748  mov     edx, ebx
    0010274a  mov     r10d, ebx
    0010274d  movzx   ebp, bh
    00102750  movzx   ebx, bl
    00102753  shr     edx, 0x10
    00102756  shr     r10d, 0x18
    0010275a  movzx   edx, dl
    0010275d  movzx   r10d, byte ptr [rax + r10*0x1]
    00102762  movzx   edx, byte ptr [rax + rdx*0x1]
    00102766  shl     r10d, 0x18
    0010276a  shl     edx, 0x10
    0010276d  add     edx, r10d
    00102770  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102775  shl     r10d, 0x8
    00102779  add     edx, r10d
    0010277c  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102781  mov     ebx, r8d
    00102784  add     edx, r10d
    00102787  mov     r11d, edx
    0010278a  xor     esi, edx
    0010278c  mov     r10d, edx
    0010278f  rol     r11d, 0xd
    00102793  ror     r10d, 0x9
    00102797  mov     edx, r11d
    0010279a  xor     edx, esi
    0010279c  xor     r10d, edx
    0010279f  xor     ebx, r10d
    001027a2  mov     dword ptr [rdi + 0x34], r10d
    001027a6  xor     ebx, r9d
    001027a9  xor     ebx, 0x141b2229
    001027af  mov     edx, ebx
    001027b1  mov     esi, ebx
    001027b3  shr     edx, 0x10
    001027b6  shr     esi, 0x18
    001027b9  movzx   edx, dl
    001027bc  movzx   esi, byte ptr [rax + rsi*0x1]
    001027c0  movzx   edx, byte ptr [rax + rdx*0x1]
    001027c4  shl     esi, 0x18
    001027c7  shl     edx, 0x10
    001027ca  add     edx, esi
    001027cc  movzx   esi, bh
    001027cf  movzx   ebx, bl
    001027d2  movzx   esi, byte ptr [rax + rsi*0x1]
    001027d6  shl     esi, 0x8
    001027d9  add     edx, esi
    001027db  movzx   esi, byte ptr [rax + rbx*0x1]
    001027df  add     edx, esi
    001027e1  mov     esi, edx
    001027e3  mov     r11d, edx
    001027e6  ror     esi, 0x9
    001027e9  rol     r11d, 0xd
    001027ed  xor     ecx, edx
    001027ef  mov     edx, r11d
    001027f2  xor     edx, ecx
    001027f4  mov     ecx, r9d
    001027f7  xor     esi, edx
    001027f9  xor     ecx, esi
    001027fb  mov     dword ptr [rdi + 0x30], esi
    001027fe  xor     ecx, r10d
    00102801  xor     ecx, 0x30373e45
    00102807  mov     edx, ecx
    00102809  mov     r11d, ecx
    0010280c  movzx   ebx, ch
    0010280f  movzx   ecx, cl
    00102812  shr     edx, 0x10
    00102815  shr     r11d, 0x18
    00102819  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010281d  movzx   edx, dl
    00102820  movzx   r11d, byte ptr [rax + r11*0x1]
    00102825  movzx   edx, byte ptr [rax + rdx*0x1]
    00102829  shl     r11d, 0x18
    0010282d  shl     edx, 0x10
    00102830  add     edx, r11d
    00102833  movzx   r11d, byte ptr [rax + rbx*0x1]
    00102838  shl     r11d, 0x8
    0010283c  add     edx, r11d
    0010283f  add     edx, ecx
    00102841  mov     r11d, edx
    00102844  xor     r8d, edx
    00102847  mov     ecx, edx
    00102849  rol     r11d, 0xd
    0010284d  ror     ecx, 0x9
    00102850  mov     edx, r11d
    00102853  xor     edx, r8d
    00102856  xor     ecx, edx
    00102858  mov     edx, r10d
    0010285b  xor     edx, ecx
    0010285d  mov     dword ptr [rdi + 0x2c], ecx
    00102860  xor     edx, esi
    00102862  xor     edx, 0x4c535a61
    00102868  mov     r8d, edx
    0010286b  mov     r11d, edx
    0010286e  movzx   ebx, dh
    00102871  movzx   edx, dl
    00102874  shr     r8d, 0x10
    00102878  shr     r11d, 0x18
    0010287c  movzx   edx, byte ptr [rax + rdx*0x1]
    00102880  movzx   r8d, r8b
    00102884  movzx   r11d, byte ptr [rax + r11*0x1]
    00102889  movzx   r8d, byte ptr [rax + r8*0x1]
    0010288e  shl     r11d, 0x18
    00102892  shl     r8d, 0x10
    00102896  add     r8d, r11d
    00102899  movzx   r11d, byte ptr [rax + rbx*0x1]
    0010289e  mov     ebx, esi
    001028a0  shl     r11d, 0x8
    001028a4  add     r8d, r11d
    001028a7  add     r8d, edx
    001028aa  mov     edx, r8d
    001028ad  mov     r11d, r8d
    001028b0  ror     edx, 0x9
    001028b3  rol     r11d, 0xd
    001028b7  xor     r9d, r8d
    001028ba  xor     r11d, r9d
    001028bd  xor     edx, r11d
    001028c0  xor     ebx, edx
    001028c2  mov     dword ptr [rdi + 0x28], edx
    001028c5  xor     ebx, ecx
    001028c7  xor     ebx, 0x686f767d
    001028cd  mov     r8d, ebx
    001028d0  movzx   ebp, bh
    001028d3  shr     r8d, 0x10
    001028d7  movzx   r8d, r8b
    001028db  movzx   r9d, byte ptr [rax + r8*0x1]
    001028e0  mov     r8d, ebx
    001028e3  movzx   ebx, bl
    001028e6  shr     r8d, 0x18
    001028ea  movzx   r8d, byte ptr [rax + r8*0x1]
    001028ef  shl     r9d, 0x10
    001028f3  shl     r8d, 0x18
    001028f7  add     r9d, r8d
    001028fa  movzx   r8d, byte ptr [rax + rbp*0x1]
    001028ff  shl     r8d, 0x8
    00102903  add     r9d, r8d
    00102906  movzx   r8d, byte ptr [rax + rbx*0x1]
    0010290b  mov     ebx, ecx
    0010290d  add     r9d, r8d
    00102910  mov     r11d, r9d
    00102913  xor     r10d, r9d
    00102916  mov     r8d, r9d
    00102919  rol     r11d, 0xd
    0010291d  ror     r8d, 0x9
    00102921  xor     r11d, r10d
    00102924  xor     r8d, r11d
    00102927  xor     ebx, r8d
    0010292a  mov     dword ptr [rdi + 0x24], r8d
    0010292e  xor     ebx, edx
    00102930  xor     ebx, 0x848b9299
    00102936  mov     r9d, ebx
    00102939  mov     r10d, ebx
    0010293c  movzx   ebp, bh
    0010293f  movzx   ebx, bl
    00102942  shr     r9d, 0x10
    00102946  shr     r10d, 0x18
    0010294a  movzx   r9d, r9b
    0010294e  movzx   r10d, byte ptr [rax + r10*0x1]
    00102953  movzx   r9d, byte ptr [rax + r9*0x1]
    00102958  shl     r10d, 0x18
    0010295c  shl     r9d, 0x10
    00102960  add     r9d, r10d
    00102963  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102968  shl     r10d, 0x8
    0010296c  add     r9d, r10d
    0010296f  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102974  mov     ebx, edx
    00102976  add     r9d, r10d
    00102979  mov     r10d, r9d
    0010297c  ror     r10d, 0x9
    00102980  xor     esi, r9d
    00102983  rol     r9d, 0xd
    00102987  xor     esi, r9d
    0010298a  xor     esi, r10d
    0010298d  xor     ebx, esi
    0010298f  mov     dword ptr [rdi + 0x20], esi
    00102992  xor     ebx, r8d
    00102995  xor     ebx, 0xa0a7aeb5
    0010299b  mov     r9d, ebx
    0010299e  mov     r10d, ebx
    001029a1  movzx   ebp, bh
    001029a4  movzx   ebx, bl
    001029a7  shr     r9d, 0x10
    001029ab  shr     r10d, 0x18
    001029af  movzx   r9d, r9b
    001029b3  movzx   r10d, byte ptr [rax + r10*0x1]
    001029b8  movzx   r9d, byte ptr [rax + r9*0x1]
    001029bd  shl     r10d, 0x18
    001029c1  shl     r9d, 0x10
    001029c5  add     r9d, r10d
    001029c8  movzx   r10d, byte ptr [rax + rbp*0x1]
    001029cd  shl     r10d, 0x8
    001029d1  add     r9d, r10d
    001029d4  movzx   r10d, byte ptr [rax + rbx*0x1]
    001029d9  mov     ebx, r8d
    001029dc  add     r9d, r10d
    001029df  xor     ecx, r9d
    001029e2  mov     r10d, r9d
    001029e5  rol     r9d, 0xd
    001029e9  ror     r10d, 0x9
    001029ed  xor     ecx, r9d
    001029f0  xor     ecx, r10d
    001029f3  xor     ebx, ecx
    001029f5  mov     dword ptr [rdi + 0x1c], ecx
    001029f8  xor     ebx, esi
    001029fa  xor     ebx, 0xbcc3cad1
    00102a00  mov     r9d, ebx
    00102a03  mov     r10d, ebx
    00102a06  movzx   ebp, bh
    00102a09  movzx   ebx, bl
    00102a0c  shr     r9d, 0x10
    00102a10  shr     r10d, 0x18
    00102a14  movzx   r9d, r9b
    00102a18  movzx   r10d, byte ptr [rax + r10*0x1]
    00102a1d  movzx   r9d, byte ptr [rax + r9*0x1]
    00102a22  shl     r10d, 0x18
    00102a26  shl     r9d, 0x10
    00102a2a  add     r9d, r10d
    00102a2d  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102a32  shl     r10d, 0x8
    00102a36  add     r9d, r10d
    00102a39  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102a3e  mov     ebx, esi
    00102a40  add     r9d, r10d
    00102a43  mov     r10d, r9d
    00102a46  ror     r10d, 0x9
    00102a4a  xor     edx, r9d
    00102a4d  rol     r9d, 0xd
    00102a51  xor     edx, r9d
    00102a54  xor     edx, r10d
    00102a57  xor     ebx, edx
    00102a59  mov     dword ptr [rdi + 0x18], edx
    00102a5c  xor     ebx, ecx
    00102a5e  xor     ebx, 0xd8dfe6ed
    00102a64  mov     r9d, ebx
    00102a67  mov     r10d, ebx
    00102a6a  movzx   ebp, bh
    00102a6d  movzx   ebx, bl
    00102a70  shr     r9d, 0x10
    00102a74  shr     r10d, 0x18
    00102a78  movzx   r9d, r9b
    00102a7c  movzx   r10d, byte ptr [rax + r10*0x1]
    00102a81  movzx   r9d, byte ptr [rax + r9*0x1]
    00102a86  shl     r10d, 0x18
    00102a8a  shl     r9d, 0x10
    00102a8e  add     r9d, r10d
    00102a91  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102a96  shl     r10d, 0x8
    00102a9a  add     r9d, r10d
    00102a9d  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102aa2  mov     ebx, ecx
    00102aa4  add     r9d, r10d
    00102aa7  xor     r8d, r9d
    00102aaa  mov     r10d, r9d
    00102aad  rol     r9d, 0xd
    00102ab1  ror     r10d, 0x9
    00102ab5  xor     r8d, r9d
    00102ab8  xor     r8d, r10d
    00102abb  xor     ebx, r8d
    00102abe  mov     dword ptr [rdi + 0x14], r8d
    00102ac2  xor     ebx, edx
    00102ac4  xor     ebx, 0xf4fb0209
    00102aca  mov     r9d, ebx
    00102acd  mov     r10d, ebx
    00102ad0  movzx   ebp, bh
    00102ad3  movzx   ebx, bl
    00102ad6  shr     r9d, 0x10
    00102ada  shr     r10d, 0x18
    00102ade  movzx   r9d, r9b
    00102ae2  movzx   r10d, byte ptr [rax + r10*0x1]
    00102ae7  movzx   r9d, byte ptr [rax + r9*0x1]
    00102aec  shl     r10d, 0x18
    00102af0  shl     r9d, 0x10
    00102af4  add     r9d, r10d
    00102af7  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102afc  shl     r10d, 0x8
    00102b00  add     r9d, r10d
    00102b03  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102b08  mov     ebx, edx
    00102b0a  add     r9d, r10d
    00102b0d  mov     r10d, r9d
    00102b10  ror     r10d, 0x9
    00102b14  xor     esi, r9d
    00102b17  rol     r9d, 0xd
    00102b1b  xor     esi, r9d
    00102b1e  xor     esi, r10d
    00102b21  xor     ebx, esi
    00102b23  mov     dword ptr [rdi + 0x10], esi
    00102b26  xor     ebx, r8d
    00102b29  xor     ebx, 0x10171e25
    00102b2f  mov     r9d, ebx
    00102b32  mov     r10d, ebx
    00102b35  movzx   ebp, bh
    00102b38  movzx   ebx, bl
    00102b3b  shr     r9d, 0x10
    00102b3f  shr     r10d, 0x18
    00102b43  movzx   r9d, r9b
    00102b47  movzx   r10d, byte ptr [rax + r10*0x1]
    00102b4c  movzx   r9d, byte ptr [rax + r9*0x1]
    00102b51  shl     r10d, 0x18
    00102b55  shl     r9d, 0x10
    00102b59  add     r9d, r10d
    00102b5c  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102b61  shl     r10d, 0x8
    00102b65  add     r9d, r10d
    00102b68  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102b6d  mov     ebx, r8d
    00102b70  add     r9d, r10d
    00102b73  xor     ecx, r9d
    00102b76  mov     r10d, r9d
    00102b79  rol     r9d, 0xd
    00102b7d  ror     r10d, 0x9
    00102b81  xor     ecx, r9d
    00102b84  xor     ecx, r10d
    00102b87  xor     ebx, ecx
    00102b89  mov     dword ptr [rdi + 0xc], ecx
    00102b8c  xor     ebx, esi
    00102b8e  xor     ebx, 0x2c333a41
    00102b94  mov     r9d, ebx
    00102b97  mov     r10d, ebx
    00102b9a  movzx   ebp, bh
    00102b9d  movzx   ebx, bl
    00102ba0  shr     r9d, 0x10
    00102ba4  shr     r10d, 0x18
    00102ba8  movzx   r9d, r9b
    00102bac  movzx   r10d, byte ptr [rax + r10*0x1]
    00102bb1  movzx   r9d, byte ptr [rax + r9*0x1]
    00102bb6  shl     r10d, 0x18
    00102bba  shl     r9d, 0x10
    00102bbe  add     r9d, r10d
    00102bc1  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102bc6  shl     r10d, 0x8
    00102bca  add     r9d, r10d
    00102bcd  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102bd2  mov     ebx, esi
    00102bd4  add     r9d, r10d
    00102bd7  mov     r10d, r9d
    00102bda  ror     r10d, 0x9
    00102bde  xor     edx, r9d
    00102be1  rol     r9d, 0xd
    00102be5  xor     edx, r9d
    00102be8  xor     edx, r10d
    00102beb  xor     ebx, edx
    00102bed  mov     dword ptr [rdi + 0x8], edx
    00102bf0  xor     ebx, ecx
    00102bf2  xor     ebx, 0x484f565d
    00102bf8  mov     r9d, ebx
    00102bfb  mov     r10d, ebx
    00102bfe  movzx   ebp, bh
    00102c01  movzx   ebx, bl
    00102c04  shr     r9d, 0x10
    00102c08  shr     r10d, 0x18
    00102c0c  movzx   r9d, r9b
    00102c10  movzx   r10d, byte ptr [rax + r10*0x1]
    00102c15  movzx   r9d, byte ptr [rax + r9*0x1]
    00102c1a  shl     r10d, 0x18
    00102c1e  shl     r9d, 0x10
    00102c22  add     r9d, r10d
    00102c25  movzx   r10d, byte ptr [rax + rbp*0x1]
    00102c2a  shl     r10d, 0x8
    00102c2e  add     r9d, r10d
    00102c31  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102c36  add     r9d, r10d
    00102c39  xor     r8d, r9d
    00102c3c  mov     r10d, r9d
    00102c3f  rol     r9d, 0xd
    00102c43  ror     r10d, 0x9
    00102c47  xor     r8d, r9d
    00102c4a  xor     r8d, r10d
    00102c4d  xor     ecx, r8d
    00102c50  mov     dword ptr [rdi + 0x4], r8d
    00102c54  xor     ecx, edx
    00102c56  xor     ecx, 0x646b7279
    00102c5c  mov     edx, ecx
    00102c5e  mov     r8d, ecx
    00102c61  movzx   ebx, ch
    00102c64  movzx   ecx, cl
    00102c67  shr     edx, 0x10
    00102c6a  shr     r8d, 0x18
    00102c6e  movzx   edx, dl
    00102c71  movzx   r8d, byte ptr [rax + r8*0x1]
    00102c76  movzx   edx, byte ptr [rax + rdx*0x1]
    00102c7a  shl     r8d, 0x18
    00102c7e  shl     edx, 0x10
    00102c81  add     edx, r8d
    00102c84  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102c89  movzx   eax, byte ptr [rax + rcx*0x1]
    00102c8d  pop     rbx
    00102c8e  pop     rbp
    00102c8f  shl     r8d, 0x8
    00102c93  add     edx, r8d
    00102c96  add     eax, edx
    00102c98  mov     edx, eax
    00102c9a  ror     edx, 0x9
    00102c9d  xor     esi, eax
    00102c9f  rol     eax, 0xd
    00102ca2  xor     esi, eax
    00102ca4  xor     esi, edx
    00102ca6  mov     dword ptr [rdi], esi
    00102ca8  ret     

sms4_encrypt:
    00102cb0  endbr64 
    00102cb4  mov     rax, rdi
    00102cb7  mov     rdi, rsi
    00102cba  push    r15
    00102cbc  mov     r15, rdx
    00102cbf  push    r14
    00102cc1  push    r13
    00102cc3  push    r12
    00102cc5  push    rbp
    00102cc6  push    rbx
    00102cc7  mov     edx, dword ptr [rdi + 0x4]
    00102cca  mov     r9d, dword ptr [rdi + 0x8]
    00102cce  mov     r8d, dword ptr [rdi + 0xc]
    00102cd2  bswap   edx
    00102cd4  mov     esi, dword ptr [rsi]
    00102cd6  bswap   r9d
    00102cd9  lea     ebx, [r9 + rdx*0x1]
    00102cdd  add     ebx, dword ptr [rax]
    00102cdf  bswap   r8d
    00102ce2  add     ebx, r8d
    00102ce5  bswap   esi
    00102ce7  and     esi, edx
    00102ce9  movzx   edi, bh
    00102cec  movzx   r11d, bl
    00102cf0  lea     r10d, [rdi + rdi*0x2 + 0x7]
    00102cf5  mov     edi, ebx
    00102cf7  lea     r11d, [r11 + r11*0x2 + 0x7]
    00102cfc  shr     ebx, 0x10
    00102cff  shr     edi, 0x18
    00102d02  movzx   r11d, r11b
    00102d06  movzx   ebx, bl
    00102d09  shl     r10d, 0x8
    00102d0d  lea     edi, [rdi + rdi*0x2 + 0x7]
    00102d11  movzx   r10d, r10w
    00102d15  shl     edi, 0x18
    00102d18  add     edi, r11d
    00102d1b  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00102d20  lea     ebx, [r8 + r9*0x1]
    00102d24  add     ebx, dword ptr [rax + 0x4]
    00102d27  shl     r11d, 0x10
    00102d2b  and     r11d, 0xff0000
    00102d32  add     edi, r11d
    00102d35  add     r10d, edi
    00102d38  mov     r11d, r10d
    00102d3b  add     esi, r10d
    00102d3e  mov     edi, r10d
    00102d41  rol     r11d, 0x2
    00102d45  ror     edi, 0x8
    00102d48  add     esi, r11d
    00102d4b  mov     r11d, r10d
    00102d4e  ror     r10d, 0xe
    00102d52  rol     r11d, 0xa
    00102d56  add     esi, r11d
    00102d59  add     esi, r10d
    00102d5c  add     edi, esi
    00102d5e  add     ebx, edi
    00102d60  movzx   esi, bh
    00102d63  movzx   r11d, bl
    00102d67  lea     r10d, [rsi + rsi*0x2 + 0x7]
    00102d6c  mov     esi, ebx
    00102d6e  lea     r11d, [r11 + r11*0x2 + 0x7]
    00102d73  shr     ebx, 0x10
    00102d76  shr     esi, 0x18
    00102d79  movzx   r11d, r11b
    00102d7d  movzx   ebx, bl
    00102d80  shl     r10d, 0x8
    00102d84  lea     esi, [rsi + rsi*0x2 + 0x7]
    00102d88  movzx   r10d, r10w
    00102d8c  shl     esi, 0x18
    00102d8f  add     esi, r11d
    00102d92  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00102d97  shl     r11d, 0x10
    00102d9b  and     r11d, 0xff0000
    00102da2  add     esi, r11d
    00102da5  add     r10d, esi
    00102da8  mov     esi, r10d
    00102dab  mov     r11d, r10d
    00102dae  ror     esi, 0x8
    00102db1  and     edx, r9d
    00102db4  rol     r11d, 0x2
    00102db8  and     r9d, r8d
    00102dbb  add     edx, r10d
    00102dbe  add     edx, r11d
    00102dc1  mov     r11d, r10d
    00102dc4  ror     r10d, 0xe
    00102dc8  rol     r11d, 0xa
    00102dcc  add     edx, r11d
    00102dcf  add     edx, r10d
    00102dd2  add     esi, edx
    00102dd4  mov     edx, dword ptr [rax + 0x8]
    00102dd7  add     edx, r8d
    00102dda  add     edx, edi
    00102ddc  add     edx, esi
    00102dde  movzx   ecx, dh
    00102de1  mov     r11d, edx
    00102de4  movzx   ebx, dl
    00102de7  shr     edx, 0x10
    00102dea  shr     r11d, 0x18
    00102dee  lea     ebx, [rbx + rbx*0x2 + 0x7]
    00102df2  lea     r10d, [rcx + rcx*0x2 + 0x7]
    00102df7  movzx   edx, dl
    00102dfa  lea     r11d, [r11 + r11*0x2 + 0x7]
    00102dff  lea     edx, [rdx + rdx*0x2 + 0x7]
    00102e03  movzx   ebx, bl
    00102e06  shl     r10d, 0x8
    00102e0a  shl     r11d, 0x18
    00102e0e  shl     edx, 0x10
    00102e11  movzx   r10d, r10w
    00102e15  add     r11d, ebx
    00102e18  and     edx, 0xff0000
    00102e1e  mov     ebx, dword ptr [rax + 0xc]
    00102e21  add     edx, r11d
    00102e24  add     r10d, edx
    00102e27  mov     r11d, r10d
    00102e2a  add     r9d, r10d
    00102e2d  mov     edx, r10d
    00102e30  rol     r11d, 0x2
    00102e34  ror     edx, 0x8
    00102e37  add     r9d, r11d
    00102e3a  mov     r11d, r10d
    00102e3d  ror     r10d, 0xe
    00102e41  rol     r11d, 0xa
    00102e45  add     r9d, r11d
    00102e48  add     r9d, r10d
    00102e4b  add     edx, r9d
    00102e4e  add     ebx, edi
    00102e50  and     r8d, edi
    00102e53  add     ebx, esi
    00102e55  add     ebx, edx
    00102e57  mov     r9d, ebx
    00102e5a  movzx   r11d, bl
    00102e5e  movzx   ecx, bh
    00102e61  shr     ebx, 0x10
    00102e64  shr     r9d, 0x18
    00102e68  lea     r11d, [r11 + r11*0x2 + 0x7]
    00102e6d  movzx   ebx, bl
    00102e70  lea     r9d, [r9 + r9*0x2 + 0x7]
    00102e75  movzx   r11d, r11b
    00102e79  lea     r10d, [rcx + rcx*0x2 + 0x7]
    00102e7e  shl     r9d, 0x18
    00102e82  shl     r10d, 0x8
    00102e86  add     r9d, r11d
    00102e89  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00102e8e  movzx   r10d, r10w
    00102e92  mov     ebx, dword ptr [rax + 0x10]
    00102e95  shl     r11d, 0x10
    00102e99  and     r11d, 0xff0000
    00102ea0  add     ebx, esi
    00102ea2  add     r9d, r11d
    00102ea5  add     ebx, edx
    00102ea7  add     r10d, r9d
    00102eaa  mov     r11d, r10d
    00102ead  add     r8d, r10d
    00102eb0  mov     r9d, r10d
    00102eb3  rol     r11d, 0x2
    00102eb7  ror     r9d, 0x8
    00102ebb  add     r8d, r11d
    00102ebe  mov     r11d, r10d
    00102ec1  ror     r10d, 0xe
    00102ec5  rol     r11d, 0xa
    00102ec9  add     r8d, r11d
    00102ecc  add     r8d, r10d
    00102ecf  add     r9d, r8d
    00102ed2  add     ebx, r9d
    00102ed5  mov     r8d, ebx
    00102ed8  movzx   r11d, bl
    00102edc  movzx   ecx, bh
    00102edf  shr     ebx, 0x10
    00102ee2  shr     r8d, 0x18
    00102ee6  lea     r11d, [r11 + r11*0x2 + 0x7]
    00102eeb  movzx   ebx, bl
    00102eee  lea     r8d, [r8 + r8*0x2 + 0x7]
    00102ef3  movzx   r11d, r11b
    00102ef7  lea     r10d, [rcx + rcx*0x2 + 0x7]
    00102efc  shl     r8d, 0x18
    00102f00  shl     r10d, 0x8
    00102f04  add     r8d, r11d
    00102f07  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00102f0c  movzx   r10d, r10w
    00102f10  mov     ebx, dword ptr [rax + 0x14]
    00102f13  shl     r11d, 0x10
    00102f17  and     r11d, 0xff0000
    00102f1e  add     r8d, r11d
    00102f21  and     edi, esi
    00102f23  add     ebx, edx
    00102f25  and     esi, edx
    00102f27  add     r10d, r8d
    00102f2a  add     ebx, r9d
    00102f2d  mov     r11d, r10d
    00102f30  add     edi, r10d
    00102f33  mov     r8d, r10d
    00102f36  rol     r11d, 0x2
    00102f3a  ror     r8d, 0x8
    00102f3e  add     edi, r11d
    00102f41  mov     r11d, r10d
    00102f44  ror     r10d, 0xe
    00102f48  rol     r11d, 0xa
    00102f4c  add     edi, r11d
    00102f4f  add     edi, r10d
    00102f52  add     r8d, edi
    00102f55  add     ebx, r8d
    00102f58  movzx   edi, bh
    00102f5b  movzx   r11d, bl
    00102f5f  lea     r10d, [rdi + rdi*0x2 + 0x7]
    00102f64  mov     edi, ebx
    00102f66  lea     r11d, [r11 + r11*0x2 + 0x7]
    00102f6b  shr     ebx, 0x10
    00102f6e  shr     edi, 0x18
    00102f71  movzx   r11d, r11b
    00102f75  movzx   ebx, bl
    00102f78  shl     r10d, 0x8
    00102f7c  lea     edi, [rdi + rdi*0x2 + 0x7]
    00102f80  movzx   r10d, r10w
    00102f84  shl     edi, 0x18
    00102f87  add     edi, r11d
    00102f8a  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00102f8f  mov     ebx, dword ptr [rax + 0x18]
    00102f92  shl     r11d, 0x10
    00102f96  and     r11d, 0xff0000
    00102f9d  add     edi, r11d
    00102fa0  add     r10d, edi
    00102fa3  mov     r11d, r10d
    00102fa6  add     esi, r10d
    00102fa9  mov     edi, r10d
    00102fac  rol     r11d, 0x2
    00102fb0  ror     edi, 0x8
    00102fb3  add     esi, r11d
    00102fb6  mov     r11d, r10d
    00102fb9  ror     r10d, 0xe
    00102fbd  rol     r11d, 0xa
    00102fc1  add     esi, r11d
    00102fc4  add     esi, r10d
    00102fc7  add     ebx, r9d
    00102fca  and     edx, r9d
    00102fcd  add     edi, esi
    00102fcf  add     ebx, r8d
    00102fd2  add     ebx, edi
    00102fd4  movzx   esi, bh
    00102fd7  movzx   r11d, bl
    00102fdb  lea     r10d, [rsi + rsi*0x2 + 0x7]
    00102fe0  mov     esi, ebx
    00102fe2  lea     r11d, [r11 + r11*0x2 + 0x7]
    00102fe7  shr     ebx, 0x10
    00102fea  shr     esi, 0x18
    00102fed  movzx   r11d, r11b
    00102ff1  movzx   ebx, bl
    00102ff4  shl     r10d, 0x8
    00102ff8  lea     esi, [rsi + rsi*0x2 + 0x7]
    00102ffc  movzx   r10d, r10w
    00103000  shl     esi, 0x18
    00103003  add     esi, r11d
    00103006  lea     r11d, [rbx + rbx*0x2 + 0x7]
    0010300b  shl     r11d, 0x10
    0010300f  and     r11d, 0xff0000
    00103016  add     esi, r11d
    00103019  add     r10d, esi
    0010301c  mov     r11d, r10d
    0010301f  add     edx, r10d
    00103022  mov     esi, r10d
    00103025  rol     r11d, 0x2
    00103029  ror     esi, 0x8
    0010302c  add     edx, r11d
    0010302f  mov     r11d, r10d
    00103032  ror     r10d, 0xe
    00103036  rol     r11d, 0xa
    0010303a  add     edx, r11d
    0010303d  add     edx, r10d
    00103040  add     esi, edx
    00103042  mov     edx, dword ptr [rax + 0x1c]
    00103045  add     edx, r8d
    00103048  add     edx, edi
    0010304a  add     edx, esi
    0010304c  mov     r11d, edx
    0010304f  movzx   ecx, dh
    00103052  movzx   ebx, dl
    00103055  shr     edx, 0x10
    00103058  shr     r11d, 0x18
    0010305c  lea     ebx, [rbx + rbx*0x2 + 0x7]
    00103060  lea     r10d, [rcx + rcx*0x2 + 0x7]
    00103065  movzx   edx, dl
    00103068  lea     r11d, [r11 + r11*0x2 + 0x7]
    0010306d  movzx   ebx, bl
    00103070  lea     edx, [rdx + rdx*0x2 + 0x7]
    00103074  shl     r10d, 0x8
    00103078  shl     r11d, 0x18
    0010307c  movzx   r10d, r10w
    00103080  add     r11d, ebx
    00103083  shl     edx, 0x10
    00103086  and     r9d, r8d
    00103089  mov     ebx, dword ptr [rax + 0x20]
    0010308c  and     edx, 0xff0000
    00103092  and     r8d, edi
    00103095  add     edx, r11d
    00103098  add     ebx, edi
    0010309a  add     r10d, edx
    0010309d  add     ebx, esi
    0010309f  mov     r11d, r10d
    001030a2  add     r9d, r10d
    001030a5  mov     edx, r10d
    001030a8  rol     r11d, 0x2
    001030ac  ror     edx, 0x8
    001030af  add     r9d, r11d
    001030b2  mov     r11d, r10d
    001030b5  ror     r10d, 0xe
    001030b9  rol     r11d, 0xa
    001030bd  add     r9d, r11d
    001030c0  add     r9d, r10d
    001030c3  add     edx, r9d
    001030c6  add     ebx, edx
    001030c8  mov     r9d, ebx
    001030cb  movzx   r11d, bl
    001030cf  movzx   ecx, bh
    001030d2  shr     ebx, 0x10
    001030d5  shr     r9d, 0x18
    001030d9  lea     r11d, [r11 + r11*0x2 + 0x7]
    001030de  movzx   ebx, bl
    001030e1  lea     r9d, [r9 + r9*0x2 + 0x7]
    001030e6  movzx   r11d, r11b
    001030ea  lea     r10d, [rcx + rcx*0x2 + 0x7]
    001030ef  shl     r9d, 0x18
    001030f3  shl     r10d, 0x8
    001030f7  add     r9d, r11d
    001030fa  lea     r11d, [rbx + rbx*0x2 + 0x7]
    001030ff  movzx   r10d, r10w
    00103103  mov     ebx, dword ptr [rax + 0x24]
    00103106  shl     r11d, 0x10
    0010310a  and     r11d, 0xff0000
    00103111  add     r9d, r11d
    00103114  add     r10d, r9d
    00103117  mov     r11d, r10d
    0010311a  add     r8d, r10d
    0010311d  mov     r9d, r10d
    00103120  rol     r11d, 0x2
    00103124  ror     r9d, 0x8
    00103128  add     r8d, r11d
    0010312b  mov     r11d, r10d
    0010312e  rol     r11d, 0xa
    00103132  add     r8d, r11d
    00103135  ror     r10d, 0xe
    00103139  add     ebx, esi
    0010313b  and     edi, esi
    0010313d  add     r8d, r10d
    00103140  add     ebx, edx
    00103142  add     r9d, r8d
    00103145  add     ebx, r9d
    00103148  mov     r8d, ebx
    0010314b  movzx   r11d, bl
    0010314f  movzx   ecx, bh
    00103152  shr     ebx, 0x10
    00103155  shr     r8d, 0x18
    00103159  lea     r11d, [r11 + r11*0x2 + 0x7]
    0010315e  movzx   ebx, bl
    00103161  lea     r8d, [r8 + r8*0x2 + 0x7]
    00103166  movzx   r11d, r11b
    0010316a  lea     r10d, [rcx + rcx*0x2 + 0x7]
    0010316f  shl     r8d, 0x18
    00103173  shl     r10d, 0x8
    00103177  add     r8d, r11d
    0010317a  lea     r11d, [rbx + rbx*0x2 + 0x7]
    0010317f  movzx   r10d, r10w
    00103183  mov     ebx, dword ptr [rax + 0x28]
    00103186  shl     r11d, 0x10
    0010318a  and     r11d, 0xff0000
    00103191  add     ebx, edx
    00103193  add     r8d, r11d
    00103196  add     ebx, r9d
    00103199  add     r10d, r8d
    0010319c  mov     r11d, r10d
    0010319f  add     edi, r10d
    001031a2  mov     r8d, r10d
    001031a5  rol     r11d, 0x2
    001031a9  ror     r8d, 0x8
    001031ad  add     edi, r11d
    001031b0  mov     r11d, r10d
    001031b3  ror     r10d, 0xe
    001031b7  rol     r11d, 0xa
    001031bb  add     edi, r11d
    001031be  add     edi, r10d
    001031c1  add     r8d, edi
    001031c4  add     ebx, r8d
    001031c7  movzx   edi, bh
    001031ca  movzx   r11d, bl
    001031ce  lea     r10d, [rdi + rdi*0x2 + 0x7]
    001031d3  mov     edi, ebx
    001031d5  lea     r11d, [r11 + r11*0x2 + 0x7]
    001031da  shr     edi, 0x18
    001031dd  movzx   r11d, r11b
    001031e1  shl     r10d, 0x8
    001031e5  lea     edi, [rdi + rdi*0x2 + 0x7]
    001031e9  movzx   r10d, r10w
    001031ed  shl     edi, 0x18
    001031f0  add     edi, r11d
    001031f3  shr     ebx, 0x10
    001031f6  and     esi, edx
    001031f8  and     edx, r9d
    001031fb  movzx   ebx, bl
    001031fe  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00103203  mov     ebx, dword ptr [rax + 0x2c]
    00103206  shl     r11d, 0x10
    0010320a  and     r11d, 0xff0000
    00103211  add     ebx, r9d
    00103214  add     edi, r11d
    00103217  add     ebx, r8d
    0010321a  add     r10d, edi
    0010321d  mov     r11d, r10d
    00103220  add     esi, r10d
    00103223  mov     edi, r10d
    00103226  rol     r11d, 0x2
    0010322a  ror     edi, 0x8
    0010322d  add     esi, r11d
    00103230  mov     r11d, r10d
    00103233  ror     r10d, 0xe
    00103237  rol     r11d, 0xa
    0010323b  add     esi, r11d
    0010323e  add     esi, r10d
    00103241  add     edi, esi
    00103243  add     ebx, edi
    00103245  movzx   esi, bh
    00103248  movzx   r11d, bl
    0010324c  lea     r10d, [rsi + rsi*0x2 + 0x7]
    00103251  mov     esi, ebx
    00103253  lea     r11d, [r11 + r11*0x2 + 0x7]
    00103258  shr     ebx, 0x10
    0010325b  shr     esi, 0x18
    0010325e  movzx   r11d, r11b
    00103262  movzx   ebx, bl
    00103265  shl     r10d, 0x8
    00103269  lea     esi, [rsi + rsi*0x2 + 0x7]
    0010326d  movzx   r10d, r10w
    00103271  shl     esi, 0x18
    00103274  add     esi, r11d
    00103277  lea     r11d, [rbx + rbx*0x2 + 0x7]
    0010327c  shl     r11d, 0x10
    00103280  and     r11d, 0xff0000
    00103287  add     esi, r11d
    0010328a  add     r10d, esi
    0010328d  mov     r11d, r10d
    00103290  mov     esi, r10d
    00103293  add     edx, r10d
    00103296  rol     r11d, 0x2
    0010329a  ror     esi, 0x8
    0010329d  add     edx, r11d
    001032a0  mov     r11d, r10d
    001032a3  ror     r10d, 0xe
    001032a7  and     r9d, r8d
    001032aa  rol     r11d, 0xa
    001032ae  add     edx, r11d
    001032b1  add     edx, r10d
    001032b4  add     esi, edx
    001032b6  mov     edx, dword ptr [rax + 0x30]
    001032b9  add     edx, r8d
    001032bc  add     edx, edi
    001032be  add     edx, esi
    001032c0  movzx   ecx, dh
    001032c3  mov     r11d, edx
    001032c6  movzx   ebx, dl
    001032c9  shr     edx, 0x10
    001032cc  shr     r11d, 0x18
    001032d0  lea     ebx, [rbx + rbx*0x2 + 0x7]
    001032d4  lea     r10d, [rcx + rcx*0x2 + 0x7]
    001032d9  movzx   edx, dl
    001032dc  lea     r11d, [r11 + r11*0x2 + 0x7]
    001032e1  lea     edx, [rdx + rdx*0x2 + 0x7]
    001032e5  movzx   ebx, bl
    001032e8  shl     r10d, 0x8
    001032ec  shl     r11d, 0x18
    001032f0  shl     edx, 0x10
    001032f3  movzx   r10d, r10w
    001032f7  add     r11d, ebx
    001032fa  and     edx, 0xff0000
    00103300  mov     ebx, dword ptr [rax + 0x34]
    00103303  add     edx, r11d
    00103306  add     r10d, edx
    00103309  add     ebx, edi
    0010330b  mov     r11d, r10d
    0010330e  add     r9d, r10d
    00103311  mov     edx, r10d
    00103314  add     ebx, esi
    00103316  rol     r11d, 0x2
    0010331a  ror     edx, 0x8
    0010331d  add     r9d, r11d
    00103320  mov     r11d, r10d
    00103323  ror     r10d, 0xe
    00103327  rol     r11d, 0xa
    0010332b  add     r9d, r11d
    0010332e  add     r9d, r10d
    00103331  add     edx, r9d
    00103334  add     ebx, edx
    00103336  movzx   ecx, bh
    00103339  mov     r9d, ebx
    0010333c  movzx   r11d, bl
    00103340  lea     r10d, [rcx + rcx*0x2 + 0x7]
    00103345  lea     r11d, [r11 + r11*0x2 + 0x7]
    0010334a  shl     r10d, 0x8
    0010334e  shr     r9d, 0x18
    00103352  movzx   r11d, r11b
    00103356  and     r8d, edi
    00103359  shr     ebx, 0x10
    0010335c  lea     r9d, [r9 + r9*0x2 + 0x7]
    00103361  movzx   r10d, r10w
    00103365  and     edi, esi
    00103367  shl     r9d, 0x18
    0010336b  movzx   ebx, bl
    0010336e  add     r9d, r11d
    00103371  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00103376  mov     ebx, dword ptr [rax + 0x38]
    00103379  shl     r11d, 0x10
    0010337d  and     r11d, 0xff0000
    00103384  add     ebx, esi
    00103386  add     r9d, r11d
    00103389  add     ebx, edx
    0010338b  add     r10d, r9d
    0010338e  mov     r11d, r10d
    00103391  add     r8d, r10d
    00103394  mov     r9d, r10d
    00103397  rol     r11d, 0x2
    0010339b  ror     r9d, 0x8
    0010339f  add     r8d, r11d
    001033a2  mov     r11d, r10d
    001033a5  ror     r10d, 0xe
    001033a9  rol     r11d, 0xa
    001033ad  add     r8d, r11d
    001033b0  add     r8d, r10d
    001033b3  add     r9d, r8d
    001033b6  add     ebx, r9d
    001033b9  mov     r8d, ebx
    001033bc  movzx   r11d, bl
    001033c0  movzx   ecx, bh
    001033c3  shr     ebx, 0x10
    001033c6  shr     r8d, 0x18
    001033ca  lea     r11d, [r11 + r11*0x2 + 0x7]
    001033cf  movzx   ebx, bl
    001033d2  lea     r8d, [r8 + r8*0x2 + 0x7]
    001033d7  movzx   r11d, r11b
    001033db  lea     r10d, [rcx + rcx*0x2 + 0x7]
    001033e0  shl     r8d, 0x18
    001033e4  shl     r10d, 0x8
    001033e8  add     r8d, r11d
    001033eb  lea     r11d, [rbx + rbx*0x2 + 0x7]
    001033f0  movzx   r10d, r10w
    001033f4  mov     ebx, dword ptr [rax + 0x3c]
    001033f7  shl     r11d, 0x10
    001033fb  and     r11d, 0xff0000
    00103402  add     r8d, r11d
    00103405  add     r10d, r8d
    00103408  mov     r8d, r10d
    0010340b  mov     r11d, r10d
    0010340e  ror     r8d, 0x8
    00103412  add     edi, r10d
    00103415  rol     r11d, 0x2
    00103419  add     ebx, edx
    0010341b  add     edi, r11d
    0010341e  mov     r11d, r10d
    00103421  ror     r10d, 0xe
    00103425  add     ebx, r9d
    00103428  rol     r11d, 0xa
    0010342c  and     esi, edx
    0010342e  add     edi, r11d
    00103431  add     edi, r10d
    00103434  add     r8d, edi
    00103437  add     ebx, r8d
    0010343a  movzx   edi, bh
    0010343d  movzx   r11d, bl
    00103441  lea     r10d, [rdi + rdi*0x2 + 0x7]
    00103446  mov     edi, ebx
    00103448  lea     r11d, [r11 + r11*0x2 + 0x7]
    0010344d  shr     ebx, 0x10
    00103450  shr     edi, 0x18
    00103453  movzx   r11d, r11b
    00103457  movzx   ebx, bl
    0010345a  shl     r10d, 0x8
    0010345e  lea     edi, [rdi + rdi*0x2 + 0x7]
    00103462  movzx   r10d, r10w
    00103466  shl     edi, 0x18
    00103469  add     edi, r11d
    0010346c  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00103471  mov     ebx, dword ptr [rax + 0x40]
    00103474  shl     r11d, 0x10
    00103478  and     r11d, 0xff0000
    0010347f  add     ebx, r9d
    00103482  add     edi, r11d
    00103485  add     ebx, r8d
    00103488  add     r10d, edi
    0010348b  mov     r11d, r10d
    0010348e  add     esi, r10d
    00103491  mov     edi, r10d
    00103494  rol     r11d, 0x2
    00103498  ror     edi, 0x8
    0010349b  add     esi, r11d
    0010349e  mov     r11d, r10d
    001034a1  ror     r10d, 0xe
    001034a5  rol     r11d, 0xa
    001034a9  add     esi, r11d
    001034ac  add     esi, r10d
    001034af  add     edi, esi
    001034b1  add     ebx, edi
    001034b3  and     edx, r9d
    001034b6  movzx   esi, bh
    001034b9  movzx   r11d, bl
    001034bd  lea     r10d, [rsi + rsi*0x2 + 0x7]
    001034c2  mov     esi, ebx
    001034c4  lea     r11d, [r11 + r11*0x2 + 0x7]
    001034c9  shr     ebx, 0x10
    001034cc  shr     esi, 0x18
    001034cf  movzx   r11d, r11b
    001034d3  movzx   ebx, bl
    001034d6  shl     r10d, 0x8
    001034da  lea     esi, [rsi + rsi*0x2 + 0x7]
    001034de  movzx   r10d, r10w
    001034e2  shl     esi, 0x18
    001034e5  add     esi, r11d
    001034e8  lea     r11d, [rbx + rbx*0x2 + 0x7]
    001034ed  shl     r11d, 0x10
    001034f1  and     r11d, 0xff0000
    001034f8  add     esi, r11d
    001034fb  add     r10d, esi
    001034fe  mov     r11d, r10d
    00103501  add     edx, r10d
    00103504  mov     esi, r10d
    00103507  rol     r11d, 0x2
    0010350b  ror     esi, 0x8
    0010350e  add     edx, r11d
    00103511  mov     r11d, r10d
    00103514  ror     r10d, 0xe
    00103518  rol     r11d, 0xa
    0010351c  add     edx, r11d
    0010351f  add     edx, r10d
    00103522  add     esi, edx
    00103524  mov     edx, dword ptr [rax + 0x44]
    00103527  add     edx, r8d
    0010352a  add     edx, edi
    0010352c  add     edx, esi
    0010352e  movzx   ecx, dh
    00103531  mov     r11d, edx
    00103534  movzx   ebx, dl
    00103537  shr     edx, 0x10
    0010353a  shr     r11d, 0x18
    0010353e  lea     ebx, [rbx + rbx*0x2 + 0x7]
    00103542  lea     r10d, [rcx + rcx*0x2 + 0x7]
    00103547  movzx   edx, dl
    0010354a  lea     r11d, [r11 + r11*0x2 + 0x7]
    0010354f  lea     edx, [rdx + rdx*0x2 + 0x7]
    00103553  movzx   ebx, bl
    00103556  shl     r10d, 0x8
    0010355a  shl     r11d, 0x18
    0010355e  shl     edx, 0x10
    00103561  movzx   r10d, r10w
    00103565  add     r11d, ebx
    00103568  and     edx, 0xff0000
    0010356e  mov     ebx, dword ptr [rax + 0x48]
    00103571  add     edx, r11d
    00103574  add     r10d, edx
    00103577  mov     edx, r10d
    0010357a  mov     r11d, r10d
    0010357d  ror     edx, 0x8
    00103580  and     r9d, r8d
    00103583  rol     r11d, 0x2
    00103587  add     ebx, edi
    00103589  add     r9d, r10d
    0010358c  add     ebx, esi
    0010358e  and     r8d, edi
    00103591  add     r9d, r11d
    00103594  mov     r11d, r10d
    00103597  ror     r10d, 0xe
    0010359b  rol     r11d, 0xa
    0010359f  add     r9d, r11d
    001035a2  add     r9d, r10d
    001035a5  add     edx, r9d
    001035a8  add     ebx, edx
    001035aa  mov     r9d, ebx
    001035ad  movzx   r11d, bl
    001035b1  movzx   ecx, bh
    001035b4  shr     ebx, 0x10
    001035b7  shr     r9d, 0x18
    001035bb  lea     r11d, [r11 + r11*0x2 + 0x7]
    001035c0  movzx   ebx, bl
    001035c3  lea     r9d, [r9 + r9*0x2 + 0x7]
    001035c8  movzx   r11d, r11b
    001035cc  lea     r10d, [rcx + rcx*0x2 + 0x7]
    001035d1  shl     r9d, 0x18
    001035d5  shl     r10d, 0x8
    001035d9  add     r9d, r11d
    001035dc  lea     r11d, [rbx + rbx*0x2 + 0x7]
    001035e1  movzx   r10d, r10w
    001035e5  mov     ebx, dword ptr [rax + 0x4c]
    001035e8  shl     r11d, 0x10
    001035ec  and     r11d, 0xff0000
    001035f3  add     r9d, r11d
    001035f6  add     r10d, r9d
    001035f9  mov     r11d, r10d
    001035fc  add     r8d, r10d
    001035ff  mov     r9d, r10d
    00103602  rol     r11d, 0x2
    00103606  ror     r9d, 0x8
    0010360a  add     r8d, r11d
    0010360d  mov     r11d, r10d
    00103610  ror     r10d, 0xe
    00103614  rol     r11d, 0xa
    00103618  add     r8d, r11d
    0010361b  add     r8d, r10d
    0010361e  add     r9d, r8d
    00103621  add     ebx, esi
    00103623  and     edi, esi
    00103625  add     ebx, edx
    00103627  add     ebx, r9d
    0010362a  mov     r8d, ebx
    0010362d  movzx   r11d, bl
    00103631  movzx   ecx, bh
    00103634  shr     ebx, 0x10
    00103637  shr     r8d, 0x18
    0010363b  lea     r11d, [r11 + r11*0x2 + 0x7]
    00103640  movzx   ebx, bl
    00103643  lea     r8d, [r8 + r8*0x2 + 0x7]
    00103648  movzx   r11d, r11b
    0010364c  lea     r10d, [rcx + rcx*0x2 + 0x7]
    00103651  shl     r8d, 0x18
    00103655  shl     r10d, 0x8
    00103659  add     r8d, r11d
    0010365c  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00103661  movzx   r10d, r10w
    00103665  mov     ebx, dword ptr [rax + 0x50]
    00103668  shl     r11d, 0x10
    0010366c  and     r11d, 0xff0000
    00103673  add     ebx, edx
    00103675  add     r8d, r11d
    00103678  add     ebx, r9d
    0010367b  add     r10d, r8d
    0010367e  mov     r11d, r10d
    00103681  add     edi, r10d
    00103684  mov     r8d, r10d
    00103687  rol     r11d, 0x2
    0010368b  ror     r8d, 0x8
    0010368f  add     edi, r11d
    00103692  mov     r11d, r10d
    00103695  ror     r10d, 0xe
    00103699  rol     r11d, 0xa
    0010369d  add     edi, r11d
    001036a0  add     edi, r10d
    001036a3  add     r8d, edi
    001036a6  add     ebx, r8d
    001036a9  movzx   edi, bh
    001036ac  movzx   r11d, bl
    001036b0  lea     r10d, [rdi + rdi*0x2 + 0x7]
    001036b5  mov     edi, ebx
    001036b7  lea     r11d, [r11 + r11*0x2 + 0x7]
    001036bc  shr     ebx, 0x10
    001036bf  shr     edi, 0x18
    001036c2  movzx   r11d, r11b
    001036c6  movzx   ebx, bl
    001036c9  shl     r10d, 0x8
    001036cd  lea     edi, [rdi + rdi*0x2 + 0x7]
    001036d1  movzx   r10d, r10w
    001036d5  shl     edi, 0x18
    001036d8  add     edi, r11d
    001036db  lea     r11d, [rbx + rbx*0x2 + 0x7]
    001036e0  mov     ebx, dword ptr [rax + 0x54]
    001036e3  shl     r11d, 0x10
    001036e7  and     r11d, 0xff0000
    001036ee  add     edi, r11d
    001036f1  and     esi, edx
    001036f3  add     ebx, r9d
    001036f6  and     edx, r9d
    001036f9  add     r10d, edi
    001036fc  add     ebx, r8d
    001036ff  mov     r11d, r10d
    00103702  add     esi, r10d
    00103705  mov     edi, r10d
    00103708  rol     r11d, 0x2
    0010370c  ror     edi, 0x8
    0010370f  add     esi, r11d
    00103712  mov     r11d, r10d
    00103715  ror     r10d, 0xe
    00103719  rol     r11d, 0xa
    0010371d  add     esi, r11d
    00103720  add     esi, r10d
    00103723  add     edi, esi
    00103725  add     ebx, edi
    00103727  movzx   esi, bh
    0010372a  movzx   r11d, bl
    0010372e  lea     r10d, [rsi + rsi*0x2 + 0x7]
    00103733  mov     esi, ebx
    00103735  lea     r11d, [r11 + r11*0x2 + 0x7]
    0010373a  shr     ebx, 0x10
    0010373d  shr     esi, 0x18
    00103740  movzx   r11d, r11b
    00103744  movzx   ebx, bl
    00103747  shl     r10d, 0x8
    0010374b  lea     esi, [rsi + rsi*0x2 + 0x7]
    0010374f  movzx   r10d, r10w
    00103753  shl     esi, 0x18
    00103756  add     esi, r11d
    00103759  lea     r11d, [rbx + rbx*0x2 + 0x7]
    0010375e  shl     r11d, 0x10
    00103762  and     r11d, 0xff0000
    00103769  add     esi, r11d
    0010376c  add     r10d, esi
    0010376f  mov     r11d, r10d
    00103772  add     edx, r10d
    00103775  mov     esi, r10d
    00103778  rol     r11d, 0x2
    0010377c  ror     esi, 0x8
    0010377f  add     edx, r11d
    00103782  mov     r11d, r10d
    00103785  ror     r10d, 0xe
    00103789  rol     r11d, 0xa
    0010378d  add     edx, r11d
    00103790  add     edx, r10d
    00103793  and     r9d, r8d
    00103796  add     esi, edx
    00103798  mov     edx, dword ptr [rax + 0x58]
    0010379b  add     edx, r8d
    0010379e  add     edx, edi
    001037a0  add     edx, esi
    001037a2  movzx   ecx, dh
    001037a5  mov     r11d, edx
    001037a8  movzx   ebx, dl
    001037ab  shr     edx, 0x10
    001037ae  shr     r11d, 0x18
    001037b2  lea     ebx, [rbx + rbx*0x2 + 0x7]
    001037b6  lea     r10d, [rcx + rcx*0x2 + 0x7]
    001037bb  movzx   edx, dl
    001037be  lea     r11d, [r11 + r11*0x2 + 0x7]
    001037c3  lea     edx, [rdx + rdx*0x2 + 0x7]
    001037c7  movzx   ebx, bl
    001037ca  shl     r10d, 0x8
    001037ce  shl     r11d, 0x18
    001037d2  shl     edx, 0x10
    001037d5  movzx   r10d, r10w
    001037d9  add     r11d, ebx
    001037dc  and     edx, 0xff0000
    001037e2  mov     ebx, dword ptr [rax + 0x5c]
    001037e5  add     edx, r11d
    001037e8  add     r10d, edx
    001037eb  add     ebx, edi
    001037ed  mov     r11d, r10d
    001037f0  add     r9d, r10d
    001037f3  mov     edx, r10d
    001037f6  add     ebx, esi
    001037f8  rol     r11d, 0x2
    001037fc  ror     edx, 0x8
    001037ff  add     r9d, r11d
    00103802  mov     r11d, r10d
    00103805  ror     r10d, 0xe
    00103809  rol     r11d, 0xa
    0010380d  add     r9d, r11d
    00103810  add     r9d, r10d
    00103813  add     edx, r9d
    00103816  add     ebx, edx
    00103818  mov     r9d, ebx
    0010381b  movzx   r11d, bl
    0010381f  movzx   ecx, bh
    00103822  shr     ebx, 0x10
    00103825  shr     r9d, 0x18
    00103829  lea     r11d, [r11 + r11*0x2 + 0x7]
    0010382e  movzx   ebx, bl
    00103831  lea     r9d, [r9 + r9*0x2 + 0x7]
    00103836  movzx   r11d, r11b
    0010383a  lea     r10d, [rcx + rcx*0x2 + 0x7]
    0010383f  shl     r9d, 0x18
    00103843  shl     r10d, 0x8
    00103847  add     r9d, r11d
    0010384a  lea     r11d, [rbx + rbx*0x2 + 0x7]
    0010384f  movzx   r10d, r10w
    00103853  mov     ebx, dword ptr [rax + 0x60]
    00103856  shl     r11d, 0x10
    0010385a  and     r8d, edi
    0010385d  and     edi, esi
    0010385f  and     r11d, 0xff0000
    00103866  add     ebx, esi
    00103868  add     r9d, r11d
    0010386b  add     ebx, edx
    0010386d  add     r10d, r9d
    00103870  mov     r11d, r10d
    00103873  add     r8d, r10d
    00103876  mov     r9d, r10d
    00103879  rol     r11d, 0x2
    0010387d  ror     r9d, 0x8
    00103881  add     r8d, r11d
    00103884  mov     r11d, r10d
    00103887  ror     r10d, 0xe
    0010388b  rol     r11d, 0xa
    0010388f  add     r8d, r11d
    00103892  add     r8d, r10d
    00103895  add     r9d, r8d
    00103898  add     ebx, r9d
    0010389b  mov     r8d, ebx
    0010389e  movzx   r11d, bl
    001038a2  movzx   ecx, bh
    001038a5  shr     ebx, 0x10
    001038a8  shr     r8d, 0x18
    001038ac  lea     r11d, [r11 + r11*0x2 + 0x7]
    001038b1  movzx   ebx, bl
    001038b4  lea     r8d, [r8 + r8*0x2 + 0x7]
    001038b9  movzx   r11d, r11b
    001038bd  lea     r10d, [rcx + rcx*0x2 + 0x7]
    001038c2  shl     r8d, 0x18
    001038c6  shl     r10d, 0x8
    001038ca  add     r8d, r11d
    001038cd  lea     r11d, [rbx + rbx*0x2 + 0x7]
    001038d2  movzx   r10d, r10w
    001038d6  mov     ebx, dword ptr [rax + 0x64]
    001038d9  shl     r11d, 0x10
    001038dd  and     r11d, 0xff0000
    001038e4  add     r8d, r11d
    001038e7  add     r10d, r8d
    001038ea  mov     r11d, r10d
    001038ed  add     edi, r10d
    001038f0  mov     r8d, r10d
    001038f3  rol     r11d, 0x2
    001038f7  ror     r8d, 0x8
    001038fb  add     edi, r11d
    001038fe  mov     r11d, r10d
    00103901  rol     r11d, 0xa
    00103905  add     edi, r11d
    00103908  ror     r10d, 0xe
    0010390c  add     ebx, edx
    0010390e  and     esi, edx
    00103910  add     edi, r10d
    00103913  add     ebx, r9d
    00103916  add     r8d, edi
    00103919  add     ebx, r8d
    0010391c  movzx   edi, bh
    0010391f  movzx   r11d, bl
    00103923  lea     r10d, [rdi + rdi*0x2 + 0x7]
    00103928  mov     edi, ebx
    0010392a  lea     r11d, [r11 + r11*0x2 + 0x7]
    0010392f  shr     ebx, 0x10
    00103932  shr     edi, 0x18
    00103935  movzx   r11d, r11b
    00103939  movzx   ebx, bl
    0010393c  shl     r10d, 0x8
    00103940  lea     edi, [rdi + rdi*0x2 + 0x7]
    00103944  movzx   r10d, r10w
    00103948  shl     edi, 0x18
    0010394b  add     edi, r11d
    0010394e  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00103953  mov     ebx, dword ptr [rax + 0x68]
    00103956  shl     r11d, 0x10
    0010395a  and     r11d, 0xff0000
    00103961  add     ebx, r9d
    00103964  add     edi, r11d
    00103967  add     ebx, r8d
    0010396a  add     r10d, edi
    0010396d  mov     r11d, r10d
    00103970  add     esi, r10d
    00103973  mov     edi, r10d
    00103976  rol     r11d, 0x2
    0010397a  ror     edi, 0x8
    0010397d  add     esi, r11d
    00103980  mov     r11d, r10d
    00103983  ror     r10d, 0xe
    00103987  rol     r11d, 0xa
    0010398b  add     esi, r11d
    0010398e  add     esi, r10d
    00103991  add     edi, esi
    00103993  add     ebx, edi
    00103995  movzx   esi, bh
    00103998  movzx   r11d, bl
    0010399c  lea     r10d, [rsi + rsi*0x2 + 0x7]
    001039a1  mov     esi, ebx
    001039a3  lea     r11d, [r11 + r11*0x2 + 0x7]
    001039a8  shr     esi, 0x18
    001039ab  movzx   r11d, r11b
    001039af  shl     r10d, 0x8
    001039b3  lea     esi, [rsi + rsi*0x2 + 0x7]
    001039b7  movzx   r10d, r10w
    001039bb  shl     esi, 0x18
    001039be  add     esi, r11d
    001039c1  shr     ebx, 0x10
    001039c4  and     edx, r9d
    001039c7  and     r9d, r8d
    001039ca  movzx   ebx, bl
    001039cd  lea     r11d, [rbx + rbx*0x2 + 0x7]
    001039d2  shl     r11d, 0x10
    001039d6  and     r11d, 0xff0000
    001039dd  add     esi, r11d
    001039e0  add     r10d, esi
    001039e3  mov     r11d, r10d
    001039e6  add     edx, r10d
    001039e9  mov     esi, r10d
    001039ec  rol     r11d, 0x2
    001039f0  ror     esi, 0x8
    001039f3  add     edx, r11d
    001039f6  mov     r11d, r10d
    001039f9  ror     r10d, 0xe
    001039fd  rol     r11d, 0xa
    00103a01  add     edx, r11d
    00103a04  add     edx, r10d
    00103a07  add     esi, edx
    00103a09  mov     edx, dword ptr [rax + 0x6c]
    00103a0c  add     edx, r8d
    00103a0f  add     edx, edi
    00103a11  add     edx, esi
    00103a13  movzx   ecx, dh
    00103a16  mov     r11d, edx
    00103a19  movzx   ebx, dl
    00103a1c  shr     edx, 0x10
    00103a1f  shr     r11d, 0x18
    00103a23  lea     ebx, [rbx + rbx*0x2 + 0x7]
    00103a27  lea     r10d, [rcx + rcx*0x2 + 0x7]
    00103a2c  movzx   edx, dl
    00103a2f  lea     r11d, [r11 + r11*0x2 + 0x7]
    00103a34  lea     edx, [rdx + rdx*0x2 + 0x7]
    00103a38  movzx   ebx, bl
    00103a3b  shl     r10d, 0x8
    00103a3f  shl     r11d, 0x18
    00103a43  shl     edx, 0x10
    00103a46  movzx   r10d, r10w
    00103a4a  add     r11d, ebx
    00103a4d  and     edx, 0xff0000
    00103a53  mov     ebx, dword ptr [rax + 0x70]
    00103a56  add     edx, r11d
    00103a59  add     r10d, edx
    00103a5c  mov     r11d, r10d
    00103a5f  mov     edx, r10d
    00103a62  add     r9d, r10d
    00103a65  rol     r11d, 0x2
    00103a69  ror     edx, 0x8
    00103a6c  add     r9d, r11d
    00103a6f  mov     r11d, r10d
    00103a72  ror     r10d, 0xe
    00103a76  add     ebx, edi
    00103a78  rol     r11d, 0xa
    00103a7c  add     ebx, esi
    00103a7e  and     r8d, edi
    00103a81  add     r9d, r11d
    00103a84  add     r9d, r10d
    00103a87  add     edx, r9d
    00103a8a  add     ebx, edx
    00103a8c  mov     r10d, ebx
    00103a8f  movzx   r11d, bl
    00103a93  movzx   ecx, bh
    00103a96  shr     ebx, 0x10
    00103a99  shr     r10d, 0x18
    00103a9d  lea     r11d, [r11 + r11*0x2 + 0x7]
    00103aa2  movzx   ebx, bl
    00103aa5  lea     r10d, [r10 + r10*0x2 + 0x7]
    00103aaa  movzx   r11d, r11b
    00103aae  lea     r9d, [rcx + rcx*0x2 + 0x7]
    00103ab3  shl     r10d, 0x18
    00103ab7  shl     r9d, 0x8
    00103abb  add     r10d, r11d
    00103abe  lea     r11d, [rbx + rbx*0x2 + 0x7]
    00103ac3  movzx   r9d, r9w
    00103ac7  mov     ebx, dword ptr [rax + 0x74]
    00103aca  shl     r11d, 0x10
    00103ace  and     r11d, 0xff0000
    00103ad5  add     ebx, esi
    00103ad7  add     r10d, r11d
    00103ada  add     ebx, edx
    00103adc  add     r9d, r10d
    00103adf  mov     r10d, r9d
    00103ae2  add     r8d, r9d
    00103ae5  mov     r11d, r9d
    00103ae8  rol     r10d, 0x2
    00103aec  ror     r11d, 0x8
    00103af0  add     r8d, r10d
    00103af3  mov     r10d, r9d
    00103af6  ror     r9d, 0xe
    00103afa  rol     r10d, 0xa
    00103afe  add     r8d, r10d
    00103b01  add     r8d, r9d
    00103b04  add     r11d, r8d
    00103b07  add     ebx, r11d
    00103b0a  movzx   ecx, bh
    00103b0d  mov     r9d, ebx
    00103b10  movzx   r10d, bl
    00103b14  lea     r8d, [rcx + rcx*0x2 + 0x7]
    00103b19  lea     r10d, [r10 + r10*0x2 + 0x7]
    00103b1e  shl     r8d, 0x8
    00103b22  shr     r9d, 0x18
    00103b26  movzx   r10d, r10b
    00103b2a  and     edi, esi
    00103b2c  shr     ebx, 0x10
    00103b2f  lea     r9d, [r9 + r9*0x2 + 0x7]
    00103b34  movzx   r8d, r8w
    00103b38  and     esi, edx
    00103b3a  shl     r9d, 0x18
    00103b3e  movzx   ebx, bl
    00103b41  add     r9d, r10d
    00103b44  lea     r10d, [rbx + rbx*0x2 + 0x7]
    00103b49  shl     r10d, 0x10
    00103b4d  and     r10d, 0xff0000
    00103b54  add     r9d, r10d
    00103b57  add     r8d, r9d
    00103b5a  mov     r9d, r8d
    00103b5d  add     edi, r8d
    00103b60  mov     ebx, r8d
    00103b63  rol     r9d, 0x2
    00103b67  ror     ebx, 0x8
    00103b6a  add     edi, r9d
    00103b6d  mov     r9d, r8d
    00103b70  ror     r8d, 0xe
    00103b74  rol     r9d, 0xa
    00103b78  add     edi, r9d
    00103b7b  add     edi, r8d
    00103b7e  add     ebx, edi
    00103b80  mov     edi, dword ptr [rax + 0x78]
    00103b83  add     edi, edx
    00103b85  add     edi, r11d
    00103b88  add     edi, ebx
    00103b8a  mov     ecx, edi
    00103b8c  mov     r9d, edi
    00103b8f  movzx   r10d, dil
    00103b93  shr     edi, 0x10
    00103b96  shr     r9d, 0x18
    00103b9a  movzx   edi, dil
    00103b9e  lea     r10d, [r10 + r10*0x2 + 0x7]
    00103ba3  movzx   ecx, ch
    00103ba6  lea     r9d, [r9 + r9*0x2 + 0x7]
    00103bab  lea     edi, [rdi + rdi*0x2 + 0x7]
    00103baf  movzx   r10d, r10b
    00103bb3  lea     r8d, [rcx + rcx*0x2 + 0x7]
    00103bb8  shl     r9d, 0x18
    00103bbc  shl     edi, 0x10
    00103bbf  mov     ecx, dword ptr [rax + 0x7c]
    00103bc2  add     r9d, r10d
    00103bc5  shl     r8d, 0x8
    00103bc9  and     edi, 0xff0000
    00103bcf  mov     r10d, r11d
    00103bd2  add     edi, r9d
    00103bd5  movzx   r8d, r8w
    00103bd9  mov     r9d, r11d
    00103bdc  add     edi, r8d
    00103bdf  mov     r14d, edi
    00103be2  mov     r8d, edi
    00103be5  ror     r14d, 0x8
    00103be9  add     esi, edi
    00103beb  rol     r8d, 0x2
    00103bef  add     ecx, r11d
    00103bf2  add     esi, r8d
    00103bf5  mov     r8d, edi
    00103bf8  ror     edi, 0xe
    00103bfb  mov     eax, ecx
    00103bfd  rol     r8d, 0xa
    00103c01  add     eax, ebx
    00103c03  and     edx, r11d
    00103c06  add     esi, r8d
    00103c09  add     esi, edi
    00103c0b  add     r14d, esi
    00103c0e  add     eax, r14d
    00103c11  mov     r12d, r14d
    00103c14  mov     r13d, r14d
    00103c17  mov     ecx, r14d
    00103c1a  movzx   esi, ah
    00103c1d  mov     edi, eax
    00103c1f  movzx   r8d, al
    00103c23  shr     eax, 0x10
    00103c26  shr     edi, 0x18
    00103c29  movzx   eax, al
    00103c2c  lea     r8d, [r8 + r8*0x2 + 0x7]
    00103c31  shr     r12d, 0x18
    00103c35  lea     edi, [rdi + rdi*0x2 + 0x7]
    00103c39  lea     eax, [rax + rax*0x2 + 0x7]
    00103c3d  movzx   r8d, r8b
    00103c41  movzx   ecx, ch
    00103c44  shl     edi, 0x18
    00103c47  shl     eax, 0x10
    00103c4a  lea     esi, [rsi + rsi*0x2 + 0x7]
    00103c4e  movzx   r12d, r12b
    00103c52  add     edi, r8d
    00103c55  shl     esi, 0x8
    00103c58  and     eax, 0xff0000
    00103c5d  mov     r8d, ebx
    00103c60  add     eax, edi
    00103c62  movzx   esi, si
    00103c65  mov     edi, ebx
    00103c67  add     esi, eax
    00103c69  lea     eax, [rdx + rsi*0x1]
    00103c6c  mov     edx, esi
    00103c6e  mov     ebp, esi
    00103c70  rol     edx, 0x2
    00103c73  ror     ebp, 0x8
    00103c76  add     eax, edx
    00103c78  mov     edx, esi
    00103c7a  ror     esi, 0xe
    00103c7d  rol     edx, 0xa
    00103c80  add     eax, edx
    00103c82  movzx   edx, r14b
    00103c86  add     eax, esi
    00103c88  add     ebp, eax
    00103c8a  mov     esi, ebp
    00103c8c  mov     eax, ebp
    00103c8e  shr     esi, 0x18
    00103c91  shr     eax, 0x10
    00103c94  shr     r13d, 0x10
    00103c98  shl     rdx, 0x8
    00103c9c  movzx   eax, al
    00103c9f  movzx   esi, sil
    00103ca3  shr     r10d, 0x10
    00103ca7  or      rdx, rcx
    00103caa  movzx   r13d, r13b
    00103cae  mov     ecx, ebp
    00103cb0  shl     rdx, 0x8
    00103cb4  movzx   r10d, r10b
    00103cb8  shr     r9d, 0x18
    00103cbc  shr     r8d, 0x10
    00103cc0  or      rdx, r13
    00103cc3  movzx   r9d, r9b
    00103cc7  shr     edi, 0x18
    00103cca  shl     rdx, 0x8
    00103cce  movzx   r8d, r8b
    00103cd2  movzx   edi, dil
    00103cd6  or      rdx, r12
    00103cd9  movzx   r12d, bpl
    00103cdd  movzx   ebp, ch
    00103ce0  mov     ecx, r11d
    00103ce3  shl     rdx, 0x8
    00103ce7  movzx   ecx, ch
    00103cea  or      rdx, r12
    00103ced  shl     rdx, 0x8
    00103cf1  or      rdx, rbp
    00103cf4  shl     rdx, 0x8
    00103cf8  or      rdx, rax
    00103cfb  movzx   eax, r11b
    00103cff  shl     rax, 0x8
    00103d03  shl     rdx, 0x8
    00103d07  or      rax, rcx
    00103d0a  or      rdx, rsi
    00103d0d  shl     rax, 0x8
    00103d11  mov     qword ptr [rsp + -0x18], rdx
    00103d16  or      rax, r10
    00103d19  shl     rax, 0x8
    00103d1d  or      rax, r9
    00103d20  movzx   r9d, bl
    00103d24  movzx   ebx, bh
    00103d27  shl     rax, 0x8
    00103d2b  or      rax, r9
    00103d2e  shl     rax, 0x8
    00103d32  or      rax, rbx
    00103d35  shl     rax, 0x8
    00103d39  or      rax, r8
    00103d3c  shl     rax, 0x8
    00103d40  or      rax, rdi
    00103d43  mov     qword ptr [rsp + -0x10], rax
    00103d48  movdqa  xmm0, xmmword ptr [rsp + -0x18]
    00103d4e  movups  xmmword ptr [r15], xmm0
    00103d52  pop     rbx
    00103d53  pop     rbp
    00103d54  pop     r12
    00103d56  pop     r13
    00103d58  pop     r14
    00103d5a  pop     r15
    00103d5c  ret     
