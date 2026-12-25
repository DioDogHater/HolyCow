section .text
BITS 64
CPU ALL
default REL
global _start
_start:
	fninit
	mov rax, [rsp+0]
	lea rbx, [rsp+8]
	sub rsp, 32
	mov QWORD [rsp], 0
	mov [rsp+8], rax
	mov [rsp+16], rbx
	call main
	mov rax, 60
	mov rdi, [rsp]
	syscall

global Expr.eval:function
Expr.eval:
	push rbp
	mov rbp, rsp
	leave
	ret

global Expr.free:function
Expr.free:
	push rbp
	mov rbp, rsp
	mov rdi, [rbp+16]
	call free
	.L0:
	leave
	ret

global Value.eval:function
Value.eval:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+24]
	movsd xmm0, [rbx+8]
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global Neg.eval:function
Neg.eval:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rbx, [rbx]
	call [rbx+0*8]
	movsd xmm0, [rsp+0]
	add rsp, 16
	xorpd xmm0, [__FNEG_MASKd]
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global Neg.free:function
Neg.free:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+16]
	mov rdi, [rbx+8]
	call free
	mov rdi, [rbp+16]
	call free
	.L0:
	leave
	ret

global BinOp.compute:function
BinOp.compute:
	push rbp
	mov rbp, rsp
	leave
	ret

global BinOp.eval:function
BinOp.eval:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	sub rsp, 16
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rbx, [rbx]
	call [rbx+0*8]
	movsd xmm0, [rsp+0]
	add rsp, 16
	movsd [rsp+16], xmm0
	sub rsp, 16
	mov rcx, [rbp+24]
	mov rbx, [rcx+16]
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rbx, [rbx]
	call [rbx+0*8]
	movsd xmm0, [rsp+0]
	add rsp, 16
	movsd [rsp+24], xmm0
	mov rbx, [rsp+8]
	mov rbx, [rbx]
	call [rbx+2*8]
	movsd xmm0, [rsp+0]
	add rsp, 32
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global BinOp.free:function
BinOp.free:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+16]
	mov rdi, [rbx+8]
	call free
	mov rbx, [rbp+16]
	mov rdi, [rbx+16]
	call free
	mov rdi, [rbp+16]
	call free
	.L0:
	leave
	ret

global Add.compute:function
Add.compute:
	push rbp
	mov rbp, rsp
	movsd xmm0, [rbp+32]
	movsd xmm1, [rbp+40]
	addsd xmm0, xmm1
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global Sub.compute:function
Sub.compute:
	push rbp
	mov rbp, rsp
	movsd xmm0, [rbp+32]
	movsd xmm1, [rbp+40]
	subsd xmm0, xmm1
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global Mul.compute:function
Mul.compute:
	push rbp
	mov rbp, rsp
	movsd xmm0, [rbp+32]
	movsd xmm1, [rbp+40]
	mulsd xmm0, xmm1
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global Div.compute:function
Div.compute:
	push rbp
	mov rbp, rsp
	movsd xmm0, [rbp+32]
	movsd xmm1, [rbp+40]
	divsd xmm0, xmm1
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global Mod.compute:function
Mod.compute:
	push rbp
	mov rbp, rsp
	movsd xmm0, [rbp+32]
	movsd xmm1, [rbp+40]
	movsd xmm2, xmm0
	divsd xmm2, xmm1
	roundsd xmm2, xmm2, 3
	mulsd xmm2, xmm1
	subsd xmm0, xmm2
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global Pow.compute:function
Pow.compute:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movsd xmm0, [rbp+40]
	movsd xmm1, xmm0
	movsd xmm0, [rbp+32]
	call pow
	movsd [rsp+0], xmm0
	movsd xmm0, [rsp+0]
	add rsp, 16
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global tokenize:function
tokenize:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rbx, [rsp+0]
	sub rsp, 32
	mov [rsp+0], rbx
	mov [rsp+24], rbx
	mov rbx, 0x10
	mov [rsp+8], rbx
	mov rbx, 0x40
	mov [rsp+16], rbx
	call vector.new
	mov rbx, [rsp+24]
	add rsp, 32
	sub rsp, 16
	.L1:
	mov rbx, [rbp+24]
	mov cl, [rbx]
	test cl, cl
	je .L3
	sub rsp, 16
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov [rsp+1], cl
	call is_whitespace
	mov bl, [rsp+0]
	add rsp, 16
	test bl, bl
	je .L4
	jmp .L2
	jmp .L5
	.L4:
	sub rsp, 16
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov [rsp+1], cl
	call is_num
	mov bl, [rsp+0]
	add rsp, 16
	test bl, bl
	je .L6
	sub rsp, 16
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	.L7:
	sub rsp, 16
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov [rsp+1], cl
	call is_num
	mov bl, [rsp+0]
	add rsp, 16
	test bl, bl
	je .L9
	.L8:
	mov rbx, [rbp+24]
	inc QWORD [rbp+24]
	jmp .L7
	.L9:
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov bl, 0x2e
	cmp cl, bl
	sete bl
	test bl, bl
	je .L10
	mov rbx, [rbp+24]
	inc QWORD [rbp+24]
	.L12:
	sub rsp, 16
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov [rsp+1], cl
	call is_num
	mov bl, [rsp+0]
	add rsp, 16
	test bl, bl
	je .L14
	.L13:
	mov rbx, [rbp+24]
	inc QWORD [rbp+24]
	jmp .L12
	.L14:
	.L10:
	.L11:
	lea rbx, [rsp+16]
	mov rcx, [rsp+8]
	mov [rbx], rcx
	mov rcx, 0x1
	mov [rbx+8], rcx
	mov rbx, [rbp+24]
	dec QWORD [rbp+24]
	add rsp, 16
	jmp .L5
	.L6:
	lea rbx, [rsp+0]
	mov rcx, [rbp+24]
	mov sil, [rcx]
	mov [rbx], sil
	mov rcx, 0x2
	mov [rbx+8], rcx
	.L5:
	sub rsp, 32
	lea rbx, [rsp+48]
	mov [rsp+8], rbx
	lea rbx, [rsp+32]
	mov [rsp+16], rbx
	call vector.append
	add rsp, 32
	.L2:
	mov rbx, [rbp+24]
	inc QWORD [rbp+24]
	jmp .L1
	.L3:
	add rsp, 16
	mov rbx, [rbp+16]
	cld
	lea rdi, [rbx]
	lea rsi, [rsp+0]
	mov rcx, 4
	rep movsq
	.L0:
	leave
	ret

global get_precedence:function
get_precedence:
	push rbp
	mov rbp, rsp
	mov rbx, 0xffffffffffffffff
	mov [rbp+16], rbx
	mov bl, [rbp+24]
	mov cl, 0x2d
	cmp bl, cl
	sete bl
	test bl, bl
	jne .L3
	mov cl, [rbp+24]
	mov sil, 0x2b
	cmp cl, sil
	sete bl
	.L3:
	test bl, bl
	je .L1
	mov rbx, 0x1
	mov [rbp+16], rbx
	jmp .L2
	.L1:
	mov bl, [rbp+24]
	mov cl, 0x2a
	cmp bl, cl
	sete bl
	test bl, bl
	jne .L6
	mov cl, [rbp+24]
	mov sil, 0x2f
	cmp cl, sil
	sete bl
	.L6:
	test bl, bl
	jne .L5
	mov cl, [rbp+24]
	mov sil, 0x25
	cmp cl, sil
	sete bl
	.L5:
	test bl, bl
	je .L4
	mov rbx, 0x2
	mov [rbp+16], rbx
	jmp .L2
	.L4:
	mov bl, [rbp+24]
	mov cl, 0x5e
	cmp bl, cl
	sete bl
	test bl, bl
	je .L7
	mov rbx, 0x3
	mov [rbp+16], rbx
	jmp .L2
	.L7:
	.L2:
	.L0:
	leave
	ret

