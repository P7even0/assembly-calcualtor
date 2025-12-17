.data 0x10000000
num1:   .word 0
num2:   .word 0
op:     .byte 0
result: .word 0

.text 0x00400000
.globl __main
__main:
    # read num1
    li $2, 5
    syscall
    sw $2, num1

    # read num2
    li $2, 5
    syscall
    sw $2, num2

    # read operator
    li $2, 12
    syscall
    sb $2, op

    # load values
    lw $8, num1      # num1
    lw $9, num2      # num2
    lb $10, op       # operator

    # if op == '+'
    addi $11, $0, '+'
    beq  $10, $11, SUM

    # if op == '-'
    addi $11, $0, '-'
    beq  $10, $11, SUB

    # if op == '*'
    addi $11, $0, '*'
    beq  $10, $11, MUL

    # if op == '/'
    addi $11, $0, '/'
    beq  $10, $11, DIV

    j END

SUM:
    add $15, $8, $9
    j END

SUB:
    sub $15, $8, $9
    j END

MUL:
    mul $15, $8, $9
    j END

DIV:
    div $8, $9
    mflo $15
    j END

END:
    sw $15, result
    add $4, $15, $0  
    li  $2, 1         
    syscall

    # exit
    li $2, 10
    syscall
