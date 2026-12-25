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

global Board.reset:function
Board.reset:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rdx, 0x9
	mov rsi, 0x20
	mov rbx, [rbp+16]
	lea rdi, [rbx+0]
	call memset
	mov [rsp+0], rax
	add rsp, 16
	mov rbx, [rbp+16]
	mov cl, 0x20
	mov [rbx+9], cl
	.L0:
	leave
	ret

global Board.change_turn:function
Board.change_turn:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+16]
	mov rdi, [rbp+16]
	mov sil, [rdi+9]
	mov dil, 0x58
	cmp sil, dil
	sete sil
	test sil, sil
	je .L1
	mov cl, 0x4f
	jmp .L2
	.L1:
	mov cl, 0x58
	.L2:
	mov [rbx+9], cl
	sub rsp, 16
	mov rbx, STR0
	mov [rsp+0], rbx
	mov rcx, [rbp+16]
	movzx rbx, BYTE [rcx+9]
	mov [rsp+8], rbx
	call println
	add rsp, 16
	.L0:
	leave
	ret

global Board.get:function
Board.get:
	push rbp
	mov rbp, rsp
	mov rcx, [rbp+24]
	lea rbx, [rcx+0]
	mov rcx, [rbp+32]
	lea rcx, [rcx+rcx*2]
	mov rsi, [rbp+40]
	add rcx, rsi
	mov sil, [rbx+rcx*1]
	mov [rbp+16], sil
	.L0:
	leave
	ret

global Board.place:function
Board.place:
	push rbp
	mov rbp, rsp
	mov rbx, [rbp+32]
	xor rcx, rcx
	cmp rbx, rcx
	setl bl
	test bl, bl
	jne .L5
	mov rcx, [rbp+32]
	mov rsi, 0x2
	cmp rcx, rsi
	setg bl
	.L5:
	test bl, bl
	jne .L4
	mov rcx, [rbp+40]
	xor rsi, rsi
	cmp rcx, rsi
	setl bl
	.L4:
	test bl, bl
	jne .L3
	mov rcx, [rbp+40]
	mov rsi, 0x2
	cmp rcx, rsi
	setg bl
	.L3:
	test bl, bl
	je .L1
	sub rsp, 32
	mov rbx, STR1
	mov [rsp+0], rbx
	mov rbx, [rbp+32]
	mov [rsp+8], rbx
	mov rbx, [rbp+40]
	mov [rsp+16], rbx
	call println
	add rsp, 32
	xor bl, bl
	mov [rbp+16], bl
	jmp .L0
	.L1:
	.L2:
	sub rsp, 32
	mov rbx, [rbp+24]
	mov [rsp+8], rbx
	mov rbx, [rbp+32]
	mov [rsp+16], rbx
	mov rbx, [rbp+40]
	mov [rsp+24], rbx
	call Board.get
	mov bl, [rsp+0]
	add rsp, 32
	mov cl, 0x20
	cmp bl, cl
	setne bl
	test bl, bl
	je .L6
	sub rsp, 32
	mov rbx, STR2
	mov [rsp+0], rbx
	mov rbx, STR3
	mov rcx, [rbp+32]
	movzx rsi, BYTE [rbx+rcx*1]
	mov [rsp+8], rsi
	mov rbx, STR4
	mov rcx, [rbp+40]
	movzx rsi, BYTE [rbx+rcx*1]
	mov [rsp+16], rsi
	call println
	add rsp, 32
	xor bl, bl
	mov [rbp+16], bl
	jmp .L0
	.L6:
	.L7:
	mov rcx, [rbp+24]
	lea rbx, [rcx+0]
	mov rcx, [rbp+32]
	lea rcx, [rcx+rcx*2]
	mov rsi, [rbp+40]
	add rcx, rsi
	mov rdi, [rbp+24]
	mov sil, [rdi+9]
	mov [rbx+rcx*1], sil
	mov bl, 0x1
	mov [rbp+16], bl
	jmp .L0
	.L0:
	leave
	ret

