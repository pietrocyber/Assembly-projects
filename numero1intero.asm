#Inserire un numero intero, convertirlo in binario e poi contari gli uno che ci sono all'interno

.data
	msg_input: .asciz "Inserisci il numero intero: "
	msg_output:.asciz "Gli 1 contenuti sono: "
	num: .word 0
.text
.globl main
main:
	
	la a0, msg_input
	li a7,4
	ecall
	
	li a7,5
	ecall
	
	la t0,num
	sw a0,0(t0)
	mv a0, t0
	
	jal count_ones
	mv t1, a0
	
	la a0, msg_output
	li a7,4
	ecall
	
	mv a0, t1
	li a7,1
	ecall
	
	li a7,10
	ecall
	
count_ones:
	lw t0, 0(t0)
	li t1,0
	li t2,32
	
	ciclo_bit:
		beq t2, zero, fine_funzione
		andi t3,t0,1
		beq t3, zero, prossimo_bit
		addi t1,t1,1
		
		prossimo_bit:
			srli t0,t0,1
			addi t2,t2, -1
			j ciclo_bit
	fine_funzione:
		mv a0,t1
		ret
	