global parse_term:function
parse_term:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rbx, [rbp+32]
	mov rcx, [rbx]
	mov rsi, [rbp+24]
	mov rbx, [rsi+8]
	cmp rcx, rbx
	setge bl
	test bl, bl
	je .L1
	mov rbx, 0xffffffffffffffff
	mov rcx, STR0
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L1:
	.L2:
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rcx, [rbp+32]
	mov rbx, [rcx]
	inc QWORD [rcx]
	mov [rsp+16], rbx
	call vector.at
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rsp+8], rbx
	mov rcx, [rsp+8]
	mov rbx, [rcx+8]
	mov rcx, 0x1
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L3
	sub rsp, 16
	sub rsp, 16
	xor rax, rax
	lea rdx, [rsp+24]
	mov rsi, STR1
	mov rbx, [rsp+40]
	mov rdi, [rbx]
	call sscanf
	mov [rsp+0], rax
	add rsp, 16
	sub rsp, 16
	mov rdi, 0x10
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+0], rbx
	mov rbx, [rsp+0]
	movsd xmm0, [rsp+8]
	movsd [rbx+8], xmm0
	mov QWORD [rbx], Value__VTABLE
	mov rbx, [rsp+0]
	mov [rbp+16], rbx
	add rsp, 16
	jmp .L4
	.L3:
	mov rcx, [rsp+8]
	mov bl, [rcx]
	mov cl, 0x2d
	cmp bl, cl
	sete bl
	test bl, bl
	je .L5
	sub rsp, 16
	sub rsp, 16
	mov rdi, 0x10
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	sub rsp, 48
	mov [rsp+40], rbx
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov [rsp+16], rbx
	mov rbx, 0x3
	mov [rsp+24], rbx
	call parse_expression
	mov rbx, [rsp+40]
	mov rcx, [rsp+0]
	add rsp, 48
	mov [rbx+8], rcx
	mov QWORD [rbx], Neg__VTABLE
	mov rbx, [rsp+8]
	mov [rbp+16], rbx
	add rsp, 16
	jmp .L4
	.L5:
	mov rcx, [rsp+8]
	mov bl, [rcx]
	mov cl, 0x28
	cmp bl, cl
	sete bl
	test bl, bl
	je .L6
	sub rsp, 16
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov [rsp+16], rbx
	xor rbx, rbx
	mov [rsp+24], rbx
	call parse_expression
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rbp+16], rbx
	mov rbx, [rbp+32]
	mov rcx, [rbx]
	mov rsi, [rbp+24]
	mov rbx, [rsi+8]
	cmp rcx, rbx
	setge bl
	test bl, bl
	je .L7
	sub rsp, 16
	mov rbx, [rbp+16]
	mov [rsp+0], rbx
	mov rbx, [rsp+0]
	mov rbx, [rbx]
	call [rbx+1*8]
	add rsp, 16
	mov rbx, 0xffffffffffffffff
	mov rcx, STR2
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L7:
	.L8:
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rcx, [rbp+32]
	mov rbx, [rcx]
	inc QWORD [rcx]
	mov [rsp+16], rbx
	call vector.at
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rsp+8], rbx
	mov rcx, [rsp+8]
	mov rbx, [rcx+8]
	mov rcx, 0x2
	cmp rbx, rcx
	setne bl
	test bl, bl
	jne .L11
	mov rsi, [rsp+8]
	mov cl, [rsi]
	mov sil, 0x29
	cmp cl, sil
	setne bl
	.L11:
	test bl, bl
	je .L9
	sub rsp, 16
	mov rbx, [rbp+16]
	mov [rsp+0], rbx
	mov rbx, [rsp+0]
	mov rbx, [rbx]
	call [rbx+1*8]
	add rsp, 16
	mov rbx, 0xffffffffffffffff
	mov rcx, STR3
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L9:
	.L10:
	add rsp, 16
	jmp .L4
	.L6:
	mov rbx, 0xffffffffffffffff
	mov rcx, STR4
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L4:
	.L0:
	leave
	ret

global parse_expression:function
parse_expression:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov [rsp+16], rbx
	call parse_term
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rbp+16], rbx
	sub rsp, 32
	.L1:
	mov rbx, [rbp+32]
	mov rcx, [rbx]
	mov rsi, [rbp+24]
	mov rbx, [rsi+8]
	cmp rcx, rbx
	setb bl
	test bl, bl
	je .L2
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov rcx, [rbx]
	mov [rsp+16], rcx
	call vector.at
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rsp+24], rbx
	mov rcx, [rsp+24]
	mov rbx, [rcx+8]
	mov rcx, 0x1
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L3
	sub rsp, 16
	mov rbx, [rbp+16]
	mov [rsp+0], rbx
	mov rbx, [rsp+0]
	mov rbx, [rbx]
	call [rbx+1*8]
	add rsp, 16
	mov rbx, 0xffffffffffffffff
	mov rcx, STR5
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L3:
	.L4:
	mov rcx, [rsp+24]
	mov rbx, [rcx+8]
	mov rcx, 0x2
	cmp rbx, rcx
	setne bl
	test bl, bl
	je .L5
	jmp .L2
	.L5:
	.L6:
	sub rsp, 16
	mov rcx, [rsp+40]
	mov bl, [rcx]
	mov [rsp+8], bl
	call get_precedence
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+16], rbx
	mov rbx, [rsp+16]
	mov rcx, 0xffffffffffffffff
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L9
	mov rsi, [rsp+24]
	mov cl, [rsi]
	mov sil, 0x29
	cmp cl, sil
	setne bl
	.L9:
	test bl, bl
	je .L7
	sub rsp, 16
	mov rbx, [rbp+16]
	mov [rsp+0], rbx
	mov rbx, [rsp+0]
	mov rbx, [rbx]
	call [rbx+1*8]
	add rsp, 16
	mov rbx, 0xffffffffffffffff
	mov rcx, STR6
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L7:
	.L8:
	mov rbx, [rsp+16]
	mov rcx, [rbp+40]
	cmp rbx, rcx
	setl bl
	test bl, bl
	je .L10
	jmp .L2
	.L10:
	.L11:
	mov rcx, [rbp+32]
	mov rbx, [rcx]
	inc QWORD [rcx]
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov [rsp+16], rbx
	mov rbx, [rsp+48]
	inc rbx
	mov [rsp+24], rbx
	call parse_expression
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rsp+8], rbx
	mov rcx, [rsp+24]
	mov bl, [rcx]
	mov cl, 0x2b
	cmp bl, cl
	sete bl
	test bl, bl
	je .L12
	sub rsp, 16
	sub rsp, 16
	mov rdi, 0x18
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rcx, [rbp+16]
	mov [rbx+8], rcx
	mov rcx, [rsp+24]
	mov [rbx+16], rcx
	mov QWORD [rbx], Add__VTABLE
	mov rbx, [rsp+8]
	mov [rbp+16], rbx
	add rsp, 16
	jmp .L13
	.L12:
	mov rcx, [rsp+24]
	mov bl, [rcx]
	mov cl, 0x2d
	cmp bl, cl
	sete bl
	test bl, bl
	je .L14
	sub rsp, 16
	sub rsp, 16
	mov rdi, 0x18
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rcx, [rbp+16]
	mov [rbx+8], rcx
	mov rcx, [rsp+24]
	mov [rbx+16], rcx
	mov QWORD [rbx], Sub__VTABLE
	mov rbx, [rsp+8]
	mov [rbp+16], rbx
	add rsp, 16
	jmp .L13
	.L14:
	mov rcx, [rsp+24]
	mov bl, [rcx]
	mov cl, 0x2a
	cmp bl, cl
	sete bl
	test bl, bl
	jne .L16
	mov rsi, [rsp+24]
	mov cl, [rsi]
	mov sil, 0x28
	cmp cl, sil
	sete bl
	.L16:
	test bl, bl
	je .L15
	sub rsp, 16
	sub rsp, 16
	mov rdi, 0x18
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rcx, [rbp+16]
	mov [rbx+8], rcx
	mov rcx, [rsp+24]
	mov [rbx+16], rcx
	mov QWORD [rbx], Mul__VTABLE
	mov rbx, [rsp+8]
	mov [rbp+16], rbx
	add rsp, 16
	jmp .L13
	.L15:
	mov rcx, [rsp+24]
	mov bl, [rcx]
	mov cl, 0x2f
	cmp bl, cl
	sete bl
	test bl, bl
	je .L17
	sub rsp, 16
	sub rsp, 16
	mov rdi, 0x18
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rcx, [rbp+16]
	mov [rbx+8], rcx
	mov rcx, [rsp+24]
	mov [rbx+16], rcx
	mov QWORD [rbx], Div__VTABLE
	mov rbx, [rsp+8]
	mov [rbp+16], rbx
	add rsp, 16
	jmp .L13
	.L17:
	mov rcx, [rsp+24]
	mov bl, [rcx]
	mov cl, 0x25
	cmp bl, cl
	sete bl
	test bl, bl
	je .L18
	sub rsp, 16
	sub rsp, 16
	mov rdi, 0x18
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rcx, [rbp+16]
	mov [rbx+8], rcx
	mov rcx, [rsp+24]
	mov [rbx+16], rcx
	mov QWORD [rbx], Mod__VTABLE
	mov rbx, [rsp+8]
	mov [rbp+16], rbx
	add rsp, 16
	jmp .L13
	.L18:
	mov rcx, [rsp+24]
	mov bl, [rcx]
	mov cl, 0x5e
	cmp bl, cl
	sete bl
	test bl, bl
	je .L19
	sub rsp, 16
	sub rsp, 16
	mov rdi, 0x18
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rcx, [rbp+16]
	mov [rbx+8], rcx
	mov rcx, [rsp+24]
	mov [rbx+16], rcx
	mov QWORD [rbx], Pow__VTABLE
	mov rbx, [rsp+8]
	mov [rbp+16], rbx
	add rsp, 16
	jmp .L13
	.L19:
	.L13:
	jmp .L1
	.L2:
	add rsp, 32
	.L0:
	leave
	ret

