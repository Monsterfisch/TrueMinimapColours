use32
org 0x30000000
MAPSIZE = 0x2A7B114
RESUME = 0x4B67FA
PAD = 0x30000000
  cmp dword [esp + 4], 0
  jne tmc_orig
  cmp dword [esp + 8], 0x64
  jne tmc_orig
  call PAD
tmc_orig:
  cmp dword [MAPSIZE], 0xC8
  jmp RESUME
