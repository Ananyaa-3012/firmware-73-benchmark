main:
    001010a0  endbr64 
    001010a4  push    rbx
    001010a5  sub     rsp, 0x150
    001010ac  movdqa  xmm1, xmmword ptr [0x00104090]
    001010b4  movdqa  xmm0, xmmword ptr [0x00104110]
    001010bc  mov     rax, qword ptr fs:[0x28]
    001010c5  mov     qword ptr [rsp + 0x148], rax
    001010cd  xor     eax, eax
    001010cf  mov     rbx, rsp
    001010d2  lea     rsi, [rsp + 0x110]
    001010da  movaps  xmmword ptr [rsp + 0x80], xmm1
    001010e2  movdqa  xmm1, xmmword ptr [0x001040a0]
    001010ea  mov     rdi, rbx
    001010ed  movaps  xmmword ptr [rsp + 0x110], xmm0
    001010f5  movaps  xmmword ptr [rsp + 0x90], xmm1
    001010fd  movdqa  xmm1, xmmword ptr [0x001040b0]
    00101105  movaps  xmmword ptr [rsp + 0x120], xmm0
    0010110d  movdqa  xmm0, xmmword ptr [0x00104120]
    00101115  movaps  xmmword ptr [rsp + 0xa0], xmm1
    0010111d  movdqa  xmm1, xmmword ptr [0x001040c0]
    00101125  movaps  xmmword ptr [rsp + 0x130], xmm0
    0010112d  movaps  xmmword ptr [rsp + 0xb0], xmm1
    00101135  movdqa  xmm1, xmmword ptr [0x001040d0]
    0010113d  movaps  xmmword ptr [rsp + 0xc0], xmm1
    00101145  movdqa  xmm1, xmmword ptr [0x001040e0]
    0010114d  movaps  xmmword ptr [rsp + 0xd0], xmm1
    00101155  movdqa  xmm1, xmmword ptr [0x001040f0]
    0010115d  movaps  xmmword ptr [rsp + 0xe0], xmm1
    00101165  movdqa  xmm1, xmmword ptr [0x00104100]
    0010116d  movaps  xmmword ptr [rsp + 0xf0], xmm1
    00101175  call    0x00101420
    0010117a  lea     rsi, [rsp + 0x80]
    00101182  mov     edx, 0x80
    00101187  mov     rdi, rbx
    0010118a  call    0x00101090
    0010118f  test    eax, eax
    00101191  jnz     0x0010122e
    00101197  lea     rdi, [0x104028]
    0010119e  call    0x00101070
    001011a3  lea     rdx, [rsp + 0x100]
    001011ab  lea     rsi, [rsp + 0x120]
    001011b3  mov     rdi, rbx
    001011b6  call    0x00102ec0
    001011bb  mov     rax, qword ptr [rsp + 0x100]
    001011c3  mov     rdx, qword ptr [rsp + 0x108]
    001011cb  xor     rax, qword ptr [rsp + 0x130]
    001011d3  xor     rdx, qword ptr [rsp + 0x138]
    001011db  or      rax, rdx
    001011de  jz      0x0010121e
    001011e0  lea     rdi, [0x104044]
    001011e7  call    0x00101070
    001011ec  lea     rdi, [0x10406e]
    001011f3  or      ebx, 0xffffffff
    001011f6  call    0x00101070
    001011fb  nop     dword ptr [rax + rax*0x1]
    00101200  mov     rax, qword ptr [rsp + 0x148]
    00101208  sub     rax, qword ptr fs:[0x28]
    00101211  jnz     0x0010123c
    00101213  add     rsp, 0x150
    0010121a  mov     eax, ebx
    0010121c  pop     rbx
    0010121d  ret     
    0010121e  lea     rdi, [0x10405b]
    00101225  xor     ebx, ebx
    00101227  call    0x00101070
    0010122c  jmp     0x00101200
    0010122e  lea     rdi, [0x104008]
    00101235  call    0x00101070
    0010123a  jmp     0x001011ec
    0010123c  call    0x00101080

sms4_init_sbox32:
    00101340  endbr64 
    00101344  lea     rsi, [0x106020]
    0010134b  lea     rdx, [0x146140]
    00101352  pxor    xmm6, xmm6
    00101356  mov     rdi, rsi
    00101359  lea     rcx, [0x106140]
    00101360  lea     r8, [rdx + 0x40000]
    00101367  pxor    xmm4, xmm4
    0010136b  nop     dword ptr [rax + rax*0x1]
    00101370  movzx   eax, byte ptr [rdi]
    00101373  shl     eax, 0x8
    00101376  movd    xmm5, eax
    0010137a  xor     eax, eax
    0010137c  punpcklwdxmm5, xmm5
    00101380  pshufd  xmm5, xmm5, 0x0
    00101385  nop     dword ptr [rax]
    00101388  movdqa  xmm0, xmmword ptr [rsi + rax*0x1]
    0010138d  movdqa  xmm1, xmm0
    00101391  punpckhbwxmm0, xmm6
    00101395  punpcklbwxmm1, xmm6
    00101399  por     xmm0, xmm5
    0010139d  por     xmm1, xmm5
    001013a1  movdqa  xmm2, xmm0
    001013a5  punpckhwdxmm0, xmm4
    001013a9  movdqa  xmm3, xmm1
    001013ad  punpcklwdxmm2, xmm4
    001013b1  punpckhwdxmm1, xmm4
    001013b5  movaps  xmmword ptr [rdx + rax*0x4 + 0x30], xmm0
    001013ba  punpcklwdxmm3, xmm4
    001013be  movaps  xmmword ptr [rdx + rax*0x4 + 0x10], xmm1
    001013c3  pslld   xmm0, 0x10
    001013c8  movaps  xmmword ptr [rdx + rax*0x4], xmm3
    001013cc  pslld   xmm1, 0x10
    001013d1  pslld   xmm3, 0x10
    001013d6  movaps  xmmword ptr [rdx + rax*0x4 + 0x20], xmm2
    001013db  pslld   xmm2, 0x10
    001013e0  movaps  xmmword ptr [rcx + rax*0x4], xmm3
    001013e4  movaps  xmmword ptr [rcx + rax*0x4 + 0x10], xmm1
    001013e9  movaps  xmmword ptr [rcx + rax*0x4 + 0x20], xmm2
    001013ee  movaps  xmmword ptr [rcx + rax*0x4 + 0x30], xmm0
    001013f3  add     rax, 0x10
    001013f7  cmp     rax, 0x100
    001013fd  jnz     0x00101388
    001013ff  add     rdx, 0x400
    00101406  add     rdi, 0x1
    0010140a  add     rcx, 0x400
    00101411  cmp     rdx, r8
    00101414  jnz     0x00101370
    0010141a  ret     

