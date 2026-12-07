# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  move $a0, $v0         # dat tham so: $a0 = kWh
  jal  tier             # goi tier, ket qua tra ve o $v0
  move $s0, $v0         # cat ket qua truoc khi li $v0, 4 ghi de
  li   $v0, 4
  la   $a0, msg
  syscall               # in "Bac: "
  li   $v0, 1
  move $a0, $s0
  syscall               # in bac gia
  li   $v0, 10
  syscall

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  slti $t0, $a0, 101    # kWh < 101 (tuc 0-100)?
  bne  $t0, $zero, bac1
  slti $t0, $a0, 151    # kWh < 151 (tuc 101-150)?
  bne  $t0, $zero, bac2
  slti $t0, $a0, 201    # kWh < 201 (tuc 151-200)?
  bne  $t0, $zero, bac3
  li   $v0, 4           # con lai: tu 201 tro len
  jr   $ra
bac1:
  li   $v0, 1
  jr   $ra
bac2:
  li   $v0, 2
  jr   $ra
bac3:
  li   $v0, 3
  jr   $ra