global parse:function
parse:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rbx, [rsp+0]
	sub rsp, 32
	mov [rsp+0], rbx
	mov [rsp+24], rbx
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	call tokenize
	mov rbx, [rsp+24]
	add rsp, 32
	mov rax, .L1
	mov rdx, rbp
	call __exception_push
	sub rsp, 16
	xor rbx, rbx
	mov [rsp+8], rbx
	sub rsp, 32
	lea rbx, [rsp+48]
	mov [rsp+8], rbx
	lea rbx, [rsp+40]
	mov [rsp+16], rbx
	xor rbx, rbx
	mov [rsp+24], rbx
	call parse_expression
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rbp+16], rbx
	add rsp, 16
	call __exception_pop
	jmp .L2
	.L1:
	sub rsp, 16
	mov [rsp+8], rax
	mov [rsp+0], rdx
	sub rsp, 16
	lea rbx, [rsp+32]
	mov [rsp+0], rbx
	call vector.free
	add rsp, 16
	mov rbx, [rsp+8]
	mov rcx, [rsp+0]
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	add rsp, 16
	.L2:
	sub rsp, 16
	lea rbx, [rsp+16]
	mov [rsp+0], rbx
	call vector.free
	add rsp, 16
	.L0:
	leave
	ret

global main:function
main:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rbx, STR7
	mov [rsp+0], rbx
	call println
	add rsp, 16
	sub rsp, 1024
	.L1:
	sub rsp, 16
	mov rbx, STR8
	mov [rsp+0], rbx
	call println
	add rsp, 16
	sub rsp, 32
	lea rbx, [rsp+32]
	mov [rsp+8], rbx
	mov rbx, 0x400
	mov [rsp+16], rbx
	call input
	add rsp, 32
	lea rbx, [rsp+0]
	xor rcx, rcx
	mov sil, [rbx+rcx*1]
	mov bl, 0x71
	cmp sil, bl
	sete bl
	test bl, bl
	je .L3
	jmp .L2
	.L3:
	.L4:
	mov rax, .L5
	mov rdx, rbp
	call __exception_push
	sub rsp, 16
	sub rsp, 16
	lea rbx, [rsp+32]
	mov [rsp+8], rbx
	call parse
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rsp+8], rbx
	sub rsp, 16
	mov rbx, STR9
	mov [rsp+0], rbx
	sub rsp, 16
	mov rbx, [rsp+40]
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rbx, [rbx]
	call [rbx+0*8]
	movsd xmm0, [rsp+0]
	add rsp, 16
	movsd [rsp+8], xmm0
	call println
	add rsp, 16
	sub rsp, 16
	mov rbx, [rsp+24]
	mov [rsp+0], rbx
	mov rbx, [rsp+0]
	mov rbx, [rbx]
	call [rbx+1*8]
	add rsp, 16
	add rsp, 16
	call __exception_pop
	jmp .L6
	.L5:
	sub rsp, 16
	mov [rsp+8], rax
	mov [rsp+0], rdx
	sub rsp, 16
	mov rbx, STR10
	mov [rsp+0], rbx
	mov rbx, [rsp+16]
	mov [rsp+8], rbx
	call println
	add rsp, 16
	add rsp, 16
	.L6:
	jmp .L1
	.L2:
	add rsp, 1024
	.L0:
	leave
	ret


