# Ma nguon 5 -- bao cao ca nam (du lieu va main)
.data
reading: .word 930, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)
# year_report: $a0 = dia chi reading, $a1 = so thang
#   in tung thang, tra ve $v0 = tong dien nang
# Khung ngan xep 24 byte:
#   0($sp)=$ra  4=$s0 (nen reading)  8=$s1 (n)  12=$s2 (i)
#   16=$s3 (dien nang thang)  20=$s4 (tong)
year_report:
  addi $sp, $sp, -24    # cap phat khung
  sw   $ra, 0($sp)
  sw   $s0, 4($sp)
  sw   $s1, 8($sp)
  sw   $s2, 12($sp)
  sw   $s3, 16($sp)
  sw   $s4, 20($sp)
  add  $s0, $a0, $zero  # $s0 = dia chi nen reading
  add  $s1, $a1, $zero  # $s1 = so thang n
  li   $s2, 0           # i = 0
  li   $s4, 0           # tong = 0
Loop:
  beq  $s2, $s1, Done   # thoat neu i == n
  sll  $t0, $s2, 2      # $t0 = i * 4
  add  $t0, $t0, $s0    # $t0 = dia chi reading[i]
  lw   $a0, 0($t0)      # reading[i]
  lw   $a1, 4($t0)      # reading[i+1]
  jal  usage            # $v0 = dien nang thang i
  add  $s3, $v0, $zero  # giu dien nang cua thang
  add  $s4, $s4, $s3    # cong vao tong
  add  $a0, $s3, $zero
  jal  tier             # $v0 = bac gia
  add  $a2, $v0, $zero  # $a2 = bac
  addi $a0, $s2, 1      # $a0 = thang (1..12)
  add  $a1, $s3, $zero  # $a1 = dien nang
  jal  print_line
  addi $s2, $s2, 1      # i = i + 1
  j    Loop
Done:
  add  $v0, $s4, $zero  # tra ve tong
  lw   $ra, 0($sp)
  lw   $s0, 4($sp)
  lw   $s1, 8($sp)
  lw   $s2, 12($sp)
  lw   $s3, 16($sp)
  lw   $s4, 20($sp)
  addi $sp, $sp, 24     # giai phong khung
  jr   $ra
usage:
  sub  $v0, $a1, $a0
  jr   $ra
tier:
  slti $t0, $a0, 101    # kWh < 101 (0-100)?
  bne  $t0, $zero, bac1
  slti $t0, $a0, 151    # kWh < 151 (101-150)?
  bne  $t0, $zero, bac2
  slti $t0, $a0, 201    # kWh < 201 (151-200)?
  bne  $t0, $zero, bac3
  li   $v0, 4           # tu 201 tro len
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
# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra
