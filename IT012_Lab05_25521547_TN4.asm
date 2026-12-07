# Ma nguon 7 -- sum2: $v0 = tier($a0) + tier($a1)
sum2:
  addi $sp, $sp, -4
  sw   $ra, 0($sp)
  jal  tier
  add  $s0, $v0, $zero
  add  $a0, $a1, $zero
  jal  tier
  add  $v0, $s0, $v0
  lw   $ra, 0($sp)
  jr   $ra