extern putc:function
extern vasprintf:function
extern fseeko:function
extern fileno:function
extern sprint:function
extern fputc:function
extern log:function
extern ecvt_r:function
extern strerror:function
extern stpcpy:function
extern nanosleep:function
extern sprintf:function
extern strnlen:function
extern vsnprintf:function
extern sin:function
extern cbrt:function
extern puts:function
extern wctomb:function
extern copysign:function
extern vdprintf:function
extern setstate:function
extern strcspn:function
extern print:function
extern mblen:function
extern rpmatch:function
extern putw:function
extern strndup:function
extern fminf:function
extern fwrite:function
extern fputs:function
extern ctime:function
extern expf:function
extern coshf:function
extern timer_delete:function
extern mkstemps:function
extern log2:function
extern rand_r:function
extern erand48:function
extern quick_exit:function
extern memmove:function
extern pow:function
extern a64l:function
extern strsignal:function
extern rename:function
extern timespec_get:function
extern hypotf:function
extern fclose:function
extern is_printable:function
extern strtoul:function
extern tmpnam_r:function
extern mrand48:function
extern aligned_alloc:function
extern getloadavg:function
extern setvbuf:function
extern memcmp:function
extern random:function
extern reallocarray:function
extern strtouq:function
extern labs:function
extern qecvt:function
extern wait_seconds:function
extern acos:function
extern vfscanf:function
extern arc4random_buf:function
extern fflush:function
extern getline:function
extern atanf:function
extern memset:function
extern localtime_r:function
extern is_num:function
extern fseek:function
extern ftrylockfile:function
extern llabs:function
extern strcasestr:function
extern putc_unlocked:function
extern sqrtf:function
extern clock_nanosleep:function
extern realpath:function
extern stpncpy:function
extern __overflow:function
extern strncpy:function
extern feof_unlocked:function
extern gmtime_r:function
extern setenv:function
extern fread_unlocked:function
extern fmemopen:function
extern l64a:function
extern asctime_r:function
extern malloc:function
extern unsetenv:function
extern fprintf:function
extern exit:function
extern fdopen:function
extern setstate_r:function
extern strncat:function
extern fread:function
extern div:function
extern ceilf:function
extern log10:function
extern tan:function
extern timegm:function
extern strchrnul:function
extern modf:function
extern mktime:function
extern logf:function
extern setbuf:function
extern vprintf:function
extern putchar_unlocked:function
extern fmodf:function
extern clock:function
extern renameat:function
extern mktemp:function
extern __stpncpy:function
extern clearenv:function
extern sinf:function
extern fileno_unlocked:function
extern getchar_unlocked:function
extern random_r:function
extern mkdtemp:function
extern strstr:function
extern fmaxf:function
extern sinh:function
extern vsscanf:function
extern gcvt:function
extern timer_create:function
extern drand48:function
extern print_format:function
extern strcmp:function
extern wait_milliseconds:function
extern strfind:function
extern open_memstream:function
extern vsprintf:function
extern absf:function
extern fgetc_unlocked:function
extern lrand48:function
extern tgammaf:function
extern absi:function
extern strsep:function
extern __stpcpy:function
extern putenv:function
extern fabsf:function
extern floor:function
extern explicit_bzero:function
extern ferror_unlocked:function
extern srandom_r:function
extern ftello:function
extern pclose:function
extern atof:function
extern cosf:function
extern asin:function
extern atoi:function
extern exp:function
extern cosh:function
extern remove:function
extern get_seconds:function
extern flockfile:function
extern atol:function
extern lcong48_r:function
extern tmpfile:function
extern strlcpy:function
extern cbrtf:function
extern __memcmpeq:function
extern srandom:function
extern qfcvt_r:function
extern __strtok_r:function
extern ftell:function
extern tgamma:function
extern fopen:function
extern srand:function
extern abort:function
extern tzset:function
extern clock_gettime:function
extern mempcpy:function
extern atoll:function
extern memchr:function
extern strlcat:function
extern strdfind:function
extern finite:function
extern feof:function
extern popen:function
extern free:function
extern getc:function
extern strcoll:function
extern gmtime:function
extern ctime_r:function
extern clearerr_unlocked:function
extern qfcvt:function
extern system:function
extern get_milliseconds:function
extern drand48_r:function
extern fmod:function
extern clock_settime:function
extern erand48_r:function
extern fgetc:function
extern __getdelim:function
extern arc4random_uniform:function
extern __uflow:function
extern memcpy:function
extern to_lower:function
extern jrand48_r:function
extern mbtowc:function
extern memset_explicit:function
extern clock_getcpuclockid:function
extern seed48:function
extern input_char:function
extern lrand48_r:function
extern memccpy:function
extern vfprintf:function
extern mrand48_r:function
extern time:function
extern nrand48_r:function
extern fscanf:function
extern strequal:function
extern tempnam:function
extern ecvt:function
extern copysignf:function
extern hypot:function
extern srand48_r:function
extern abs:function
extern getc_unlocked:function
extern getw:function
extern strtok_r:function
extern strlen:function
extern sinhf:function
extern fgets:function
extern _Exit:function
extern __mempcpy:function
extern log2f:function
extern timelocal:function
extern sprintln:function
extern ceil:function
extern memmem:function
extern vscanf:function
extern strdup:function
extern srand48:function
extern fcvt_r:function
extern atan:function
extern ctermid:function
extern strrchr:function
extern floorf:function
extern difftime:function
extern rewind:function
extern getenv:function
extern log10f:function
extern tanf:function
extern getdelim:function
extern strftime:function
extern to_upper:function
extern timer_gettime:function
extern ferror:function
extern input:function
extern funlockfile:function
extern printf:function
extern strerror_r:function
extern initstate:function
extern strchr:function
extern dprintf:function
extern putchar:function
extern localtime:function
extern timer_settime:function
extern atan2f:function
extern getsubopt:function
extern sscanf:function
extern __ctype_get_mb_cur_max:function
extern seed48_r:function
extern lcong48:function
extern is_alpha:function
extern realloc:function
extern __asprintf:function
extern strcpy:function
extern exp2f:function
extern cos:function
extern ungetc:function
extern asctime:function
extern strncmp:function
extern strtoull:function
extern strspn:function
extern fmin:function
extern scanf:function
extern arc4random:function
extern fmax:function
extern freopen:function
extern ldiv:function
extern clearerr:function
extern strcat:function
extern asinf:function
extern wcstombs:function
extern qecvt_r:function
extern clock_getres:function
extern jrand48:function
extern lldiv:function
extern fflush_unlocked:function
extern posix_memalign:function
extern fabs:function
extern powf:function
extern getchar:function
extern nrand48:function
extern exp2:function
extern strtod:function
extern valloc:function
extern mkstemp:function
extern strtof:function
extern fwrite_unlocked:function
extern rand:function
extern qgcvt:function
extern setbuffer:function
extern initstate_r:function
extern asprintf:function
extern strtok:function
extern println:function
extern strtol:function
extern strpbrk:function
extern round:function
extern is_whitespace:function
extern sprint_format:function
extern sqrt:function
extern error:function
extern strtold:function
extern acosf:function
extern tmpnam:function
extern strtoq:function
extern calloc:function
extern roundf:function
extern randint:function
extern setlinebuf:function
extern timer_getoverrun:function
extern mbstowcs:function
extern fcvt:function
extern snprintf:function
extern strtoll:function
extern fputc_unlocked:function
extern strxfrm:function
extern atan2:function
extern dysize:function
extern is_alnum:function
extern perror:function
extern FILE.print:function
extern FILE.println:function
extern FILE.read:function
extern FILE.write:function
extern FILE.flush:function
extern FILE.close:function
extern string.print:function
extern string.fprint:function
extern string.copy:function
extern string.slice:function
extern string.replace:function
extern string.find:function
extern string.dfind:function
extern string.compare:function
extern string.is_equal:function
extern string.str_equal:function
extern string.is_heap:function
extern string.is_shared:function
extern string.free:function
extern vector.reserve:function
extern vector.copy:function
extern vector.in_range:function
extern vector.at:function
extern vector.append:function
extern vector.pop:function
extern vector.append_arr:function
extern vector.append_vector:function
extern vector.insert:function
extern vector.remove:function
extern vector.free:function
extern FILE.open:function
extern fixed.from_int:function
extern fixed.from_float:function
extern fixed.from_string:function
extern fixed.to_int:function
extern fixed.to_float:function
extern fixed.mul:function
extern fixed.div:function
extern fixed.mod:function
extern string.from_str:function
extern string.from_shared:function
extern string.new:function
extern string.format:function
extern vector.empty:function
extern vector.new:function
extern vector.from_arr:function
Value.free equ Expr.free
Add.eval equ BinOp.eval
Add.free equ BinOp.free
Sub.eval equ BinOp.eval
Sub.free equ BinOp.free
Mul.eval equ BinOp.eval
Mul.free equ BinOp.free
Div.eval equ BinOp.eval
Div.free equ BinOp.free
Mod.eval equ BinOp.eval
Mod.free equ BinOp.free
Pow.eval equ BinOp.eval
Pow.free equ BinOp.free
extern __exception_push:function
extern __exception_pop:function
extern __exception_throw:function


