# Meaningful additional program: sum integers 1 through 10 = 55.
# The BNE loop takes the backward branch 9 times and falls through once.
# BEQ verifies the sum and selects a stored pass/fail indicator.
addi t0, x0, 10
addi t1, x0, 0
loop:
add t1, t1, t0
addi t0, t0, -1
bne t0, x0, loop
sw t1, 16(x0)
addi t2, x0, 55
beq t1, t2, success
sw x0, 20(x0)
jal x0, done
success:
addi t3, x0, 1
sw t3, 20(x0)
done:
jal x0, venus_exit
venus_exit:
addi a0, x0, 10
ecall
