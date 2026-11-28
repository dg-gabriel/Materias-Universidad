.data

# Registros simulados del sensor
PresionControl: .word 0
PresionEstado:  .word 1
PresionDatos:   .word 120

msgPresion: .asciiz "Presion leida: "
msgError:   .asciiz "Error en sensor de presion\n"

.text
.globl main

main:

    # Inicializar sensor
    jal InicializarSensorPresion

    # Leer presion
    jal LeerPresion

    # Revisar si hubo error
    li $t0,-1
    beq $v1,$t0,mostrarError
    
    # guardar valor leido
    move $t1,$v0
    
    # Mostrar mensaje
    li $v0,4
    la $a0,msgPresion
    syscall

    # Mostrar valor de presion
    move $a0,$t1
    li $v0,1
    syscall

    j fin


mostrarError:

    li $v0,4
    la $a0,msgError
    syscall


fin:

    li $v0,10
    syscall


#################################################
# InicializarSensorPresion
#################################################

InicializarSensorPresion:

    li $t0,5
    sw $t0,PresionControl

espera:

    lw $t1,PresionEstado
    li $t2,1
    beq $t1,$t2,listo
    j espera

listo:
    jr $ra


#################################################
# LeerPresion
#################################################

LeerPresion:

    addi $sp, $sp, -4
    sw $ra, 0($sp)
    # leer estado
    lw $t0,PresionEstado

    # verificar error
    li $t1,-1
    beq $t0,$t1,reintento

    # leer presion si todo bien
    lw $v0,PresionDatos
    li $v1,0
    jr $ra


reintento:

    # reinicializar sensor
    jal InicializarSensorPresion

    # leer estado nuevamente
    lw $t0,PresionEstado
    li $t1,-1
    beq $t0,$t1,error

    # leer datos si funciona
    lw $v0,PresionDatos
    li $v1,0
    jr $ra


error:

    li $v0,0
    li $v1,-1
    jr $ra
    
salir_leer:
    # 2. RECUPERAR $ra DE LA PILA Y RESTAURAR $sp
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra