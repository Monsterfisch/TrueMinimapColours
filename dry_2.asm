use32
org 0x30000000
PAD = 0x30000160
  call PAD
  lea esi, [ebx + 0x4E244]
  ret
