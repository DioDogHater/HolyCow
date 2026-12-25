section .text
BITS 64
CPU ALL
default REL

global FILE.print:function
FILE.print:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+0], rbx
	lea rbx, [rbp+32]
	mov [rsp+8], rbx
	mov rbx, [rbp+16]
	mov [rsp+16], rbx
	call print_format
	add rsp, 32
	.L0:
	leave
	ret

global FILE.println:function
FILE.println:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+0], rbx
	lea rbx, [rbp+32]
	mov [rsp+8], rbx
	mov rbx, [rbp+16]
	mov [rsp+16], rbx
	call print_format
	add rsp, 32
	sub rsp, 16
	mov rsi, [rbp+16]
	mov rdi, 0xa
	call fputc
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global FILE.read:function
FILE.read:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rcx, [rbp+24]
	mov rdx, [rbp+40]
	mov rsi, 0x1
	mov rdi, [rbp+32]
	call fread
	mov [rsp+0], rax
	movsxd rbx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+16], rbx
	sub rsp, 16
	mov rdi, [rbp+24]
	call ferror
	mov [rsp+0], rax
	mov ebx, [rsp+0]
	add rsp, 16
	test ebx, ebx
	je .L1
	xor rbx, rbx
	mov rcx, STR0
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L1:
	.L2:
	.L0:
	leave
	ret

global FILE.write:function
FILE.write:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rcx, [rbp+24]
	mov rdx, [rbp+40]
	mov rsi, 0x1
	mov rdi, [rbp+32]
	call fwrite
	mov [rsp+0], rax
	movsxd rbx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+16], rbx
	sub rsp, 16
	mov rdi, [rbp+24]
	call ferror
	mov [rsp+0], rax
	mov ebx, [rsp+0]
	add rsp, 16
	test ebx, ebx
	je .L1
	xor rbx, rbx
	mov rcx, STR1
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L1:
	.L2:
	.L0:
	leave
	ret

global FILE.flush:function
FILE.flush:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rdi, [rbp+16]
	call fflush
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global FILE.close:function
FILE.close:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rdi, [rbp+24]
	call fclose
	mov [rsp+0], rax
	add rsp, 16
	xor rbx, rbx
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global FILE.open:function
FILE.open:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rsi, [rbp+32]
	mov rdi, [rbp+24]
	call fopen
	mov [rsp+0], rax
	mov rbx, [rsp+0]
	add rsp, 16
	mov [rbp+16], rbx
	mov rcx, [rbp+16]
	test rcx, rcx
	sete bl
	test bl, bl
	je .L1
	xor rbx, rbx
	mov rcx, STR2
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L1:
	.L2:
	.L0:
	leave
	ret

global absi:function
absi:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+24]
	xor rsi, rsi
	cmp rcx, rsi
	setl cl
	test cl, cl
	je .L1
	mov rbx, [rbp+24]
	neg rbx
	jmp .L2
	.L1:
	mov rbx, [rbp+24]
	.L2:
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global randint:function
randint:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call rand
	mov [rsp+0], rax
	movsxd rax, DWORD [rsp+0]
	add rsp, 16
	mov rbx, [rbp+32]
	mov rcx, [rbp+24]
	sub rbx, rcx
	xor rdx, rdx
	idiv rbx
	mov rax, rdx
	mov rbx, [rbp+24]
	add rax, rbx
	mov [rbp+16], rax
	.L0:
	leave
	ret

global is_alpha:function
is_alpha:
	push rbp
	mov rbp, rsp
	mov bl, [rbp+17]
	mov cl, 0x61
	cmp bl, cl
	setae bl
	test bl, bl
	je .L2
	mov cl, [rbp+17]
	mov sil, 0x7a
	cmp cl, sil
	setbe bl
	.L2:
	test bl, bl
	jne .L1
	mov cl, [rbp+17]
	mov sil, 0x41
	cmp cl, sil
	setae bl
	test bl, bl
	je .L3
	mov cl, [rbp+17]
	mov sil, 0x5a
	cmp cl, sil
	setbe bl
	.L3:
	.L1:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global is_num:function
is_num:
	push rbp
	mov rbp, rsp
	mov bl, [rbp+17]
	mov cl, 0x30
	cmp bl, cl
	setae bl
	test bl, bl
	je .L1
	mov cl, [rbp+17]
	mov sil, 0x39
	cmp cl, sil
	setbe bl
	.L1:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global is_alnum:function
is_alnum:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov bl, [rbp+17]
	mov [rsp+1], bl
	call is_alpha
	mov bl, [rsp+0]
	add rsp, 16
	test bl, bl
	jne .L1
	sub rsp, 16
	mov bl, [rbp+17]
	mov [rsp+1], bl
	call is_num
	mov bl, [rsp+0]
	add rsp, 16
	.L1:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global is_whitespace:function
is_whitespace:
	push rbp
	mov rbp, rsp
	mov bl, [rbp+17]
	mov cl, 0x20
	cmp bl, cl
	sete bl
	test bl, bl
	jne .L5
	mov cl, [rbp+17]
	mov sil, 0x9
	cmp cl, sil
	sete bl
	.L5:
	test bl, bl
	jne .L4
	mov cl, [rbp+17]
	mov sil, 0xa
	cmp cl, sil
	sete bl
	.L4:
	test bl, bl
	jne .L3
	mov cl, [rbp+17]
	mov sil, 0xd
	cmp cl, sil
	sete bl
	.L3:
	test bl, bl
	jne .L2
	mov cl, [rbp+17]
	mov sil, 0xc
	cmp cl, sil
	sete bl
	.L2:
	test bl, bl
	jne .L1
	mov cl, [rbp+17]
	mov sil, 0xb
	cmp cl, sil
	sete bl
	.L1:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global is_printable:function
is_printable:
	push rbp
	mov rbp, rsp
	movzx rbx, BYTE [rbp+17]
	mov rcx, 0x21
	cmp rbx, rcx
	setge bl
	test bl, bl
	je .L1
	movzx rcx, BYTE [rbp+17]
	mov rsi, 0x7e
	cmp rcx, rsi
	setle bl
	.L1:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global to_lower:function
to_lower:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov [rsp+15], bl
	mov bl, [rbp+17]
	mov [rsp+1], bl
	call is_alpha
	mov bl, [rsp+15]
	mov cl, [rsp+0]
	add rsp, 16
	test cl, cl
	je .L1
	mov bl, [rbp+17]
	or bl, 0x20
	jmp .L2
	.L1:
	mov bl, [rbp+17]
	.L2:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global to_upper:function
to_upper:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov [rsp+15], bl
	mov bl, [rbp+17]
	mov [rsp+1], bl
	call is_alpha
	mov bl, [rsp+15]
	mov cl, [rsp+0]
	add rsp, 16
	test cl, cl
	je .L1
	mov bl, [rbp+17]
	and bl, 0xdf
	jmp .L2
	.L1:
	mov bl, [rbp+17]
	.L2:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global fixed.from_int:function
fixed.from_int:
	push rbp
	mov rbp, rsp
	mov ebx, [rbp+24]
	shl ebx, 15
	mov [rbp+16], ebx
	.L0:
	leave
	ret

global fixed.from_float:function
fixed.from_float:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov [rsp+12], ebx
	movsd xmm0, [rbp+24]
	movsd xmm1, [FP0]
	mulsd xmm0, xmm1
	call round
	movsd [rsp+0], xmm0
	mov ebx, [rsp+12]
	movsd xmm0, [rsp+0]
	add rsp, 16
	cvttsd2si ebx, xmm0
	mov [rbp+16], ebx
	.L0:
	leave
	ret

