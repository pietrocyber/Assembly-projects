#riempimento di un array locale di 5 elementi e trovare il max e il min 

.data
	valore:.asciz "Dammi il valore di arr["
	parentesi:.asciz "]:"
	
	msg_max: .asciz "\nIl massimo è: "
	msg_min: .asciz "\nIl minimo è: "
	
.text
.globl main
main:
	addi sp, sp, -24
	sw ra, 20(sp)
	
	mv a0,sp
	jal riempi_array
	
	mv a0,sp
	jal trova_max_min
	
	addi sp,sp,-4
	sw s0,0(sp)
	mv s0,a1
	mv t2,a0
	
	la a0,msg_max
	li a7,4
	ecall
	
	mv a0,t2
	li a7,1
	ecall
	
	la a0,msg_min
	li a7,4
	ecall
	
	mv a0,s0
	li a7,1
	ecall
	
	lw s0,0(sp)
	addi sp,sp,4
	lw ra, 20(sp)
	addi sp,sp,24
	
	li a7,10
	ecall
riempi_array:
	addi sp, sp -12
	sw s0, 8(sp)
	sw s1, 4(sp)
	sw s2, 0(sp)
	
	mv s0,a0
	li s1,0
	li s2,5
	riempi_loop:
		bge s1,s2,riempi_fine
		
		la a0, valore
		li a7,4
		ecall
		
		mv a0,s1
		li a7,1
		ecall
		
		la a0,parentesi
		li a7,4
		ecall
		
		li a7,5
		ecall
		
		slli t0,s1,2
		add t1,s0,t0
		sw a0, 0(t1)
		
		addi s1,s1, 1
		j riempi_loop
		
	riempi_fine:
		lw s0, 8(sp)
		lw s1,4(sp)
		lw s2,0(sp)
		addi sp,sp,12
		ret
		
trova_max_min:
	lw t0,0(a0)
	mv t1,t0
	
	li t2,1
	li t3,5
	
	maxmin_loop:
		bge t2,t3, maxmin_fine
		
		slli t4,t2,2
		add t4,a0,t4
		lw t5,0(t4)
		
		ble t5,t0,check_min
		mv t0,t5
		
	check_min:
		bge t5,t1,next_iter
		mv t1,t5
	next_iter:
		addi t2,t2,1
		j maxmin_loop
	maxmin_fine:
		mv a0,t0
		mv a1,t1
		ret