# Ma nguon 3 -- thu tuc triple
.data
msg: .asciiz "Tong ca nam: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 1995        # tong dien nang ca nam
  li   $a0, 95          # dien nang thang 1
  jal  triple
  add  $a0, $v0, $zero  # in 3 lan dien nang thang 1
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $s0, $zero  # in tong ca nam
  syscall
  li   $v0, 10
  syscall
# triple: $a0 = x, tra ve $v0 = 3x
triple:
  addi $sp, $sp, -4     # c?p phát 4 byte trên ng?n x?p
  sw   $s0, 0($sp)      # c?t $s0 c? (1995) vào ô nh? ?ó
  add  $s0, $a0, $a0    # $s0 = 2x
  add  $v0, $s0, $a0    # $v0 = 3x
  lw   $s0, 0($sp)      # khôi ph?c $s0 c?
  addi $sp, $sp, 4      # tr? l?i ng?n x?p
  jr   $ra