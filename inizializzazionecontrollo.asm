#inizializzare un array con  i*2+3 e fare un controllo

.data
	a: .word 0:100
	msg_init: .asciz "\nRiempio l'array!"
	msg_done: .asciz "\nFatto!"
	msg_input: .asciz "\nChe componente dell'array vuoi leggere (-100 ->exit): "
	msg_error: .asciz "\nIndice out-of bounds. Riprova "
	msg_output: .asciz "\nLa componente ha il valore "
.text
.globl main
main: 	
	addi sp,sp, 8
	sw ra, 4(sp)
	sw s0, 0(sp)
	
	la s0,a
	
	mv a0,s0	
	jal init
	
	la a0, msg_init
	li a7,4
	ecall
	
	la a0,msg_done
	li a7,4
	ecall
	
	loop:
		la a0,msg_input
		li a7,4
		ecall
		
		li a7,5
		ecall
		mv s1,a0
		
		li t0,-100
		beq s1,t0,exit_main
		
		bltz s1, out_of_bounds 
		li t0,100
		bge s1,t0, out_of_bounds
		
		slli t0,s1,2
		add t0,s0,t0
		lw s2,0(t0)
		
		la a0, msg_output
		li a7,4
		ecall 
		
		mv a0,s2
		li a7,1
		ecall
		
		j loop
		
		out_of_bounds:
			la a0, msg_error
			li a7,4
			ecall 
			j loop
exit_main:
lw ra,4(sp)
lw s0, 0(sp)
addi sp,sp,8

li a7,10
ecall
		
init:
	li t0,0
	li t1,100
	li t2,2
	loop_init: 
		bge t0,t1,exit
		
		mul t3,t0,t2
		addi t3,t3,3
		slli t4,t0,2
		add t4,a0,t4
		sw t3,0(t4)
		
		addi t0,t0,1
		j loop_init
	exit:
		ret
		
	
	
	
	