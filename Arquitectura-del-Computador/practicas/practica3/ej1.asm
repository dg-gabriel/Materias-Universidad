.data

LuzControl: .word 0
LuzEstado:  .word 1
LuzDatos:   .word 750

msg1: .asciiz "Luminosidad: "
msg2: .asciiz "Error en el sensor\n"

.text
.globl main

main:

    # llamar InicializarSensorLuz
    jal InicializarSensorLuz

    # llamar LeerLuminosidad
    jal LeerLuminosidad

    # verificar codigo de estado
    li $t0,-1
    beq $v1,$t0,mostrarError
    
    # guardar valor leido
    move $t1,$v0

    # imprimir mensaje
    li $v0,4
    la $a0,msg1
    syscall

    # imprimir valor de luminosidad
    move $a0,$t1
    li $v0,1
    syscall

    j fin


mostrarError:

    li $v0,4
    la $a0,msg2
    syscall


fin:

    li $v0,10
    syscall


##################################################
# InicializarSensorLuz
##################################################

InicializarSensorLuz:

    li $t0,1
    sw $t0,LuzControl

espera:

    lw $t1,LuzEstado
    li $t2,1
    beq $t1,$t2,listo
    j espera

listo:
    jr $ra


##################################################
# LeerLuminosidad
##################################################

LeerLuminosidad:

    lw $t0,LuzEstado
    li $t1,-1
    beq $t0,$t1,error

    lw $v0,LuzDatos
    li $v1,0
    jr $ra

error:

    li $v0,0
    li $v1,-1
    jr $ra