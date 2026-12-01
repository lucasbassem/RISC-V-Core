addi sp, x0, 1024
# sp is initialized to 1024 by processor reset.
addi a0, x0, 12
jal ra, fact
sw a0, 0(x0)
jal x0, venus_exit
fact:
addi sp, sp, -8
sw ra, 4(sp)
sw a0, 0(sp)
addi a0, a0, -1
bne a0, x0, else
addi a0, x0, 1
addi sp, sp, 8
jalr x0, 0(ra)
else:
jal ra, fact
addi t0, a0, 0
lw a0, 0(sp)
lw ra, 4(sp)
addi sp, sp, 8
mul a0, a0, t0
jalr x0, 0(ra)

venus_exit:
addi a0, x0, 10
ecall