global Board.print_board:function
Board.print_board:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rbx, STR5
	mov [rsp+0], rbx
	call println
	add rsp, 16
	sub rsp, 16
	xor rbx, rbx
	mov [rsp+8], rbx
	.L1:
	mov rbx, [rsp+8]
	mov rcx, 0x3
	cmp rbx, rcx
	setl bl
	test bl, bl
	je .L3
	mov rbx, [rsp+8]
	xor rcx, rcx
	cmp rbx, rcx
	setg bl
	test bl, bl
	je .L4
	sub rsp, 32
	mov rbx, STR6
	mov [rsp+0], rbx
	mov rbx, 0xa
	mov [rsp+8], rbx
	mov rbx, 0x2d
	mov [rsp+16], rbx
	call println
	add rsp, 32
	.L4:
	.L5:
	sub rsp, 48
	mov rbx, STR7
	mov [rsp+0], rbx
	mov rbx, [rsp+56]
	inc rbx
	mov [rsp+8], rbx
	mov rcx, [rbp+16]
	lea rbx, [rcx+0]
	mov rcx, [rsp+56]
	lea rcx, [rcx+rcx*2]
	movzx rsi, BYTE [rbx+rcx*1]
	mov [rsp+16], rsi
	mov rcx, [rbp+16]
	lea rbx, [rcx+0]
	mov rcx, [rsp+56]
	lea rcx, [rcx+rcx*2]
	inc rcx
	movzx rsi, BYTE [rbx+rcx*1]
	mov [rsp+24], rsi
	mov rcx, [rbp+16]
	lea rbx, [rcx+0]
	mov rcx, [rsp+56]
	lea rcx, [rcx+rcx*2]
	add rcx, 0x2
	movzx rsi, BYTE [rbx+rcx*1]
	mov [rsp+32], rsi
	call println
	add rsp, 48
	.L2:
	mov rbx, [rsp+8]
	inc QWORD [rsp+8]
	jmp .L1
	.L3:
	add rsp, 16
	.L0:
	leave
	ret

global Board.check_win:function
Board.check_win:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	xor rbx, rbx
	mov [rsp+8], rbx
	mov rbx, 0x3
	.L1:
	test rbx, rbx
	je .L3
	mov rsi, [rbp+24]
	lea rcx, [rsi+0]
	mov rsi, [rsp+8]
	mov dil, [rcx+rsi*1]
	mov cl, [rbp+32]
	cmp dil, cl
	sete cl
	test cl, cl
	je .L7
	mov rdi, [rbp+24]
	lea rsi, [rdi+0]
	mov rdi, [rsp+8]
	inc rdi
	mov r8b, [rsi+rdi*1]
	mov sil, [rbp+32]
	cmp r8b, sil
	sete cl
	.L7:
	test cl, cl
	je .L6
	mov rdi, [rbp+24]
	lea rsi, [rdi+0]
	mov rdi, [rsp+8]
	add rdi, 0x2
	mov r8b, [rsi+rdi*1]
	mov sil, [rbp+32]
	cmp r8b, sil
	sete cl
	.L6:
	test cl, cl
	je .L4
	mov cl, 0x1
	mov [rbp+16], cl
	jmp .L0
	.L4:
	.L5:
	mov rcx, [rsp+8]
	add rcx, 0x3
	mov [rsp+8], rcx
	.L2:
	dec rbx
	jmp .L1
	.L3:
	xor rbx, rbx
	mov [rsp+8], rbx
	mov rbx, 0x3
	.L8:
	test rbx, rbx
	je .L10
	mov rsi, [rbp+24]
	lea rcx, [rsi+0]
	mov rsi, [rsp+8]
	mov dil, [rcx+rsi*1]
	mov cl, [rbp+32]
	cmp dil, cl
	sete cl
	test cl, cl
	je .L14
	mov rdi, [rbp+24]
	lea rsi, [rdi+0]
	mov rdi, [rsp+8]
	add rdi, 0x3
	mov r8b, [rsi+rdi*1]
	mov sil, [rbp+32]
	cmp r8b, sil
	sete cl
	.L14:
	test cl, cl
	je .L13
	mov rdi, [rbp+24]
	lea rsi, [rdi+0]
	mov rdi, [rsp+8]
	add rdi, 0x6
	mov r8b, [rsi+rdi*1]
	mov sil, [rbp+32]
	cmp r8b, sil
	sete cl
	.L13:
	test cl, cl
	je .L11
	mov cl, 0x1
	mov [rbp+16], cl
	jmp .L0
	.L11:
	.L12:
	inc QWORD [rsp+8]
	mov rcx, [rsp+8]
	.L9:
	dec rbx
	jmp .L8
	.L10:
	mov rcx, [rbp+24]
	lea rbx, [rcx+0]
	xor rcx, rcx
	mov sil, [rbx+rcx*1]
	mov bl, [rbp+32]
	cmp sil, bl
	sete bl
	test bl, bl
	je .L18
	mov rsi, [rbp+24]
	lea rcx, [rsi+0]
	mov rsi, 0x4
	mov dil, [rcx+rsi*1]
	mov cl, [rbp+32]
	cmp dil, cl
	sete bl
	.L18:
	test bl, bl
	je .L17
	mov rsi, [rbp+24]
	lea rcx, [rsi+0]
	mov rsi, 0x8
	mov dil, [rcx+rsi*1]
	mov cl, [rbp+32]
	cmp dil, cl
	sete bl
	.L17:
	test bl, bl
	je .L15
	mov bl, 0x1
	mov [rbp+16], bl
	jmp .L0
	.L15:
	.L16:
	mov rcx, [rbp+24]
	lea rbx, [rcx+0]
	mov rcx, 0x2
	mov sil, [rbx+rcx*1]
	mov bl, [rbp+32]
	cmp sil, bl
	sete bl
	test bl, bl
	je .L22
	mov rsi, [rbp+24]
	lea rcx, [rsi+0]
	mov rsi, 0x4
	mov dil, [rcx+rsi*1]
	mov cl, [rbp+32]
	cmp dil, cl
	sete bl
	.L22:
	test bl, bl
	je .L21
	mov rsi, [rbp+24]
	lea rcx, [rsi+0]
	mov rsi, 0x6
	mov dil, [rcx+rsi*1]
	mov cl, [rbp+32]
	cmp dil, cl
	sete bl
	.L21:
	test bl, bl
	je .L19
	mov bl, 0x1
	mov [rbp+16], bl
	jmp .L0
	.L19:
	.L20:
	xor bl, bl
	mov [rbp+16], bl
	jmp .L0
	.L0:
	leave
	ret

