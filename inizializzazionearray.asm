#Utilizzare un array per inizializzare le celle tramite un'operazione precisa : i*6+1

.data
	a: .word 0:20
	msg_input: .asciz "Inizializzo l'array.."
	msg_input1: .asciz "fatto!\n"
	msg_prompt: .asciz "\nNumero dell'elemento (0-19, -1 per terminare): "
	msg_output: .asciz "L'elemento di posto "
	msg_output1: .asciz " vale " 
	
.text 
.globl main 
main:
	addi sp,sp,-12
	sw ra,8(sp)
	sw s0, 4(sp)
	sw s1, 0(sp)
	
	la s0,a
	
	la a0, msg_input
	li a7,4
	ecall
	
	mv a0,s0
	jal array_init
	
	la a0, msg_input1
	li a7,4
	ecall 
	
	loop:
		la a0, msg_prompt 
		li a7,4
		ecall
		
		li a7,5 
		ecall
		
		mv s1,a0
		
		li t1,-1
		beq s1,t1,exit_prog
		
		mv a0,s0
		mv a1,s1
		jal array_element
		mv t1,a0
		la a0, msg_output
		li a7,4
		ecall
		
		mv a0,s1
		li a7,1
		ecall
		
		la a0, msg_output1
		li a7,4
		ecall
		
		mv a0, t1
		li a7,1
		ecall
	
		j loop
		
	exit_prog:
		lw ra, 8(sp)
		lw s0, 4(sp)
		lw s1,0(sp)
		addi sp,sp, 12
		
		li a7,10
		ecall

array_init:
	li t0,0
	li t1,20
	li t2, 6
	
	init_loop:
		bge t0,t1, end_init
		
		mul t3, t0,t2
		addi t3, t3,1
		
		slli t4,t0,2
		add t4,a0,t4
		sw t3,0(t4)
		
		addi t0,t0,1
		j init_loop
	end_init:
		ret
		
array_element:
	slli t0,a1,2 
	add  t0,a0,t0
	lw a0,0(t0)
	ret
	
		
