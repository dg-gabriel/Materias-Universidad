.data

buffer:      .space 100       # espacio para guardar hasta 100 letras
buf_idx:     .word 0          # indice actual del buffer 
msg_out:     .asciiz "\n20 segundos - buffer guardado: "
msg_vacio:   .asciiz "(vacio)"
msg_rep:     .asciiz "\nIniciando nuevo ciclo de 20s...\n"

.kdata
# necesitamos guardar los registros que usemos en la interrupcion para no arruinarle el trabajo al main
save_at: .word 0
save_t0: .word 0
save_t1: .word 0
save_t2: .word 0

.text
.globl main
main:
    # el registro de control del teclado está en 0xFFFF0000
    li $t0, 0xFFFF0000
    lw $t1, 0($t0)
    ori $t1, $t1, 2          # forzamos el bit 1 a ser '1'
    sw $t1, 0($t0)

    # tomar la hora de inicio
reiniciar_ciclo:
    li $v0, 30
    syscall
    move $s0, $a0            # guardamos el tiempo de inicio en $s0

    # imprimir mensaje de inicio
    li $v0, 4
    la $a0, msg_rep
    syscall

loop_principal:
    # revisar hora constantemente
    li $v0, 30
    syscall
    
    # cuanto tiempo ha pasado: tiempo_actual - tiempo_inicio
    subu $t0, $a0, $s0
    
    # 20 segundos = 20000 milisegundos
    li $t1, 20000
    bltu $t0, $t1, loop_principal # si ha pasado menos de 20s, sigue dando vueltas

    # pasaron los 20
    # imprimir el texto de aviso
    li $v0, 4
    la $a0, msg_out
    syscall

    # revisar si el buffer está vacío
    lw $t2, buf_idx
    beq $t2, 0, imprimir_vacio

    # null terminator al final del buffer para poder imprimirlo
    la $t0, buffer
    add $t0, $t0, $t2
    sb $zero, 0($t0)

    # imprimir el contenido del buffer
    li $v0, 4
    la $a0, buffer
    syscall
    j fin_impresion

imprimir_vacio:
    li $v0, 4
    la $a0, msg_vacio
    syscall

fin_impresion:
    # reiniciar el contador para el siguiente ciclo
    sw $zero, buf_idx
    
    j reiniciar_ciclo



# se salta obligatoriamente a esta direccion cuando hay una interrupcion
.ktext 0x80000180
    
    .set noat               # le decimos a MARS que nos deje usar el registro protegido $at
    sw $at, save_at
    .set at
    sw $t0, save_t0
    sw $t1, save_t1
    sw $t2, save_t2

    # leer la tecla que causó la interrupción
    li $t0, 0xFFFF0000      # direccion base del teclado
    lw $t2, 4($t0)          # leemos el caracter desde 0xFFFF0004

    # filtramos mayusculas por ASCII
    blt $t2, 65, salir_interrupcion  
    bgt $t2, 90, salir_interrupcion  

    # si es mayuscula guardamos en buffer
    lw $t1, buf_idx         # posicion
    la $t0, buffer          # direccion base del buffer
    add $t0, $t0, $t1       # direccion exacta donde se guarda
    
    # evitar desbordamiento
    bge $t1, 99, salir_interrupcion 

    sb $t2, 0($t0)          # guardar la letra en el buffer

    # aumentar el índice
    addi $t1, $t1, 1
    sw $t1, buf_idx

salir_interrupcion:
    # devolver los registros a su estado original
    .set noat
    lw $at, save_at
    .set at
    lw $t0, save_t0
    lw $t1, save_t1
    lw $t2, save_t2

    # regresar al programa
    eret                    # instruction "Exception Return"