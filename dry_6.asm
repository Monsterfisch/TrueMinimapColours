use32
org 0x30000000
SURFACE = 0x2354794
PITCH = 0x2354798
DOT_SIZE = 0x2
DOT_BACK = 0x0
  push edi
  lea edi, [ecx + eax*2]
  pushad
  mov eax, edi
  sub eax, [SURFACE]
  xor edx, edx
  div dword [PITCH]
  shr edx, 1
  mov esi, [ebp - 0x58]
  movzx ebp, word [ebp + 0x14]
  sub edx, DOT_BACK
  mov ecx, edx
  add edx, DOT_SIZE - 1
  mov ebx, [esi + 0x28]
  cmp ecx, ebx
  jge tmc_x0
  mov ecx, ebx
tmc_x0:
  add ebx, [esi + 0x18]
  dec ebx
  cmp edx, ebx
  jle tmc_x1
  mov edx, ebx
tmc_x1:
  cmp ecx, edx
  jg tmc_done
  sub eax, DOT_BACK
  lea ebx, [eax + DOT_SIZE - 1]
  mov edi, [esi + 0x2C]
  cmp eax, edi
  jge tmc_y0
  mov eax, edi
tmc_y0:
  add edi, [esi + 0x1C]
  dec edi
  cmp ebx, edi
  jle tmc_y1
  mov ebx, edi
tmc_y1:
  sub edx, ecx
  inc edx
  push edx
  push ecx
tmc_row:
  cmp eax, ebx
  jg tmc_rows_done
  push eax
  mul dword [PITCH]
  add eax, [SURFACE]
  mov edi, [esp + 4]
  lea edi, [eax + edi*2]
  mov ecx, [esp + 8]
  mov eax, ebp
  cld
  rep stosw
  pop eax
  inc eax
  jmp tmc_row
tmc_rows_done:
  add esp, 8
tmc_done:
  popad
  pop edi
  mov di, [ebp + 0x14]
  mov [ecx + eax*2], di
  ret