section .data align=16
__FP_TMP: times 4 dq 0
__GP_TMP: times 4 dq 0
extern stdin:data
extern stdout:data
extern stderr:data
extern signgam:data
extern __tzname:data
extern __daylight:data
extern __timezone:data
extern tzname:data
extern daylight:data
extern timezone:data
static Expr__VTABLE:data
Expr__VTABLE:
dq Expr.eval
dq Expr.free
static Value__VTABLE:data
Value__VTABLE:
dq Value.eval
dq Value.free
static Neg__VTABLE:data
Neg__VTABLE:
dq Neg.eval
dq Neg.free
static BinOp__VTABLE:data
BinOp__VTABLE:
dq BinOp.eval
dq BinOp.free
dq BinOp.compute
static Add__VTABLE:data
Add__VTABLE:
dq Add.eval
dq Add.free
dq Add.compute
static Sub__VTABLE:data
Sub__VTABLE:
dq Sub.eval
dq Sub.free
dq Sub.compute
static Mul__VTABLE:data
Mul__VTABLE:
dq Mul.eval
dq Mul.free
dq Mul.compute
static Div__VTABLE:data
Div__VTABLE:
dq Div.eval
dq Div.free
dq Div.compute
static Mod__VTABLE:data
Mod__VTABLE:
dq Mod.eval
dq Mod.free
dq Mod.compute
static Pow__VTABLE:data
Pow__VTABLE:
dq Pow.eval
dq Pow.free
dq Pow.compute
extern FILE:data
extern fixed:data
extern string:data
extern vector:data


section .rodata align=16
__FABS_MASKd: dq 0x7FFFFFFFFFFFFFFF, 0
__FABS_MASKs: dd 0x7FFFFFFF, 0, 0, 0
__FNEG_MASKd: dq 0x8000000000000000, 0
__FNEG_MASKs: dd 0x80000000, 0, 0, 0
STR0:
db "Expression missing",0
times 3 db 0
STR1:
db "%f",0
times 3 db 0
STR2:
db "Missing closing ')'",0
dw 0
STR3:
db "Expected closing ')'",0
db 0
STR4:
db "Invalid term expression",0
times 6 db 0
STR5:
db "No implicit multiplication",0
times 3 db 0
STR6:
db "Invalid operator",0
times 5 db 0
STR7:
db "[==== Press 'q' to quit calculator. ====]",0
dd 0
STR8:
db "",0
times 5 db 0
STR9:
db "= %f",0
db 0
STR10:
db "%s",0
times 3 db 0