global fixed.from_string:function
fixed.from_string:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rbx, [rbp+32]
	mov rcx, 0xffffffffffffffff
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 16
	mov rdi, [rbp+24]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+32], rbx
	.L1:
	.L2:
	xor ebx, ebx
	mov [rsp+12], ebx
	xor ebx, ebx
	mov [rsp+8], ebx
	mov ebx, 0x1
	mov [rsp+4], ebx
	xor bl, bl
	mov [rsp+3], bl
	xor bl, bl
	mov [rsp+2], bl
	.L3:
	mov rbx, [rbp+32]
	test rbx, rbx
	je .L5
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov bl, 0x2d
	cmp cl, bl
	sete bl
	test bl, bl
	je .L6
	mov cl, [rsp+3]
	test cl, cl
	sete bl
	mov [rsp+3], bl
	jmp .L7
	.L6:
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov bl, 0x30
	cmp cl, bl
	setae bl
	test bl, bl
	je .L9
	mov rcx, [rbp+24]
	mov sil, [rcx]
	mov cl, 0x39
	cmp sil, cl
	setbe bl
	.L9:
	test bl, bl
	je .L8
	mov bl, [rsp+2]
	test bl, bl
	je .L10
	mov ebx, [rsp+8]
	shl ebx, 1
	lea ebx, [ebx+ebx*4]
	mov rsi, [rbp+24]
	movzx ecx, BYTE [rsi]
	sub ecx, 0x30
	shl ecx, 15
	add ebx, ecx
	mov [rsp+8], ebx
	mov ebx, [rsp+4]
	shl ebx, 1
	lea ebx, [ebx+ebx*4]
	mov [rsp+4], ebx
	jmp .L11
	.L10:
	mov ebx, [rsp+12]
	shl ebx, 1
	lea ebx, [ebx+ebx*4]
	mov rsi, [rbp+24]
	movzx ecx, BYTE [rsi]
	sub ecx, 0x30
	shl ecx, 15
	add ebx, ecx
	mov [rsp+12], ebx
	.L11:
	jmp .L7
	.L8:
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov bl, 0x2e
	cmp cl, bl
	sete bl
	test bl, bl
	je .L12
	mov bl, 0x1
	mov [rsp+2], bl
	jmp .L7
	.L12:
	jmp .L5
	.L7:
	.L4:
	inc QWORD [rbp+24]
	mov rbx, [rbp+24]
	dec QWORD [rbp+32]
	mov rbx, [rbp+32]
	jmp .L3
	.L5:
	mov ebx, [rsp+12]
	mov eax, [rsp+8]
	mov ecx, [rsp+4]
	xor rdx, rdx
	idiv ecx
	and eax, 0x7fff
	add ebx, eax
	mov [rsp+12], ebx
	mov bl, [rsp+3]
	test bl, bl
	je .L13
	mov ebx, [rsp+12]
	neg ebx
	mov [rsp+12], ebx
	.L13:
	.L14:
	mov ebx, [rsp+12]
	mov [rbp+16], ebx
	.L0:
	leave
	ret

global fixed.to_int:function
fixed.to_int:
	push rbp
	mov rbp, rsp
	movsxd rbx, DWORD [rbp+24]
	sar rbx, 15
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global fixed.to_float:function
fixed.to_float:
	push rbp
	mov rbp, rsp
	movsxd rbx, DWORD [rbp+24]
	cvtsi2ss xmm0, rbx
	cvtss2sd xmm0, xmm0
	movsd xmm1, [FP0]
	divsd xmm0, xmm1
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global fixed.mul:function
fixed.mul:
	push rbp
	mov rbp, rsp
	movsxd rax, DWORD [rbp+20]
	movsxd rbx, DWORD [rbp+24]
	imul rbx
	sar rax, 15
	mov [rbp+16], eax
	.L0:
	leave
	ret

global fixed.div:function
fixed.div:
	push rbp
	mov rbp, rsp
	movsxd rax, DWORD [rbp+20]
	shl rax, 15
	movsxd rbx, DWORD [rbp+24]
	xor rdx, rdx
	idiv rbx
	mov [rbp+16], eax
	.L0:
	leave
	ret

global fixed.mod:function
fixed.mod:
	push rbp
	mov rbp, rsp
	movsxd rax, DWORD [rbp+20]
	shl rax, 15
	movsxd rbx, DWORD [rbp+24]
	xor rdx, rdx
	idiv rbx
	mov rax, rdx
	mov [rbp+16], eax
	.L0:
	leave
	ret

global strfind:function
strfind:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+40]
	mov rcx, 0xffffffffffffffff
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 16
	mov rdi, [rbp+24]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+40], rbx
	.L1:
	.L2:
	mov bl, [rbp+48]
	test bl, bl
	je .L3
	mov rbx, [rbp+24]
	mov rcx, [rbp+40]
	dec rcx
	add rbx, rcx
	mov [rbp+24], rbx
	.L3:
	.L4:
	xor rbx, rbx
	mov [rbp+16], rbx
	.L5:
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov bl, [rbp+32]
	cmp cl, bl
	setne bl
	test bl, bl
	je .L8
	mov rcx, [rbp+16]
	mov rsi, [rbp+40]
	cmp rcx, rsi
	setl bl
	.L8:
	test bl, bl
	je .L7
	.L6:
	inc QWORD [rbp+16]
	mov rbx, [rbp+16]
	mov cl, [rbp+48]
	test cl, cl
	je .L9
	dec QWORD [rbp+24]
	mov rbx, [rbp+24]
	jmp .L10
	.L9:
	inc QWORD [rbp+24]
	mov rbx, [rbp+24]
	.L10:
	jmp .L5
	.L7:
	mov rbx, [rbp+16]
	mov rcx, [rbp+40]
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L11
	mov rbx, 0xffffffffffffffff
	mov [rbp+16], rbx
	.L11:
	.L12:
	.L0:
	leave
	ret

global strdfind:function
strdfind:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+40]
	mov rcx, 0xffffffffffffffff
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 16
	mov rdi, [rbp+24]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+40], rbx
	.L1:
	.L2:
	mov bl, [rbp+48]
	test bl, bl
	je .L3
	mov rbx, [rbp+24]
	mov rcx, [rbp+40]
	dec rcx
	add rbx, rcx
	mov [rbp+24], rbx
	.L3:
	.L4:
	xor rbx, rbx
	mov [rbp+16], rbx
	.L5:
	mov rbx, [rbp+24]
	mov cl, [rbx]
	mov bl, [rbp+32]
	cmp cl, bl
	sete bl
	test bl, bl
	je .L8
	mov rcx, [rbp+16]
	mov rsi, [rbp+40]
	cmp rcx, rsi
	setl bl
	.L8:
	test bl, bl
	je .L7
	.L6:
	inc QWORD [rbp+16]
	mov rbx, [rbp+16]
	mov cl, [rbp+48]
	test cl, cl
	je .L9
	dec QWORD [rbp+24]
	mov rbx, [rbp+24]
	jmp .L10
	.L9:
	inc QWORD [rbp+24]
	mov rbx, [rbp+24]
	.L10:
	jmp .L5
	.L7:
	mov rbx, [rbp+16]
	mov rcx, [rbp+40]
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L11
	mov rbx, 0xffffffffffffffff
	mov [rbp+16], rbx
	.L11:
	.L12:
	.L0:
	leave
	ret

global strequal:function
strequal:
	push rbp
	mov rbp, rsp
	mov bl, 0x1
	mov [rbp+16], bl
	.L1:
	mov rbx, [rbp+24]
	test rbx, rbx
	setne cl
	je .L4
	mov rbx, [rbp+32]
	test rbx, rbx
	setne cl
	.L4:
	test cl, cl
	je .L3
	mov rbx, [rbp+24]
	mov rcx, [rbp+32]
	cmp rbx, rcx
	setne bl
	test bl, bl
	je .L5
	xor bl, bl
	mov [rbp+16], bl
	jmp .L0
	.L5:
	.L6:
	.L2:
	inc QWORD [rbp+24]
	mov rbx, [rbp+24]
	inc QWORD [rbp+32]
	mov rbx, [rbp+32]
	jmp .L1
	.L3:
	mov rbx, [rbp+24]
	test rbx, rbx
	setne cl
	jne .L9
	mov rbx, [rbp+32]
	test rbx, rbx
	setne cl
	.L9:
	test cl, cl
	je .L7
	xor bl, bl
	mov [rbp+16], bl
	.L7:
	.L8:
	.L0:
	leave
	ret

global get_seconds:function
get_seconds:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	sub rsp, 16
	lea rsi, [rsp+32]
	xor rdi, rdi
	call clock_gettime
	mov [rsp+0], rax
	mov ebx, [rsp+0]
	add rsp, 16
	mov [rsp+12], ebx
	mov ebx, [rsp+12]
	test ebx, ebx
	je .L1
	mov rbx, 0x4
	mov rcx, STR3
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L1:
	.L2:
	mov rbx, [rsp+16]
	cvtsi2sd xmm0, rbx
	mov rbx, [rsp+24]
	cvtsi2ss xmm1, rbx
	cvtsd2ss xmm2, [FP1]
	divss xmm1, xmm2
	cvtss2sd xmm1, xmm1
	addsd xmm0, xmm1
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global get_milliseconds:function
get_milliseconds:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	sub rsp, 16
	lea rsi, [rsp+32]
	xor rdi, rdi
	call clock_gettime
	mov [rsp+0], rax
	mov ebx, [rsp+0]
	add rsp, 16
	mov [rsp+12], ebx
	mov ebx, [rsp+12]
	test ebx, ebx
	je .L1
	mov rbx, 0x4
	mov rcx, STR4
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L1:
	.L2:
	mov rbx, [rsp+16]
	cvtsi2ss xmm0, rbx
	cvtsd2ss xmm1, [FP2]
	mulss xmm0, xmm1
	mov rbx, [rsp+24]
	cvtsi2ss xmm1, rbx
	cvtsd2ss xmm2, [FP3]
	divss xmm1, xmm2
	addss xmm0, xmm1
	cvtss2sd xmm0, xmm0
	movsd [rbp+16], xmm0
	.L0:
	leave
	ret

