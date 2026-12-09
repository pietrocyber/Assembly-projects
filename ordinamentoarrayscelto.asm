#Inserire n, la dimensione di un array, poi caricare nelle posizioni pari l'indice i visitato, invece nelle posizioni dispari n-1

.data
	a: .word 0:100
	msg_input: .asciz "Dammi la dimensione dell'array: "
	msg_init: .asciz "\nRiempio l'array."
	msg_done: .asciz "\nFatto."
	msg_first:.asciz "\nArray originale:\n"
	spazio: .asciz " "
	msg_sort: .asciz "\nArray ordinato: \n"
	
.text

.globl main
main:
	addi sp,sp, -8
	sw ra,4(sp)
	sw s0,0(sp)
	
	la s0,a
	
	la a0, msg_input
	li a7,4
	ecall
	
	li a7,5
	ecall
	mv s1,a0 #carico in s1 il valore massimo dell'array
	
	la a0, msg_init
	li a7,4
	ecall 
	
	mv a0,s0
	mv a1,s1
	jal riempimento
	
	la a0, msg_done
	li a7,4
	ecall
	
	la a0, msg_first
	li a7,4
	ecall
	
	mv a0,s0
	mv a1,s1
	jal stampa_array
	
	la a0, msg_sort
	li a7,4
	ecall
	
	mv a0,s0
	mv a1,s1
	jal bubble_sort
	
	mv a0,s0
	mv a1,s1
	jal stampa_array
	
	lw s0,0(sp)
	lw ra, 4(sp)
	addi sp,sp, 8
	
	li a7,10
	ecall
riempimento:
	addi sp, sp, -16
	sw ra,12(sp)
	sw s0, 8(sp)
	sw s1, 4(sp)
	sw s2, 0(sp)
	
	mv s0,a0
	mv s2,a1
	li s1,0
	
	riempi_loop:
		bge s1,s2, riempi_fine
		
		andi t0,s1,1
		beqz t0, pos_pari
	
	pos_dispari:
		sub t2,s2,s1
		j salva_elem
		
	pos_pari:
		mv t2,s1
	
	salva_elem:
		slli t3, s1,2
		add t3,s0,t3
		sw t2,0(t3)
		
		addi s1,s1,1
		j riempi_loop
	
	riempi_fine:
		lw s2, 0(sp)
		lw s1, 4(sp)
		lw s0, 8(sp)
		lw ra, 12(sp)
		addi sp,sp, 16
		ret
		
stampa_array:
	addi sp,sp, -16
	sw ra, 12(sp)
	sw s0, 8(sp)
	sw s1, 4(sp)
	sw s2, 0(sp)
	
	mv s0,a0
	mv s2,a1
	li s1,0
	
	stampa_loop:
		bge s1,s2, stampa_fine
		
		slli t0, s1,2
		add t0,s0,t0
		lw a0, 0(t0)
		li a7,1
		ecall
		
		la a0,spazio 
		li a7,4
		ecall
		
		addi s1,s1,1
		j stampa_loop
	stampa_fine:
		lw s2, 0(sp)
		lw s1, 4(sp)
		lw s0, 8(sp)
		lw ra, 12(sp)
		addi sp,sp,16
		ret
		
bubble_sort:
	addi sp,sp, -16
	sw ra, 12(sp)
	sw s0, 8(sp)
	sw s1, 4(sp)
	sw s2, 0(sp)
	
	mv s0,a0
	mv s1, a1
	
	addi t0,s1,-1
	blez t0, sort_fine
	
	li t1,0
	
	out_loop:
		bge t1,t0,sort_fine
		
		sub t2,t0,t1
		li t3,0
		
		inner_loop:
			bge t3,t2,outer_next
			
			slli t4,t3,2
			add t4,s0,t4
			lw t5, 0(t4)
			
			addi t6,t4,4
			lw s2,0(t6)
			
			ble t5,s2,no_swap
			
			sw s2, 0(t4)
			sw t5, 0(t6)
			
			no_swap:
				addi t3,t3, 1
				j inner_loop
	
	outer_next:
		addi t1,t1,1
		j out_loop
	
	sort_fine:
		lw s2,0(sp)
		lw s1,4(sp)
		lw s0,8(sp)
		lw ra, 12(sp)
		addi sp,sp,16
		ret