global Board.check_tie:function
Board.check_tie:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rcx, [rbp+24]
	lea rbx, [rcx+0]
	mov [rsp+8], rbx
	mov rbx, 0x9
	.L1:
	test rbx, rbx
	je .L3
	mov rcx, [rsp+8]
	mov sil, [rcx]
	mov cl, 0x20
	cmp sil, cl
	sete cl
	test cl, cl
	je .L4
	xor cl, cl
	mov [rbp+16], cl
	jmp .L0
	.L4:
	.L5:
	inc QWORD [rsp+8]
	mov rcx, [rsp+8]
	.L2:
	dec rbx
	jmp .L1
	.L3:
	mov bl, 0x1
	mov [rbp+16], bl
	jmp .L0
	.L0:
	leave
	ret

global main:function
main:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rbx, [game]
	mov [rsp+0], rbx
	call Board.reset
	add rsp, 16
	sub rsp, 16
	mov rbx, STR8
	mov [rsp+0], rbx
	call println
	add rsp, 16
	.L1:
	sub rsp, 16
	lea rbx, [game]
	mov [rsp+0], rbx
	call Board.print_board
	add rsp, 16
	sub rsp, 16
	lea rbx, [game]
	mov [rsp+0], rbx
	call Board.change_turn
	add rsp, 16
	sub rsp, 48
	.L3:
	sub rsp, 32
	lea rbx, [rsp+64]
	mov [rsp+8], rbx
	mov rbx, 0x10
	mov [rsp+16], rbx
	call input
	mov rbx, [rsp+0]
	add rsp, 32
	mov [rsp+24], rbx
	lea rbx, [rsp+32]
	mov cl, [rbx]
	mov bl, 0x71
	cmp cl, bl
	sete bl
	test bl, bl
	je .L5
	jmp .L0
	.L5:
	.L6:
	mov rbx, [rsp+24]
	mov rcx, 0x2
	cmp rbx, rcx
	setne bl
	test bl, bl
	jne .L10
	sub rsp, 16
	mov [rsp+15], bl
	lea rbx, [rsp+48]
	xor rcx, rcx
	mov sil, [rbx+rcx*1]
	mov [rsp+1], sil
	call is_num
	mov bl, [rsp+15]
	mov cl, [rsp+0]
	add rsp, 16
	test cl, cl
	sete bl
	.L10:
	test bl, bl
	jne .L9
	sub rsp, 16
	mov [rsp+15], bl
	lea rbx, [rsp+48]
	mov rcx, 0x1
	mov sil, [rbx+rcx*1]
	mov [rsp+1], sil
	call is_alpha
	mov bl, [rsp+15]
	mov cl, [rsp+0]
	add rsp, 16
	test cl, cl
	sete bl
	.L9:
	test bl, bl
	je .L7
	sub rsp, 16
	mov rbx, STR9
	mov [rsp+0], rbx
	call println
	add rsp, 16
	jmp .L3
	.L7:
	.L8:
	lea rbx, [rsp+32]
	movzx rcx, BYTE [rbx]
	sub rcx, 0x31
	mov [rsp+16], rcx
	sub rsp, 16
	lea rbx, [rsp+48]
	mov rcx, 0x1
	mov sil, [rbx+rcx*1]
	mov [rsp+1], sil
	call to_upper
	movzx rbx, BYTE [rsp+0]
	add rsp, 16
	sub rbx, 0x41
	mov [rsp+8], rbx
	sub rsp, 32
	lea rbx, [game]
	mov [rsp+8], rbx
	mov rbx, [rsp+48]
	mov [rsp+16], rbx
	mov rbx, [rsp+40]
	mov [rsp+24], rbx
	call Board.place
	mov bl, [rsp+0]
	add rsp, 32
	test bl, bl
	je .L11
	jmp .L4
	.L11:
	.L12:
	jmp .L3
	.L4:
	add rsp, 48
	sub rsp, 32
	lea rbx, [game]
	mov [rsp+8], rbx
	mov bl, 0x58
	mov [rsp+16], bl
	call Board.check_win
	mov bl, [rsp+0]
	add rsp, 32
	test bl, bl
	je .L13
	sub rsp, 16
	mov rbx, STR10
	mov [rsp+0], rbx
	call println
	add rsp, 16
	jmp .L14
	.L13:
	sub rsp, 32
	lea rbx, [game]
	mov [rsp+8], rbx
	mov bl, 0x4f
	mov [rsp+16], bl
	call Board.check_win
	mov bl, [rsp+0]
	add rsp, 32
	test bl, bl
	je .L15
	sub rsp, 16
	mov rbx, STR11
	mov [rsp+0], rbx
	call println
	add rsp, 16
	jmp .L14
	.L15:
	sub rsp, 16
	lea rbx, [game]
	mov [rsp+8], rbx
	call Board.check_tie
	mov bl, [rsp+0]
	add rsp, 16
	test bl, bl
	je .L16
	sub rsp, 16
	mov rbx, STR12
	mov [rsp+0], rbx
	call println
	add rsp, 16
	jmp .L14
	.L16:
	jmp .L1
	.L14:
	sub rsp, 16
	lea rbx, [game]
	mov [rsp+0], rbx
	call Board.print_board
	add rsp, 16
	sub rsp, 16
	mov rbx, STR13
	mov [rsp+0], rbx
	call println
	add rsp, 16
	sub rsp, 16
	sub rsp, 16
	call input_char
	mov bl, [rsp+0]
	add rsp, 16
	mov [rsp+1], bl
	call to_lower
	mov bl, [rsp+0]
	add rsp, 16
	mov cl, 0x79
	cmp bl, cl
	sete bl
	test bl, bl
	je .L17
	sub rsp, 16
	lea rbx, [game]
	mov [rsp+0], rbx
	call Board.reset
	add rsp, 16
	jmp .L18
	.L17:
	jmp .L2
	.L18:
	jmp .L1
	.L2:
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
global game:data
game:
times 9 db 0
db 32
times 6 db 0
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
db "TURN: %c",0
times 5 db 0
STR1:
db "Coordinates (%i, %i) are invalid!",0
dd 0
STR2:
db "Coordinates %c%c are already taken!",0
dw 0
STR3:
db "123",0
dw 0
STR4:
db "ABC",0
dw 0
STR5:
db "",10,"  A   B   C",0
db 0
STR6:
db "  %*c",0
STR7:
db "%u %c | %c | %c",0
times 6 db 0
STR8:
db "Controls:",10,"Enter 'q' to leave.",10,"Enter the row number + column letter to choose a square to fill.",10,"",0
times 6 db 0
STR9:
db "Invalid input! Enter the row number + column letter.",10,"Example: 2C",0
times 5 db 0
STR10:
db "",10,"== X wins! ==",0
times 7 db 0
STR11:
db "",10,"== O wins! ==",0
times 7 db 0
STR12:
db "",10,"==== TIE ====",0
times 7 db 0
STR13:
db "",10,"<< GAME OVER! >>",10,"- Play again? (y/n) -",0
times 6 db 0