sms4_set_encrypt_key:
    00101420  endbr64 
    00101424  push    rbx
    00101425  mov     rdx, rdi
    00101428  mov     edi, dword ptr [rsi + 0x4]
    0010142b  lea     rax, [0x106020]
    00101432  mov     r9d, dword ptr [rsi + 0xc]
    00101436  mov     r8d, dword ptr [rsi + 0x8]
    0010143a  bswap   edi
    0010143c  xor     edi, 0x56aa3350
    00101442  mov     ecx, edi
    00101444  bswap   r9d
    00101447  xor     r9d, 0xb27022dc
    0010144e  bswap   r8d
    00101451  xor     ecx, r9d
    00101454  xor     r8d, 0x677d9197
    0010145b  xor     ecx, r8d
    0010145e  mov     ebx, ecx
    00101460  shr     ecx, 0x18
    00101463  xor     ebx, 0x70e15
    00101469  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010146d  movzx   r10d, bl
    00101471  movzx   r10d, byte ptr [rax + r10*0x1]
    00101476  shl     ecx, 0x18
    00101479  xor     ecx, r10d
    0010147c  mov     r10d, ebx
    0010147f  movzx   ebx, bh
    00101482  shr     r10d, 0x10
    00101486  movzx   r10d, r10b
    0010148a  movzx   r10d, byte ptr [rax + r10*0x1]
    0010148f  shl     r10d, 0x10
    00101493  xor     ecx, r10d
    00101496  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010149b  shl     r10d, 0x8
    0010149f  xor     r10d, ecx
    001014a2  movzx   ecx, byte ptr [rsi + 0x3]
    001014a6  mov     r11d, r10d
    001014a9  ror     r11d, 0x9
    001014ad  xor     ecx, r11d
    001014b0  movzx   r11d, byte ptr [rsi]
    001014b4  shl     r11d, 0x18
    001014b8  xor     ecx, r11d
    001014bb  movzx   r11d, byte ptr [rsi + 0x1]
    001014c0  movzx   esi, byte ptr [rsi + 0x2]
    001014c4  shl     r11d, 0x10
    001014c8  shl     esi, 0x8
    001014cb  xor     ecx, r11d
    001014ce  xor     ecx, esi
    001014d0  xor     ecx, r10d
    001014d3  rol     r10d, 0xd
    001014d7  xor     ecx, r10d
    001014da  mov     r10d, r8d
    001014dd  xor     ecx, 0xa3b1bac6
    001014e3  xor     r10d, r9d
    001014e6  xor     r10d, ecx
    001014e9  mov     dword ptr [rdx], ecx
    001014eb  mov     ebx, r10d
    001014ee  xor     ebx, 0x1c232a31
    001014f4  mov     esi, ebx
    001014f6  movzx   r10d, bl
    001014fa  shr     esi, 0x18
    001014fd  movzx   r10d, byte ptr [rax + r10*0x1]
    00101502  movzx   esi, byte ptr [rax + rsi*0x1]
    00101506  shl     esi, 0x18
    00101509  xor     esi, r10d
    0010150c  mov     r10d, ebx
    0010150f  movzx   ebx, bh
    00101512  shr     r10d, 0x10
    00101516  movzx   r10d, r10b
    0010151a  movzx   r10d, byte ptr [rax + r10*0x1]
    0010151f  shl     r10d, 0x10
    00101523  xor     esi, r10d
    00101526  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010152b  shl     r10d, 0x8
    0010152f  xor     esi, r10d
    00101532  mov     r11d, esi
    00101535  xor     edi, esi
    00101537  mov     r10d, esi
    0010153a  rol     r11d, 0xd
    0010153e  ror     r10d, 0x9
    00101542  mov     esi, r11d
    00101545  xor     esi, edi
    00101547  mov     edi, r9d
    0010154a  xor     r10d, esi
    0010154d  xor     edi, r10d
    00101550  mov     dword ptr [rdx + 0x4], r10d
    00101554  xor     edi, ecx
    00101556  mov     ebx, edi
    00101558  xor     ebx, 0x383f464d
    0010155e  mov     esi, ebx
    00101560  movzx   edi, bl
    00101563  shr     esi, 0x18
    00101566  movzx   edi, byte ptr [rax + rdi*0x1]
    0010156a  movzx   esi, byte ptr [rax + rsi*0x1]
    0010156e  shl     esi, 0x18
    00101571  xor     esi, edi
    00101573  mov     edi, ebx
    00101575  shr     edi, 0x10
    00101578  movzx   edi, dil
    0010157c  movzx   edi, byte ptr [rax + rdi*0x1]
    00101580  shl     edi, 0x10
    00101583  xor     esi, edi
    00101585  movzx   edi, bh
    00101588  movzx   edi, byte ptr [rax + rdi*0x1]
    0010158c  shl     edi, 0x8
    0010158f  xor     esi, edi
    00101591  mov     r11d, esi
    00101594  xor     r8d, esi
    00101597  mov     edi, esi
    00101599  rol     r11d, 0xd
    0010159d  ror     edi, 0x9
    001015a0  mov     esi, r11d
    001015a3  xor     esi, r8d
    001015a6  mov     r8d, ecx
    001015a9  xor     edi, esi
    001015ab  xor     r8d, edi
    001015ae  mov     dword ptr [rdx + 0x8], edi
    001015b1  xor     r8d, r10d
    001015b4  mov     ebx, r8d
    001015b7  xor     ebx, 0x545b6269
    001015bd  mov     esi, ebx
    001015bf  movzx   r8d, bl
    001015c3  shr     esi, 0x18
    001015c6  movzx   r8d, byte ptr [rax + r8*0x1]
    001015cb  movzx   esi, byte ptr [rax + rsi*0x1]
    001015cf  shl     esi, 0x18
    001015d2  xor     esi, r8d
    001015d5  mov     r8d, ebx
    001015d8  movzx   ebx, bh
    001015db  shr     r8d, 0x10
    001015df  movzx   r8d, r8b
    001015e3  movzx   r8d, byte ptr [rax + r8*0x1]
    001015e8  shl     r8d, 0x10
    001015ec  xor     esi, r8d
    001015ef  movzx   r8d, byte ptr [rax + rbx*0x1]
    001015f4  shl     r8d, 0x8
    001015f8  xor     esi, r8d
    001015fb  mov     r11d, esi
    001015fe  xor     r9d, esi
    00101601  mov     r8d, esi
    00101604  rol     r11d, 0xd
    00101608  ror     r8d, 0x9
    0010160c  mov     esi, r11d
    0010160f  xor     esi, r9d
    00101612  mov     r9d, r10d
    00101615  xor     r8d, esi
    00101618  xor     r9d, r8d
    0010161b  mov     dword ptr [rdx + 0xc], r8d
    0010161f  xor     r9d, edi
    00101622  mov     ebx, r9d
    00101625  xor     ebx, 0x70777e85
    0010162b  mov     esi, ebx
    0010162d  movzx   r9d, bl
    00101631  shr     esi, 0x18
    00101634  movzx   r9d, byte ptr [rax + r9*0x1]
    00101639  movzx   esi, byte ptr [rax + rsi*0x1]
    0010163d  shl     esi, 0x18
    00101640  xor     esi, r9d
    00101643  mov     r9d, ebx
    00101646  movzx   ebx, bh
    00101649  shr     r9d, 0x10
    0010164d  movzx   r9d, r9b
    00101651  movzx   r9d, byte ptr [rax + r9*0x1]
    00101656  shl     r9d, 0x10
    0010165a  xor     esi, r9d
    0010165d  movzx   r9d, byte ptr [rax + rbx*0x1]
    00101662  shl     r9d, 0x8
    00101666  xor     esi, r9d
    00101669  mov     r9d, esi
    0010166c  mov     r11d, esi
    0010166f  xor     ecx, esi
    00101671  rol     r9d, 0xd
    00101675  ror     r11d, 0x9
    00101679  mov     esi, r9d
    0010167c  mov     r9d, edi
    0010167f  xor     esi, ecx
    00101681  mov     ecx, r11d
    00101684  xor     ecx, esi
    00101686  xor     r9d, ecx
    00101689  mov     dword ptr [rdx + 0x10], ecx
    0010168c  xor     r9d, r8d
    0010168f  mov     ebx, r9d
    00101692  xor     ebx, 0x8c939aa1
    00101698  mov     esi, ebx
    0010169a  movzx   r9d, bl
    0010169e  shr     esi, 0x18
    001016a1  movzx   r9d, byte ptr [rax + r9*0x1]
    001016a6  movzx   esi, byte ptr [rax + rsi*0x1]
    001016aa  shl     esi, 0x18
    001016ad  xor     esi, r9d
    001016b0  mov     r9d, ebx
    001016b3  movzx   ebx, bh
    001016b6  shr     r9d, 0x10
    001016ba  movzx   r9d, r9b
    001016be  movzx   r9d, byte ptr [rax + r9*0x1]
    001016c3  shl     r9d, 0x10
    001016c7  xor     esi, r9d
    001016ca  movzx   r9d, byte ptr [rax + rbx*0x1]
    001016cf  shl     r9d, 0x8
    001016d3  xor     esi, r9d
    001016d6  mov     r11d, esi
    001016d9  xor     r10d, esi
    001016dc  mov     r9d, esi
    001016df  rol     r11d, 0xd
    001016e3  ror     r9d, 0x9
    001016e7  mov     esi, r11d
    001016ea  xor     esi, r10d
    001016ed  mov     r10d, r8d
    001016f0  xor     r9d, esi
    001016f3  xor     r10d, r9d
    001016f6  mov     dword ptr [rdx + 0x14], r9d
    001016fa  xor     r10d, ecx
    001016fd  mov     ebx, r10d
    00101700  xor     ebx, 0xa8afb6bd
    00101706  mov     esi, ebx
    00101708  movzx   r10d, bl
    0010170c  shr     esi, 0x18
    0010170f  movzx   r10d, byte ptr [rax + r10*0x1]
    00101714  movzx   esi, byte ptr [rax + rsi*0x1]
    00101718  shl     esi, 0x18
    0010171b  xor     esi, r10d
    0010171e  mov     r10d, ebx
    00101721  movzx   ebx, bh
    00101724  shr     r10d, 0x10
    00101728  movzx   r10d, r10b
    0010172c  movzx   r10d, byte ptr [rax + r10*0x1]
    00101731  shl     r10d, 0x10
    00101735  xor     esi, r10d
    00101738  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010173d  shl     r10d, 0x8
    00101741  xor     esi, r10d
    00101744  mov     r11d, esi
    00101747  xor     edi, esi
    00101749  mov     r10d, esi
    0010174c  rol     r11d, 0xd
    00101750  ror     r10d, 0x9
    00101754  mov     esi, r11d
    00101757  xor     esi, edi
    00101759  xor     r10d, esi
    0010175c  mov     esi, ecx
    0010175e  xor     esi, r10d
    00101761  mov     dword ptr [rdx + 0x18], r10d
    00101765  xor     esi, r9d
    00101768  mov     ebx, esi
    0010176a  xor     ebx, 0xc4cbd2d9
    00101770  mov     esi, ebx
    00101772  shr     esi, 0x18
    00101775  movzx   edi, byte ptr [rax + rsi*0x1]
    00101779  movzx   esi, bl
    0010177c  movzx   esi, byte ptr [rax + rsi*0x1]
    00101780  shl     edi, 0x18
    00101783  xor     edi, esi
    00101785  mov     esi, ebx
    00101787  shr     esi, 0x10
    0010178a  movzx   esi, sil
    0010178e  movzx   esi, byte ptr [rax + rsi*0x1]
    00101792  shl     esi, 0x10
    00101795  xor     edi, esi
    00101797  movzx   esi, bh
    0010179a  movzx   esi, byte ptr [rax + rsi*0x1]
    0010179e  shl     esi, 0x8
    001017a1  xor     edi, esi
    001017a3  mov     r11d, edi
    001017a6  xor     r8d, edi
    001017a9  mov     esi, edi
    001017ab  rol     r11d, 0xd
    001017af  ror     esi, 0x9
    001017b2  mov     edi, r11d
    001017b5  xor     edi, r8d
    001017b8  xor     esi, edi
    001017ba  mov     edi, r9d
    001017bd  xor     edi, esi
    001017bf  mov     dword ptr [rdx + 0x1c], esi
    001017c2  xor     edi, r10d
    001017c5  mov     ebx, edi
    001017c7  xor     ebx, 0xe0e7eef5
    001017cd  mov     edi, ebx
    001017cf  shr     edi, 0x18
    001017d2  movzx   r8d, byte ptr [rax + rdi*0x1]
    001017d7  movzx   edi, bl
    001017da  movzx   edi, byte ptr [rax + rdi*0x1]
    001017de  shl     r8d, 0x18
    001017e2  xor     r8d, edi
    001017e5  mov     edi, ebx
    001017e7  shr     edi, 0x10
    001017ea  movzx   edi, dil
    001017ee  movzx   edi, byte ptr [rax + rdi*0x1]
    001017f2  shl     edi, 0x10
    001017f5  xor     r8d, edi
    001017f8  movzx   edi, bh
    001017fb  movzx   edi, byte ptr [rax + rdi*0x1]
    001017ff  shl     edi, 0x8
    00101802  xor     r8d, edi
    00101805  mov     r11d, r8d
    00101808  xor     ecx, r8d
    0010180b  mov     edi, r8d
    0010180e  mov     r8d, r10d
    00101811  rol     r11d, 0xd
    00101815  ror     edi, 0x9
    00101818  xor     ecx, r11d
    0010181b  xor     edi, ecx
    0010181d  xor     r8d, edi
    00101820  mov     dword ptr [rdx + 0x20], edi
    00101823  xor     r8d, esi
    00101826  mov     ebx, r8d
    00101829  xor     ebx, 0xfc030a11
    0010182f  mov     ecx, ebx
    00101831  movzx   r8d, bl
    00101835  shr     ecx, 0x18
    00101838  movzx   r8d, byte ptr [rax + r8*0x1]
    0010183d  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101841  shl     ecx, 0x18
    00101844  xor     ecx, r8d
    00101847  mov     r8d, ebx
    0010184a  movzx   ebx, bh
    0010184d  shr     r8d, 0x10
    00101851  movzx   r8d, r8b
    00101855  movzx   r8d, byte ptr [rax + r8*0x1]
    0010185a  shl     r8d, 0x10
    0010185e  xor     ecx, r8d
    00101861  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101866  shl     r8d, 0x8
    0010186a  xor     ecx, r8d
    0010186d  mov     r11d, ecx
    00101870  xor     r9d, ecx
    00101873  mov     r8d, ecx
    00101876  rol     r11d, 0xd
    0010187a  ror     r8d, 0x9
    0010187e  mov     ecx, r11d
    00101881  xor     ecx, r9d
    00101884  mov     r9d, esi
    00101887  xor     r8d, ecx
    0010188a  xor     r9d, r8d
    0010188d  mov     dword ptr [rdx + 0x24], r8d
    00101891  xor     r9d, edi
    00101894  mov     ebx, r9d
    00101897  xor     ebx, 0x181f262d
    0010189d  mov     ecx, ebx
    0010189f  movzx   r9d, bl
    001018a3  shr     ecx, 0x18
    001018a6  movzx   r9d, byte ptr [rax + r9*0x1]
    001018ab  movzx   ecx, byte ptr [rax + rcx*0x1]
    001018af  shl     ecx, 0x18
    001018b2  xor     ecx, r9d
    001018b5  mov     r9d, ebx
    001018b8  movzx   ebx, bh
    001018bb  shr     r9d, 0x10
    001018bf  movzx   r9d, r9b
    001018c3  movzx   r9d, byte ptr [rax + r9*0x1]
    001018c8  shl     r9d, 0x10
    001018cc  xor     ecx, r9d
    001018cf  movzx   r9d, byte ptr [rax + rbx*0x1]
    001018d4  shl     r9d, 0x8
    001018d8  xor     ecx, r9d
    001018db  mov     r11d, ecx
    001018de  xor     r10d, ecx
    001018e1  mov     r9d, ecx
    001018e4  rol     r11d, 0xd
    001018e8  ror     r9d, 0x9
    001018ec  mov     ecx, r11d
    001018ef  xor     ecx, r10d
    001018f2  mov     r10d, edi
    001018f5  xor     r9d, ecx
    001018f8  xor     r10d, r9d
    001018fb  mov     dword ptr [rdx + 0x28], r9d
    001018ff  xor     r10d, r8d
    00101902  mov     ebx, r10d
    00101905  xor     ebx, 0x343b4249
    0010190b  mov     ecx, ebx
    0010190d  movzx   r10d, bl
    00101911  shr     ecx, 0x18
    00101914  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101918  movzx   r10d, byte ptr [rax + r10*0x1]
    0010191d  shl     ecx, 0x18
    00101920  xor     ecx, r10d
    00101923  mov     r10d, ebx
    00101926  movzx   ebx, bh
    00101929  shr     r10d, 0x10
    0010192d  movzx   r10d, r10b
    00101931  movzx   r10d, byte ptr [rax + r10*0x1]
    00101936  shl     r10d, 0x10
    0010193a  xor     ecx, r10d
    0010193d  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101942  shl     r10d, 0x8
    00101946  xor     ecx, r10d
    00101949  mov     r11d, ecx
    0010194c  xor     esi, ecx
    0010194e  mov     r10d, ecx
    00101951  rol     r11d, 0xd
    00101955  ror     r10d, 0x9
    00101959  mov     ecx, r11d
    0010195c  xor     ecx, esi
    0010195e  mov     esi, r8d
    00101961  xor     r10d, ecx
    00101964  xor     esi, r10d
    00101967  mov     dword ptr [rdx + 0x2c], r10d
    0010196b  xor     esi, r9d
    0010196e  mov     ebx, esi
    00101970  xor     ebx, 0x50575e65
    00101976  mov     ecx, ebx
    00101978  movzx   esi, bl
    0010197b  shr     ecx, 0x18
    0010197e  movzx   esi, byte ptr [rax + rsi*0x1]
    00101982  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101986  shl     ecx, 0x18
    00101989  xor     ecx, esi
    0010198b  mov     esi, ebx
    0010198d  shr     esi, 0x10
    00101990  movzx   esi, sil
    00101994  movzx   esi, byte ptr [rax + rsi*0x1]
    00101998  shl     esi, 0x10
    0010199b  xor     ecx, esi
    0010199d  movzx   esi, bh
    001019a0  movzx   esi, byte ptr [rax + rsi*0x1]
    001019a4  shl     esi, 0x8
    001019a7  xor     ecx, esi
    001019a9  mov     r11d, ecx
    001019ac  xor     edi, ecx
    001019ae  mov     esi, ecx
    001019b0  rol     r11d, 0xd
    001019b4  ror     esi, 0x9
    001019b7  mov     ecx, r11d
    001019ba  xor     ecx, edi
    001019bc  mov     edi, r9d
    001019bf  xor     esi, ecx
    001019c1  xor     edi, esi
    001019c3  mov     dword ptr [rdx + 0x30], esi
    001019c6  xor     edi, r10d
    001019c9  mov     ebx, edi
    001019cb  xor     ebx, 0x6c737a81
    001019d1  mov     ecx, ebx
    001019d3  movzx   edi, bl
    001019d6  shr     ecx, 0x18
    001019d9  movzx   edi, byte ptr [rax + rdi*0x1]
    001019dd  movzx   ecx, byte ptr [rax + rcx*0x1]
    001019e1  shl     ecx, 0x18
    001019e4  xor     ecx, edi
    001019e6  mov     edi, ebx
    001019e8  shr     edi, 0x10
    001019eb  movzx   edi, dil
    001019ef  movzx   edi, byte ptr [rax + rdi*0x1]
    001019f3  shl     edi, 0x10
    001019f6  xor     ecx, edi
    001019f8  movzx   edi, bh
    001019fb  movzx   edi, byte ptr [rax + rdi*0x1]
    001019ff  shl     edi, 0x8
    00101a02  xor     ecx, edi
    00101a04  mov     r11d, ecx
    00101a07  xor     r8d, ecx
    00101a0a  mov     edi, ecx
    00101a0c  rol     r11d, 0xd
    00101a10  ror     edi, 0x9
    00101a13  mov     ecx, r11d
    00101a16  xor     ecx, r8d
    00101a19  mov     r8d, r10d
    00101a1c  xor     edi, ecx
    00101a1e  xor     r8d, edi
    00101a21  mov     dword ptr [rdx + 0x34], edi
    00101a24  xor     r8d, esi
    00101a27  mov     ebx, r8d
    00101a2a  xor     ebx, 0x888f969d
    00101a30  mov     ecx, ebx
    00101a32  movzx   r8d, bl
    00101a36  shr     ecx, 0x18
    00101a39  movzx   r8d, byte ptr [rax + r8*0x1]
    00101a3e  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101a42  shl     ecx, 0x18
    00101a45  xor     ecx, r8d
    00101a48  mov     r8d, ebx
    00101a4b  movzx   ebx, bh
    00101a4e  shr     r8d, 0x10
    00101a52  movzx   r8d, r8b
    00101a56  movzx   r8d, byte ptr [rax + r8*0x1]
    00101a5b  shl     r8d, 0x10
    00101a5f  xor     ecx, r8d
    00101a62  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101a67  shl     r8d, 0x8
    00101a6b  xor     ecx, r8d
    00101a6e  mov     r11d, ecx
    00101a71  xor     r9d, ecx
    00101a74  mov     r8d, ecx
    00101a77  rol     r11d, 0xd
    00101a7b  ror     r8d, 0x9
    00101a7f  mov     ecx, r11d
    00101a82  xor     ecx, r9d
    00101a85  mov     r9d, esi
    00101a88  xor     r8d, ecx
    00101a8b  xor     r9d, r8d
    00101a8e  mov     dword ptr [rdx + 0x38], r8d
    00101a92  xor     r9d, edi
    00101a95  mov     ebx, r9d
    00101a98  xor     ebx, 0xa4abb2b9
    00101a9e  mov     ecx, ebx
    00101aa0  movzx   r9d, bl
    00101aa4  shr     ecx, 0x18
    00101aa7  movzx   r9d, byte ptr [rax + r9*0x1]
    00101aac  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101ab0  shl     ecx, 0x18
    00101ab3  xor     ecx, r9d
    00101ab6  mov     r9d, ebx
    00101ab9  movzx   ebx, bh
    00101abc  shr     r9d, 0x10
    00101ac0  movzx   r9d, r9b
    00101ac4  movzx   r9d, byte ptr [rax + r9*0x1]
    00101ac9  shl     r9d, 0x10
    00101acd  xor     ecx, r9d
    00101ad0  movzx   r9d, byte ptr [rax + rbx*0x1]
    00101ad5  shl     r9d, 0x8
    00101ad9  xor     ecx, r9d
    00101adc  mov     r11d, ecx
    00101adf  xor     r10d, ecx
    00101ae2  mov     r9d, ecx
    00101ae5  rol     r11d, 0xd
    00101ae9  ror     r9d, 0x9
    00101aed  mov     ecx, r11d
    00101af0  xor     ecx, r10d
    00101af3  mov     r10d, edi
    00101af6  xor     r9d, ecx
    00101af9  xor     r10d, r9d
    00101afc  mov     dword ptr [rdx + 0x3c], r9d
    00101b00  xor     r10d, r8d
    00101b03  mov     ebx, r10d
    00101b06  xor     ebx, 0xc0c7ced5
    00101b0c  mov     ecx, ebx
    00101b0e  movzx   r10d, bl
    00101b12  shr     ecx, 0x18
    00101b15  movzx   r10d, byte ptr [rax + r10*0x1]
    00101b1a  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101b1e  shl     ecx, 0x18
    00101b21  xor     ecx, r10d
    00101b24  mov     r10d, ebx
    00101b27  movzx   ebx, bh
    00101b2a  shr     r10d, 0x10
    00101b2e  movzx   r10d, r10b
    00101b32  movzx   r10d, byte ptr [rax + r10*0x1]
    00101b37  shl     r10d, 0x10
    00101b3b  xor     ecx, r10d
    00101b3e  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101b43  shl     r10d, 0x8
    00101b47  xor     ecx, r10d
    00101b4a  mov     r11d, ecx
    00101b4d  xor     esi, ecx
    00101b4f  mov     r10d, ecx
    00101b52  rol     r11d, 0xd
    00101b56  ror     r10d, 0x9
    00101b5a  mov     ecx, r11d
    00101b5d  xor     ecx, esi
    00101b5f  mov     esi, r8d
    00101b62  xor     r10d, ecx
    00101b65  xor     esi, r10d
    00101b68  mov     dword ptr [rdx + 0x40], r10d
    00101b6c  xor     esi, r9d
    00101b6f  mov     ebx, esi
    00101b71  xor     ebx, 0xdce3eaf1
    00101b77  mov     ecx, ebx
    00101b79  movzx   esi, bl
    00101b7c  shr     ecx, 0x18
    00101b7f  movzx   esi, byte ptr [rax + rsi*0x1]
    00101b83  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101b87  shl     ecx, 0x18
    00101b8a  xor     ecx, esi
    00101b8c  mov     esi, ebx
    00101b8e  shr     esi, 0x10
    00101b91  movzx   esi, sil
    00101b95  movzx   esi, byte ptr [rax + rsi*0x1]
    00101b99  shl     esi, 0x10
    00101b9c  xor     ecx, esi
    00101b9e  movzx   esi, bh
    00101ba1  movzx   esi, byte ptr [rax + rsi*0x1]
    00101ba5  shl     esi, 0x8
    00101ba8  xor     ecx, esi
    00101baa  mov     r11d, ecx
    00101bad  xor     edi, ecx
    00101baf  mov     esi, ecx
    00101bb1  rol     r11d, 0xd
    00101bb5  ror     esi, 0x9
    00101bb8  mov     ecx, r11d
    00101bbb  xor     ecx, edi
    00101bbd  mov     edi, r9d
    00101bc0  xor     esi, ecx
    00101bc2  xor     edi, esi
    00101bc4  mov     dword ptr [rdx + 0x44], esi
    00101bc7  xor     edi, r10d
    00101bca  xor     edi, 0xf8ff060d
    00101bd0  mov     ecx, edi
    00101bd2  mov     ebx, edi
    00101bd4  movzx   edi, dil
    00101bd8  shr     ecx, 0x18
    00101bdb  movzx   edi, byte ptr [rax + rdi*0x1]
    00101bdf  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101be3  shl     ecx, 0x18
    00101be6  xor     ecx, edi
    00101be8  mov     edi, ebx
    00101bea  shr     edi, 0x10
    00101bed  movzx   edi, dil
    00101bf1  movzx   edi, byte ptr [rax + rdi*0x1]
    00101bf5  shl     edi, 0x10
    00101bf8  xor     ecx, edi
    00101bfa  movzx   edi, bh
    00101bfd  movzx   edi, byte ptr [rax + rdi*0x1]
    00101c01  shl     edi, 0x8
    00101c04  xor     ecx, edi
    00101c06  mov     r11d, ecx
    00101c09  xor     r8d, ecx
    00101c0c  mov     edi, ecx
    00101c0e  rol     r11d, 0xd
    00101c12  ror     edi, 0x9
    00101c15  mov     ecx, r11d
    00101c18  xor     ecx, r8d
    00101c1b  mov     r8d, r10d
    00101c1e  xor     edi, ecx
    00101c20  xor     r8d, edi
    00101c23  mov     dword ptr [rdx + 0x48], edi
    00101c26  xor     r8d, esi
    00101c29  mov     ebx, r8d
    00101c2c  xor     ebx, 0x141b2229
    00101c32  mov     ecx, ebx
    00101c34  movzx   r8d, bl
    00101c38  shr     ecx, 0x18
    00101c3b  movzx   r8d, byte ptr [rax + r8*0x1]
    00101c40  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101c44  shl     ecx, 0x18
    00101c47  xor     ecx, r8d
    00101c4a  mov     r8d, ebx
    00101c4d  movzx   ebx, bh
    00101c50  shr     r8d, 0x10
    00101c54  movzx   r8d, r8b
    00101c58  movzx   r8d, byte ptr [rax + r8*0x1]
    00101c5d  shl     r8d, 0x10
    00101c61  xor     ecx, r8d
    00101c64  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101c69  shl     r8d, 0x8
    00101c6d  xor     ecx, r8d
    00101c70  mov     r11d, ecx
    00101c73  xor     r9d, ecx
    00101c76  mov     r8d, ecx
    00101c79  rol     r11d, 0xd
    00101c7d  ror     r8d, 0x9
    00101c81  mov     ecx, r11d
    00101c84  xor     ecx, r9d
    00101c87  mov     r9d, esi
    00101c8a  xor     r8d, ecx
    00101c8d  xor     r9d, r8d
    00101c90  mov     dword ptr [rdx + 0x4c], r8d
    00101c94  xor     r9d, edi
    00101c97  mov     ebx, r9d
    00101c9a  xor     ebx, 0x30373e45
    00101ca0  mov     ecx, ebx
    00101ca2  movzx   r9d, bl
    00101ca6  shr     ecx, 0x18
    00101ca9  movzx   r9d, byte ptr [rax + r9*0x1]
    00101cae  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101cb2  shl     ecx, 0x18
    00101cb5  xor     ecx, r9d
    00101cb8  mov     r9d, ebx
    00101cbb  movzx   ebx, bh
    00101cbe  shr     r9d, 0x10
    00101cc2  movzx   r9d, r9b
    00101cc6  movzx   r9d, byte ptr [rax + r9*0x1]
    00101ccb  shl     r9d, 0x10
    00101ccf  xor     ecx, r9d
    00101cd2  movzx   r9d, byte ptr [rax + rbx*0x1]
    00101cd7  shl     r9d, 0x8
    00101cdb  xor     ecx, r9d
    00101cde  mov     r11d, ecx
    00101ce1  xor     r10d, ecx
    00101ce4  mov     r9d, ecx
    00101ce7  rol     r11d, 0xd
    00101ceb  ror     r9d, 0x9
    00101cef  mov     ecx, r11d
    00101cf2  xor     ecx, r10d
    00101cf5  mov     r10d, edi
    00101cf8  xor     r9d, ecx
    00101cfb  xor     r10d, r9d
    00101cfe  mov     dword ptr [rdx + 0x50], r9d
    00101d02  xor     r10d, r8d
    00101d05  mov     ebx, r10d
    00101d08  xor     ebx, 0x4c535a61
    00101d0e  mov     ecx, ebx
    00101d10  movzx   r10d, bl
    00101d14  shr     ecx, 0x18
    00101d17  movzx   r10d, byte ptr [rax + r10*0x1]
    00101d1c  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101d20  shl     ecx, 0x18
    00101d23  xor     ecx, r10d
    00101d26  mov     r10d, ebx
    00101d29  movzx   ebx, bh
    00101d2c  shr     r10d, 0x10
    00101d30  movzx   r10d, r10b
    00101d34  movzx   r10d, byte ptr [rax + r10*0x1]
    00101d39  shl     r10d, 0x10
    00101d3d  xor     ecx, r10d
    00101d40  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101d45  shl     r10d, 0x8
    00101d49  xor     ecx, r10d
    00101d4c  mov     r11d, ecx
    00101d4f  xor     esi, ecx
    00101d51  mov     r10d, ecx
    00101d54  rol     r11d, 0xd
    00101d58  ror     r10d, 0x9
    00101d5c  mov     ecx, r11d
    00101d5f  xor     ecx, esi
    00101d61  xor     r10d, ecx
    00101d64  mov     ecx, r8d
    00101d67  xor     ecx, r10d
    00101d6a  mov     dword ptr [rdx + 0x54], r10d
    00101d6e  xor     ecx, r9d
    00101d71  xor     ecx, 0x686f767d
    00101d77  mov     esi, ecx
    00101d79  movzx   r11d, cl
    00101d7d  shr     esi, 0x18
    00101d80  movzx   r11d, byte ptr [rax + r11*0x1]
    00101d85  movzx   esi, byte ptr [rax + rsi*0x1]
    00101d89  shl     esi, 0x18
    00101d8c  xor     esi, r11d
    00101d8f  mov     r11d, ecx
    00101d92  movzx   ecx, ch
    00101d95  shr     r11d, 0x10
    00101d99  movzx   ecx, byte ptr [rax + rcx*0x1]
    00101d9d  movzx   r11d, r11b
    00101da1  movzx   r11d, byte ptr [rax + r11*0x1]
    00101da6  shl     ecx, 0x8
    00101da9  shl     r11d, 0x10
    00101dad  xor     esi, r11d
    00101db0  xor     esi, ecx
    00101db2  mov     r11d, esi
    00101db5  xor     edi, esi
    00101db7  mov     ecx, esi
    00101db9  rol     r11d, 0xd
    00101dbd  ror     ecx, 0x9
    00101dc0  mov     esi, r11d
    00101dc3  xor     esi, edi
    00101dc5  mov     edi, r9d
    00101dc8  xor     ecx, esi
    00101dca  xor     edi, ecx
    00101dcc  mov     dword ptr [rdx + 0x58], ecx
    00101dcf  xor     edi, r10d
    00101dd2  xor     edi, 0x848b9299
    00101dd8  mov     esi, edi
    00101dda  mov     ebx, edi
    00101ddc  movzx   edi, dil
    00101de0  shr     esi, 0x18
    00101de3  movzx   edi, byte ptr [rax + rdi*0x1]
    00101de7  movzx   esi, byte ptr [rax + rsi*0x1]
    00101deb  shl     esi, 0x18
    00101dee  xor     esi, edi
    00101df0  mov     edi, ebx
    00101df2  shr     edi, 0x10
    00101df5  movzx   edi, dil
    00101df9  movzx   edi, byte ptr [rax + rdi*0x1]
    00101dfd  shl     edi, 0x10
    00101e00  xor     esi, edi
    00101e02  movzx   edi, bh
    00101e05  movzx   edi, byte ptr [rax + rdi*0x1]
    00101e09  shl     edi, 0x8
    00101e0c  xor     esi, edi
    00101e0e  mov     r11d, esi
    00101e11  xor     r8d, esi
    00101e14  mov     edi, esi
    00101e16  rol     r11d, 0xd
    00101e1a  ror     edi, 0x9
    00101e1d  mov     esi, r11d
    00101e20  xor     esi, r8d
    00101e23  xor     edi, esi
    00101e25  mov     esi, r10d
    00101e28  xor     esi, edi
    00101e2a  mov     dword ptr [rdx + 0x5c], edi
    00101e2d  xor     esi, ecx
    00101e2f  mov     ebx, esi
    00101e31  xor     ebx, 0xa0a7aeb5
    00101e37  mov     esi, ebx
    00101e39  shr     esi, 0x18
    00101e3c  movzx   r8d, byte ptr [rax + rsi*0x1]
    00101e41  movzx   esi, bl
    00101e44  movzx   esi, byte ptr [rax + rsi*0x1]
    00101e48  shl     r8d, 0x18
    00101e4c  xor     r8d, esi
    00101e4f  mov     esi, ebx
    00101e51  shr     esi, 0x10
    00101e54  movzx   esi, sil
    00101e58  movzx   esi, byte ptr [rax + rsi*0x1]
    00101e5c  shl     esi, 0x10
    00101e5f  xor     r8d, esi
    00101e62  movzx   esi, bh
    00101e65  movzx   esi, byte ptr [rax + rsi*0x1]
    00101e69  shl     esi, 0x8
    00101e6c  xor     r8d, esi
    00101e6f  mov     r11d, r8d
    00101e72  xor     r9d, r8d
    00101e75  mov     esi, r8d
    00101e78  mov     r8d, ecx
    00101e7b  rol     r11d, 0xd
    00101e7f  ror     esi, 0x9
    00101e82  xor     r11d, r9d
    00101e85  xor     esi, r11d
    00101e88  xor     r8d, esi
    00101e8b  mov     dword ptr [rdx + 0x60], esi
    00101e8e  xor     r8d, edi
    00101e91  mov     ebx, r8d
    00101e94  xor     ebx, 0xbcc3cad1
    00101e9a  mov     r8d, ebx
    00101e9d  shr     r8d, 0x18
    00101ea1  movzx   r9d, byte ptr [rax + r8*0x1]
    00101ea6  movzx   r8d, bl
    00101eaa  movzx   r8d, byte ptr [rax + r8*0x1]
    00101eaf  shl     r9d, 0x18
    00101eb3  xor     r9d, r8d
    00101eb6  mov     r8d, ebx
    00101eb9  movzx   ebx, bh
    00101ebc  shr     r8d, 0x10
    00101ec0  movzx   r8d, r8b
    00101ec4  movzx   r8d, byte ptr [rax + r8*0x1]
    00101ec9  shl     r8d, 0x10
    00101ecd  xor     r9d, r8d
    00101ed0  movzx   r8d, byte ptr [rax + rbx*0x1]
    00101ed5  shl     r8d, 0x8
    00101ed9  xor     r9d, r8d
    00101edc  mov     r11d, r9d
    00101edf  xor     r10d, r9d
    00101ee2  mov     r8d, r9d
    00101ee5  rol     r11d, 0xd
    00101ee9  ror     r8d, 0x9
    00101eed  xor     r11d, r10d
    00101ef0  mov     r10d, edi
    00101ef3  xor     r8d, r11d
    00101ef6  xor     r10d, r8d
    00101ef9  mov     dword ptr [rdx + 0x64], r8d
    00101efd  xor     r10d, esi
    00101f00  mov     ebx, r10d
    00101f03  xor     ebx, 0xd8dfe6ed
    00101f09  mov     r9d, ebx
    00101f0c  movzx   r10d, bl
    00101f10  shr     r9d, 0x18
    00101f14  movzx   r10d, byte ptr [rax + r10*0x1]
    00101f19  movzx   r9d, byte ptr [rax + r9*0x1]
    00101f1e  shl     r9d, 0x18
    00101f22  xor     r9d, r10d
    00101f25  mov     r10d, ebx
    00101f28  movzx   ebx, bh
    00101f2b  shr     r10d, 0x10
    00101f2f  movzx   r10d, r10b
    00101f33  movzx   r10d, byte ptr [rax + r10*0x1]
    00101f38  shl     r10d, 0x10
    00101f3c  xor     r9d, r10d
    00101f3f  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101f44  shl     r10d, 0x8
    00101f48  xor     r9d, r10d
    00101f4b  xor     ecx, r9d
    00101f4e  mov     r10d, r9d
    00101f51  rol     r9d, 0xd
    00101f55  ror     r10d, 0x9
    00101f59  xor     ecx, r9d
    00101f5c  xor     ecx, r10d
    00101f5f  mov     r10d, esi
    00101f62  xor     r10d, ecx
    00101f65  mov     dword ptr [rdx + 0x68], ecx
    00101f68  xor     r10d, r8d
    00101f6b  mov     ebx, r10d
    00101f6e  xor     ebx, 0xf4fb0209
    00101f74  mov     r9d, ebx
    00101f77  movzx   r10d, bl
    00101f7b  shr     r9d, 0x18
    00101f7f  movzx   r10d, byte ptr [rax + r10*0x1]
    00101f84  movzx   r9d, byte ptr [rax + r9*0x1]
    00101f89  shl     r9d, 0x18
    00101f8d  xor     r9d, r10d
    00101f90  mov     r10d, ebx
    00101f93  movzx   ebx, bh
    00101f96  shr     r10d, 0x10
    00101f9a  movzx   r10d, r10b
    00101f9e  movzx   r10d, byte ptr [rax + r10*0x1]
    00101fa3  shl     r10d, 0x10
    00101fa7  xor     r9d, r10d
    00101faa  movzx   r10d, byte ptr [rax + rbx*0x1]
    00101faf  shl     r10d, 0x8
    00101fb3  xor     r9d, r10d
    00101fb6  xor     edi, r9d
    00101fb9  mov     r10d, r9d
    00101fbc  rol     r9d, 0xd
    00101fc0  ror     r10d, 0x9
    00101fc4  xor     edi, r9d
    00101fc7  xor     edi, r10d
    00101fca  mov     r10d, r8d
    00101fcd  xor     r10d, edi
    00101fd0  mov     dword ptr [rdx + 0x6c], edi
    00101fd3  xor     r10d, ecx
    00101fd6  mov     ebx, r10d
    00101fd9  xor     ebx, 0x10171e25
    00101fdf  mov     r9d, ebx
    00101fe2  movzx   r10d, bl
    00101fe6  shr     r9d, 0x18
    00101fea  movzx   r10d, byte ptr [rax + r10*0x1]
    00101fef  movzx   r9d, byte ptr [rax + r9*0x1]
    00101ff4  shl     r9d, 0x18
    00101ff8  xor     r9d, r10d
    00101ffb  mov     r10d, ebx
    00101ffe  movzx   ebx, bh
    00102001  shr     r10d, 0x10
    00102005  movzx   r10d, r10b
    00102009  movzx   r10d, byte ptr [rax + r10*0x1]
    0010200e  shl     r10d, 0x10
    00102012  xor     r9d, r10d
    00102015  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010201a  shl     r10d, 0x8
    0010201e  xor     r9d, r10d
    00102021  xor     esi, r9d
    00102024  mov     r10d, r9d
    00102027  rol     r9d, 0xd
    0010202b  ror     r10d, 0x9
    0010202f  xor     esi, r9d
    00102032  xor     esi, r10d
    00102035  mov     r10d, ecx
    00102038  xor     r10d, esi
    0010203b  mov     dword ptr [rdx + 0x70], esi
    0010203e  xor     r10d, edi
    00102041  mov     ebx, r10d
    00102044  xor     ebx, 0x2c333a41
    0010204a  mov     r9d, ebx
    0010204d  movzx   r10d, bl
    00102051  shr     r9d, 0x18
    00102055  movzx   r10d, byte ptr [rax + r10*0x1]
    0010205a  movzx   r9d, byte ptr [rax + r9*0x1]
    0010205f  shl     r9d, 0x18
    00102063  xor     r9d, r10d
    00102066  mov     r10d, ebx
    00102069  movzx   ebx, bh
    0010206c  shr     r10d, 0x10
    00102070  movzx   r10d, r10b
    00102074  movzx   r10d, byte ptr [rax + r10*0x1]
    00102079  shl     r10d, 0x10
    0010207d  xor     r9d, r10d
    00102080  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102085  shl     r10d, 0x8
    00102089  xor     r9d, r10d
    0010208c  xor     r8d, r9d
    0010208f  mov     r10d, r9d
    00102092  rol     r9d, 0xd
    00102096  ror     r10d, 0x9
    0010209a  xor     r8d, r9d
    0010209d  xor     r8d, r10d
    001020a0  mov     r10d, edi
    001020a3  xor     r10d, r8d
    001020a6  mov     dword ptr [rdx + 0x74], r8d
    001020aa  xor     r10d, esi
    001020ad  mov     ebx, r10d
    001020b0  xor     ebx, 0x484f565d
    001020b6  mov     r9d, ebx
    001020b9  movzx   r10d, bl
    001020bd  shr     r9d, 0x18
    001020c1  movzx   r10d, byte ptr [rax + r10*0x1]
    001020c6  movzx   r9d, byte ptr [rax + r9*0x1]
    001020cb  shl     r9d, 0x18
    001020cf  xor     r9d, r10d
    001020d2  mov     r10d, ebx
    001020d5  movzx   ebx, bh
    001020d8  shr     r10d, 0x10
    001020dc  movzx   r10d, r10b
    001020e0  movzx   r10d, byte ptr [rax + r10*0x1]
    001020e5  shl     r10d, 0x10
    001020e9  xor     r9d, r10d
    001020ec  movzx   r10d, byte ptr [rax + rbx*0x1]
    001020f1  pop     rbx
    001020f2  shl     r10d, 0x8
    001020f6  xor     r9d, r10d
    001020f9  xor     ecx, r9d
    001020fc  mov     r10d, r9d
    001020ff  rol     r9d, 0xd
    00102103  ror     r10d, 0x9
    00102107  xor     ecx, r9d
    0010210a  xor     ecx, r10d
    0010210d  mov     dword ptr [rdx + 0x78], ecx
    00102110  xor     ecx, esi
    00102112  xor     ecx, r8d
    00102115  xor     ecx, 0x646b7279
    0010211b  mov     esi, ecx
    0010211d  movzx   r8d, cl
    00102121  shr     esi, 0x18
    00102124  movzx   r8d, byte ptr [rax + r8*0x1]
    00102129  movzx   esi, byte ptr [rax + rsi*0x1]
    0010212d  shl     esi, 0x18
    00102130  xor     esi, r8d
    00102133  mov     r8d, ecx
    00102136  movzx   ecx, ch
    00102139  shr     r8d, 0x10
    0010213d  movzx   r8d, r8b
    00102141  movzx   r8d, byte ptr [rax + r8*0x1]
    00102146  movzx   eax, byte ptr [rax + rcx*0x1]
    0010214a  shl     r8d, 0x10
    0010214e  shl     eax, 0x8
    00102151  xor     esi, r8d
    00102154  xor     eax, esi
    00102156  mov     ecx, eax
    00102158  xor     edi, eax
    0010215a  rol     eax, 0xd
    0010215d  ror     ecx, 0x9
    00102160  xor     edi, eax
    00102162  xor     edi, ecx
    00102164  mov     dword ptr [rdx + 0x7c], edi
    00102167  ret     

