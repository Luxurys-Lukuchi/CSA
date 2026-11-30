	.file	"asm_bench.c"
	.text
	.p2align 4
	.def	tp_imul;	.scl	3;	.type	32;	.endef
	.seh_proc	tp_imul
tp_imul:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movl	%ecx, %edi
	testl	%ecx, %ecx
	jle	.L4
	xorl	%esi, %esi
	movl	$8, %ebx
	movl	$7, %ecx
	movl	$6, %eax
	movl	$5, %r8d
	movl	$4, %r9d
	movl	$1, %edx
	movl	$3, %r10d
	movl	$2, %r11d
	.p2align 4
	.p2align 3
.L3:
/APP
 # 21 "asm_bench.c" 1
	imul %rdx, %rdx
 # 0 "" 2
 # 22 "asm_bench.c" 1
	imul %r11, %r11
 # 0 "" 2
 # 23 "asm_bench.c" 1
	imul %r10, %r10
 # 0 "" 2
 # 24 "asm_bench.c" 1
	imul %r9, %r9
 # 0 "" 2
 # 25 "asm_bench.c" 1
	imul %r8, %r8
 # 0 "" 2
 # 26 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 27 "asm_bench.c" 1
	imul %rcx, %rcx
 # 0 "" 2
 # 28 "asm_bench.c" 1
	imul %rbx, %rbx
 # 0 "" 2
 # 29 "asm_bench.c" 1
	imul %rdx, %rdx
 # 0 "" 2
 # 30 "asm_bench.c" 1
	imul %r11, %r11
 # 0 "" 2
 # 31 "asm_bench.c" 1
	imul %r10, %r10
 # 0 "" 2
 # 32 "asm_bench.c" 1
	imul %r9, %r9
 # 0 "" 2
 # 33 "asm_bench.c" 1
	imul %r8, %r8
 # 0 "" 2
 # 34 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 35 "asm_bench.c" 1
	imul %rcx, %rcx
 # 0 "" 2
 # 36 "asm_bench.c" 1
	imul %rbx, %rbx
 # 0 "" 2
/NO_APP
	addl	$1, %esi
	cmpl	%esi, %edi
	jne	.L3
.L2:
	xorq	%r11, %rdx
	xorq	%r10, %rdx
	xorq	%r9, %rdx
	xorq	%r8, %rdx
	xorq	%rdx, %rax
	xorq	%rcx, %rax
	xorq	%rbx, %rax
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
.L4:
	movl	$8, %ebx
	movl	$7, %ecx
	movl	$6, %eax
	movl	$5, %r8d
	movl	$4, %r9d
	movl	$3, %r10d
	movl	$2, %r11d
	movl	$1, %edx
	jmp	.L2
	.seh_endproc
	.p2align 4
	.def	lat_imul.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	lat_imul.constprop.0
lat_imul.constprop.0:
	.seh_endprologue
	testl	%ecx, %ecx
	jle	.L10
	xorl	%edx, %edx
	movl	$3, %eax
	.p2align 4
	.p2align 3
.L9:
/APP
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
 # 11 "asm_bench.c" 1
	imul %rax, %rax
 # 0 "" 2
/NO_APP
	addl	$1, %edx
	cmpl	%ecx, %edx
	jne	.L9
	ret
.L10:
	movl	$3, %eax
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC1:
	.ascii "lat: cycles = %llu, L = %.3f (res=%llu)\12\0"
	.align 8
.LC2:
	.ascii "tp:  cycles = %llu, r = %.3f (res=%llu)\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movl	$100000000, %edi
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	cmpl	$1, %ebx
	jg	.L25
.L13:
	rdtsc
	salq	$32, %rdx
	movq	%rax, %r8
	movl	%edi, %ecx
	orq	%rdx, %r8
	call	lat_imul.constprop.0
	movq	%rax, %r9
	rdtsc
	salq	$32, %rdx
	orq	%rdx, %rax
	subq	%r8, %rax
	movq	%rax, %rdx
	js	.L16
	pxor	%xmm2, %xmm2
	cvtsi2sdq	%rax, %xmm2
.L17:
	pxor	%xmm0, %xmm0
	leaq	.LC1(%rip), %rcx
	cvtsi2sdl	%edi, %xmm0
	mulsd	.LC0(%rip), %xmm0
	divsd	%xmm0, %xmm2
	movq	%xmm2, %r8
	call	printf
.L18:
	xorl	%eax, %eax
	addq	$32, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
.L25:
	movq	8(%rsi), %rcx
	call	atol
	movl	%eax, %edi
	cmpl	$2, %ebx
	je	.L13
	movq	16(%rsi), %rcx
	call	atoi
	cmpl	$1, %eax
	je	.L13
	cmpl	$2, %eax
	jne	.L18
	rdtsc
	salq	$32, %rdx
	movq	%rax, %rbx
	movl	%edi, %ecx
	orq	%rdx, %rbx
	call	tp_imul
	movq	%rax, %r9
	rdtsc
	salq	$32, %rdx
	orq	%rdx, %rax
	subq	%rbx, %rax
	movq	%rax, %rdx
	js	.L19
	pxor	%xmm2, %xmm2
	cvtsi2sdq	%rax, %xmm2
.L20:
	pxor	%xmm0, %xmm0
	leaq	.LC2(%rip), %rcx
	cvtsi2sdl	%edi, %xmm0
	mulsd	.LC0(%rip), %xmm0
	divsd	%xmm0, %xmm2
	movq	%xmm2, %r8
	call	printf
	jmp	.L18
.L16:
	movq	%rdx, %rcx
	shrq	%rax
	pxor	%xmm2, %xmm2
	andl	$1, %ecx
	orq	%rcx, %rax
	cvtsi2sdq	%rax, %xmm2
	addsd	%xmm2, %xmm2
	jmp	.L17
.L19:
	movq	%rdx, %rcx
	shrq	%rax
	pxor	%xmm2, %xmm2
	andl	$1, %ecx
	orq	%rcx, %rax
	cvtsi2sdq	%rax, %xmm2
	addsd	%xmm2, %xmm2
	jmp	.L20
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	0
	.long	1076887552
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	printf;	.scl	2;	.type	32;	.endef
	.def	atol;	.scl	2;	.type	32;	.endef
	.def	atoi;	.scl	2;	.type	32;	.endef