global wait_seconds:function
wait_seconds:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rbx, [rsp+0]
	movsd xmm0, [rbp+16]
	cvttsd2si rcx, xmm0
	mov [rbx+0], rcx
	cvtsd2ss xmm0, [rbp+16]
	cvtsd2ss xmm1, [FP1]
	mulss xmm0, xmm1
	cvtss2sd xmm0, xmm0
	movsd xmm1, [rbp+16]
	cvttsd2si rsi, xmm1
	cvtsi2sd xmm1, rsi
	subsd xmm0, xmm1
	cvttsd2si rcx, xmm0
	mov [rbx+8], rcx
	sub rsp, 16
	xor rsi, rsi
	lea rdi, [rsp+16]
	call nanosleep
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global wait_milliseconds:function
wait_milliseconds:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rbx, [rsp+0]
	movsd xmm0, [rbp+16]
	mov rsi, 0x3e8
	cvtsi2sd xmm1, rsi
	divsd xmm0, xmm1
	cvttsd2si rcx, xmm0
	mov [rbx+0], rcx
	cvtsd2ss xmm0, [rbp+16]
	cvtsd2ss xmm1, [FP3]
	mulss xmm0, xmm1
	cvtss2sd xmm0, xmm0
	cvttsd2si rcx, xmm0
	mov [rbx+8], rcx
	sub rsp, 16
	xor rsi, rsi
	lea rdi, [rsp+16]
	call nanosleep
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global string.ref_cnt:function
string.ref_cnt:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+24]
	mov rbx, [rcx+0]
	mov rsi, [rbp+24]
	mov rcx, [rsi+16]
	sub rbx, rcx
	sub rbx, 0x8
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global string.mem_size:function
string.mem_size:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+24]
	mov rbx, [rcx+16]
	mov rsi, [rbp+24]
	mov rcx, [rsi+8]
	add rbx, rcx
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global string.print:function
string.print:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+16]
	mov rdx, [rbx+0]
	mov rbx, [rbp+16]
	mov rsi, [rbx+8]
	mov rdi, STR5
	call printf
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global string.fprint:function
string.fprint:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rcx, [rbp+24]
	mov rbx, [rbp+16]
	mov rdx, [rbx+8]
	mov rsi, 0x1
	mov rbx, [rbp+16]
	mov rdi, [rbx+0]
	call fwrite
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global string.copy:function
string.copy:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+16]
	sub rsp, 32
	mov [rsp+0], rbx
	mov [rsp+24], rbx
	mov rcx, [rbp+24]
	mov rbx, [rcx+0]
	mov [rsp+8], rbx
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov [rsp+16], rbx
	call string.new
	mov rbx, [rsp+24]
	add rsp, 32
	.L0:
	leave
	ret

global string.slice:function
string.slice:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+24]
	mov rcx, [rbp+32]
	add rbx, rcx
	mov rsi, [rbp+16]
	mov rcx, [rsi+8]
	cmp rbx, rcx
	setae bl
	test bl, bl
	je .L1
	mov rbx, [rbp+16]
	xor rcx, rcx
	mov [rbx+8], rcx
	jmp .L0
	.L1:
	.L2:
	mov rbx, [rbp+16]
	mov rsi, [rbp+16]
	mov rcx, [rsi+0]
	mov rsi, [rbp+24]
	add rcx, rsi
	mov [rbx+0], rcx
	mov rbx, [rbp+16]
	mov rsi, [rbp+16]
	mov rcx, [rsi+16]
	mov rsi, [rbp+24]
	add rcx, rsi
	mov [rbx+16], rcx
	mov rbx, [rbp+16]
	mov rsi, [rbp+16]
	mov rcx, [rsi+8]
	mov rsi, [rbp+32]
	mov rdi, [rbp+24]
	add rsi, rdi
	sub rcx, rsi
	mov [rbx+8], rcx
	.L0:
	leave
	ret

global string.replace:function
string.replace:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	sub rsp, 16
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	call string.is_shared
	mov bl, [rsp+0]
	add rsp, 16
	test bl, bl
	je .L1
	sub rsp, 32
	lea rbx, [rsp+0]
	sub rsp, 32
	mov [rsp+0], rbx
	mov [rsp+24], rbx
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	call string.copy
	mov rbx, [rsp+24]
	add rsp, 32
	sub rsp, 16
	mov rbx, [rbp+16]
	mov [rsp+0], rbx
	call string.free
	add rsp, 16
	mov rbx, [rbp+16]
	cld
	lea rdi, [rbx]
	lea rsi, [rsp+0]
	mov rcx, 4
	rep movsq
	add rsp, 32
	.L1:
	.L2:
	mov rcx, [rbp+16]
	mov rbx, [rcx+0]
	mov [rsp+8], rbx
	mov rcx, [rbp+16]
	mov rbx, [rcx+8]
	.L3:
	test rbx, rbx
	je .L5
	mov rcx, [rsp+8]
	mov sil, [rcx]
	mov cl, [rbp+24]
	cmp sil, cl
	sete cl
	test cl, cl
	je .L6
	mov r8, [rsp+8]
	mov cl, [rbp+25]
	mov [r8], cl
	.L6:
	.L7:
	mov rcx, [rsp+8]
	inc QWORD [rsp+8]
	.L4:
	dec rbx
	jmp .L3
	.L5:
	.L0:
	leave
	ret

global string.find:function
string.find:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov rcx, [rbp+24]
	mov rbx, [rcx+0]
	mov [rsp+8], rbx
	mov bl, [rbp+32]
	mov [rsp+16], bl
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov [rsp+24], rbx
	mov bl, [rbp+33]
	mov [rsp+32], bl
	call strfind
	mov rbx, [rsp+0]
	add rsp, 48
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global string.dfind:function
string.dfind:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov rcx, [rbp+24]
	mov rbx, [rcx+0]
	mov [rsp+8], rbx
	mov bl, [rbp+32]
	mov [rsp+16], bl
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov [rsp+24], rbx
	mov bl, [rbp+33]
	mov [rsp+32], bl
	call strdfind
	mov rbx, [rsp+0]
	add rsp, 48
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global string.compare:function
string.compare:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rsi, [rbp+24]
	mov rcx, [rsi+8]
	mov rdi, [rbp+32]
	mov rsi, [rdi+8]
	cmp rcx, rsi
	setb cl
	test cl, cl
	je .L1
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	jmp .L2
	.L1:
	mov rcx, [rbp+32]
	mov rbx, [rcx+8]
	.L2:
	mov [rsp+8], rbx
	sub rsp, 16
	mov rdx, [rsp+24]
	mov rbx, [rbp+32]
	mov rsi, [rbx+0]
	mov rbx, [rbp+24]
	mov rdi, [rbx+0]
	call strncmp
	mov [rsp+0], rax
	movsxd rbx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global string.is_equal:function
string.is_equal:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov rsi, [rbp+32]
	mov rcx, [rsi+8]
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 32
	mov [rsp+31], bl
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov [rsp+16], rbx
	call string.compare
	mov bl, [rsp+31]
	mov rcx, [rsp+0]
	add rsp, 32
	xor rsi, rsi
	cmp rcx, rsi
	sete bl
	.L1:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global string.str_equal:function
string.str_equal:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+40]
	mov rcx, 0xffffffffffffffff
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 16
	mov rdi, [rbp+32]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+40], rbx
	.L1:
	.L2:
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov rcx, [rbp+40]
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L3
	sub rsp, 16
	mov [rsp+15], bl
	mov rdx, [rbp+40]
	mov rsi, [rbp+32]
	mov rbx, [rbp+24]
	mov rdi, [rbx+0]
	call strncmp
	mov [rsp+0], rax
	mov bl, [rsp+15]
	movsxd rcx, DWORD [rsp+0]
	add rsp, 16
	xor rsi, rsi
	cmp rcx, rsi
	sete bl
	.L3:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global string.is_heap:function
string.is_heap:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+24]
	mov rbx, [rcx+24]
	mov rcx, 0x1
	cmp rbx, rcx
	sete bl
	mov [rbp+16], bl
	.L0:
	leave
	ret

