use32
org 0x30000000
HEIGHT_TOP = 0xC8
HEIGHTS = 0x27C6138
SHADE_MAX = 0x2D
HILL = 0x96
TILES = 0x13A10
BRIGHTNESS = 0x6E
RESUME = 0x4B5E53
FACTORS = 0x300002C0
HEIGHT_BOOST = 0x32
  mov [esp + 0x78], eax
  mov edi, [ecx*4 + FACTORS]
  push eax
  push edx
  push ebx
  mov eax, esi
  cmp eax, HEIGHT_TOP
  jbe tmc_low
  mov eax, HEIGHT_TOP
tmc_low:
  imul eax, eax, HEIGHT_BOOST
  xor edx, edx
  mov ecx, HEIGHT_TOP
  div ecx
  add eax, BRIGHTNESS
  mov ebx, eax
  mov ecx, [esp + 0x28 + 12]
  mov eax, [ecx - 4]
  cmp eax, TILES
  jae tmc_left_own
  movzx edx, byte [eax + HEIGHTS]
  jmp tmc_left_done
tmc_left_own:
  mov edx, esi
tmc_left_done:
  mov eax, [ecx - 401*4]
  cmp eax, TILES
  jae tmc_up_own
  movzx eax, byte [eax + HEIGHTS]
  jmp tmc_up_done
tmc_up_own:
  mov eax, esi
tmc_up_done:
  add edx, eax
  mov eax, esi
  add eax, eax
  sub eax, edx
  imul eax, eax, HILL
  cdq
  mov ecx, 40
  idiv ecx
  cmp eax, SHADE_MAX
  jle tmc_s1
  mov eax, SHADE_MAX
tmc_s1:
  mov ecx, eax
  neg ecx
  cmp ecx, SHADE_MAX
  jle tmc_s2
  xor eax, eax
  sub eax, SHADE_MAX
tmc_s2:
  add ebx, eax
  cmp ebx, 10
  jge tmc_s3
  mov ebx, 10
tmc_s3:
  mov eax, ebx
  imul eax, edi
  xor edx, edx
  mov ecx, 100
  div ecx
  mov edi, eax
  pop ebx
  pop edx
  pop eax
  cmp dword [esp + 0x10], 0
  jmp RESUME
