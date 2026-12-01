# Operations/edge cases absent from the handout examples.
addi t0, x0, -1
addi t1, x0, 85
and t2, t0, t1
or t3, t1, t0
sw t2, 24(x0)
sw t3, 28(x0)
slli t4, t0, 31
sw t4, 32(x0)
addi x0, x0, 123
sw x0, 36(x0)
addi t5, x0, -2
mul t6, t5, t1
sw t6, 40(x0)
beq t0, t1, fail
bne t0, t0, fail
# At address 64 JALR uses odd target 73, clears bit 0 to reach 72.
addi t2, x0, 73
jalr t2, 0(t2)
jal x0, fail
sw t2, 44(x0)
addi t3, x0, 1
sw t3, 48(x0)
jal x0, venus_exit
fail:
sw x0, 48(x0)
jal x0, venus_exit
venus_exit:
addi a0, x0, 10
ecall
