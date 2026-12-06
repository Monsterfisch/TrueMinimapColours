use32
org 0x30000000
PIXFMT = 0xF9880C
SCRATCH = 0x30000400
ADD_NEW = 0x4B63DB
SETID = 0x3000040C
DONE = 0x4B63F1
  mov eax, [SETID]
  or eax, 0x8000
  mov [esp + 0x18 + 0x1FE], ax
  cmp ebx, 0xFF
  jl ADD_NEW
  push ebx
  push ebp
  push esi
  push edx
  mov eax, ecx
  cmp dword [PIXFMT], 0x565
  jne tmc_t555
  shr eax, 1
  and eax, 0x7FE0
  and ecx, 0x1F
  or eax, ecx
tmc_t555:
  mov ecx, eax
  shr ecx, 10
  and ecx, 31
  mov [SCRATCH], ecx
  mov ecx, eax
  shr ecx, 5
  and ecx, 31
  mov [SCRATCH + 4], ecx
  and eax, 31
  mov [SCRATCH + 8], eax
  mov ebp, 0x7FFFFFFF
  xor edi, edi
  xor edx, edx
tmc_next:
  movzx eax, word [esp + edx*2 + 0x28]
  cmp dword [PIXFMT], 0x565
  jne tmc_c555
  mov ecx, eax
  shr eax, 1
  and eax, 0x7FE0
  and ecx, 0x1F
  or eax, ecx
tmc_c555:
  mov ecx, eax
  shr ecx, 10
  and ecx, 31
  sub ecx, [SCRATCH]
  imul ecx, ecx
  lea ebx, [ecx + ecx*2]
  mov ecx, eax
  shr ecx, 5
  and ecx, 31
  sub ecx, [SCRATCH + 4]
  imul ecx, ecx
  lea ebx, [ebx + ecx*4]
  mov ecx, eax
  and ecx, 31
  sub ecx, [SCRATCH + 8]
  imul ecx, ecx
  lea ebx, [ebx + ecx*2]
  cmp ebx, ebp
  jae tmc_worse
  mov ebp, ebx
  mov edi, edx
tmc_worse:
  add edx, 1
  cmp edx, 0xFF
  jl tmc_next
  mov eax, edi
  pop edx
  pop esi
  pop ebp
  pop ebx
  mov [edx + ebp], al
  jmp DONE
