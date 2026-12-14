#creare un array 3x3 e fare la trasposta

.data 
	msg_input: .asciz  "\nDammi il valore in array["
	msg_mid: .asciz "]["
	msg_quadra: .asciz "]:"
	msg_origin: .asciz "\nMatrice orginale:\n"
	msg_transp: .asciz "\nMatrice trasposta: \n"
	spazio: .asciz " "
	capo: .asciz "\n"
.text 
.globl main
main:
	addi sp,sp, -48
	sw ra, 44(sp)
	sw s0, 40(sp)
	
	mv s0,sp
	
	mv a0,s0
	jal riempi_array
	
	la a0, msg_origin
	li a7,4
	ecall
	
	mv a0,s0
	jal stampa_array
	
	mv a0,s0
	jal transpose
	
	la a0, msg_transp
	li a7,4
	ecall
	
	mv a0,s0
	jal stampa_array
	
	lw s0,40(sp)
	lw ra, 44(sp)
	addi sp,sp, 48
	
	li a7,10
	ecall
	
riempi_array:
	addi sp, sp,-16
	sw s0, 12(sp)
	sw s1, 8(sp)
	sw s2, 4(sp)
	sw s3, 0(sp)
	
	mv s0,a0
	li s3,3
	li s1,0
	
	riempi_row_loop:
		bge s1,s3,riempi_end
		li s2,0
		
		riempi_col_loop:
			bge s2,s3, riempi_next_row
			
			la a0,msg_input
			li a7,4
			ecall
			
			mv a0, s1
			li a7,1
			ecall
			
			la a0, msg_mid
			li a7,4
			ecall
			
			mv a0,s2
			li a7,1
			ecall 
			
			la a0, msg_quadra
			li a7,4
			ecall
			
			li a7,5
			ecall
			
			slli t0,s1,1
			add t0,t0,s1
			add t0,t0,s2
			slli t0,t0,2
			add t1, s0,t0
			
			sw a0, 0(t1)
			
			addi s2,s2,1
			j riempi_col_loop
			
	riempi_next_row:
		addi s1,s1,1
		j riempi_row_loop
	
	riempi_end:
		lw s3,0(sp)
		lw s2,4(sp)
		lw s1, 8(sp)
		lw s0,12(sp)
		addi sp,sp,16
		ret

stampa_array:
	addi sp,sp,-16
	sw s0,12(sp)
	sw s1, 8(sp)
	sw s2, 4(sp)
	sw s3, 0(sp)
	
	mv s0,a0
	li s3, 3
	li s1,0
	
	stampa_row_loop:
		bge s1, s3, stampa_end
		li s2, 0
		
		stampa_col_loop:
			bge s2,s3, stampa_next_row
			
			slli t0,s1,1
			add t0,t0,s1
			add t0,t0,s2
			slli t0,t0,2
			add t1,s0,t0
			
			lw a0,0(t1)
			li a7,1
			ecall
			
			la a0,spazio
			li a7,4
			ecall
			
			addi s2,s2,1
			j stampa_col_loop
	
	stampa_next_row:
		la a0,capo
		li a7,4 
		ecall
		
		addi s1,s1,1
		j stampa_row_loop
		
	stampa_end:
		lw s3,0(sp)
		lw s2, 4(sp)
		lw s1, 8(sp)
		lw s0, 12(sp)
		addi sp,sp,16
		ret

transpose:
	li t0,0
	li t1,3
	
	transp_i_loop:
		bge t0,t1,transp_end
		addi t2, t0,1
		
		transp_j_loop:
			bge t2,t1,transp_next_i
		
			slli t3,t0,1
			add t3,t3,t0
			add t3,t3,t2
			slli t3,t3,2
			add t3,a0,t3
		
			slli t4, t2,1
			add t4,t4,t2
			add t4,t4,t0
			slli t4,t4,2
			add t4,a0,t4
		
			lw t5,0(t3)
			lw t6,0(t4)
			sw t6,0(t3)
			sw t5,0(t4)
		
			addi t2,t2,1
			j transp_j_loop
	transp_next_i:
		addi t0,t0,1
		j transp_i_loop
	
	transp_end:
	ret
		