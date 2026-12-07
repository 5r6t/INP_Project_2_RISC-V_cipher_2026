# Original work of Ondrej Kvapil, all rights reserved

msg:
  .asciiz "ondrejkvapil"
result:
  .zero 128

  la t0, msg
  la t1, result
  li t4, 26
loop:
  lb t2, 0(t0)
  beq t2, zero, done
  
  # a
  li t3, 97
  beq t2, t3, change
  # e
  li t3, 101
  beq t2, t3, change
  # i
  li t3, 105
  beq t2, t3, change
  # o
  li t3, 111
  beq t2, t3, change
  # u
  li t3, 117
  beq t2, t3, change
  # y
  li t3, 121
  beq t2, t3, change

  addi t4, t2, -96 
  j store
  
change:
  add t2, t4, t2
  li t3, 122
  bge t3, t2, store
  addi t2, t2, -26
  
store:
  sb t2, 0(t1)
  addi t0, t0, 1
  addi t1, t1, 1
  j loop
done: