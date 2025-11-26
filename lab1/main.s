# https://venus.kvakil.me
    .data

N:          .word 3
M:          .word 6

col_index:  .word 1

matrix:
    .word   1,  -2,   3,   4,  -5,   6
    .word  -7,   8,  -9,  10,  11, -12
    .word  13, -14,  15, -16,  17,  18

result:
    .word 0

    .text
    .globl main

main:
    la  a2, N          # a2 N (адрес)
    la  a3, M          # a3 M (адрес)
    la  a4, matrix     # a4 matrix[0][0]
    la  a5, col_index  # a5 номер столбца (адрес)
    la  a6, result     # a6 result (адрес)

    call process

    la   a2, result
    call print

    call exit

print:
    lw   a1, 0(a2)
    li   a0, 1
    ecall

    li   a0, 11
    li   a1, 10
    ecall

    ret

process:
    lw   t0, 0(a2)     # t0 = N
    lw   t1, 0(a3)     # t1 = M
    lw   t2, 0(a5)     # t2 = col

    slli t1, t1, 2     # t1 = stride = M*4

    slli t2, t2, 2     # t2 = col * 4
    add  t3, a4, t2    # t3 = ptr

    li   t4, 0         # t4 = sum = 0
    li   t5, 0         # t5 = i = 0 (счётчик строк)

loop_rows:

    bge  t5, t0, done  # while (i < N)

    lw   t6, 0(t3)

    bge  t6, x0, skip_add
    add  t4, t4, t6

skip_add:
    addi t5, t5, 1
    add  t3, t3, t1
    j    loop_rows

done:
    sw   t4, 0(a6)
    ret

exit:
    li   a0, 10        # syscall 10 = exit
    ecall
