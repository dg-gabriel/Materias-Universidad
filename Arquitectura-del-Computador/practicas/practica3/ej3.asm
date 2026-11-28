.data
# Registros simulados del sensor en memoria de datos
TensionControl: .word 0
TensionEstado:  .word 1      # Ponemos 1 simulando que ya terminó de medir
TensionSistol:  .word 120    # Presión sistólica (ejemplo: 120)
TensionDiastol: .word 80     # Presión diastólica (ejemplo: 80)

# Textos para la consola
msgSistol:  .asciiz "Presion Sistolica: "
msgDiastol: .asciiz "\nPresion Diastolica: "

.text
.globl main

main:
    # Llamamos al procedimiento principal
    jal controlador_tension

    # ¡SALVAMOS LOS DATOS! $v0 y $v1 van a ser aplastados por los syscalls
    move $s0, $v0   # Guardamos la sistólica en $s0
    move $s1, $v1   # Guardamos la diastólica en $s1

    # Imprimir texto "Presion Sistolica: "
    li $v0, 4
    la $a0, msgSistol
    syscall

    # Imprimir el número de la sistólica
    move $a0, $s0
    li $v0, 1
    syscall

    # Imprimir texto "\nPresion Diastolica: "
    li $v0, 4
    la $a0, msgDiastol
    syscall

    # Imprimir el número de la diastólica
    move $a0, $s1
    li $v0, 1
    syscall

fin:
    # Terminar el programa limpiamente
    li $v0, 10
    syscall

#################################################
# Procedimiento: controlador_tension
#################################################
controlador_tension:
    # 1. Iniciar la medición
    li $t0, 1
    sw $t0, TensionControl   # Escribir 1 en TensionControl 

espera_tension:
    # 2. Bucle de espera activa (Polling)
    lw $t1, TensionEstado    # Leer el estado actual
    beq $t1, $zero, espera_tension # Si es 0 (midiendo), vuelve a preguntar 

    # 3. Leer y retornar los resultados
    # Si llegó aquí, es porque TensionEstado ya es 1 (listo) 
    lw $v0, TensionSistol    # Carga la sistólica en $v0 para retornarla [cite: 27, 29]
    lw $v1, TensionDiastol   # Carga la diastólica en $v1 para retornarla [cite: 27, 29]

    # Regresar al main
    jr $ra