sms4_set_decrypt_key:
    00102170  endbr64 
    00102174  push    rbx
    00102175  mov     rdx, rdi
    00102178  mov     edi, dword ptr [rsi + 0x4]
    0010217b  lea     rax, [0x106020]
    00102182  mov     r9d, dword ptr [rsi + 0xc]
    00102186  mov     r8d, dword ptr [rsi + 0x8]
    0010218a  bswap   edi
    0010218c  xor     edi, 0x56aa3350
    00102192  mov     ecx, edi
    00102194  bswap   r9d
    00102197  xor     r9d, 0xb27022dc
    0010219e  bswap   r8d
    001021a1  xor     ecx, r9d
    001021a4  xor     r8d, 0x677d9197
    001021ab  xor     ecx, r8d
    001021ae  mov     ebx, ecx
    001021b0  shr     ecx, 0x18
    001021b3  xor     ebx, 0x70e15
    001021b9  movzx   ecx, byte ptr [rax + rcx*0x1]
    001021bd  movzx   r10d, bl
    001021c1  movzx   r10d, byte ptr [rax + r10*0x1]
    001021c6  shl     ecx, 0x18
    001021c9  xor     ecx, r10d
    001021cc  mov     r10d, ebx
    001021cf  movzx   ebx, bh
    001021d2  shr     r10d, 0x10
    001021d6  movzx   r10d, r10b
    001021da  movzx   r10d, byte ptr [rax + r10*0x1]
    001021df  shl     r10d, 0x10
    001021e3  xor     ecx, r10d
    001021e6  movzx   r10d, byte ptr [rax + rbx*0x1]
    001021eb  shl     r10d, 0x8
    001021ef  xor     r10d, ecx
    001021f2  movzx   ecx, byte ptr [rsi + 0x3]
    001021f6  mov     r11d, r10d
    001021f9  ror     r11d, 0x9
    001021fd  xor     ecx, r11d
    00102200  movzx   r11d, byte ptr [rsi]
    00102204  shl     r11d, 0x18
    00102208  xor     ecx, r11d
    0010220b  movzx   r11d, byte ptr [rsi + 0x1]
    00102210  movzx   esi, byte ptr [rsi + 0x2]
    00102214  shl     r11d, 0x10
    00102218  shl     esi, 0x8
    0010221b  xor     ecx, r11d
    0010221e  xor     ecx, esi
    00102220  xor     ecx, r10d
    00102223  rol     r10d, 0xd
    00102227  xor     ecx, r10d
    0010222a  mov     r10d, r8d
    0010222d  xor     ecx, 0xa3b1bac6
    00102233  xor     r10d, r9d
    00102236  xor     r10d, ecx
    00102239  mov     dword ptr [rdx + 0x7c], ecx
    0010223c  mov     ebx, r10d
    0010223f  xor     ebx, 0x1c232a31
    00102245  mov     esi, ebx
    00102247  movzx   r10d, bl
    0010224b  shr     esi, 0x18
    0010224e  movzx   r10d, byte ptr [rax + r10*0x1]
    00102253  movzx   esi, byte ptr [rax + rsi*0x1]
    00102257  shl     esi, 0x18
    0010225a  xor     esi, r10d
    0010225d  mov     r10d, ebx
    00102260  movzx   ebx, bh
    00102263  shr     r10d, 0x10
    00102267  movzx   r10d, r10b
    0010226b  movzx   r10d, byte ptr [rax + r10*0x1]
    00102270  shl     r10d, 0x10
    00102274  xor     esi, r10d
    00102277  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010227c  shl     r10d, 0x8
    00102280  xor     esi, r10d
    00102283  mov     r11d, esi
    00102286  xor     edi, esi
    00102288  mov     r10d, esi
    0010228b  rol     r11d, 0xd
    0010228f  ror     r10d, 0x9
    00102293  mov     esi, r11d
    00102296  xor     esi, edi
    00102298  mov     edi, r9d
    0010229b  xor     r10d, esi
    0010229e  xor     edi, r10d
    001022a1  mov     dword ptr [rdx + 0x78], r10d
    001022a5  xor     edi, ecx
    001022a7  mov     ebx, edi
    001022a9  xor     ebx, 0x383f464d
    001022af  mov     esi, ebx
    001022b1  movzx   edi, bl
    001022b4  shr     esi, 0x18
    001022b7  movzx   edi, byte ptr [rax + rdi*0x1]
    001022bb  movzx   esi, byte ptr [rax + rsi*0x1]
    001022bf  shl     esi, 0x18
    001022c2  xor     esi, edi
    001022c4  mov     edi, ebx
    001022c6  shr     edi, 0x10
    001022c9  movzx   edi, dil
    001022cd  movzx   edi, byte ptr [rax + rdi*0x1]
    001022d1  shl     edi, 0x10
    001022d4  xor     esi, edi
    001022d6  movzx   edi, bh
    001022d9  movzx   edi, byte ptr [rax + rdi*0x1]
    001022dd  shl     edi, 0x8
    001022e0  xor     esi, edi
    001022e2  mov     r11d, esi
    001022e5  xor     r8d, esi
    001022e8  mov     edi, esi
    001022ea  rol     r11d, 0xd
    001022ee  ror     edi, 0x9
    001022f1  mov     esi, r11d
    001022f4  xor     esi, r8d
    001022f7  mov     r8d, ecx
    001022fa  xor     edi, esi
    001022fc  xor     r8d, edi
    001022ff  mov     dword ptr [rdx + 0x74], edi
    00102302  xor     r8d, r10d
    00102305  mov     ebx, r8d
    00102308  xor     ebx, 0x545b6269
    0010230e  mov     esi, ebx
    00102310  movzx   r8d, bl
    00102314  shr     esi, 0x18
    00102317  movzx   r8d, byte ptr [rax + r8*0x1]
    0010231c  movzx   esi, byte ptr [rax + rsi*0x1]
    00102320  shl     esi, 0x18
    00102323  xor     esi, r8d
    00102326  mov     r8d, ebx
    00102329  movzx   ebx, bh
    0010232c  shr     r8d, 0x10
    00102330  movzx   r8d, r8b
    00102334  movzx   r8d, byte ptr [rax + r8*0x1]
    00102339  shl     r8d, 0x10
    0010233d  xor     esi, r8d
    00102340  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102345  shl     r8d, 0x8
    00102349  xor     esi, r8d
    0010234c  mov     r11d, esi
    0010234f  xor     r9d, esi
    00102352  mov     r8d, esi
    00102355  rol     r11d, 0xd
    00102359  ror     r8d, 0x9
    0010235d  mov     esi, r11d
    00102360  xor     esi, r9d
    00102363  mov     r9d, r10d
    00102366  xor     r8d, esi
    00102369  xor     r9d, r8d
    0010236c  mov     dword ptr [rdx + 0x70], r8d
    00102370  xor     r9d, edi
    00102373  mov     ebx, r9d
    00102376  xor     ebx, 0x70777e85
    0010237c  mov     esi, ebx
    0010237e  movzx   r9d, bl
    00102382  shr     esi, 0x18
    00102385  movzx   r9d, byte ptr [rax + r9*0x1]
    0010238a  movzx   esi, byte ptr [rax + rsi*0x1]
    0010238e  shl     esi, 0x18
    00102391  xor     esi, r9d
    00102394  mov     r9d, ebx
    00102397  movzx   ebx, bh
    0010239a  shr     r9d, 0x10
    0010239e  movzx   r9d, r9b
    001023a2  movzx   r9d, byte ptr [rax + r9*0x1]
    001023a7  shl     r9d, 0x10
    001023ab  xor     esi, r9d
    001023ae  movzx   r9d, byte ptr [rax + rbx*0x1]
    001023b3  shl     r9d, 0x8
    001023b7  xor     esi, r9d
    001023ba  mov     r9d, esi
    001023bd  mov     r11d, esi
    001023c0  xor     ecx, esi
    001023c2  rol     r9d, 0xd
    001023c6  ror     r11d, 0x9
    001023ca  mov     esi, r9d
    001023cd  mov     r9d, edi
    001023d0  xor     esi, ecx
    001023d2  mov     ecx, r11d
    001023d5  xor     ecx, esi
    001023d7  xor     r9d, ecx
    001023da  mov     dword ptr [rdx + 0x6c], ecx
    001023dd  xor     r9d, r8d
    001023e0  mov     ebx, r9d
    001023e3  xor     ebx, 0x8c939aa1
    001023e9  mov     esi, ebx
    001023eb  movzx   r9d, bl
    001023ef  shr     esi, 0x18
    001023f2  movzx   r9d, byte ptr [rax + r9*0x1]
    001023f7  movzx   esi, byte ptr [rax + rsi*0x1]
    001023fb  shl     esi, 0x18
    001023fe  xor     esi, r9d
    00102401  mov     r9d, ebx
    00102404  movzx   ebx, bh
    00102407  shr     r9d, 0x10
    0010240b  movzx   r9d, r9b
    0010240f  movzx   r9d, byte ptr [rax + r9*0x1]
    00102414  shl     r9d, 0x10
    00102418  xor     esi, r9d
    0010241b  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102420  shl     r9d, 0x8
    00102424  xor     esi, r9d
    00102427  mov     r11d, esi
    0010242a  xor     r10d, esi
    0010242d  mov     r9d, esi
    00102430  rol     r11d, 0xd
    00102434  ror     r9d, 0x9
    00102438  mov     esi, r11d
    0010243b  xor     esi, r10d
    0010243e  mov     r10d, r8d
    00102441  xor     r9d, esi
    00102444  xor     r10d, r9d
    00102447  mov     dword ptr [rdx + 0x68], r9d
    0010244b  xor     r10d, ecx
    0010244e  mov     ebx, r10d
    00102451  xor     ebx, 0xa8afb6bd
    00102457  mov     esi, ebx
    00102459  movzx   r10d, bl
    0010245d  shr     esi, 0x18
    00102460  movzx   r10d, byte ptr [rax + r10*0x1]
    00102465  movzx   esi, byte ptr [rax + rsi*0x1]
    00102469  shl     esi, 0x18
    0010246c  xor     esi, r10d
    0010246f  mov     r10d, ebx
    00102472  movzx   ebx, bh
    00102475  shr     r10d, 0x10
    00102479  movzx   r10d, r10b
    0010247d  movzx   r10d, byte ptr [rax + r10*0x1]
    00102482  shl     r10d, 0x10
    00102486  xor     esi, r10d
    00102489  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010248e  shl     r10d, 0x8
    00102492  xor     esi, r10d
    00102495  mov     r11d, esi
    00102498  xor     edi, esi
    0010249a  mov     r10d, esi
    0010249d  rol     r11d, 0xd
    001024a1  ror     r10d, 0x9
    001024a5  mov     esi, r11d
    001024a8  xor     esi, edi
    001024aa  xor     r10d, esi
    001024ad  mov     esi, ecx
    001024af  xor     esi, r10d
    001024b2  mov     dword ptr [rdx + 0x64], r10d
    001024b6  xor     esi, r9d
    001024b9  mov     ebx, esi
    001024bb  xor     ebx, 0xc4cbd2d9
    001024c1  mov     esi, ebx
    001024c3  shr     esi, 0x18
    001024c6  movzx   edi, byte ptr [rax + rsi*0x1]
    001024ca  movzx   esi, bl
    001024cd  movzx   esi, byte ptr [rax + rsi*0x1]
    001024d1  shl     edi, 0x18
    001024d4  xor     edi, esi
    001024d6  mov     esi, ebx
    001024d8  shr     esi, 0x10
    001024db  movzx   esi, sil
    001024df  movzx   esi, byte ptr [rax + rsi*0x1]
    001024e3  shl     esi, 0x10
    001024e6  xor     edi, esi
    001024e8  movzx   esi, bh
    001024eb  movzx   esi, byte ptr [rax + rsi*0x1]
    001024ef  shl     esi, 0x8
    001024f2  xor     edi, esi
    001024f4  mov     r11d, edi
    001024f7  xor     r8d, edi
    001024fa  mov     esi, edi
    001024fc  rol     r11d, 0xd
    00102500  ror     esi, 0x9
    00102503  mov     edi, r11d
    00102506  xor     edi, r8d
    00102509  xor     esi, edi
    0010250b  mov     edi, r9d
    0010250e  xor     edi, esi
    00102510  mov     dword ptr [rdx + 0x60], esi
    00102513  xor     edi, r10d
    00102516  mov     ebx, edi
    00102518  xor     ebx, 0xe0e7eef5
    0010251e  mov     edi, ebx
    00102520  shr     edi, 0x18
    00102523  movzx   r8d, byte ptr [rax + rdi*0x1]
    00102528  movzx   edi, bl
    0010252b  movzx   edi, byte ptr [rax + rdi*0x1]
    0010252f  shl     r8d, 0x18
    00102533  xor     r8d, edi
    00102536  mov     edi, ebx
    00102538  shr     edi, 0x10
    0010253b  movzx   edi, dil
    0010253f  movzx   edi, byte ptr [rax + rdi*0x1]
    00102543  shl     edi, 0x10
    00102546  xor     r8d, edi
    00102549  movzx   edi, bh
    0010254c  movzx   edi, byte ptr [rax + rdi*0x1]
    00102550  shl     edi, 0x8
    00102553  xor     r8d, edi
    00102556  mov     r11d, r8d
    00102559  xor     ecx, r8d
    0010255c  mov     edi, r8d
    0010255f  mov     r8d, r10d
    00102562  rol     r11d, 0xd
    00102566  ror     edi, 0x9
    00102569  xor     ecx, r11d
    0010256c  xor     edi, ecx
    0010256e  xor     r8d, edi
    00102571  mov     dword ptr [rdx + 0x5c], edi
    00102574  xor     r8d, esi
    00102577  mov     ebx, r8d
    0010257a  xor     ebx, 0xfc030a11
    00102580  mov     ecx, ebx
    00102582  movzx   r8d, bl
    00102586  shr     ecx, 0x18
    00102589  movzx   r8d, byte ptr [rax + r8*0x1]
    0010258e  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102592  shl     ecx, 0x18
    00102595  xor     ecx, r8d
    00102598  mov     r8d, ebx
    0010259b  movzx   ebx, bh
    0010259e  shr     r8d, 0x10
    001025a2  movzx   r8d, r8b
    001025a6  movzx   r8d, byte ptr [rax + r8*0x1]
    001025ab  shl     r8d, 0x10
    001025af  xor     ecx, r8d
    001025b2  movzx   r8d, byte ptr [rax + rbx*0x1]
    001025b7  shl     r8d, 0x8
    001025bb  xor     ecx, r8d
    001025be  mov     r11d, ecx
    001025c1  xor     r9d, ecx
    001025c4  mov     r8d, ecx
    001025c7  rol     r11d, 0xd
    001025cb  ror     r8d, 0x9
    001025cf  mov     ecx, r11d
    001025d2  xor     ecx, r9d
    001025d5  mov     r9d, esi
    001025d8  xor     r8d, ecx
    001025db  xor     r9d, r8d
    001025de  mov     dword ptr [rdx + 0x58], r8d
    001025e2  xor     r9d, edi
    001025e5  mov     ebx, r9d
    001025e8  xor     ebx, 0x181f262d
    001025ee  mov     ecx, ebx
    001025f0  movzx   r9d, bl
    001025f4  shr     ecx, 0x18
    001025f7  movzx   r9d, byte ptr [rax + r9*0x1]
    001025fc  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102600  shl     ecx, 0x18
    00102603  xor     ecx, r9d
    00102606  mov     r9d, ebx
    00102609  movzx   ebx, bh
    0010260c  shr     r9d, 0x10
    00102610  movzx   r9d, r9b
    00102614  movzx   r9d, byte ptr [rax + r9*0x1]
    00102619  shl     r9d, 0x10
    0010261d  xor     ecx, r9d
    00102620  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102625  shl     r9d, 0x8
    00102629  xor     ecx, r9d
    0010262c  mov     r11d, ecx
    0010262f  xor     r10d, ecx
    00102632  mov     r9d, ecx
    00102635  rol     r11d, 0xd
    00102639  ror     r9d, 0x9
    0010263d  mov     ecx, r11d
    00102640  xor     ecx, r10d
    00102643  mov     r10d, edi
    00102646  xor     r9d, ecx
    00102649  xor     r10d, r9d
    0010264c  mov     dword ptr [rdx + 0x54], r9d
    00102650  xor     r10d, r8d
    00102653  mov     ebx, r10d
    00102656  xor     ebx, 0x343b4249
    0010265c  mov     ecx, ebx
    0010265e  movzx   r10d, bl
    00102662  shr     ecx, 0x18
    00102665  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102669  movzx   r10d, byte ptr [rax + r10*0x1]
    0010266e  shl     ecx, 0x18
    00102671  xor     ecx, r10d
    00102674  mov     r10d, ebx
    00102677  movzx   ebx, bh
    0010267a  shr     r10d, 0x10
    0010267e  movzx   r10d, r10b
    00102682  movzx   r10d, byte ptr [rax + r10*0x1]
    00102687  shl     r10d, 0x10
    0010268b  xor     ecx, r10d
    0010268e  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102693  shl     r10d, 0x8
    00102697  xor     ecx, r10d
    0010269a  mov     r11d, ecx
    0010269d  xor     esi, ecx
    0010269f  mov     r10d, ecx
    001026a2  rol     r11d, 0xd
    001026a6  ror     r10d, 0x9
    001026aa  mov     ecx, r11d
    001026ad  xor     ecx, esi
    001026af  mov     esi, r8d
    001026b2  xor     r10d, ecx
    001026b5  xor     esi, r10d
    001026b8  mov     dword ptr [rdx + 0x50], r10d
    001026bc  xor     esi, r9d
    001026bf  mov     ebx, esi
    001026c1  xor     ebx, 0x50575e65
    001026c7  mov     ecx, ebx
    001026c9  movzx   esi, bl
    001026cc  shr     ecx, 0x18
    001026cf  movzx   esi, byte ptr [rax + rsi*0x1]
    001026d3  movzx   ecx, byte ptr [rax + rcx*0x1]
    001026d7  shl     ecx, 0x18
    001026da  xor     ecx, esi
    001026dc  mov     esi, ebx
    001026de  shr     esi, 0x10
    001026e1  movzx   esi, sil
    001026e5  movzx   esi, byte ptr [rax + rsi*0x1]
    001026e9  shl     esi, 0x10
    001026ec  xor     ecx, esi
    001026ee  movzx   esi, bh
    001026f1  movzx   esi, byte ptr [rax + rsi*0x1]
    001026f5  shl     esi, 0x8
    001026f8  xor     ecx, esi
    001026fa  mov     r11d, ecx
    001026fd  xor     edi, ecx
    001026ff  mov     esi, ecx
    00102701  rol     r11d, 0xd
    00102705  ror     esi, 0x9
    00102708  mov     ecx, r11d
    0010270b  xor     ecx, edi
    0010270d  mov     edi, r9d
    00102710  xor     esi, ecx
    00102712  xor     edi, esi
    00102714  mov     dword ptr [rdx + 0x4c], esi
    00102717  xor     edi, r10d
    0010271a  mov     ebx, edi
    0010271c  xor     ebx, 0x6c737a81
    00102722  mov     ecx, ebx
    00102724  movzx   edi, bl
    00102727  shr     ecx, 0x18
    0010272a  movzx   edi, byte ptr [rax + rdi*0x1]
    0010272e  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102732  shl     ecx, 0x18
    00102735  xor     ecx, edi
    00102737  mov     edi, ebx
    00102739  shr     edi, 0x10
    0010273c  movzx   edi, dil
    00102740  movzx   edi, byte ptr [rax + rdi*0x1]
    00102744  shl     edi, 0x10
    00102747  xor     ecx, edi
    00102749  movzx   edi, bh
    0010274c  movzx   edi, byte ptr [rax + rdi*0x1]
    00102750  shl     edi, 0x8
    00102753  xor     ecx, edi
    00102755  mov     r11d, ecx
    00102758  xor     r8d, ecx
    0010275b  mov     edi, ecx
    0010275d  rol     r11d, 0xd
    00102761  ror     edi, 0x9
    00102764  mov     ecx, r11d
    00102767  xor     ecx, r8d
    0010276a  mov     r8d, r10d
    0010276d  xor     edi, ecx
    0010276f  xor     r8d, edi
    00102772  mov     dword ptr [rdx + 0x48], edi
    00102775  xor     r8d, esi
    00102778  mov     ebx, r8d
    0010277b  xor     ebx, 0x888f969d
    00102781  mov     ecx, ebx
    00102783  movzx   r8d, bl
    00102787  shr     ecx, 0x18
    0010278a  movzx   r8d, byte ptr [rax + r8*0x1]
    0010278f  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102793  shl     ecx, 0x18
    00102796  xor     ecx, r8d
    00102799  mov     r8d, ebx
    0010279c  movzx   ebx, bh
    0010279f  shr     r8d, 0x10
    001027a3  movzx   r8d, r8b
    001027a7  movzx   r8d, byte ptr [rax + r8*0x1]
    001027ac  shl     r8d, 0x10
    001027b0  xor     ecx, r8d
    001027b3  movzx   r8d, byte ptr [rax + rbx*0x1]
    001027b8  shl     r8d, 0x8
    001027bc  xor     ecx, r8d
    001027bf  mov     r11d, ecx
    001027c2  xor     r9d, ecx
    001027c5  mov     r8d, ecx
    001027c8  rol     r11d, 0xd
    001027cc  ror     r8d, 0x9
    001027d0  mov     ecx, r11d
    001027d3  xor     ecx, r9d
    001027d6  mov     r9d, esi
    001027d9  xor     r8d, ecx
    001027dc  xor     r9d, r8d
    001027df  mov     dword ptr [rdx + 0x44], r8d
    001027e3  xor     r9d, edi
    001027e6  mov     ebx, r9d
    001027e9  xor     ebx, 0xa4abb2b9
    001027ef  mov     ecx, ebx
    001027f1  movzx   r9d, bl
    001027f5  shr     ecx, 0x18
    001027f8  movzx   r9d, byte ptr [rax + r9*0x1]
    001027fd  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102801  shl     ecx, 0x18
    00102804  xor     ecx, r9d
    00102807  mov     r9d, ebx
    0010280a  movzx   ebx, bh
    0010280d  shr     r9d, 0x10
    00102811  movzx   r9d, r9b
    00102815  movzx   r9d, byte ptr [rax + r9*0x1]
    0010281a  shl     r9d, 0x10
    0010281e  xor     ecx, r9d
    00102821  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102826  shl     r9d, 0x8
    0010282a  xor     ecx, r9d
    0010282d  mov     r11d, ecx
    00102830  xor     r10d, ecx
    00102833  mov     r9d, ecx
    00102836  rol     r11d, 0xd
    0010283a  ror     r9d, 0x9
    0010283e  mov     ecx, r11d
    00102841  xor     ecx, r10d
    00102844  mov     r10d, edi
    00102847  xor     r9d, ecx
    0010284a  xor     r10d, r9d
    0010284d  mov     dword ptr [rdx + 0x40], r9d
    00102851  xor     r10d, r8d
    00102854  mov     ebx, r10d
    00102857  xor     ebx, 0xc0c7ced5
    0010285d  mov     ecx, ebx
    0010285f  movzx   r10d, bl
    00102863  shr     ecx, 0x18
    00102866  movzx   r10d, byte ptr [rax + r10*0x1]
    0010286b  movzx   ecx, byte ptr [rax + rcx*0x1]
    0010286f  shl     ecx, 0x18
    00102872  xor     ecx, r10d
    00102875  mov     r10d, ebx
    00102878  movzx   ebx, bh
    0010287b  shr     r10d, 0x10
    0010287f  movzx   r10d, r10b
    00102883  movzx   r10d, byte ptr [rax + r10*0x1]
    00102888  shl     r10d, 0x10
    0010288c  xor     ecx, r10d
    0010288f  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102894  shl     r10d, 0x8
    00102898  xor     ecx, r10d
    0010289b  mov     r11d, ecx
    0010289e  xor     esi, ecx
    001028a0  mov     r10d, ecx
    001028a3  rol     r11d, 0xd
    001028a7  ror     r10d, 0x9
    001028ab  mov     ecx, r11d
    001028ae  xor     ecx, esi
    001028b0  mov     esi, r8d
    001028b3  xor     r10d, ecx
    001028b6  xor     esi, r10d
    001028b9  mov     dword ptr [rdx + 0x3c], r10d
    001028bd  xor     esi, r9d
    001028c0  mov     ebx, esi
    001028c2  xor     ebx, 0xdce3eaf1
    001028c8  mov     ecx, ebx
    001028ca  movzx   esi, bl
    001028cd  shr     ecx, 0x18
    001028d0  movzx   esi, byte ptr [rax + rsi*0x1]
    001028d4  movzx   ecx, byte ptr [rax + rcx*0x1]
    001028d8  shl     ecx, 0x18
    001028db  xor     ecx, esi
    001028dd  mov     esi, ebx
    001028df  shr     esi, 0x10
    001028e2  movzx   esi, sil
    001028e6  movzx   esi, byte ptr [rax + rsi*0x1]
    001028ea  shl     esi, 0x10
    001028ed  xor     ecx, esi
    001028ef  movzx   esi, bh
    001028f2  movzx   esi, byte ptr [rax + rsi*0x1]
    001028f6  shl     esi, 0x8
    001028f9  xor     ecx, esi
    001028fb  mov     r11d, ecx
    001028fe  xor     edi, ecx
    00102900  mov     esi, ecx
    00102902  rol     r11d, 0xd
    00102906  ror     esi, 0x9
    00102909  mov     ecx, r11d
    0010290c  xor     ecx, edi
    0010290e  mov     edi, r9d
    00102911  xor     esi, ecx
    00102913  xor     edi, esi
    00102915  mov     dword ptr [rdx + 0x38], esi
    00102918  xor     edi, r10d
    0010291b  xor     edi, 0xf8ff060d
    00102921  mov     ecx, edi
    00102923  mov     ebx, edi
    00102925  movzx   edi, dil
    00102929  shr     ecx, 0x18
    0010292c  movzx   edi, byte ptr [rax + rdi*0x1]
    00102930  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102934  shl     ecx, 0x18
    00102937  xor     ecx, edi
    00102939  mov     edi, ebx
    0010293b  shr     edi, 0x10
    0010293e  movzx   edi, dil
    00102942  movzx   edi, byte ptr [rax + rdi*0x1]
    00102946  shl     edi, 0x10
    00102949  xor     ecx, edi
    0010294b  movzx   edi, bh
    0010294e  movzx   edi, byte ptr [rax + rdi*0x1]
    00102952  shl     edi, 0x8
    00102955  xor     ecx, edi
    00102957  mov     r11d, ecx
    0010295a  xor     r8d, ecx
    0010295d  mov     edi, ecx
    0010295f  rol     r11d, 0xd
    00102963  ror     edi, 0x9
    00102966  mov     ecx, r11d
    00102969  xor     ecx, r8d
    0010296c  mov     r8d, r10d
    0010296f  xor     edi, ecx
    00102971  xor     r8d, edi
    00102974  mov     dword ptr [rdx + 0x34], edi
    00102977  xor     r8d, esi
    0010297a  mov     ebx, r8d
    0010297d  xor     ebx, 0x141b2229
    00102983  mov     ecx, ebx
    00102985  movzx   r8d, bl
    00102989  shr     ecx, 0x18
    0010298c  movzx   r8d, byte ptr [rax + r8*0x1]
    00102991  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102995  shl     ecx, 0x18
    00102998  xor     ecx, r8d
    0010299b  mov     r8d, ebx
    0010299e  movzx   ebx, bh
    001029a1  shr     r8d, 0x10
    001029a5  movzx   r8d, r8b
    001029a9  movzx   r8d, byte ptr [rax + r8*0x1]
    001029ae  shl     r8d, 0x10
    001029b2  xor     ecx, r8d
    001029b5  movzx   r8d, byte ptr [rax + rbx*0x1]
    001029ba  shl     r8d, 0x8
    001029be  xor     ecx, r8d
    001029c1  mov     r11d, ecx
    001029c4  xor     r9d, ecx
    001029c7  mov     r8d, ecx
    001029ca  rol     r11d, 0xd
    001029ce  ror     r8d, 0x9
    001029d2  mov     ecx, r11d
    001029d5  xor     ecx, r9d
    001029d8  mov     r9d, esi
    001029db  xor     r8d, ecx
    001029de  xor     r9d, r8d
    001029e1  mov     dword ptr [rdx + 0x30], r8d
    001029e5  xor     r9d, edi
    001029e8  mov     ebx, r9d
    001029eb  xor     ebx, 0x30373e45
    001029f1  mov     ecx, ebx
    001029f3  movzx   r9d, bl
    001029f7  shr     ecx, 0x18
    001029fa  movzx   r9d, byte ptr [rax + r9*0x1]
    001029ff  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102a03  shl     ecx, 0x18
    00102a06  xor     ecx, r9d
    00102a09  mov     r9d, ebx
    00102a0c  movzx   ebx, bh
    00102a0f  shr     r9d, 0x10
    00102a13  movzx   r9d, r9b
    00102a17  movzx   r9d, byte ptr [rax + r9*0x1]
    00102a1c  shl     r9d, 0x10
    00102a20  xor     ecx, r9d
    00102a23  movzx   r9d, byte ptr [rax + rbx*0x1]
    00102a28  shl     r9d, 0x8
    00102a2c  xor     ecx, r9d
    00102a2f  mov     r11d, ecx
    00102a32  xor     r10d, ecx
    00102a35  mov     r9d, ecx
    00102a38  rol     r11d, 0xd
    00102a3c  ror     r9d, 0x9
    00102a40  mov     ecx, r11d
    00102a43  xor     ecx, r10d
    00102a46  mov     r10d, edi
    00102a49  xor     r9d, ecx
    00102a4c  xor     r10d, r9d
    00102a4f  mov     dword ptr [rdx + 0x2c], r9d
    00102a53  xor     r10d, r8d
    00102a56  mov     ebx, r10d
    00102a59  xor     ebx, 0x4c535a61
    00102a5f  mov     ecx, ebx
    00102a61  movzx   r10d, bl
    00102a65  shr     ecx, 0x18
    00102a68  movzx   r10d, byte ptr [rax + r10*0x1]
    00102a6d  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102a71  shl     ecx, 0x18
    00102a74  xor     ecx, r10d
    00102a77  mov     r10d, ebx
    00102a7a  movzx   ebx, bh
    00102a7d  shr     r10d, 0x10
    00102a81  movzx   r10d, r10b
    00102a85  movzx   r10d, byte ptr [rax + r10*0x1]
    00102a8a  shl     r10d, 0x10
    00102a8e  xor     ecx, r10d
    00102a91  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102a96  shl     r10d, 0x8
    00102a9a  xor     ecx, r10d
    00102a9d  mov     r11d, ecx
    00102aa0  xor     esi, ecx
    00102aa2  mov     r10d, ecx
    00102aa5  rol     r11d, 0xd
    00102aa9  ror     r10d, 0x9
    00102aad  mov     ecx, r11d
    00102ab0  xor     ecx, esi
    00102ab2  xor     r10d, ecx
    00102ab5  mov     ecx, r8d
    00102ab8  xor     ecx, r10d
    00102abb  mov     dword ptr [rdx + 0x28], r10d
    00102abf  xor     ecx, r9d
    00102ac2  xor     ecx, 0x686f767d
    00102ac8  mov     esi, ecx
    00102aca  movzx   r11d, cl
    00102ace  shr     esi, 0x18
    00102ad1  movzx   r11d, byte ptr [rax + r11*0x1]
    00102ad6  movzx   esi, byte ptr [rax + rsi*0x1]
    00102ada  shl     esi, 0x18
    00102add  xor     esi, r11d
    00102ae0  mov     r11d, ecx
    00102ae3  movzx   ecx, ch
    00102ae6  shr     r11d, 0x10
    00102aea  movzx   ecx, byte ptr [rax + rcx*0x1]
    00102aee  movzx   r11d, r11b
    00102af2  movzx   r11d, byte ptr [rax + r11*0x1]
    00102af7  shl     ecx, 0x8
    00102afa  shl     r11d, 0x10
    00102afe  xor     esi, r11d
    00102b01  xor     esi, ecx
    00102b03  mov     r11d, esi
    00102b06  xor     edi, esi
    00102b08  mov     ecx, esi
    00102b0a  rol     r11d, 0xd
    00102b0e  ror     ecx, 0x9
    00102b11  mov     esi, r11d
    00102b14  xor     esi, edi
    00102b16  mov     edi, r9d
    00102b19  xor     ecx, esi
    00102b1b  xor     edi, ecx
    00102b1d  mov     dword ptr [rdx + 0x24], ecx
    00102b20  xor     edi, r10d
    00102b23  xor     edi, 0x848b9299
    00102b29  mov     esi, edi
    00102b2b  mov     ebx, edi
    00102b2d  movzx   edi, dil
    00102b31  shr     esi, 0x18
    00102b34  movzx   edi, byte ptr [rax + rdi*0x1]
    00102b38  movzx   esi, byte ptr [rax + rsi*0x1]
    00102b3c  shl     esi, 0x18
    00102b3f  xor     esi, edi
    00102b41  mov     edi, ebx
    00102b43  shr     edi, 0x10
    00102b46  movzx   edi, dil
    00102b4a  movzx   edi, byte ptr [rax + rdi*0x1]
    00102b4e  shl     edi, 0x10
    00102b51  xor     esi, edi
    00102b53  movzx   edi, bh
    00102b56  movzx   edi, byte ptr [rax + rdi*0x1]
    00102b5a  shl     edi, 0x8
    00102b5d  xor     esi, edi
    00102b5f  mov     r11d, esi
    00102b62  xor     r8d, esi
    00102b65  mov     edi, esi
    00102b67  rol     r11d, 0xd
    00102b6b  ror     edi, 0x9
    00102b6e  mov     esi, r11d
    00102b71  xor     esi, r8d
    00102b74  xor     edi, esi
    00102b76  mov     esi, r10d
    00102b79  xor     esi, edi
    00102b7b  mov     dword ptr [rdx + 0x20], edi
    00102b7e  xor     esi, ecx
    00102b80  mov     ebx, esi
    00102b82  xor     ebx, 0xa0a7aeb5
    00102b88  mov     esi, ebx
    00102b8a  shr     esi, 0x18
    00102b8d  movzx   r8d, byte ptr [rax + rsi*0x1]
    00102b92  movzx   esi, bl
    00102b95  movzx   esi, byte ptr [rax + rsi*0x1]
    00102b99  shl     r8d, 0x18
    00102b9d  xor     r8d, esi
    00102ba0  mov     esi, ebx
    00102ba2  shr     esi, 0x10
    00102ba5  movzx   esi, sil
    00102ba9  movzx   esi, byte ptr [rax + rsi*0x1]
    00102bad  shl     esi, 0x10
    00102bb0  xor     r8d, esi
    00102bb3  movzx   esi, bh
    00102bb6  movzx   esi, byte ptr [rax + rsi*0x1]
    00102bba  shl     esi, 0x8
    00102bbd  xor     r8d, esi
    00102bc0  mov     r11d, r8d
    00102bc3  xor     r9d, r8d
    00102bc6  mov     esi, r8d
    00102bc9  mov     r8d, ecx
    00102bcc  rol     r11d, 0xd
    00102bd0  ror     esi, 0x9
    00102bd3  xor     r11d, r9d
    00102bd6  xor     esi, r11d
    00102bd9  xor     r8d, esi
    00102bdc  mov     dword ptr [rdx + 0x1c], esi
    00102bdf  xor     r8d, edi
    00102be2  mov     ebx, r8d
    00102be5  xor     ebx, 0xbcc3cad1
    00102beb  mov     r8d, ebx
    00102bee  shr     r8d, 0x18
    00102bf2  movzx   r9d, byte ptr [rax + r8*0x1]
    00102bf7  movzx   r8d, bl
    00102bfb  movzx   r8d, byte ptr [rax + r8*0x1]
    00102c00  shl     r9d, 0x18
    00102c04  xor     r9d, r8d
    00102c07  mov     r8d, ebx
    00102c0a  movzx   ebx, bh
    00102c0d  shr     r8d, 0x10
    00102c11  movzx   r8d, r8b
    00102c15  movzx   r8d, byte ptr [rax + r8*0x1]
    00102c1a  shl     r8d, 0x10
    00102c1e  xor     r9d, r8d
    00102c21  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102c26  shl     r8d, 0x8
    00102c2a  xor     r9d, r8d
    00102c2d  mov     r11d, r9d
    00102c30  xor     r10d, r9d
    00102c33  mov     r8d, r9d
    00102c36  rol     r11d, 0xd
    00102c3a  ror     r8d, 0x9
    00102c3e  xor     r11d, r10d
    00102c41  mov     r10d, edi
    00102c44  xor     r8d, r11d
    00102c47  xor     r10d, r8d
    00102c4a  mov     dword ptr [rdx + 0x18], r8d
    00102c4e  xor     r10d, esi
    00102c51  mov     ebx, r10d
    00102c54  xor     ebx, 0xd8dfe6ed
    00102c5a  mov     r9d, ebx
    00102c5d  movzx   r10d, bl
    00102c61  shr     r9d, 0x18
    00102c65  movzx   r10d, byte ptr [rax + r10*0x1]
    00102c6a  movzx   r9d, byte ptr [rax + r9*0x1]
    00102c6f  shl     r9d, 0x18
    00102c73  xor     r9d, r10d
    00102c76  mov     r10d, ebx
    00102c79  movzx   ebx, bh
    00102c7c  shr     r10d, 0x10
    00102c80  movzx   r10d, r10b
    00102c84  movzx   r10d, byte ptr [rax + r10*0x1]
    00102c89  shl     r10d, 0x10
    00102c8d  xor     r9d, r10d
    00102c90  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102c95  shl     r10d, 0x8
    00102c99  xor     r9d, r10d
    00102c9c  xor     ecx, r9d
    00102c9f  mov     r10d, r9d
    00102ca2  rol     r9d, 0xd
    00102ca6  ror     r10d, 0x9
    00102caa  xor     ecx, r9d
    00102cad  xor     ecx, r10d
    00102cb0  mov     r10d, esi
    00102cb3  xor     r10d, ecx
    00102cb6  mov     dword ptr [rdx + 0x14], ecx
    00102cb9  xor     r10d, r8d
    00102cbc  mov     ebx, r10d
    00102cbf  xor     ebx, 0xf4fb0209
    00102cc5  mov     r9d, ebx
    00102cc8  movzx   r10d, bl
    00102ccc  shr     r9d, 0x18
    00102cd0  movzx   r10d, byte ptr [rax + r10*0x1]
    00102cd5  movzx   r9d, byte ptr [rax + r9*0x1]
    00102cda  shl     r9d, 0x18
    00102cde  xor     r9d, r10d
    00102ce1  mov     r10d, ebx
    00102ce4  movzx   ebx, bh
    00102ce7  shr     r10d, 0x10
    00102ceb  movzx   r10d, r10b
    00102cef  movzx   r10d, byte ptr [rax + r10*0x1]
    00102cf4  shl     r10d, 0x10
    00102cf8  xor     r9d, r10d
    00102cfb  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102d00  shl     r10d, 0x8
    00102d04  xor     r9d, r10d
    00102d07  xor     edi, r9d
    00102d0a  mov     r10d, r9d
    00102d0d  rol     r9d, 0xd
    00102d11  ror     r10d, 0x9
    00102d15  xor     edi, r9d
    00102d18  xor     edi, r10d
    00102d1b  mov     r10d, r8d
    00102d1e  xor     r10d, edi
    00102d21  mov     dword ptr [rdx + 0x10], edi
    00102d24  xor     r10d, ecx
    00102d27  mov     ebx, r10d
    00102d2a  xor     ebx, 0x10171e25
    00102d30  mov     r9d, ebx
    00102d33  movzx   r10d, bl
    00102d37  shr     r9d, 0x18
    00102d3b  movzx   r10d, byte ptr [rax + r10*0x1]
    00102d40  movzx   r9d, byte ptr [rax + r9*0x1]
    00102d45  shl     r9d, 0x18
    00102d49  xor     r9d, r10d
    00102d4c  mov     r10d, ebx
    00102d4f  movzx   ebx, bh
    00102d52  shr     r10d, 0x10
    00102d56  movzx   r10d, r10b
    00102d5a  movzx   r10d, byte ptr [rax + r10*0x1]
    00102d5f  shl     r10d, 0x10
    00102d63  xor     r9d, r10d
    00102d66  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102d6b  shl     r10d, 0x8
    00102d6f  xor     r9d, r10d
    00102d72  xor     esi, r9d
    00102d75  mov     r10d, r9d
    00102d78  rol     r9d, 0xd
    00102d7c  ror     r10d, 0x9
    00102d80  xor     esi, r9d
    00102d83  xor     esi, r10d
    00102d86  mov     r10d, ecx
    00102d89  xor     r10d, esi
    00102d8c  mov     dword ptr [rdx + 0xc], esi
    00102d8f  xor     r10d, edi
    00102d92  mov     ebx, r10d
    00102d95  xor     ebx, 0x2c333a41
    00102d9b  mov     r9d, ebx
    00102d9e  movzx   r10d, bl
    00102da2  shr     r9d, 0x18
    00102da6  movzx   r10d, byte ptr [rax + r10*0x1]
    00102dab  movzx   r9d, byte ptr [rax + r9*0x1]
    00102db0  shl     r9d, 0x18
    00102db4  xor     r9d, r10d
    00102db7  mov     r10d, ebx
    00102dba  movzx   ebx, bh
    00102dbd  shr     r10d, 0x10
    00102dc1  movzx   r10d, r10b
    00102dc5  movzx   r10d, byte ptr [rax + r10*0x1]
    00102dca  shl     r10d, 0x10
    00102dce  xor     r9d, r10d
    00102dd1  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102dd6  shl     r10d, 0x8
    00102dda  xor     r9d, r10d
    00102ddd  xor     r8d, r9d
    00102de0  mov     r10d, r9d
    00102de3  rol     r9d, 0xd
    00102de7  ror     r10d, 0x9
    00102deb  xor     r8d, r9d
    00102dee  xor     r8d, r10d
    00102df1  mov     r10d, edi
    00102df4  xor     r10d, r8d
    00102df7  mov     dword ptr [rdx + 0x8], r8d
    00102dfb  xor     r10d, esi
    00102dfe  mov     ebx, r10d
    00102e01  xor     ebx, 0x484f565d
    00102e07  mov     r9d, ebx
    00102e0a  movzx   r10d, bl
    00102e0e  shr     r9d, 0x18
    00102e12  movzx   r10d, byte ptr [rax + r10*0x1]
    00102e17  movzx   r9d, byte ptr [rax + r9*0x1]
    00102e1c  shl     r9d, 0x18
    00102e20  xor     r9d, r10d
    00102e23  mov     r10d, ebx
    00102e26  movzx   ebx, bh
    00102e29  shr     r10d, 0x10
    00102e2d  movzx   r10d, r10b
    00102e31  movzx   r10d, byte ptr [rax + r10*0x1]
    00102e36  shl     r10d, 0x10
    00102e3a  xor     r9d, r10d
    00102e3d  movzx   r10d, byte ptr [rax + rbx*0x1]
    00102e42  pop     rbx
    00102e43  shl     r10d, 0x8
    00102e47  xor     r9d, r10d
    00102e4a  xor     ecx, r9d
    00102e4d  mov     r10d, r9d
    00102e50  rol     r9d, 0xd
    00102e54  ror     r10d, 0x9
    00102e58  xor     ecx, r9d
    00102e5b  xor     ecx, r10d
    00102e5e  mov     dword ptr [rdx + 0x4], ecx
    00102e61  xor     ecx, esi
    00102e63  xor     ecx, r8d
    00102e66  xor     ecx, 0x646b7279
    00102e6c  mov     esi, ecx
    00102e6e  movzx   r8d, cl
    00102e72  shr     esi, 0x18
    00102e75  movzx   r8d, byte ptr [rax + r8*0x1]
    00102e7a  movzx   esi, byte ptr [rax + rsi*0x1]
    00102e7e  shl     esi, 0x18
    00102e81  xor     esi, r8d
    00102e84  mov     r8d, ecx
    00102e87  movzx   ecx, ch
    00102e8a  shr     r8d, 0x10
    00102e8e  movzx   r8d, r8b
    00102e92  movzx   r8d, byte ptr [rax + r8*0x1]
    00102e97  movzx   eax, byte ptr [rax + rcx*0x1]
    00102e9b  shl     r8d, 0x10
    00102e9f  shl     eax, 0x8
    00102ea2  xor     esi, r8d
    00102ea5  xor     eax, esi
    00102ea7  mov     ecx, eax
    00102ea9  xor     edi, eax
    00102eab  rol     eax, 0xd
    00102eae  ror     ecx, 0x9
    00102eb1  xor     edi, eax
    00102eb3  xor     edi, ecx
    00102eb5  mov     dword ptr [rdx], edi
    00102eb7  ret     

