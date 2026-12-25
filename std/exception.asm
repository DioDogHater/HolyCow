section .text
BITS 64
CPU ALL
default REL

global __exception_push:function
__exception_push:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rbx, QWORD [__exception_idx]
	mov rcx, 0x40
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 16
	mov rbx, STR0
	mov [rsp+0], rbx
	mov rbx, 0x40
	mov [rsp+8], rbx
	call error
	add rsp, 16
	.L1:
	.L2:
	lea rcx, [__exception_buff]
	mov rsi, QWORD [__exception_idx]
	inc QWORD [__exception_idx]
	lea rsi, [rsi+rsi*2]
	lea rbx, [rcx+rsi*8]
	mov [rsp+8], rbx
	mov rbx, [rsp+8]
	lea rbx, [rbx+16]
	mov rcx, [rsp+8]
	lea rcx, [rcx+8]
	mov rsi, [rsp+8]
	lea rsi, [rsi+0]
	mov QWORD [rbx], rax
         mov QWORD [rcx], rdx
         mov QWORD [rsi], rsp
         add QWORD [rsi], 32
	.L0:
	leave
	ret

global __exception_pop:function
__exception_pop:
	push rbp
	mov rbp, rsp
	mov rbx, QWORD [__exception_idx]
	xor rcx, rcx
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	sub rsp, 16
	mov rbx, STR1
	mov [rsp+0], rbx
	call error
	add rsp, 16
	.L1:
	.L2:
	mov rbx, QWORD [__exception_idx]
	dec QWORD [__exception_idx]
	.L0:
	leave
	ret

global __exception_throw:function
__exception_throw:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rbx, QWORD [__exception_idx]
	xor rcx, rcx
	cmp rbx, rcx
	sete bl
	test bl, bl
	je .L1
	mov rbx, [rsp+8]
	lea rbx, [rbx+0]
	mov rcx, [rsp+8]
	lea rcx, [rcx+8]
	mov [rbx], rax
	mov [rcx], rdx
	sub rsp, 32
	mov rbx, STR2
	mov [rsp+0], rbx
	mov rcx, [rsp+40]
	mov rbx, [rcx+0]
	mov [rsp+8], rbx
	mov rcx, [rsp+40]
	mov rbx, [rcx+8]
	mov [rsp+16], rbx
	call error
	add rsp, 32
	.L1:
	.L2:
	lea rcx, [__exception_buff]
	dec QWORD [__exception_idx]
	mov rsi, QWORD [__exception_idx]
	lea rsi, [rsi+rsi*2]
	lea rbx, [rcx+rsi*8]
	mov [rsp+8], rbx
	mov rcx, [rsp+8]
	mov rbx, [rcx+0]
	mov rsi, [rsp+8]
	mov rcx, [rsi+8]
	mov rdi, [rsp+8]
	mov rsi, [rdi+16]
	mov rsp, rbx
        mov rbp, rcx
        jmp rsi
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
global __exception_idx:data
__exception_idx:
dq 0
global __exception_buff:data
__exception_buff:
times 1536 db 0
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
db "Max try ... catch limit of %i reached!",0
times 7 db 0
STR1:
db "Cannot pop inexistant exception!",0
times 5 db 0
STR2:
db "",10,"Exception %i : %s",0
times 3 db 0