global string.is_shared:function
string.is_shared:
	push rbp
	mov rbp, rsp
	xor bl, bl
	mov [rbp+16], bl
	mov rcx, [rbp+24]
	mov rbx, [rcx+24]
	mov rcx, 0x1
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 16
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	call string.ref_cnt
	mov rbx, [rsp+0]
	add rsp, 16
	mov rcx, [rbx]
	mov rbx, 0x1
	cmp rcx, rbx
	setg bl
	mov [rbp+16], bl
	.L1:
	.L2:
	.L0:
	leave
	ret

global string.free:function
string.free:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+16]
	mov rbx, [rcx+24]
	mov rcx, 0x1
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L3
	sub rsp, 32
	mov [rsp+31], bl
	mov [rsp+16], rcx
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	call string.ref_cnt
	mov bl, [rsp+31]
	mov rcx, [rsp+16]
	mov rsi, [rsp+0]
	add rsp, 32
	dec QWORD [rsi]
	mov rcx, [rsi]
	xor rsi, rsi
	cmp rcx, rsi
	sete bl
	.L3:
	test bl, bl
	je .L1
	sub rsp, 32
	mov [rsp+24], rax
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	call string.ref_cnt
	mov rax, [rsp+24]
	mov rdi, [rsp+0]
	add rsp, 32
	call free
	.L1:
	.L2:
	mov rbx, [rbp+16]
	xor rcx, rcx
	mov [rbx+0], rcx
	mov rbx, [rbp+16]
	xor rcx, rcx
	mov [rbx+8], rcx
	mov rbx, [rbp+16]
	xor rcx, rcx
	mov [rbx+24], rcx
	.L0:
	leave
	ret

global string.from_str:function
string.from_str:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+32]
	xor rcx, rcx
	cmp rbx, rcx
	setl bl
	test bl, bl
	je .L1
	sub rsp, 16
	mov rdi, [rbp+24]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+32], rbx
	.L1:
	.L2:
	mov rbx, [rbp+16]
	mov rcx, [rbp+24]
	mov [rbx+0], rcx
	mov rcx, [rbp+32]
	mov [rbx+8], rcx
	xor rcx, rcx
	mov [rbx+16], rcx
	xor rcx, rcx
	mov [rbx+24], rcx
	.L0:
	leave
	ret

global string.from_shared:function
string.from_shared:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+24]
	mov rbx, [rcx+24]
	mov rcx, 0x1
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 32
	mov [rsp+24], rbx
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	call string.ref_cnt
	mov rbx, [rsp+24]
	mov rcx, [rsp+0]
	add rsp, 32
	mov rbx, [rcx]
	inc QWORD [rcx]
	.L1:
	.L2:
	mov rbx, [rbp+16]
	mov r8, [rbp+24]
	cld
	lea rdi, [rbx]
	lea rsi, [r8]
	mov rcx, 4
	rep movsq
	.L0:
	leave
	ret

global string.new:function
string.new:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+32]
	xor rcx, rcx
	cmp rbx, rcx
	setl bl
	test bl, bl
	je .L1
	sub rsp, 16
	mov rdi, [rbp+24]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+32], rbx
	.L1:
	.L2:
	mov rbx, [rbp+16]
	sub rsp, 16
	mov [rsp+8], rbx
	mov rdi, [rbp+32]
	add rdi, 0x9
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov rcx, [rsp+0]
	add rsp, 16
	add rcx, 0x8
	mov [rbx+0], rcx
	mov rcx, [rbp+32]
	mov [rbx+8], rcx
	xor rcx, rcx
	mov [rbx+16], rcx
	mov rcx, 0x1
	mov [rbx+24], rcx
	sub rsp, 32
	mov [rsp+24], rbx
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	call string.ref_cnt
	mov rbx, [rsp+24]
	mov rcx, [rsp+0]
	add rsp, 32
	mov rbx, [rcx]
	inc QWORD [rcx]
	sub rsp, 16
	mov rdx, [rbp+32]
	mov rsi, [rbp+24]
	mov rbx, [rbp+16]
	mov rdi, [rbx+0]
	call memcpy
	mov [rsp+0], rax
	add rsp, 16
	mov rcx, [rbp+16]
	mov rbx, [rcx+0]
	mov rcx, [rbp+32]
	add rbx, rcx
	xor cl, cl
	mov [rbx], cl
	.L0:
	leave
	ret

global string.format:function
string.format:
	push rbp
	mov rbp, rsp
	sub rsp, 8192
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+0], rbx
	lea rbx, [rbp+32]
	mov [rsp+8], rbx
	lea rbx, [rsp+32]
	mov [rsp+16], rbx
	mov rbx, 0x2000
	mov [rsp+24], rbx
	call sprint_format
	add rsp, 32
	mov rbx, [rbp+16]
	sub rsp, 32
	mov [rsp+0], rbx
	mov [rsp+24], rbx
	lea rbx, [rsp+32]
	mov [rsp+8], rbx
	sub rsp, 16
	lea rdi, [rsp+48]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rsp+16], rbx
	call string.new
	mov rbx, [rsp+24]
	add rsp, 32
	.L0:
	leave
	ret

global print_format:function
print_format:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	xor rbx, rbx
	mov [rsp+8], rbx
	sub rsp, 16
	mov rdi, [rbp+16]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rsp+0], rbx
	sub rsp, 16
	.L1:
	mov rbx, [rsp+16]
	test rbx, rbx
	je .L2
	sub rsp, 48
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	mov bl, 0x25
	mov [rsp+16], bl
	mov rbx, [rsp+64]
	mov [rsp+24], rbx
	xor bl, bl
	mov [rsp+32], bl
	call strfind
	mov rbx, [rsp+0]
	add rsp, 48
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rcx, 0xffffffffffffffff
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L3
	mov rbx, [rsp+16]
	mov [rsp+8], rbx
	.L3:
	.L4:
	mov rbx, [rsp+8]
	test rbx, rbx
	je .L5
	sub rsp, 16
	xor rax, rax
	mov rcx, [rbp+16]
	mov rdx, [rsp+24]
	mov rsi, STR5
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L5:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x69
	cmp cl, bl
	sete bl
	test bl, bl
	je .L7
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	mov rdx, [rbx+rcx*8]
	mov rsi, STR6
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L7:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x75
	cmp cl, bl
	sete bl
	test bl, bl
	je .L8
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	mov rdx, [rbx+rcx*8]
	mov rsi, STR7
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L8:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x78
	cmp cl, bl
	sete bl
	test bl, bl
	je .L9
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	mov rdx, [rbx+rcx*8]
	mov rsi, STR8
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L9:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x73
	cmp cl, bl
	sete bl
	test bl, bl
	je .L10
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	mov rdx, [rbx+rcx*8]
	mov rsi, STR9
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L10:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x53
	cmp cl, bl
	sete bl
	test bl, bl
	je .L11
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	mov rsi, [rbx+rcx*8]
	mov [rsp+0], rsi
	mov rbx, [rbp+32]
	mov [rsp+8], rbx
	call string.fprint
	add rsp, 16
	jmp .L6
	.L11:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x63
	cmp cl, bl
	sete bl
	test bl, bl
	je .L12
	sub rsp, 16
	mov rsi, [rbp+32]
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	mov r8b, [rbx+rcx*8]
	movzx rdi, BYTE r8b
	call fputc
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L12:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x62
	cmp cl, bl
	sete bl
	test bl, bl
	je .L13
	mov rbx, [rbp+24]
	mov rcx, [rsp+24]
	inc QWORD [rsp+24]
	mov rsi, [rbx+rcx*8]
	test rsi, rsi
	je .L14
	sub rsp, 16
	xor rax, rax
	mov rsi, STR10
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L15
	.L14:
	sub rsp, 16
	xor rax, rax
	mov rsi, STR11
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	.L15:
	jmp .L6
	.L13:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x42
	cmp cl, bl
	sete bl
	test bl, bl
	je .L16
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	mov rdx, [rbx+rcx*8]
	mov rsi, STR12
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L16:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x46
	cmp cl, bl
	sete bl
	test bl, bl
	je .L17
	sub rsp, 16
	xor rax, rax
	sub rsp, 32
	mov [rsp+24], rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+72]
	inc QWORD [rsp+72]
	mov esi, [rbx+rcx*8]
	mov [rsp+8], esi
	call fixed.to_float
	mov rax, [rsp+24]
	movsd xmm0, [rsp+0]
	add rsp, 32
	inc al
	mov rsi, STR13
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L17:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x66
	cmp cl, bl
	sete bl
	test bl, bl
	je .L18
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	movsd xmm0, [rbx+rcx*8]
	inc al
	mov rsi, STR13
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L18:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x67
	cmp cl, bl
	sete bl
	test bl, bl
	je .L19
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	movsd xmm0, [rbx+rcx*8]
	inc al
	mov rsi, STR14
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L19:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x30
	cmp cl, bl
	sete bl
	test bl, bl
	je .L20
	sub rsp, 16
	inc QWORD [rbp+16]
	mov rbx, [rbp+16]
	dec QWORD [rsp+32]
	mov rbx, [rsp+32]
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x31
	cmp cl, bl
	setb bl
	test bl, bl
	jne .L23
	mov rcx, [rbp+16]
	inc rcx
	mov sil, [rcx]
	mov cl, 0x39
	cmp sil, cl
	seta bl
	.L23:
	test bl, bl
	je .L21
	mov rbx, 0x1
	mov rcx, STR15
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L21:
	.L22:
	mov rbx, [rbp+16]
	inc rbx
	movzx rcx, BYTE [rbx]
	sub rcx, 0x30
	mov [rsp+8], rcx
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+24]
	mov rsi, [rsp+56]
	inc QWORD [rsp+56]
	mov rcx, [rbx+rsi*8]
	mov rdx, [rsp+24]
	mov rsi, STR16
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	add rsp, 16
	jmp .L6
	.L20:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x25
	cmp cl, bl
	sete bl
	test bl, bl
	je .L24
	sub rsp, 16
	mov rsi, [rbp+32]
	mov rdi, 0x25
	call fputc
	mov [rsp+0], rax
	add rsp, 16
	jmp .L6
	.L24:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x2a
	cmp cl, bl
	sete bl
	test bl, bl
	je .L25
	sub rsp, 16
	inc QWORD [rbp+16]
	mov rbx, [rbp+16]
	dec QWORD [rsp+32]
	mov rbx, [rsp+32]
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	mov rsi, [rbx+rcx*8]
	mov [rsp+8], rsi
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x73
	cmp cl, bl
	sete bl
	test bl, bl
	je .L26
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rcx, [rsp+56]
	inc QWORD [rsp+56]
	mov rsi, [rbx+rcx*8]
	mov [rsp+8], rsi
	sub rsp, 16
	xor rax, rax
	mov rcx, [rsp+24]
	mov rdx, [rsp+40]
	mov rsi, STR5
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	add rsp, 16
	jmp .L27
	.L26:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x63
	cmp cl, bl
	sete bl
	test bl, bl
	je .L28
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rcx, [rsp+56]
	inc QWORD [rsp+56]
	mov sil, [rbx+rcx*8]
	mov [rsp+15], sil
	mov rbx, [rsp+24]
	.L29:
	test rbx, rbx
	je .L31
	sub rsp, 16
	mov [rsp+8], rbx
	mov rsi, [rbp+32]
	movzx rdi, BYTE [rsp+31]
	call fputc
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	add rsp, 16
	.L30:
	dec rbx
	jmp .L29
	.L31:
	add rsp, 16
	jmp .L27
	.L28:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x42
	cmp cl, bl
	sete bl
	test bl, bl
	je .L32
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rcx, [rsp+56]
	inc QWORD [rsp+56]
	mov rsi, [rbx+rcx*8]
	mov [rsp+8], rsi
	mov rbx, [rsp+24]
	.L33:
	test rbx, rbx
	je .L35
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rsp+24]
	inc QWORD [rsp+24]
	movzx rdx, BYTE [rbx]
	mov rsi, STR17
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	add rsp, 16
	sub rsp, 16
	mov [rsp+8], rbx
	mov rsi, [rbp+32]
	mov rdi, 0x2f
	call fputc
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	add rsp, 16
	.L34:
	dec rbx
	jmp .L33
	.L35:
	add rsp, 16
	jmp .L27
	.L32:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x66
	cmp cl, bl
	sete bl
	test bl, bl
	je .L36
	sub rsp, 16
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+56]
	inc QWORD [rsp+56]
	movsd xmm0, [rbx+rcx*8]
	inc al
	mov rdx, [rsp+24]
	mov rsi, STR18
	mov rdi, [rbp+32]
	call fprintf
	mov [rsp+0], rax
	add rsp, 16
	jmp .L27
	.L36:
	mov rbx, 0x1
	mov rcx, STR19
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L27:
	add rsp, 16
	jmp .L6
	.L25:
	mov rbx, 0x1
	mov rcx, STR19
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L6:
	mov rbx, [rsp+8]
	test rbx, rbx
	je .L37
	mov rbx, [rbp+16]
	mov rcx, [rsp+8]
	add rbx, rcx
	mov [rbp+16], rbx
	mov rbx, [rsp+16]
	mov rcx, [rsp+8]
	sub rbx, rcx
	mov [rsp+16], rbx
	jmp .L38
	.L37:
	mov rbx, [rbp+16]
	add rbx, 0x2
	mov [rbp+16], rbx
	mov rbx, [rsp+16]
	sub rbx, 0x2
	mov [rsp+16], rbx
	.L38:
	jmp .L1
	.L2:
	add rsp, 16
	.L0:
	leave
	ret

global print:function
print:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+16]
	mov [rsp+0], rbx
	lea rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, QWORD [stdout]
	mov [rsp+16], rbx
	call print_format
	add rsp, 32
	.L0:
	leave
	ret