sms4_encrypt:
    00102ec0  endbr64 
    00102ec4  push    r15
    00102ec6  mov     rcx, rdi
    00102ec9  lea     rax, [0x106020]
    00102ed0  mov     r15, rdx
    00102ed3  push    r14
    00102ed5  push    r13
    00102ed7  push    r12
    00102ed9  push    rbp
    00102eda  push    rbx
    00102edb  mov     r10d, dword ptr [rsi + 0x8]
    00102edf  mov     edi, dword ptr [rsi + 0x4]
    00102ee2  mov     r11d, dword ptr [rsi + 0xc]
    00102ee6  bswap   r10d
    00102ee9  mov     ebx, r10d
    00102eec  mov     ebp, dword ptr [rsi]
    00102eee  bswap   edi
    00102ef0  xor     ebx, edi
    00102ef2  xor     ebx, dword ptr [rcx]
    00102ef4  bswap   r11d
    00102ef7  xor     ebx, r11d
    00102efa  bswap   ebp
    00102efc  mov     esi, ebx
    00102efe  movzx   r8d, bl
    00102f02  shr     esi, 0x18
    00102f05  movzx   r8d, byte ptr [rax + r8*0x1]
    00102f0a  movzx   esi, byte ptr [rax + rsi*0x1]
    00102f0e  shl     esi, 0x18
    00102f11  xor     esi, r8d
    00102f14  mov     r8d, ebx
    00102f17  movzx   ebx, bh
    00102f1a  shr     r8d, 0x10
    00102f1e  movzx   r8d, r8b
    00102f22  movzx   r8d, byte ptr [rax + r8*0x1]
    00102f27  shl     r8d, 0x10
    00102f2b  xor     esi, r8d
    00102f2e  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102f33  shl     r8d, 0x8
    00102f37  xor     esi, r8d
    00102f3a  mov     r8d, esi
    00102f3d  xor     ebp, esi
    00102f3f  mov     ebx, esi
    00102f41  mov     r9d, esi
    00102f44  rol     r8d, 0x2
    00102f48  rol     ebx, 0xa
    00102f4b  ror     esi, 0xe
    00102f4e  xor     r8d, ebp
    00102f51  ror     r9d, 0x8
    00102f55  xor     r8d, ebx
    00102f58  mov     ebx, r11d
    00102f5b  xor     esi, r8d
    00102f5e  xor     ebx, r10d
    00102f61  xor     ebx, dword ptr [rcx + 0x4]
    00102f64  xor     r9d, esi
    00102f67  xor     ebx, r9d
    00102f6a  mov     esi, ebx
    00102f6c  movzx   r8d, bl
    00102f70  shr     esi, 0x18
    00102f73  movzx   r8d, byte ptr [rax + r8*0x1]
    00102f78  movzx   esi, byte ptr [rax + rsi*0x1]
    00102f7c  shl     esi, 0x18
    00102f7f  xor     esi, r8d
    00102f82  mov     r8d, ebx
    00102f85  movzx   ebx, bh
    00102f88  shr     r8d, 0x10
    00102f8c  movzx   r8d, r8b
    00102f90  movzx   r8d, byte ptr [rax + r8*0x1]
    00102f95  shl     r8d, 0x10
    00102f99  xor     esi, r8d
    00102f9c  movzx   r8d, byte ptr [rax + rbx*0x1]
    00102fa1  shl     r8d, 0x8
    00102fa5  xor     esi, r8d
    00102fa8  mov     r8d, esi
    00102fab  mov     ebx, esi
    00102fad  ror     r8d, 0x8
    00102fb1  rol     ebx, 0x2
    00102fb4  xor     edi, esi
    00102fb6  xor     edi, ebx
    00102fb8  mov     ebx, esi
    00102fba  ror     esi, 0xe
    00102fbd  rol     ebx, 0xa
    00102fc0  xor     edi, ebx
    00102fc2  mov     ebx, dword ptr [rcx + 0x8]
    00102fc5  xor     edi, esi
    00102fc7  xor     ebx, r11d
    00102fca  xor     r8d, edi
    00102fcd  xor     ebx, r9d
    00102fd0  xor     ebx, r8d
    00102fd3  mov     esi, ebx
    00102fd5  movzx   edi, bl
    00102fd8  shr     esi, 0x18
    00102fdb  movzx   edi, byte ptr [rax + rdi*0x1]
    00102fdf  movzx   esi, byte ptr [rax + rsi*0x1]
    00102fe3  shl     esi, 0x18
    00102fe6  xor     esi, edi
    00102fe8  mov     edi, ebx
    00102fea  movzx   ebx, bh
    00102fed  shr     edi, 0x10
    00102ff0  movzx   edi, dil
    00102ff4  movzx   edi, byte ptr [rax + rdi*0x1]
    00102ff8  shl     edi, 0x10
    00102ffb  xor     esi, edi
    00102ffd  movzx   edi, byte ptr [rax + rbx*0x1]
    00103001  shl     edi, 0x8
    00103004  xor     esi, edi
    00103006  mov     ebx, esi
    00103008  xor     r10d, esi
    0010300b  mov     edi, esi
    0010300d  rol     ebx, 0x2
    00103010  ror     edi, 0x8
    00103013  xor     r10d, ebx
    00103016  mov     ebx, esi
    00103018  ror     esi, 0xe
    0010301b  rol     ebx, 0xa
    0010301e  xor     r10d, ebx
    00103021  mov     ebx, dword ptr [rcx + 0xc]
    00103024  xor     r10d, esi
    00103027  xor     ebx, r9d
    0010302a  xor     edi, r10d
    0010302d  xor     ebx, r8d
    00103030  xor     ebx, edi
    00103032  mov     esi, ebx
    00103034  movzx   r10d, bl
    00103038  shr     esi, 0x18
    0010303b  movzx   esi, byte ptr [rax + rsi*0x1]
    0010303f  movzx   r10d, byte ptr [rax + r10*0x1]
    00103044  shl     esi, 0x18
    00103047  xor     esi, r10d
    0010304a  mov     r10d, ebx
    0010304d  movzx   ebx, bh
    00103050  shr     r10d, 0x10
    00103054  movzx   r10d, r10b
    00103058  movzx   r10d, byte ptr [rax + r10*0x1]
    0010305d  shl     r10d, 0x10
    00103061  xor     esi, r10d
    00103064  movzx   r10d, byte ptr [rax + rbx*0x1]
    00103069  shl     r10d, 0x8
    0010306d  xor     esi, r10d
    00103070  mov     ebx, esi
    00103072  xor     r11d, esi
    00103075  mov     r10d, esi
    00103078  rol     ebx, 0x2
    0010307b  ror     r10d, 0x8
    0010307f  xor     r11d, ebx
    00103082  mov     ebx, esi
    00103084  ror     esi, 0xe
    00103087  rol     ebx, 0xa
    0010308a  xor     r11d, ebx
    0010308d  mov     ebx, dword ptr [rcx + 0x10]
    00103090  xor     r11d, esi
    00103093  xor     ebx, r8d
    00103096  xor     r10d, r11d
    00103099  xor     ebx, edi
    0010309b  xor     ebx, r10d
    0010309e  mov     esi, ebx
    001030a0  movzx   r11d, bl
    001030a4  shr     esi, 0x18
    001030a7  movzx   r11d, byte ptr [rax + r11*0x1]
    001030ac  movzx   esi, byte ptr [rax + rsi*0x1]
    001030b0  shl     esi, 0x18
    001030b3  xor     esi, r11d
    001030b6  mov     r11d, ebx
    001030b9  movzx   ebx, bh
    001030bc  shr     r11d, 0x10
    001030c0  movzx   r11d, r11b
    001030c4  movzx   r11d, byte ptr [rax + r11*0x1]
    001030c9  shl     r11d, 0x10
    001030cd  xor     esi, r11d
    001030d0  movzx   r11d, byte ptr [rax + rbx*0x1]
    001030d5  shl     r11d, 0x8
    001030d9  xor     esi, r11d
    001030dc  mov     ebx, esi
    001030de  xor     r9d, esi
    001030e1  mov     r11d, esi
    001030e4  rol     ebx, 0x2
    001030e7  ror     r11d, 0x8
    001030eb  xor     r9d, ebx
    001030ee  mov     ebx, esi
    001030f0  rol     ebx, 0xa
    001030f3  xor     r9d, ebx
    001030f6  mov     ebx, dword ptr [rcx + 0x14]
    001030f9  ror     esi, 0xe
    001030fc  xor     r9d, esi
    001030ff  xor     ebx, edi
    00103101  xor     r11d, r9d
    00103104  xor     ebx, r10d
    00103107  xor     ebx, r11d
    0010310a  mov     esi, ebx
    0010310c  movzx   r9d, bl
    00103110  shr     esi, 0x18
    00103113  movzx   r9d, byte ptr [rax + r9*0x1]
    00103118  movzx   esi, byte ptr [rax + rsi*0x1]
    0010311c  shl     esi, 0x18
    0010311f  xor     esi, r9d
    00103122  mov     r9d, ebx
    00103125  movzx   ebx, bh
    00103128  shr     r9d, 0x10
    0010312c  movzx   r9d, r9b
    00103130  movzx   r9d, byte ptr [rax + r9*0x1]
    00103135  shl     r9d, 0x10
    00103139  xor     esi, r9d
    0010313c  movzx   r9d, byte ptr [rax + rbx*0x1]
    00103141  shl     r9d, 0x8
    00103145  xor     esi, r9d
    00103148  mov     ebx, esi
    0010314a  xor     r8d, esi
    0010314d  mov     r9d, esi
    00103150  rol     ebx, 0x2
    00103153  ror     r9d, 0x8
    00103157  xor     r8d, ebx
    0010315a  mov     ebx, esi
    0010315c  ror     esi, 0xe
    0010315f  rol     ebx, 0xa
    00103162  xor     r8d, ebx
    00103165  mov     ebx, dword ptr [rcx + 0x18]
    00103168  xor     r8d, esi
    0010316b  xor     ebx, r10d
    0010316e  xor     r9d, r8d
    00103171  xor     ebx, r11d
    00103174  xor     ebx, r9d
    00103177  mov     esi, ebx
    00103179  movzx   r8d, bl
    0010317d  shr     esi, 0x18
    00103180  movzx   r8d, byte ptr [rax + r8*0x1]
    00103185  movzx   esi, byte ptr [rax + rsi*0x1]
    00103189  shl     esi, 0x18
    0010318c  xor     esi, r8d
    0010318f  mov     r8d, ebx
    00103192  movzx   ebx, bh
    00103195  shr     r8d, 0x10
    00103199  movzx   r8d, r8b
    0010319d  movzx   r8d, byte ptr [rax + r8*0x1]
    001031a2  shl     r8d, 0x10
    001031a6  xor     esi, r8d
    001031a9  movzx   r8d, byte ptr [rax + rbx*0x1]
    001031ae  shl     r8d, 0x8
    001031b2  xor     esi, r8d
    001031b5  mov     ebx, esi
    001031b7  xor     edi, esi
    001031b9  mov     r8d, esi
    001031bc  rol     ebx, 0x2
    001031bf  ror     r8d, 0x8
    001031c3  xor     edi, ebx
    001031c5  mov     ebx, esi
    001031c7  ror     esi, 0xe
    001031ca  rol     ebx, 0xa
    001031cd  xor     edi, ebx
    001031cf  mov     ebx, dword ptr [rcx + 0x1c]
    001031d2  xor     edi, esi
    001031d4  xor     ebx, r11d
    001031d7  xor     r8d, edi
    001031da  xor     ebx, r9d
    001031dd  xor     ebx, r8d
    001031e0  mov     esi, ebx
    001031e2  movzx   edi, bl
    001031e5  shr     esi, 0x18
    001031e8  movzx   edi, byte ptr [rax + rdi*0x1]
    001031ec  movzx   esi, byte ptr [rax + rsi*0x1]
    001031f0  shl     esi, 0x18
    001031f3  xor     esi, edi
    001031f5  mov     edi, ebx
    001031f7  movzx   ebx, bh
    001031fa  shr     edi, 0x10
    001031fd  movzx   edi, dil
    00103201  movzx   edi, byte ptr [rax + rdi*0x1]
    00103205  shl     edi, 0x10
    00103208  xor     esi, edi
    0010320a  movzx   edi, byte ptr [rax + rbx*0x1]
    0010320e  shl     edi, 0x8
    00103211  xor     esi, edi
    00103213  mov     ebx, esi
    00103215  xor     r10d, esi
    00103218  mov     edi, esi
    0010321a  rol     ebx, 0x2
    0010321d  ror     edi, 0x8
    00103220  xor     r10d, ebx
    00103223  mov     ebx, esi
    00103225  ror     esi, 0xe
    00103228  rol     ebx, 0xa
    0010322b  xor     r10d, ebx
    0010322e  mov     ebx, dword ptr [rcx + 0x20]
    00103231  xor     r10d, esi
    00103234  xor     edi, r10d
    00103237  xor     ebx, r9d
    0010323a  xor     ebx, r8d
    0010323d  xor     ebx, edi
    0010323f  mov     esi, ebx
    00103241  movzx   r10d, bl
    00103245  shr     esi, 0x18
    00103248  movzx   r10d, byte ptr [rax + r10*0x1]
    0010324d  movzx   esi, byte ptr [rax + rsi*0x1]
    00103251  shl     esi, 0x18
    00103254  xor     esi, r10d
    00103257  mov     r10d, ebx
    0010325a  movzx   ebx, bh
    0010325d  shr     r10d, 0x10
    00103261  movzx   r10d, r10b
    00103265  movzx   r10d, byte ptr [rax + r10*0x1]
    0010326a  shl     r10d, 0x10
    0010326e  xor     esi, r10d
    00103271  movzx   r10d, byte ptr [rax + rbx*0x1]
    00103276  shl     r10d, 0x8
    0010327a  xor     esi, r10d
    0010327d  mov     ebx, esi
    0010327f  xor     r11d, esi
    00103282  mov     r10d, esi
    00103285  rol     ebx, 0x2
    00103288  ror     r10d, 0x8
    0010328c  xor     r11d, ebx
    0010328f  mov     ebx, esi
    00103291  ror     esi, 0xe
    00103294  rol     ebx, 0xa
    00103297  xor     r11d, ebx
    0010329a  mov     ebx, dword ptr [rcx + 0x24]
    0010329d  xor     r11d, esi
    001032a0  xor     ebx, r8d
    001032a3  xor     r10d, r11d
    001032a6  xor     ebx, edi
    001032a8  xor     ebx, r10d
    001032ab  mov     esi, ebx
    001032ad  movzx   r11d, bl
    001032b1  shr     esi, 0x18
    001032b4  movzx   r11d, byte ptr [rax + r11*0x1]
    001032b9  movzx   esi, byte ptr [rax + rsi*0x1]
    001032bd  shl     esi, 0x18
    001032c0  xor     esi, r11d
    001032c3  mov     r11d, ebx
    001032c6  movzx   ebx, bh
    001032c9  shr     r11d, 0x10
    001032cd  movzx   r11d, r11b
    001032d1  movzx   r11d, byte ptr [rax + r11*0x1]
    001032d6  shl     r11d, 0x10
    001032da  xor     esi, r11d
    001032dd  movzx   r11d, byte ptr [rax + rbx*0x1]
    001032e2  shl     r11d, 0x8
    001032e6  xor     esi, r11d
    001032e9  mov     r11d, esi
    001032ec  mov     ebx, esi
    001032ee  ror     r11d, 0x8
    001032f2  rol     ebx, 0x2
    001032f5  xor     r9d, esi
    001032f8  xor     r9d, ebx
    001032fb  mov     ebx, esi
    001032fd  ror     esi, 0xe
    00103300  rol     ebx, 0xa
    00103303  xor     r9d, ebx
    00103306  mov     ebx, dword ptr [rcx + 0x28]
    00103309  xor     r9d, esi
    0010330c  xor     ebx, edi
    0010330e  xor     r11d, r9d
    00103311  xor     ebx, r10d
    00103314  xor     ebx, r11d
    00103317  mov     esi, ebx
    00103319  movzx   r9d, bl
    0010331d  shr     esi, 0x18
    00103320  movzx   r9d, byte ptr [rax + r9*0x1]
    00103325  movzx   esi, byte ptr [rax + rsi*0x1]
    00103329  shl     esi, 0x18
    0010332c  xor     esi, r9d
    0010332f  mov     r9d, ebx
    00103332  movzx   ebx, bh
    00103335  shr     r9d, 0x10
    00103339  movzx   r9d, r9b
    0010333d  movzx   r9d, byte ptr [rax + r9*0x1]
    00103342  shl     r9d, 0x10
    00103346  xor     esi, r9d
    00103349  movzx   r9d, byte ptr [rax + rbx*0x1]
    0010334e  shl     r9d, 0x8
    00103352  xor     esi, r9d
    00103355  mov     ebx, esi
    00103357  xor     r8d, esi
    0010335a  mov     r9d, esi
    0010335d  rol     ebx, 0x2
    00103360  ror     r9d, 0x8
    00103364  xor     r8d, ebx
    00103367  mov     ebx, esi
    00103369  ror     esi, 0xe
    0010336c  rol     ebx, 0xa
    0010336f  xor     r8d, ebx
    00103372  mov     ebx, dword ptr [rcx + 0x2c]
    00103375  xor     r8d, esi
    00103378  xor     ebx, r10d
    0010337b  xor     r9d, r8d
    0010337e  xor     ebx, r11d
    00103381  xor     ebx, r9d
    00103384  mov     esi, ebx
    00103386  movzx   r8d, bl
    0010338a  shr     esi, 0x18
    0010338d  movzx   r8d, byte ptr [rax + r8*0x1]
    00103392  movzx   esi, byte ptr [rax + rsi*0x1]
    00103396  shl     esi, 0x18
    00103399  xor     esi, r8d
    0010339c  mov     r8d, ebx
    0010339f  movzx   ebx, bh
    001033a2  shr     r8d, 0x10
    001033a6  movzx   r8d, r8b
    001033aa  movzx   r8d, byte ptr [rax + r8*0x1]
    001033af  shl     r8d, 0x10
    001033b3  xor     esi, r8d
    001033b6  movzx   r8d, byte ptr [rax + rbx*0x1]
    001033bb  shl     r8d, 0x8
    001033bf  xor     esi, r8d
    001033c2  mov     ebx, esi
    001033c4  xor     edi, esi
    001033c6  mov     r8d, esi
    001033c9  rol     ebx, 0x2
    001033cc  ror     r8d, 0x8
    001033d0  xor     edi, ebx
    001033d2  mov     ebx, esi
    001033d4  ror     esi, 0xe
    001033d7  rol     ebx, 0xa
    001033da  xor     edi, ebx
    001033dc  mov     ebx, dword ptr [rcx + 0x30]
    001033df  xor     edi, esi
    001033e1  xor     ebx, r11d
    001033e4  xor     r8d, edi
    001033e7  xor     ebx, r9d
    001033ea  xor     ebx, r8d
    001033ed  mov     esi, ebx
    001033ef  movzx   edi, bl
    001033f2  shr     esi, 0x18
    001033f5  movzx   edi, byte ptr [rax + rdi*0x1]
    001033f9  movzx   esi, byte ptr [rax + rsi*0x1]
    001033fd  shl     esi, 0x18
    00103400  xor     esi, edi
    00103402  mov     edi, ebx
    00103404  movzx   ebx, bh
    00103407  shr     edi, 0x10
    0010340a  movzx   edi, dil
    0010340e  movzx   edi, byte ptr [rax + rdi*0x1]
    00103412  shl     edi, 0x10
    00103415  xor     esi, edi
    00103417  movzx   edi, byte ptr [rax + rbx*0x1]
    0010341b  shl     edi, 0x8
    0010341e  xor     esi, edi
    00103420  mov     ebx, esi
    00103422  xor     r10d, esi
    00103425  mov     edi, esi
    00103427  rol     ebx, 0x2
    0010342a  ror     edi, 0x8
    0010342d  xor     r10d, ebx
    00103430  mov     ebx, esi
    00103432  rol     ebx, 0xa
    00103435  xor     r10d, ebx
    00103438  mov     ebx, dword ptr [rcx + 0x34]
    0010343b  ror     esi, 0xe
    0010343e  xor     r10d, esi
    00103441  xor     ebx, r9d
    00103444  xor     edi, r10d
    00103447  xor     ebx, r8d
    0010344a  xor     ebx, edi
    0010344c  mov     esi, ebx
    0010344e  movzx   r10d, bl
    00103452  shr     esi, 0x18
    00103455  movzx   r10d, byte ptr [rax + r10*0x1]
    0010345a  movzx   esi, byte ptr [rax + rsi*0x1]
    0010345e  shl     esi, 0x18
    00103461  xor     esi, r10d
    00103464  mov     r10d, ebx
    00103467  movzx   ebx, bh
    0010346a  shr     r10d, 0x10
    0010346e  movzx   r10d, r10b
    00103472  movzx   r10d, byte ptr [rax + r10*0x1]
    00103477  shl     r10d, 0x10
    0010347b  xor     esi, r10d
    0010347e  movzx   r10d, byte ptr [rax + rbx*0x1]
    00103483  shl     r10d, 0x8
    00103487  xor     esi, r10d
    0010348a  mov     ebx, esi
    0010348c  xor     r11d, esi
    0010348f  mov     r10d, esi
    00103492  rol     ebx, 0x2
    00103495  ror     r10d, 0x8
    00103499  xor     r11d, ebx
    0010349c  mov     ebx, esi
    0010349e  ror     esi, 0xe
    001034a1  rol     ebx, 0xa
    001034a4  xor     r11d, ebx
    001034a7  mov     ebx, dword ptr [rcx + 0x38]
    001034aa  xor     r11d, esi
    001034ad  xor     ebx, r8d
    001034b0  xor     r10d, r11d
    001034b3  xor     ebx, edi
    001034b5  xor     ebx, r10d
    001034b8  mov     esi, ebx
    001034ba  movzx   r11d, bl
    001034be  shr     esi, 0x18
    001034c1  movzx   r11d, byte ptr [rax + r11*0x1]
    001034c6  movzx   esi, byte ptr [rax + rsi*0x1]
    001034ca  shl     esi, 0x18
    001034cd  xor     esi, r11d
    001034d0  mov     r11d, ebx
    001034d3  movzx   ebx, bh
    001034d6  shr     r11d, 0x10
    001034da  movzx   r11d, r11b
    001034de  movzx   r11d, byte ptr [rax + r11*0x1]
    001034e3  shl     r11d, 0x10
    001034e7  xor     esi, r11d
    001034ea  movzx   r11d, byte ptr [rax + rbx*0x1]
    001034ef  shl     r11d, 0x8
    001034f3  xor     esi, r11d
    001034f6  mov     ebx, esi
    001034f8  xor     r9d, esi
    001034fb  mov     r11d, esi
    001034fe  rol     ebx, 0x2
    00103501  ror     r11d, 0x8
    00103505  xor     r9d, ebx
    00103508  mov     ebx, esi
    0010350a  ror     esi, 0xe
    0010350d  rol     ebx, 0xa
    00103510  xor     r9d, ebx
    00103513  mov     ebx, dword ptr [rcx + 0x3c]
    00103516  xor     r9d, esi
    00103519  xor     ebx, edi
    0010351b  xor     r11d, r9d
    0010351e  xor     ebx, r10d
    00103521  xor     ebx, r11d
    00103524  mov     esi, ebx
    00103526  movzx   r9d, bl
    0010352a  shr     esi, 0x18
    0010352d  movzx   r9d, byte ptr [rax + r9*0x1]
    00103532  movzx   esi, byte ptr [rax + rsi*0x1]
    00103536  shl     esi, 0x18
    00103539  xor     esi, r9d
    0010353c  mov     r9d, ebx
    0010353f  movzx   ebx, bh
    00103542  shr     r9d, 0x10
    00103546  movzx   r9d, r9b
    0010354a  movzx   r9d, byte ptr [rax + r9*0x1]
    0010354f  shl     r9d, 0x10
    00103553  xor     esi, r9d
    00103556  movzx   r9d, byte ptr [rax + rbx*0x1]
    0010355b  shl     r9d, 0x8
    0010355f  xor     esi, r9d
    00103562  mov     ebx, esi
    00103564  xor     r8d, esi
    00103567  mov     r9d, esi
    0010356a  rol     ebx, 0x2
    0010356d  ror     r9d, 0x8
    00103571  xor     r8d, ebx
    00103574  mov     ebx, esi
    00103576  ror     esi, 0xe
    00103579  rol     ebx, 0xa
    0010357c  xor     r8d, ebx
    0010357f  mov     ebx, dword ptr [rcx + 0x40]
    00103582  xor     r8d, esi
    00103585  xor     r9d, r8d
    00103588  xor     ebx, r10d
    0010358b  xor     ebx, r11d
    0010358e  xor     ebx, r9d
    00103591  mov     esi, ebx
    00103593  movzx   r8d, bl
    00103597  shr     esi, 0x18
    0010359a  movzx   r8d, byte ptr [rax + r8*0x1]
    0010359f  movzx   esi, byte ptr [rax + rsi*0x1]
    001035a3  shl     esi, 0x18
    001035a6  xor     esi, r8d
    001035a9  mov     r8d, ebx
    001035ac  movzx   ebx, bh
    001035af  shr     r8d, 0x10
    001035b3  movzx   r8d, r8b
    001035b7  movzx   r8d, byte ptr [rax + r8*0x1]
    001035bc  shl     r8d, 0x10
    001035c0  xor     esi, r8d
    001035c3  movzx   r8d, byte ptr [rax + rbx*0x1]
    001035c8  shl     r8d, 0x8
    001035cc  xor     esi, r8d
    001035cf  mov     ebx, esi
    001035d1  xor     edi, esi
    001035d3  mov     r8d, esi
    001035d6  rol     ebx, 0x2
    001035d9  ror     r8d, 0x8
    001035dd  xor     edi, ebx
    001035df  mov     ebx, esi
    001035e1  ror     esi, 0xe
    001035e4  rol     ebx, 0xa
    001035e7  xor     edi, ebx
    001035e9  mov     ebx, dword ptr [rcx + 0x44]
    001035ec  xor     edi, esi
    001035ee  xor     ebx, r11d
    001035f1  xor     r8d, edi
    001035f4  xor     ebx, r9d
    001035f7  xor     ebx, r8d
    001035fa  mov     esi, ebx
    001035fc  movzx   edi, bl
    001035ff  shr     esi, 0x18
    00103602  movzx   edi, byte ptr [rax + rdi*0x1]
    00103606  movzx   esi, byte ptr [rax + rsi*0x1]
    0010360a  shl     esi, 0x18
    0010360d  xor     esi, edi
    0010360f  mov     edi, ebx
    00103611  movzx   ebx, bh
    00103614  shr     edi, 0x10
    00103617  movzx   edi, dil
    0010361b  movzx   edi, byte ptr [rax + rdi*0x1]
    0010361f  shl     edi, 0x10
    00103622  xor     esi, edi
    00103624  movzx   edi, byte ptr [rax + rbx*0x1]
    00103628  shl     edi, 0x8
    0010362b  xor     esi, edi
    0010362d  mov     edi, esi
    0010362f  mov     ebx, esi
    00103631  ror     edi, 0x8
    00103634  rol     ebx, 0x2
    00103637  xor     r10d, esi
    0010363a  xor     r10d, ebx
    0010363d  mov     ebx, esi
    0010363f  ror     esi, 0xe
    00103642  rol     ebx, 0xa
    00103645  xor     r10d, ebx
    00103648  mov     ebx, dword ptr [rcx + 0x48]
    0010364b  xor     r10d, esi
    0010364e  xor     ebx, r9d
    00103651  xor     edi, r10d
    00103654  xor     ebx, r8d
    00103657  xor     ebx, edi
    00103659  mov     esi, ebx
    0010365b  movzx   r10d, bl
    0010365f  shr     esi, 0x18
    00103662  movzx   r10d, byte ptr [rax + r10*0x1]
    00103667  movzx   esi, byte ptr [rax + rsi*0x1]
    0010366b  shl     esi, 0x18
    0010366e  xor     esi, r10d
    00103671  mov     r10d, ebx
    00103674  movzx   ebx, bh
    00103677  shr     r10d, 0x10
    0010367b  movzx   r10d, r10b
    0010367f  movzx   r10d, byte ptr [rax + r10*0x1]
    00103684  shl     r10d, 0x10
    00103688  xor     esi, r10d
    0010368b  movzx   r10d, byte ptr [rax + rbx*0x1]
    00103690  shl     r10d, 0x8
    00103694  xor     esi, r10d
    00103697  mov     ebx, esi
    00103699  xor     r11d, esi
    0010369c  mov     r10d, esi
    0010369f  rol     ebx, 0x2
    001036a2  ror     r10d, 0x8
    001036a6  xor     r11d, ebx
    001036a9  mov     ebx, esi
    001036ab  ror     esi, 0xe
    001036ae  rol     ebx, 0xa
    001036b1  xor     r11d, ebx
    001036b4  mov     ebx, dword ptr [rcx + 0x4c]
    001036b7  xor     r11d, esi
    001036ba  xor     ebx, r8d
    001036bd  xor     r10d, r11d
    001036c0  xor     ebx, edi
    001036c2  xor     ebx, r10d
    001036c5  mov     esi, ebx
    001036c7  movzx   r11d, bl
    001036cb  shr     esi, 0x18
    001036ce  movzx   r11d, byte ptr [rax + r11*0x1]
    001036d3  movzx   esi, byte ptr [rax + rsi*0x1]
    001036d7  shl     esi, 0x18
    001036da  xor     esi, r11d
    001036dd  mov     r11d, ebx
    001036e0  movzx   ebx, bh
    001036e3  shr     r11d, 0x10
    001036e7  movzx   r11d, r11b
    001036eb  movzx   r11d, byte ptr [rax + r11*0x1]
    001036f0  shl     r11d, 0x10
    001036f4  xor     esi, r11d
    001036f7  movzx   r11d, byte ptr [rax + rbx*0x1]
    001036fc  shl     r11d, 0x8
    00103700  xor     esi, r11d
    00103703  mov     ebx, esi
    00103705  xor     r9d, esi
    00103708  mov     r11d, esi
    0010370b  rol     ebx, 0x2
    0010370e  ror     r11d, 0x8
    00103712  xor     r9d, ebx
    00103715  mov     ebx, esi
    00103717  ror     esi, 0xe
    0010371a  rol     ebx, 0xa
    0010371d  xor     r9d, ebx
    00103720  mov     ebx, dword ptr [rcx + 0x50]
    00103723  xor     r9d, esi
    00103726  xor     ebx, edi
    00103728  xor     r11d, r9d
    0010372b  xor     ebx, r10d
    0010372e  xor     ebx, r11d
    00103731  mov     esi, ebx
    00103733  movzx   r9d, bl
    00103737  shr     esi, 0x18
    0010373a  movzx   r9d, byte ptr [rax + r9*0x1]
    0010373f  movzx   esi, byte ptr [rax + rsi*0x1]
    00103743  shl     esi, 0x18
    00103746  xor     esi, r9d
    00103749  mov     r9d, ebx
    0010374c  movzx   ebx, bh
    0010374f  shr     r9d, 0x10
    00103753  movzx   r9d, r9b
    00103757  movzx   r9d, byte ptr [rax + r9*0x1]
    0010375c  shl     r9d, 0x10
    00103760  xor     esi, r9d
    00103763  movzx   r9d, byte ptr [rax + rbx*0x1]
    00103768  shl     r9d, 0x8
    0010376c  xor     esi, r9d
    0010376f  mov     ebx, esi
    00103771  xor     r8d, esi
    00103774  mov     r9d, esi
    00103777  rol     ebx, 0x2
    0010377a  ror     r9d, 0x8
    0010377e  xor     r8d, ebx
    00103781  mov     ebx, esi
    00103783  rol     ebx, 0xa
    00103786  xor     r8d, ebx
    00103789  mov     ebx, dword ptr [rcx + 0x54]
    0010378c  ror     esi, 0xe
    0010378f  xor     r8d, esi
    00103792  xor     ebx, r10d
    00103795  xor     r9d, r8d
    00103798  xor     ebx, r11d
    0010379b  xor     ebx, r9d
    0010379e  mov     esi, ebx
    001037a0  movzx   r8d, bl
    001037a4  shr     esi, 0x18
    001037a7  movzx   r8d, byte ptr [rax + r8*0x1]
    001037ac  movzx   esi, byte ptr [rax + rsi*0x1]
    001037b0  shl     esi, 0x18
    001037b3  xor     esi, r8d
    001037b6  mov     r8d, ebx
    001037b9  movzx   ebx, bh
    001037bc  shr     r8d, 0x10
    001037c0  movzx   r8d, r8b
    001037c4  movzx   r8d, byte ptr [rax + r8*0x1]
    001037c9  shl     r8d, 0x10
    001037cd  xor     esi, r8d
    001037d0  movzx   r8d, byte ptr [rax + rbx*0x1]
    001037d5  shl     r8d, 0x8
    001037d9  xor     esi, r8d
    001037dc  mov     ebx, esi
    001037de  xor     edi, esi
    001037e0  mov     r8d, esi
    001037e3  rol     ebx, 0x2
    001037e6  ror     r8d, 0x8
    001037ea  xor     edi, ebx
    001037ec  mov     ebx, esi
    001037ee  ror     esi, 0xe
    001037f1  rol     ebx, 0xa
    001037f4  xor     edi, ebx
    001037f6  mov     ebx, dword ptr [rcx + 0x58]
    001037f9  xor     edi, esi
    001037fb  xor     ebx, r11d
    001037fe  xor     r8d, edi
    00103801  xor     ebx, r9d
    00103804  xor     ebx, r8d
    00103807  mov     esi, ebx
    00103809  movzx   edi, bl
    0010380c  shr     esi, 0x18
    0010380f  movzx   esi, byte ptr [rax + rsi*0x1]
    00103813  movzx   edi, byte ptr [rax + rdi*0x1]
    00103817  shl     esi, 0x18
    0010381a  xor     esi, edi
    0010381c  mov     edi, ebx
    0010381e  movzx   ebx, bh
    00103821  shr     edi, 0x10
    00103824  movzx   edi, dil
    00103828  movzx   edi, byte ptr [rax + rdi*0x1]
    0010382c  shl     edi, 0x10
    0010382f  xor     esi, edi
    00103831  movzx   edi, byte ptr [rax + rbx*0x1]
    00103835  shl     edi, 0x8
    00103838  xor     esi, edi
    0010383a  mov     ebx, esi
    0010383c  xor     r10d, esi
    0010383f  mov     edi, esi
    00103841  rol     ebx, 0x2
    00103844  ror     edi, 0x8
    00103847  xor     r10d, ebx
    0010384a  mov     ebx, esi
    0010384c  ror     esi, 0xe
    0010384f  rol     ebx, 0xa
    00103852  xor     r10d, ebx
    00103855  mov     ebx, dword ptr [rcx + 0x5c]
    00103858  xor     r10d, esi
    0010385b  xor     ebx, r9d
    0010385e  xor     edi, r10d
    00103861  xor     ebx, r8d
    00103864  xor     ebx, edi
    00103866  mov     esi, ebx
    00103868  movzx   r10d, bl
    0010386c  shr     esi, 0x18
    0010386f  movzx   r10d, byte ptr [rax + r10*0x1]
    00103874  movzx   esi, byte ptr [rax + rsi*0x1]
    00103878  shl     esi, 0x18
    0010387b  xor     esi, r10d
    0010387e  mov     r10d, ebx
    00103881  movzx   ebx, bh
    00103884  shr     r10d, 0x10
    00103888  movzx   r10d, r10b
    0010388c  movzx   r10d, byte ptr [rax + r10*0x1]
    00103891  shl     r10d, 0x10
    00103895  xor     esi, r10d
    00103898  movzx   r10d, byte ptr [rax + rbx*0x1]
    0010389d  shl     r10d, 0x8
    001038a1  xor     esi, r10d
    001038a4  mov     ebx, esi
    001038a6  xor     r11d, esi
    001038a9  mov     r10d, esi
    001038ac  rol     ebx, 0x2
    001038af  ror     r10d, 0x8
    001038b3  xor     r11d, ebx
    001038b6  mov     ebx, esi
    001038b8  ror     esi, 0xe
    001038bb  rol     ebx, 0xa
    001038be  xor     r11d, ebx
    001038c1  mov     ebx, dword ptr [rcx + 0x60]
    001038c4  xor     r11d, esi
    001038c7  xor     r10d, r11d
    001038ca  xor     ebx, r8d
    001038cd  xor     ebx, edi
    001038cf  xor     ebx, r10d
    001038d2  mov     esi, ebx
    001038d4  movzx   r11d, bl
    001038d8  shr     esi, 0x18
    001038db  movzx   r11d, byte ptr [rax + r11*0x1]
    001038e0  movzx   esi, byte ptr [rax + rsi*0x1]
    001038e4  shl     esi, 0x18
    001038e7  xor     esi, r11d
    001038ea  mov     r11d, ebx
    001038ed  movzx   ebx, bh
    001038f0  shr     r11d, 0x10
    001038f4  movzx   r11d, r11b
    001038f8  movzx   r11d, byte ptr [rax + r11*0x1]
    001038fd  shl     r11d, 0x10
    00103901  xor     esi, r11d
    00103904  movzx   r11d, byte ptr [rax + rbx*0x1]
    00103909  shl     r11d, 0x8
    0010390d  xor     esi, r11d
    00103910  mov     ebx, esi
    00103912  xor     r9d, esi
    00103915  mov     r11d, esi
    00103918  rol     ebx, 0x2
    0010391b  ror     r11d, 0x8
    0010391f  xor     r9d, ebx
    00103922  mov     ebx, esi
    00103924  ror     esi, 0xe
    00103927  rol     ebx, 0xa
    0010392a  xor     r9d, ebx
    0010392d  mov     ebx, dword ptr [rcx + 0x64]
    00103930  xor     r9d, esi
    00103933  xor     ebx, edi
    00103935  xor     r11d, r9d
    00103938  xor     ebx, r10d
    0010393b  xor     ebx, r11d
    0010393e  mov     esi, ebx
    00103940  movzx   r9d, bl
    00103944  shr     esi, 0x18
    00103947  movzx   r9d, byte ptr [rax + r9*0x1]
    0010394c  movzx   esi, byte ptr [rax + rsi*0x1]
    00103950  shl     esi, 0x18
    00103953  xor     esi, r9d
    00103956  mov     r9d, ebx
    00103959  movzx   ebx, bh
    0010395c  shr     r9d, 0x10
    00103960  movzx   r9d, r9b
    00103964  movzx   r9d, byte ptr [rax + r9*0x1]
    00103969  shl     r9d, 0x10
    0010396d  xor     esi, r9d
    00103970  movzx   r9d, byte ptr [rax + rbx*0x1]
    00103975  shl     r9d, 0x8
    00103979  xor     esi, r9d
    0010397c  mov     r9d, esi
    0010397f  mov     ebx, esi
    00103981  ror     r9d, 0x8
    00103985  rol     ebx, 0x2
    00103988  xor     r8d, esi
    0010398b  xor     r8d, ebx
    0010398e  mov     ebx, esi
    00103990  ror     esi, 0xe
    00103993  rol     ebx, 0xa
    00103996  xor     r8d, ebx
    00103999  mov     ebx, dword ptr [rcx + 0x68]
    0010399c  xor     r8d, esi
    0010399f  xor     ebx, r10d
    001039a2  xor     r9d, r8d
    001039a5  xor     ebx, r11d
    001039a8  xor     ebx, r9d
    001039ab  mov     esi, ebx
    001039ad  movzx   r8d, bl
    001039b1  shr     esi, 0x18
    001039b4  movzx   r8d, byte ptr [rax + r8*0x1]
    001039b9  movzx   esi, byte ptr [rax + rsi*0x1]
    001039bd  shl     esi, 0x18
    001039c0  xor     esi, r8d
    001039c3  mov     r8d, ebx
    001039c6  movzx   ebx, bh
    001039c9  shr     r8d, 0x10
    001039cd  movzx   r8d, r8b
    001039d1  movzx   r8d, byte ptr [rax + r8*0x1]
    001039d6  shl     r8d, 0x10
    001039da  xor     esi, r8d
    001039dd  movzx   r8d, byte ptr [rax + rbx*0x1]
    001039e2  shl     r8d, 0x8
    001039e6  xor     esi, r8d
    001039e9  mov     ebx, esi
    001039eb  xor     edi, esi
    001039ed  mov     r8d, esi
    001039f0  rol     ebx, 0x2
    001039f3  ror     r8d, 0x8
    001039f7  xor     edi, ebx
    001039f9  mov     ebx, esi
    001039fb  ror     esi, 0xe
    001039fe  rol     ebx, 0xa
    00103a01  xor     edi, ebx
    00103a03  mov     ebx, dword ptr [rcx + 0x6c]
    00103a06  xor     edi, esi
    00103a08  xor     ebx, r11d
    00103a0b  xor     r8d, edi
    00103a0e  xor     ebx, r9d
    00103a11  xor     ebx, r8d
    00103a14  mov     esi, ebx
    00103a16  movzx   edi, bl
    00103a19  shr     esi, 0x18
    00103a1c  movzx   edi, byte ptr [rax + rdi*0x1]
    00103a20  movzx   esi, byte ptr [rax + rsi*0x1]
    00103a24  shl     esi, 0x18
    00103a27  xor     esi, edi
    00103a29  mov     edi, ebx
    00103a2b  movzx   ebx, bh
    00103a2e  shr     edi, 0x10
    00103a31  movzx   edi, dil
    00103a35  movzx   edi, byte ptr [rax + rdi*0x1]
    00103a39  shl     edi, 0x10
    00103a3c  xor     esi, edi
    00103a3e  movzx   edi, byte ptr [rax + rbx*0x1]
    00103a42  shl     edi, 0x8
    00103a45  xor     esi, edi
    00103a47  mov     ebx, esi
    00103a49  xor     r10d, esi
    00103a4c  mov     edi, esi
    00103a4e  rol     ebx, 0x2
    00103a51  ror     edi, 0x8
    00103a54  xor     r10d, ebx
    00103a57  mov     ebx, esi
    00103a59  ror     esi, 0xe
    00103a5c  rol     ebx, 0xa
    00103a5f  xor     r10d, ebx
    00103a62  mov     ebx, dword ptr [rcx + 0x70]
    00103a65  xor     r10d, esi
    00103a68  xor     ebx, r9d
    00103a6b  xor     edi, r10d
    00103a6e  xor     ebx, r8d
    00103a71  xor     ebx, edi
    00103a73  mov     esi, ebx
    00103a75  movzx   r10d, bl
    00103a79  shr     esi, 0x18
    00103a7c  movzx   r10d, byte ptr [rax + r10*0x1]
    00103a81  movzx   esi, byte ptr [rax + rsi*0x1]
    00103a85  shl     esi, 0x18
    00103a88  xor     esi, r10d
    00103a8b  mov     r10d, ebx
    00103a8e  movzx   ebx, bh
    00103a91  shr     r10d, 0x10
    00103a95  movzx   r10d, r10b
    00103a99  movzx   r10d, byte ptr [rax + r10*0x1]
    00103a9e  shl     r10d, 0x10
    00103aa2  xor     esi, r10d
    00103aa5  movzx   r10d, byte ptr [rax + rbx*0x1]
    00103aaa  shl     r10d, 0x8
    00103aae  xor     esi, r10d
    00103ab1  mov     ebx, esi
    00103ab3  xor     r11d, esi
    00103ab6  mov     r10d, esi
    00103ab9  rol     ebx, 0x2
    00103abc  ror     r10d, 0x8
    00103ac0  xor     r11d, ebx
    00103ac3  mov     ebx, esi
    00103ac5  rol     ebx, 0xa
    00103ac8  xor     r11d, ebx
    00103acb  mov     ebx, dword ptr [rcx + 0x74]
    00103ace  ror     esi, 0xe
    00103ad1  xor     r11d, esi
    00103ad4  xor     ebx, r8d
    00103ad7  xor     r10d, r11d
    00103ada  xor     ebx, edi
    00103adc  xor     ebx, r10d
    00103adf  mov     esi, ebx
    00103ae1  movzx   r11d, bl
    00103ae5  shr     esi, 0x18
    00103ae8  movzx   r11d, byte ptr [rax + r11*0x1]
    00103aed  movzx   esi, byte ptr [rax + rsi*0x1]
    00103af1  shl     esi, 0x18
    00103af4  xor     esi, r11d
    00103af7  mov     r11d, ebx
    00103afa  movzx   ebx, bh
    00103afd  shr     r11d, 0x10
    00103b01  movzx   r11d, r11b
    00103b05  movzx   r11d, byte ptr [rax + r11*0x1]
    00103b0a  shl     r11d, 0x10
    00103b0e  xor     esi, r11d
    00103b11  movzx   r11d, byte ptr [rax + rbx*0x1]
    00103b16  shl     r11d, 0x8
    00103b1a  xor     esi, r11d
    00103b1d  mov     r11d, esi
    00103b20  xor     r9d, esi
    00103b23  mov     ebx, esi
    00103b25  rol     r11d, 0x2
    00103b29  ror     ebx, 0x8
    00103b2c  xor     r9d, r11d
    00103b2f  mov     r11d, esi
    00103b32  ror     esi, 0xe
    00103b35  rol     r11d, 0xa
    00103b39  xor     r9d, r11d
    00103b3c  xor     r9d, esi
    00103b3f  xor     ebx, r9d
    00103b42  mov     r9d, dword ptr [rcx + 0x78]
    00103b46  xor     r9d, edi
    00103b49  xor     r9d, r10d
    00103b4c  xor     r9d, ebx
    00103b4f  mov     esi, r9d
    00103b52  movzx   r11d, r9b
    00103b56  mov     edx, r9d
    00103b59  shr     esi, 0x18
    00103b5c  movzx   r11d, byte ptr [rax + r11*0x1]
    00103b61  movzx   edx, dh
    00103b64  movzx   esi, byte ptr [rax + rsi*0x1]
    00103b68  shl     esi, 0x18
    00103b6b  xor     esi, r11d
    00103b6e  mov     r11d, r9d
    00103b71  movzx   r9d, byte ptr [rax + rdx*0x1]
    00103b76  shr     r11d, 0x10
    00103b7a  movzx   r11d, r11b
    00103b7e  movzx   r11d, byte ptr [rax + r11*0x1]
    00103b83  shl     r11d, 0x10
    00103b87  xor     esi, r11d
    00103b8a  shl     r9d, 0x8
    00103b8e  mov     r11d, r10d
    00103b91  xor     esi, r9d
    00103b94  mov     r9d, esi
    00103b97  xor     r8d, esi
    00103b9a  mov     r13d, esi
    00103b9d  rol     r9d, 0x2
    00103ba1  ror     r13d, 0x8
    00103ba5  xor     r8d, r9d
    00103ba8  mov     r9d, esi
    00103bab  ror     esi, 0xe
    00103bae  rol     r9d, 0xa
    00103bb2  xor     r8d, r9d
    00103bb5  mov     r9d, r10d
    00103bb8  xor     r8d, esi
    00103bbb  mov     esi, dword ptr [rcx + 0x7c]
    00103bbe  xor     r13d, r8d
    00103bc1  xor     esi, r10d
    00103bc4  mov     r14d, r13d
    00103bc7  mov     r12d, r13d
    00103bca  xor     esi, ebx
    00103bcc  xor     esi, r13d
    00103bcf  mov     ecx, esi
    00103bd1  movzx   r8d, sil
    00103bd5  mov     edx, esi
    00103bd7  shr     ecx, 0x18
    00103bda  movzx   r8d, byte ptr [rax + r8*0x1]
    00103bdf  movzx   ecx, byte ptr [rax + rcx*0x1]
    00103be3  shl     ecx, 0x18
    00103be6  xor     ecx, r8d
    00103be9  mov     r8d, esi
    00103bec  movzx   esi, dh
    00103bef  mov     edx, r13d
    00103bf2  shr     r8d, 0x10
    00103bf6  movzx   edx, dh
    00103bf9  movzx   r8d, r8b
    00103bfd  movzx   r8d, byte ptr [rax + r8*0x1]
    00103c02  movzx   eax, byte ptr [rax + rsi*0x1]
    00103c06  shl     r8d, 0x10
    00103c0a  shl     eax, 0x8
    00103c0d  xor     ecx, r8d
    00103c10  mov     r8d, ebx
    00103c13  xor     eax, ecx
    00103c15  mov     ecx, eax
    00103c17  xor     edi, eax
    00103c19  mov     ebp, eax
    00103c1b  rol     ecx, 0x2
    00103c1e  ror     ebp, 0x8
    00103c21  xor     edi, ecx
    00103c23  mov     ecx, eax
    00103c25  ror     eax, 0xe
    00103c28  rol     ecx, 0xa
    00103c2b  xor     edi, ecx
    00103c2d  movzx   ecx, r13b
    00103c31  xor     edi, eax
    00103c33  xor     ebp, edi
    00103c35  mov     edi, ebx
    00103c37  mov     esi, ebp
    00103c39  mov     eax, ebp
    00103c3b  shr     esi, 0x18
    00103c3e  shl     rcx, 0x8
    00103c42  shr     r14d, 0x10
    00103c46  or      rcx, rdx
    00103c49  shr     r12d, 0x18
    00103c4d  mov     edx, ebp
    00103c4f  movzx   r14d, r14b
    00103c53  shl     rcx, 0x8
    00103c57  movzx   r12d, r12b
    00103c5b  movzx   esi, sil
    00103c5f  shr     eax, 0x10
    00103c62  or      rcx, r14
    00103c65  shr     r11d, 0x10
    00103c69  shl     rcx, 0x8
    00103c6d  movzx   eax, al
    00103c70  movzx   r11d, r11b
    00103c74  shr     r9d, 0x18
    00103c78  shr     r8d, 0x10
    00103c7c  or      rcx, r12
    00103c7f  movzx   r12d, bpl
    00103c83  movzx   ebp, dh
    00103c86  shl     rcx, 0x8
    00103c8a  mov     edx, r10d
    00103c8d  movzx   r9d, r9b
    00103c91  movzx   r8d, r8b
    00103c95  or      rcx, r12
    00103c98  movzx   edx, dh
    00103c9b  shr     edi, 0x18
    00103c9e  shl     rcx, 0x8
    00103ca2  movzx   edi, dil
    00103ca6  or      rcx, rbp
    00103ca9  shl     rcx, 0x8
    00103cad  or      rcx, rax
    00103cb0  movzx   eax, r10b
    00103cb4  shl     rax, 0x8
    00103cb8  shl     rcx, 0x8
    00103cbc  or      rax, rdx
    00103cbf  shl     rax, 0x8
    00103cc3  or      rax, r11
    00103cc6  shl     rax, 0x8
    00103cca  or      rax, r9
    00103ccd  movzx   r9d, bl
    00103cd1  movzx   ebx, bh
    00103cd4  shl     rax, 0x8
    00103cd8  or      rax, r9
    00103cdb  shl     rax, 0x8
    00103cdf  or      rax, rbx
    00103ce2  shl     rax, 0x8
    00103ce6  or      rax, r8
    00103ce9  or      rcx, rsi
    00103cec  shl     rax, 0x8
    00103cf0  mov     qword ptr [rsp + -0x18], rcx
    00103cf5  or      rax, rdi
    00103cf8  mov     qword ptr [rsp + -0x10], rax
    00103cfd  movdqa  xmm0, xmmword ptr [rsp + -0x18]
    00103d03  movups  xmmword ptr [r15], xmm0
    00103d07  pop     rbx
    00103d08  pop     rbp
    00103d09  pop     r12
    00103d0b  pop     r13
    00103d0d  pop     r14
    00103d0f  pop     r15
    00103d11  ret     
