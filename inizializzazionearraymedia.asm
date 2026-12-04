#inizializzazione di un array con dei parametri chiesti in input e poi fare la media delle celle

.data
	a: .word 0:16
	msg_m: .asciz "Inserisci m: "
	msg_n:.asciz "Inserisci n: "
	msg_init:.asciz "Inizializzo l'array..."
	msg_done: .asciz " fatto!"
	msg_output:.asciz  "\nLa media è: "
	
.text
.globl main 
main:
	addi sp,sp, -16
	sw ra, 12(sp)
	sw s0, 8(sp)
	sw s1,4(sp)
	sw s2, 0(sp)
	 
	la s2, a
	
	la a0, msg_m
	li a7,4
	ecall
	
	li a7,5
	ecall
	mv s0,a0
	
	la a0, msg_n
	li a7,4
	ecall 
	
	li a7,5
	ecall
	mv s1,a0
	
	la a0, msg_init
	li a7,4
	ecall
	
	mv a0,s2
	mv a1,s0
	mv a2, s1
	jal array_init
	
	la a0, msg_done
	li a7,4
	ecall
	
	mv a0,s2
	jal media_array
	
	addi sp,sp, -4
	fsw fa0,0(sp)
	
	la a0, msg_output
	li a7,4
	ecall
	
	flw fa0,0(sp)
	addi sp,sp,4
	
	li a7,2
	ecall
	
	lw s2,0(sp)
	lw s1, 4(sp)
	lw s0, 8(sp)
	lw ra, 12(sp)
	addi sp, sp, 16
	
	li a7,10
	ecall
	
	array_init:
		li t0,3
		mul t0,a1,t0
		
		li t1, 5
		mul t1,a2,t1
		
		
		add t2,t0,t1
		
		li t3,0
		li t4,16
		mv t5,a0
		
		init_loop:
			bge t3, t4,init_end
			
			add t6, t2,t3
			sw t6, 0(t5)
			
			addi t5,t5,4
			addi t3,t3, 1
			j init_loop
		init_end:
			ret	
		
	media_array:
		li t0,0
		li t1,0
		li t2,16
		mv t3,a0
		
		sum_loop:
			bge t1,t2,sum_end
			
			lw t4,0(t3)
			add t0,t0,t4
			
			addi t3,t3,4
			addi t1,t1,1
			j sum_loop
		sum_end:
			fcvt.s.w fa0,t0
			fcvt.s.w ft0,t2
			fdiv.s fa0, fa0, ft0
			
			ret
			