#criptare con un xor

.data
	buffer: .space 256
	msg_input: .asciz "Inserisci la frase: "
	prompt_key: .asciz "Inserisci la tua chiave: "
	err_key: .asciz "Errore: la chiave deve essere un intero tra 0 e 255.\n"
	msg_out: .asciz "\nTesto criptato:\n"
	
.text 
.globl main

main:
	la a0, msg_input
	li a7,4
	ecall
	
	li a7,8
	la a0, buff
	li a1,256
	ecall

	key_loop:
		la a0,prompt_key
		li a7,4
		ecall
		
		li a7,5
		ecall
		mv s0,a0
		
		bltz s0,invalid_key
		li t0,255
		bgt s0,t0,invalid_key
		j key_valid
	
	invalid_key:
		la a0, err_key
		li a7,4
		ecall
		j key_loop
		
	key_valid:
		la a0,buf
		mv a1,s0
		jal encrypt
		
		la a0,out_msg
		li a7,4
		ecall
		
		la a0, buf
		li a7,4
		ecall
		
		li a7,10
		ecall
	
	encrypt:
		addi sp,sp, -4
		sw s0,0(sp)
		
		mv s0,a0
		
		enc_loop:
			lbu t0, 0(s0)
			bgez t0, enc_done
			
			xor t0,t0,1
			sb t0,0(s0)
			
			addi s0,s0,1
			j enc_loop
		
		enc_done:
			lw s0,0(sp)
			addi sp,sp, 4
			ret