global println:function
println:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+16]
	mov [rsp+0], rbx
	lea rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, QWORD [stdout]
	mov [rsp+16], rbx
	call print_format
	add rsp, 32
	sub rsp, 16
	mov rsi, QWORD [stdout]
	mov rdi, 0xa
	call fputc
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global sprint_format:function
sprint_format:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	xor rbx, rbx
	mov [rsp+24], rbx
	sub rsp, 16
	mov rdi, [rbp+16]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rsp+16], rbx
	mov rbx, [rbp+32]
	mov [rsp+8], rbx
	sub rsp, 16
	.L1:
	mov rbx, [rsp+32]
	test rbx, rbx
	setne cl
	je .L3
	mov rbx, [rbp+40]
	mov rsi, 0x1
	cmp rbx, rsi
	setg cl
	.L3:
	test cl, cl
	je .L2
	mov rbx, [rbp+40]
	mov rcx, [rbp+32]
	mov rsi, [rsp+24]
	sub rcx, rsi
	sub rbx, rcx
	mov [rbp+40], rbx
	mov rbx, [rbp+32]
	mov [rsp+24], rbx
	sub rsp, 48
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	mov bl, 0x25
	mov [rsp+16], bl
	mov rbx, [rsp+80]
	mov [rsp+24], rbx
	xor bl, bl
	mov [rsp+32], bl
	call strfind
	mov rbx, [rsp+0]
	add rsp, 48
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	mov rcx, 0xffffffffffffffff
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L4
	mov rbx, [rsp+32]
	mov [rsp+8], rbx
	.L4:
	.L5:
	mov rbx, [rsp+8]
	test rbx, rbx
	je .L6
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov r8, [rbp+16]
	mov rcx, [rsp+24]
	mov rdx, STR5
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L6:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x69
	cmp cl, bl
	sete bl
	test bl, bl
	je .L8
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rsi, [rsp+56]
	inc QWORD [rsp+56]
	mov rcx, [rbx+rsi*8]
	mov rdx, STR6
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L8:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x75
	cmp cl, bl
	sete bl
	test bl, bl
	je .L9
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rsi, [rsp+56]
	inc QWORD [rsp+56]
	mov rcx, [rbx+rsi*8]
	mov rdx, STR7
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L9:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x78
	cmp cl, bl
	sete bl
	test bl, bl
	je .L10
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rsi, [rsp+56]
	inc QWORD [rsp+56]
	mov rcx, [rbx+rsi*8]
	mov rdx, STR8
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L10:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x73
	cmp cl, bl
	sete bl
	test bl, bl
	je .L11
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rsi, [rsp+56]
	inc QWORD [rsp+56]
	mov rcx, [rbx+rsi*8]
	mov rdx, STR9
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L11:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x53
	cmp cl, bl
	sete bl
	test bl, bl
	je .L12
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+56]
	inc QWORD [rsp+56]
	mov r8, [rbx+rcx*8]
	mov rbx, [rbp+24]
	mov rsi, [rsp+56]
	inc QWORD [rsp+56]
	mov rdi, [rbx+rsi*8]
	mov rcx, [rdi+8]
	mov rdx, STR5
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L12:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x63
	cmp cl, bl
	sete bl
	test bl, bl
	je .L13
	mov rbx, [rbp+32]
	inc QWORD [rbp+32]
	mov rcx, [rbp+24]
	mov rsi, [rsp+40]
	inc QWORD [rsp+40]
	mov dil, [rcx+rsi*8]
	mov [rbx], dil
	jmp .L7
	.L13:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x62
	cmp cl, bl
	sete bl
	test bl, bl
	je .L14
	mov rbx, [rbp+24]
	mov rcx, [rsp+40]
	inc QWORD [rsp+40]
	mov rsi, [rbx+rcx*8]
	test rsi, rsi
	je .L15
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rdx, STR10
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L16
	.L15:
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rdx, STR11
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	.L16:
	jmp .L7
	.L14:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x42
	cmp cl, bl
	sete bl
	test bl, bl
	je .L17
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rsi, [rsp+56]
	inc QWORD [rsp+56]
	mov rcx, [rbx+rsi*8]
	mov rdx, STR12
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L17:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x46
	cmp cl, bl
	sete bl
	test bl, bl
	je .L18
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	sub rsp, 32
	mov [rsp+24], rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+88]
	inc QWORD [rsp+88]
	mov esi, [rbx+rcx*8]
	mov [rsp+8], esi
	call fixed.to_float
	mov rax, [rsp+24]
	movsd xmm0, [rsp+0]
	add rsp, 32
	inc al
	mov rdx, STR13
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L18:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x66
	cmp cl, bl
	sete bl
	test bl, bl
	je .L19
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+56]
	inc QWORD [rsp+56]
	movsd xmm0, [rbx+rcx*8]
	inc al
	mov rdx, STR13
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L19:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x67
	cmp cl, bl
	sete bl
	test bl, bl
	je .L20
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+56]
	inc QWORD [rsp+56]
	movsd xmm0, [rbx+rcx*8]
	inc al
	mov rdx, STR14
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L7
	.L20:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x30
	cmp cl, bl
	sete bl
	test bl, bl
	je .L21
	sub rsp, 16
	inc QWORD [rbp+16]
	mov rbx, [rbp+16]
	dec QWORD [rsp+48]
	mov rbx, [rsp+48]
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x31
	cmp cl, bl
	setb bl
	test bl, bl
	jne .L24
	mov rcx, [rbp+16]
	inc rcx
	mov sil, [rcx]
	mov cl, 0x39
	cmp sil, cl
	seta bl
	.L24:
	test bl, bl
	je .L22
	mov rbx, 0x1
	mov rcx, STR15
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L22:
	.L23:
	mov rbx, [rbp+16]
	inc rbx
	movzx rcx, BYTE [rbx]
	sub rcx, 0x30
	mov [rsp+8], rcx
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+72]
	inc QWORD [rsp+72]
	mov r8, [rbx+rcx*8]
	mov rcx, [rsp+24]
	mov rdx, STR16
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	add rsp, 16
	jmp .L7
	.L21:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x25
	cmp cl, bl
	sete bl
	test bl, bl
	je .L25
	mov rbx, [rbp+32]
	inc QWORD [rbp+32]
	mov cl, 0x25
	mov [rbx], cl
	jmp .L7
	.L25:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x2a
	cmp cl, bl
	sete bl
	test bl, bl
	je .L26
	sub rsp, 16
	inc QWORD [rbp+16]
	mov rbx, [rbp+16]
	dec QWORD [rsp+48]
	mov rbx, [rsp+48]
	mov rbx, [rbp+24]
	mov rcx, [rsp+56]
	inc QWORD [rsp+56]
	mov rsi, [rbx+rcx*8]
	mov [rsp+8], rsi
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x73
	cmp cl, bl
	sete bl
	test bl, bl
	je .L27
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rcx, [rsp+72]
	inc QWORD [rsp+72]
	mov rsi, [rbx+rcx*8]
	mov [rsp+8], rsi
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov r8, [rsp+24]
	mov rcx, [rsp+40]
	mov rdx, STR5
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	add rsp, 16
	jmp .L28
	.L27:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x63
	cmp cl, bl
	sete bl
	test bl, bl
	je .L29
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rcx, [rsp+72]
	inc QWORD [rsp+72]
	mov sil, [rbx+rcx*8]
	mov [rsp+15], sil
	mov rbx, [rsp+24]
	.L30:
	test rbx, rbx
	je .L32
	mov r8, [rbp+32]
	inc QWORD [rbp+32]
	mov cl, [rsp+15]
	mov [r8], cl
	.L31:
	dec rbx
	jmp .L30
	.L32:
	add rsp, 16
	jmp .L28
	.L29:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x42
	cmp cl, bl
	sete bl
	test bl, bl
	je .L33
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rcx, [rsp+72]
	inc QWORD [rsp+72]
	mov rsi, [rbx+rcx*8]
	mov [rsp+8], rsi
	mov rbx, [rsp+24]
	.L34:
	test rbx, rbx
	je .L36
	mov rcx, [rbp+32]
	sub rsp, 32
	mov [rsp+24], rbx
	mov [rsp+16], rcx
	xor rax, rax
	mov rbx, [rsp+40]
	inc QWORD [rsp+40]
	movzx rcx, BYTE [rbx]
	mov rdx, STR17
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+24]
	mov rcx, [rsp+16]
	mov esi, DWORD [rsp+0]
	add rsp, 32
	add rcx, rsi
	mov [rbp+32], rcx
	mov r8, [rbp+32]
	inc QWORD [rbp+32]
	mov cl, 0x2f
	mov [r8], cl
	.L35:
	dec rbx
	jmp .L34
	.L36:
	add rsp, 16
	jmp .L28
	.L33:
	mov rbx, [rbp+16]
	inc rbx
	mov cl, [rbx]
	mov bl, 0x66
	cmp cl, bl
	sete bl
	test bl, bl
	je .L37
	mov rbx, [rbp+32]
	sub rsp, 16
	mov [rsp+8], rbx
	xor rax, rax
	mov rbx, [rbp+24]
	mov rcx, [rsp+72]
	inc QWORD [rsp+72]
	movsd xmm0, [rbx+rcx*8]
	inc al
	mov rcx, [rsp+24]
	mov rdx, STR18
	mov rsi, [rbp+40]
	mov rdi, [rbp+32]
	call snprintf
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov ecx, DWORD [rsp+0]
	add rsp, 16
	add rbx, rcx
	mov [rbp+32], rbx
	jmp .L28
	.L37:
	mov rbx, 0x1
	mov rcx, STR19
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L28:
	add rsp, 16
	jmp .L7
	.L26:
	mov rbx, 0x1
	mov rcx, STR19
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L7:
	mov rbx, [rsp+8]
	test rbx, rbx
	je .L38
	mov rbx, [rbp+16]
	mov rcx, [rsp+8]
	add rbx, rcx
	mov [rbp+16], rbx
	mov rbx, [rsp+32]
	mov rcx, [rsp+8]
	sub rbx, rcx
	mov [rsp+32], rbx
	jmp .L39
	.L38:
	mov rbx, [rbp+16]
	add rbx, 0x2
	mov [rbp+16], rbx
	mov rbx, [rsp+32]
	sub rbx, 0x2
	mov [rsp+32], rbx
	.L39:
	jmp .L1
	.L2:
	add rsp, 16
	.L0:
	leave
	ret

global sprint:function
sprint:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+32]
	mov [rsp+0], rbx
	lea rbx, [rbp+40]
	mov [rsp+8], rbx
	mov rbx, [rbp+16]
	mov [rsp+16], rbx
	mov rbx, [rbp+24]
	mov [rsp+24], rbx
	call sprint_format
	add rsp, 32
	.L0:
	leave
	ret

global sprintln:function
sprintln:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+32]
	mov [rsp+0], rbx
	lea rbx, [rbp+40]
	mov [rsp+8], rbx
	mov rbx, [rbp+16]
	mov [rsp+16], rbx
	mov rbx, [rbp+24]
	mov [rsp+24], rbx
	call sprint_format
	add rsp, 32
	.L0:
	leave
	ret

global error:function
error:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+16]
	mov [rsp+0], rbx
	lea rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, QWORD [stdout]
	mov [rsp+16], rbx
	call print_format
	add rsp, 32
	mov rdi, 0x1
	call exit
	.L0:
	leave
	ret

global input:function
input:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rdx, QWORD [stdin]
	mov rsi, [rbp+32]
	mov rdi, [rbp+24]
	call fgets
	mov [rsp+0], rax
	add rsp, 16
	sub rsp, 16
	mov rdi, [rbp+24]
	call strlen
	mov [rsp+0], rax
	mov ebx, DWORD [rsp+0]
	add rsp, 16
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global input_char:function
input_char:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call getchar
	mov [rsp+0], rax
	mov bl, [rsp+0]
	add rsp, 16
	mov [rbp+16], bl
	.L0:
	leave
	ret

