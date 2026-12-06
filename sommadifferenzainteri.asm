#Inserisci due numeri interi, che possono essere o poisitivi o negativi o nulli, fare la differenza e somma

.data
	msg_input: .asciz "Inserisci due numeri:\n"
	msg_differenza: .asciz "\nDifferenza: "
	msg_somma: .asciz "\nSomma: "
	msg_overflow: .asciz "\nAttenzione stai in overflow!"
	
.text
.globl main
main:
	addi sp,sp,-20
	sw ra, 16(sp)
	sw s0, 12(sp)
	sw s1, 8(sp)
	sw s2, 4(sp)
	sw s3, 0(sp)
	
	la a0, msg_input
	li a7,4
	ecall
	
	li a7,5
	ecall
	mv s0,a0
	
	li a7,5
	ecall
	mv s1,a0
	
	mv a0,s0
	mv a1,s1
	jal trova_somma
	mv s2,a0
	
	mv a0,s0
	mv a1,s1
	jal trova_differenza
	mv s3,a0
	
	xor t0,s0,s1
	bltz t0, check_subovf
	xor t1, s0,s2
	bltz t1, hasovf
	
	check_subovf:
		xor t0, s0,s1
		bgtz t0, print_result
		xor t1, s0, s3
		bltz t1, hasovf
		j print_result
	
	hasovf:
		la a0, msg_overflow
		li a7,4
		ecall
		
	print_result:
		la a0, msg_somma
		li a7,4
		ecall
		
		mv a0,s2
		li a7,1
		ecall
		
		la a0, msg_differenza
		li a7,4
		ecall
		
		mv a0,s3
		li a7,1
		ecall
		
	
	lw ra, 16(sp)
	lw s0, 12(sp)
	lw s1, 8(sp)
	lw s2, 4(sp)
	lw s3, 0(sp)
	addi sp,sp,20
	
	li a7,10
	ecall
	
		
		
	trova_somma:
		add t0,a0,a1
		mv a0,t0
		ret
	trova_differenza:
		sub t0,a0,a1
		mv a0,t0
		ret