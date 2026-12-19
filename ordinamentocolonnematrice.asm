#Immettere un array 3x3 e fare l'ordinamento delle colonne
.data
	msg_input: .asciz "\nDammi un valore in array["
	msg_mid: .asciz "]["
	msg_f: .asciz "]:"
	msg_origin: .asciz "\nLa matrice originale è:\n"
	msg_ord: .asciz "\nMatrice ordinata:\n"
	spazio: .asciz " "
	capo: .asciz "\n"
	.align 2
	arr: .space 36

.text
.globl main
main:
	addi sp,sp, -16
	sw ra, 12(sp)
	sw s0, 8(sp)
	
	la s0,arr
	
	mv a0,s0
	jal riempi_arr
	
	la a0, msg_origin
	li a7,4
	ecall
	
	
	mv a0,s0
	jal stampa_array
	
	mv a0,s0
	jal order
	
	la a0, msg_ord
	li a7,4
	ecall
	
	mv a0,s0
	jal stampa_array
	
	
	lw s0, 8(sp)
	lw ra, 12(sp)
	addi sp,sp, 16
	
	li a7,10
	ecall
	
riempi_arr:
	addi sp,sp, -16
	sw s0, 12(sp)
	sw s1,8(sp)
	sw s2, 4(sp)
	sw s3, 0(sp)
	
	mv s0,a0
	li s3,3
	li s1,0
	
	riempi_row_loop:
		bge s1,s3, riempi_end
		li s2, 0
		
		riempi_col_loop:
			bge s2,s3,riempi_next_row
			
			la a0, msg_input
			li a7,4
			ecall 
			
			mv a0,s1
			li a7,1
			ecall
			
			la a0, msg_mid
			li a7,4
			ecall
			
			mv a0,s2
			li a7,1
			ecall
			
			la a0, msg_f
			li a7,4
			ecall
			
			li a7,5
			ecall
			
			slli t0,s1,1
			add t0,t0,s1
			add t0,t0,s2
			slli t0,t0,2
			add t1,s0,t0
			
			sw a0,0(t1)
			addi s2,s2,1
			j riempi_col_loop
			
	riempi_next_row:
		addi s1,s1,1
		j riempi_row_loop
	
	riempi_end:
		lw s3, 0(sp)
		lw s2, 4(sp)
		lw s1, 8(sp)
		lw s0, 12(sp)
		addi sp,sp, 16
		ret

stampa_array:
	addi sp,sp, -16
	sw s0, 12(sp)
	sw s2,8(sp)
	sw s1, 4(sp)
	sw s3, 0(sp)
	
	mv s0,a0
	li s3,3
	li s1,0
	
	stampa_row_loop:
		bge s1,s3,stampa_end
		
		li s2, 0
		
		stampa_col_loop:
			bge s2,s3,stampa_next_row
			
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
		la a0, capo
		li a7,4
		ecall
		
		addi s1,s1,1
		j stampa_row_loop
	
	stampa_end:
		lw s3,0(sp)
		lw s2,4(sp)
		lw s1,8(sp)
		lw s0,12(sp)
		addi sp,sp,16
		ret
		
order:
	addi sp,sp, -16
	sw s0,12(sp)
	sw s1, 8(sp)
	sw s2, 4(sp)
	sw s3, 0(sp)
	
	mv s0,a0
	li s1,0
	
	row_outer:
		li t0,2
		bge  s1, t0, ordina_end

		sub t1,t0,s1
		li s2,0
		
		row_inner:
			bge s2,t1, row_next_i
			
			slli t2,s2,1
			add t2,t2,s2
			slli t2,t2,2
			add s3,s0,t2
			
			addi t3,s3,12
			
			lw t4,0(s3)
			lw t5,0(t3)
			ble t4,t5, row_no_swap
			
			sw t5,0(s3)
			sw t4,0(t3)
			
			lw t4,4(s3)
			lw t5,4(t3)
			sw t5,4(s3)
			sw t4, 4(t3)
			
			lw t4,8(s3)
			lw t5, 8(t3)
			sw t5, 8(s3)
			sw t4, 8(t3)
		
	row_no_swap:
		addi s2,s2, 1
		j row_inner
		
	row_next_i:
		addi s1,s1,1
		j row_outer
	
	ordina_end:
		lw s3,0(sp)
		lw s2, 4(sp)
		lw s1, 8(sp)
		lw s0, 12(sp)
		addi sp,sp,16
		ret	