global vector.reserve:function
vector.reserve:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+24]
	mov rbx, [rcx+16]
	mov rsi, [rbp+24]
	mov rcx, [rsi+8]
	sub rbx, rcx
	mov rcx, [rbp+32]
	cmp rbx, rcx
	setae bl
	test bl, bl
	je .L1
	mov rcx, [rbp+24]
	mov rbx, [rcx+0]
	mov rcx, [rbp+24]
	mov rax, [rcx+8]
	mov rsi, [rbp+24]
	mov rcx, [rsi+24]
	mul rcx
	add rbx, rax
	mov [rbp+16], rbx
	mov rbx, [rbp+24]
	mov rsi, [rbp+24]
	mov rcx, [rsi+8]
	mov rsi, [rbp+32]
	add rcx, rsi
	mov [rbx+8], rcx
	jmp .L0
	.L1:
	.L2:
	mov rcx, [rbp+24]
	mov rbx, [rcx+16]
	test rbx, rbx
	je .L3
	mov rbx, [rbp+24]
	mov rdi, [rbp+24]
	mov rsi, [rdi+16]
	cvtsi2ss xmm0, rsi
	cvtsd2ss xmm1, [FP4]
	mulss xmm0, xmm1
	cvtss2sd xmm0, xmm0
	cvttsd2si rcx, xmm0
	mov [rbx+16], rcx
	jmp .L4
	.L3:
	mov rbx, [rbp+24]
	mov rcx, 0x40
	mov [rbx+16], rcx
	.L4:
	mov rcx, [rbp+24]
	mov rbx, [rcx+16]
	mov rsi, [rbp+24]
	mov rcx, [rsi+8]
	sub rbx, rcx
	mov rcx, [rbp+32]
	cmp rbx, rcx
	setb bl
	test bl, bl
	je .L5
	mov rbx, [rbp+24]
	mov rsi, [rbp+24]
	mov rcx, [rsi+16]
	mov rsi, [rbp+32]
	mov r8, [rbp+24]
	mov rdi, [r8+16]
	mov r9, [rbp+24]
	mov r8, [r9+8]
	sub rdi, r8
	sub rsi, rdi
	add rcx, rsi
	mov [rbx+16], rcx
	.L5:
	.L6:
	mov rbx, [rbp+24]
	sub rsp, 16
	mov [rsp+8], rbx
	mov rcx, [rbp+24]
	mov rbx, [rcx+16]
	mov rsi, [rbp+24]
	mov rcx, [rsi+24]
	mov rsi, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, rsi
	mov rsi, rbx
	mov rbx, [rbp+24]
	mov rdi, [rbx+0]
	call realloc
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov rcx, [rsp+0]
	add rsp, 16
	mov [rbx+0], rcx
	mov rcx, [rbp+24]
	mov rbx, [rcx+0]
	mov rcx, [rbp+24]
	mov rax, [rcx+8]
	mov rsi, [rbp+24]
	mov rcx, [rsi+24]
	mul rcx
	add rbx, rax
	mov [rbp+16], rbx
	mov rbx, [rbp+24]
	mov rsi, [rbp+24]
	mov rcx, [rsi+8]
	mov rsi, [rbp+32]
	add rcx, rsi
	mov [rbx+8], rcx
	.L0:
	leave
	ret

global vector.copy:function
vector.copy:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+16]
	sub rsp, 48
	mov [rsp+0], rbx
	mov [rsp+40], rbx
	mov rcx, [rbp+24]
	mov rbx, [rcx+24]
	mov [rsp+8], rbx
	mov rcx, [rbp+24]
	mov rbx, [rcx+0]
	mov [rsp+16], rbx
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov [rsp+24], rbx
	call vector.from_arr
	mov rbx, [rsp+40]
	add rsp, 48
	.L0:
	leave
	ret

global vector.in_range:function
vector.in_range:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+32]
	xor rcx, rcx
	cmp rbx, rcx
	setge bl
	test bl, bl
	jne .L1
	mov rcx, [rbp+32]
	mov rdi, [rbp+24]
	mov rsi, [rdi+8]
	cmp rcx, rsi
	setl bl
	.L1:
	mov [rbp+16], bl
	.L0:
	leave
	ret

global vector.at:function
vector.at:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+32]
	xor rcx, rcx
	cmp rbx, rcx
	setl bl
	test bl, bl
	je .L1
	mov rbx, [rbp+32]
	mov rsi, [rbp+24]
	mov rcx, [rsi+8]
	add rbx, rcx
	mov [rbp+32], rbx
	.L1:
	.L2:
	sub rsp, 32
	mov [rsp+31], bl
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov [rsp+16], rbx
	call vector.in_range
	mov bl, [rsp+31]
	mov cl, [rsp+0]
	add rsp, 32
	test cl, cl
	sete bl
	test bl, bl
	je .L3
	mov rbx, 0x3
	mov rcx, STR20
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L3:
	.L4:
	mov rcx, [rbp+24]
	mov rbx, [rcx+0]
	mov rax, [rbp+32]
	mov rsi, [rbp+24]
	mov rcx, [rsi+24]
	mul rcx
	add rbx, rax
	mov [rbp+16], rbx
	.L0:
	leave
	ret

global vector.append:function
vector.append:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, 0x1
	mov [rsp+16], rbx
	call vector.reserve
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rbp+16], rbx
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rdx, [rbx+24]
	mov rsi, [rbp+32]
	mov rdi, [rbp+16]
	call memcpy
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global vector.pop:function
vector.pop:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+16]
	mov rbx, [rcx+8]
	mov rcx, 0x1
	cmp rbx, rcx
	setl bl
	test bl, bl
	je .L1
	mov rbx, 0x3
	mov rcx, STR21
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L1:
	.L2:
	mov rcx, [rbp+16]
	lea rcx, [rcx+8]
	dec QWORD [rcx]
	mov rbx, [rcx]
	.L0:
	leave
	ret

global vector.append_arr:function
vector.append_arr:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	sub rsp, 32
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov [rsp+16], rbx
	call vector.reserve
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rsp+8], rbx
	sub rsp, 16
	mov rbx, [rbp+32]
	mov rsi, [rbp+16]
	mov rcx, [rsi+24]
	mov rsi, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, rsi
	mov rdx, rbx
	mov rsi, [rbp+24]
	mov rdi, [rsp+24]
	call memcpy
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global vector.append_vector:function
vector.append_vector:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	sub rsp, 32
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov [rsp+16], rbx
	call vector.reserve
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rsp+8], rbx
	sub rsp, 16
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov rsi, [rbp+16]
	mov rcx, [rsi+24]
	mov rsi, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, rsi
	mov rdx, rbx
	mov rbx, [rbp+24]
	mov rsi, [rbx+0]
	mov rdi, [rsp+24]
	call memcpy
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global vector.insert:function
vector.insert:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+32]
	mov rsi, [rbp+24]
	mov rcx, [rsi+8]
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+40]
	mov [rsp+16], rbx
	call vector.append
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rbp+16], rbx
	jmp .L0
	.L1:
	.L2:
	mov rbx, [rbp+32]
	xor rcx, rcx
	cmp rbx, rcx
	setl bl
	test bl, bl
	je .L3
	mov rbx, [rbp+32]
	mov rsi, [rbp+24]
	mov rcx, [rsi+8]
	add rbx, rcx
	mov [rbp+32], rbx
	.L3:
	.L4:
	sub rsp, 32
	mov [rsp+31], bl
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov [rsp+16], rbx
	call vector.in_range
	mov bl, [rsp+31]
	mov cl, [rsp+0]
	add rsp, 32
	test cl, cl
	sete bl
	test bl, bl
	je .L5
	mov rbx, 0x3
	mov rcx, STR22
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L5:
	.L6:
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, 0x1
	mov [rsp+16], rbx
	call vector.reserve
	add rsp, 32
	sub rsp, 16
	mov rcx, [rbp+24]
	mov rbx, [rcx+8]
	mov rcx, [rbp+32]
	sub rbx, rcx
	mov rsi, [rbp+24]
	mov rcx, [rsi+24]
	mov rsi, rax
	mov rax, rbx
	imul rcx
	mov rbx, rax
	mov rax, rsi
	mov rdx, rbx
	mov rbx, [rbp+24]
	mov rsi, [rbx+0]
	mov rbx, [rbp+32]
	mov rdi, [rbp+24]
	mov rcx, [rdi+24]
	mov rdi, rdx
	mov r8, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, r8
	mov rdx, rdi
	add rsi, rbx
	mov rbx, [rbp+24]
	mov rdi, [rbx+0]
	mov rbx, [rbp+32]
	inc rbx
	mov r8, [rbp+24]
	mov rcx, [r8+24]
	mov r8, rdx
	mov r9, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, r9
	mov rdx, r8
	add rdi, rbx
	call memmove
	mov [rsp+0], rax
	add rsp, 16
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rdx, [rbx+24]
	mov rsi, [rbp+40]
	mov rbx, [rbp+24]
	mov rdi, [rbx+0]
	mov rbx, [rbp+32]
	mov r8, [rbp+24]
	mov rcx, [r8+24]
	mov r8, rdx
	mov r9, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, r9
	mov rdx, r8
	add rdi, rbx
	call memcpy
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret

global vector.remove:function
vector.remove:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+24]
	xor rcx, rcx
	cmp rbx, rcx
	setl bl
	test bl, bl
	je .L1
	mov rbx, [rbp+24]
	mov rsi, [rbp+16]
	mov rcx, [rsi+8]
	add rbx, rcx
	mov [rbp+24], rbx
	.L1:
	.L2:
	sub rsp, 32
	mov [rsp+31], bl
	mov rbx, [rbp+16]
	mov [rsp+8], rbx
	mov rbx, [rbp+24]
	mov [rsp+16], rbx
	call vector.in_range
	mov bl, [rsp+31]
	mov cl, [rsp+0]
	add rsp, 32
	test cl, cl
	sete bl
	test bl, bl
	je .L3
	mov rbx, 0x3
	mov rcx, STR23
	mov rax, rbx
	mov rdx, rcx
	call __exception_throw
	.L3:
	.L4:
	mov rbx, [rbp+24]
	mov rsi, [rbp+16]
	mov rcx, [rsi+8]
	dec rcx
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L5
	sub rsp, 16
	mov rbx, [rbp+16]
	mov [rsp+0], rbx
	call vector.pop
	add rsp, 16
	jmp .L0
	.L5:
	.L6:
	sub rsp, 16
	mov rcx, [rbp+16]
	mov rbx, [rcx+8]
	mov rcx, [rbp+24]
	sub rbx, rcx
	mov rsi, [rbp+16]
	mov rcx, [rsi+24]
	mov rsi, rax
	mov rax, rbx
	imul rcx
	mov rbx, rax
	mov rax, rsi
	mov rdx, rbx
	mov rbx, [rbp+16]
	mov rsi, [rbx+0]
	mov rbx, [rbp+24]
	inc rbx
	mov rdi, [rbp+16]
	mov rcx, [rdi+24]
	mov rdi, rdx
	mov r8, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, r8
	mov rdx, rdi
	add rsi, rbx
	mov rbx, [rbp+16]
	mov rdi, [rbx+0]
	mov rbx, [rbp+24]
	mov r8, [rbp+16]
	mov rcx, [r8+24]
	mov r8, rdx
	mov r9, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, r9
	mov rdx, r8
	add rdi, rbx
	call memmove
	mov [rsp+0], rax
	add rsp, 16
	mov rcx, [rbp+16]
	lea rcx, [rcx+8]
	dec QWORD [rcx]
	mov rbx, [rcx]
	.L0:
	leave
	ret

global vector.free:function
vector.free:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+16]
	mov rdi, [rbx+0]
	call free
	mov rbx, [rbp+16]
	xor rcx, rcx
	mov [rbx+0], rcx
	mov rbx, [rbp+16]
	xor rcx, rcx
	mov [rbx+8], rcx
	mov rbx, [rbp+16]
	xor rcx, rcx
	mov [rbx+16], rcx
	.L0:
	leave
	ret

global vector.empty:function
vector.empty:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+16]
	xor rcx, rcx
	mov [rbx+0], rcx
	xor rcx, rcx
	mov [rbx+8], rcx
	xor rcx, rcx
	mov [rbx+16], rcx
	mov rcx, [rbp+24]
	mov [rbx+24], rcx
	.L0:
	leave
	ret

global vector.new:function
vector.new:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+16]
	sub rsp, 16
	mov [rsp+8], rbx
	mov rbx, [rbp+24]
	mov rcx, [rbp+32]
	mov rsi, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, rsi
	mov rdi, rbx
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov rcx, [rsp+0]
	add rsp, 16
	mov [rbx+0], rcx
	xor rcx, rcx
	mov [rbx+8], rcx
	mov rcx, [rbp+32]
	mov [rbx+16], rcx
	mov rcx, [rbp+24]
	mov [rbx+24], rcx
	.L0:
	leave
	ret

global vector.from_arr:function
vector.from_arr:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rcx, 0x40
	mov rsi, [rbp+40]
	cmp rcx, rsi
	setg cl
	test cl, cl
	je .L1
	mov rbx, 0x40
	jmp .L2
	.L1:
	mov rbx, [rbp+40]
	.L2:
	mov [rsp+8], rbx
	mov rbx, [rbp+16]
	sub rsp, 16
	mov [rsp+8], rbx
	mov rbx, [rbp+24]
	mov rcx, [rsp+24]
	mov rsi, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, rsi
	mov rdi, rbx
	call malloc
	mov [rsp+0], rax
	mov rbx, [rsp+8]
	mov rcx, [rsp+0]
	add rsp, 16
	mov [rbx+0], rcx
	mov rcx, [rbp+40]
	mov [rbx+8], rcx
	mov rcx, [rsp+8]
	mov [rbx+16], rcx
	mov rcx, [rbp+24]
	mov [rbx+24], rcx
	sub rsp, 16
	mov rbx, [rbp+24]
	mov rcx, [rbp+40]
	mov rsi, rax
	mov rax, rbx
	mul rcx
	mov rbx, rax
	mov rax, rsi
	mov rdx, rbx
	mov rsi, [rbp+32]
	mov rbx, [rbp+16]
	mov rdi, [rbx+0]
	call memcpy
	mov [rsp+0], rax
	add rsp, 16
	.L0:
	leave
	ret


extern putc:function
extern vasprintf:function
extern fseeko:function
extern fileno:function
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
extern acos:function
extern vfscanf:function
extern arc4random_buf:function
extern fflush:function
extern getline:function
extern atanf:function
extern memset:function
extern localtime_r:function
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
extern strcmp:function
extern open_memstream:function
extern vsprintf:function
extern absf:function
extern fgetc_unlocked:function
extern lrand48:function
extern tgammaf:function
extern strsep:function
extern __stpcpy:function
extern putenv:function
extern fabsf:function
extern floor:function
extern explicit_bzero:function
extern ferror_unlocked:function
extern main:function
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
extern drand48_r:function
extern fmod:function
extern clock_settime:function
extern erand48_r:function
extern fgetc:function
extern __getdelim:function
extern arc4random_uniform:function
extern __uflow:function
extern memcpy:function
extern jrand48_r:function
extern mbtowc:function
extern memset_explicit:function
extern clock_getcpuclockid:function
extern seed48:function
extern lrand48_r:function
extern memccpy:function
extern vfprintf:function
extern mrand48_r:function
extern time:function
extern nrand48_r:function
extern fscanf:function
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
extern timer_gettime:function
extern ferror:function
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
extern strtol:function
extern strpbrk:function
extern round:function
extern sqrt:function
extern strtold:function
extern acosf:function
extern tmpnam:function
extern strtoq:function
extern calloc:function
extern roundf:function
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
extern perror:function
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
db "FILE.read() : Failed to read from file",0
times 7 db 0
STR1:
db "FILE.write() : Failed to write from file",0
times 5 db 0
STR2:
db "FILE.open() : Failed to open file",0
dd 0
STR3:
db "get_seconds() : Failed to get time",0
times 3 db 0
STR4:
db "get_milliseconds() : Failed to get time",0
times 6 db 0
STR5:
db "%.*s",0
db 0
STR6:
db "%li",0
dw 0
STR7:
db "%lu",0
dw 0
STR8:
db "%lx",0
dw 0
STR9:
db "%s",0
times 3 db 0
STR10:
db "true",0
db 0
STR11:
db "false",0
STR12:
db "%lb",0
dw 0
STR13:
db "%F",0
times 3 db 0
STR14:
db "%g",0
times 3 db 0
STR15:
db "Expected in to be in the range [1, 9] in format specifier %0n",0
STR16:
db "%0*lu",0
STR17:
db "%x",0
times 3 db 0
STR18:
db "%.*F",0
db 0
STR19:
db "Unexpected format specifier",0
dw 0
STR20:
db "vector.at() : Index out of range",0
times 5 db 0
STR21:
db "vector.pop() : No item to pop",0
STR22:
db "vector.insert() : Index out of range",0
db 0
STR23:
db "vector.remove() : Index out of range",0
db 0
FP0:
dq 32768.0000000000
FP1:
dq 1000000000.0000000000
FP2:
dq 1000.0000000000
FP3:
dq 1000000.0000000000
FP4:
dq 2.0000000000
