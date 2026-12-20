	.file	"assoc.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z5chasePKyyy"
	.def	"_Z5chasePKyyy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z5chasePKyyy"
"_Z5chasePKyyy":
.LFB13450:
	.seh_endprologue
	mov	rax, rdx
	test	r8, r8
	je	.L2
	xor	r9d, r9d
	.p2align 4
	.p2align 4
	.p2align 3
.L3:
	add	r9, 1
	mov	rax, QWORD PTR [rcx+rax*8]
	cmp	r8, r9
	jne	.L3
.L2:
	ret
	.seh_endproc
	.p2align 4
	.def	"_ZL11bench_assocyy";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZL11bench_assocyy"
"_ZL11bench_assocyy":
.LFB13451:
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 96
	.seh_stackalloc	96
	movaps	XMMWORD PTR 48[rsp], xmm6
	.seh_savexmm	xmm6, 48
	movaps	XMMWORD PTR 64[rsp], xmm7
	.seh_savexmm	xmm7, 64
	movaps	XMMWORD PTR 80[rsp], xmm8
	.seh_savexmm	xmm8, 80
	.seh_endprologue
	mov	rbx, rcx
	lea	rcx, 2[rcx]
	mov	rdi, rdx
	imul	rcx, rdx
	mov	edx, 4096
	call	[QWORD PTR __imp__aligned_malloc[rip]]
	mov	rsi, rax
	test	rax, rax
	je	.L15
	mov	r9, rdi
	mov	rcx, rax
	xor	r8d, r8d
	shr	r9, 3
	.p2align 5
	.p2align 4
	.p2align 3
.L11:
	add	r8, 1
	xor	edx, edx
	mov	rax, r8
	div	rbx
	imul	rdx, r9
	mov	QWORD PTR [rcx], rdx
	add	rcx, rdi
	cmp	r8, rbx
	jne	.L11
	imul	r8, r8, 1000
	xor	edx, edx
	mov	rcx, rsi
	mov	QWORD PTR 40[rsp], 0
	mov	edi, 5
	call	"_Z5chasePKyyy"
	xor	QWORD PTR 40[rsp], rax
	movsd	xmm7, QWORD PTR .LC0[rip]
	movsd	xmm8, QWORD PTR .LC2[rip]
	mov	rbx, rax
.L14:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm6, xmm6
	mov	rdx, rbx
	mov	rcx, rsi
	mov	r8d, 20000000
	cvtsi2sd	xmm6, rax
	call	"_Z5chasePKyyy"
	divsd	xmm6, xmm8
	mov	rbx, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm1, xmm1
	xor	QWORD PTR 40[rsp], rbx
	cvtsi2sd	xmm1, rax
	divsd	xmm1, xmm8
	subsd	xmm1, xmm6
	minsd	xmm1, xmm7
	movapd	xmm6, xmm1
	movapd	xmm7, xmm1
	sub	edi, 1
	jne	.L14
	mov	rcx, rsi
	call	[QWORD PTR __imp__aligned_free[rip]]
	movapd	xmm0, xmm6
	mulsd	xmm0, xmm8
	divsd	xmm0, QWORD PTR .LC3[rip]
.L9:
	movaps	xmm6, XMMWORD PTR 48[rsp]
	movaps	xmm7, XMMWORD PTR 64[rsp]
	movaps	xmm8, XMMWORD PTR 80[rsp]
	add	rsp, 96
	pop	rbx
	pop	rsi
	pop	rdi
	ret
	.p2align 4,,10
	.p2align 3
.L15:
	movsd	xmm0, QWORD PTR .LC1[rip]
	jmp	.L9
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC4:
	.ascii "k,ns_4096,ns_4160,cyc_4096,cyc_4160\12\0"
.LC5:
	.ascii "%zu,%.3f,%.3f,%.2f,%.2f\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB13452:
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 80
	.seh_stackalloc	80
	movaps	XMMWORD PTR 64[rsp], xmm6
	.seh_savexmm	xmm6, 64
	.seh_endprologue
	mov	ebx, 1
	call	"__main"
	call	[QWORD PTR __imp_GetCurrentThread[rip]]
	mov	edx, 1
	mov	rcx, rax
	call	[QWORD PTR __imp_SetThreadAffinityMask[rip]]
	lea	rcx, .LC4[rip]
	call	__mingw_printf
	movsd	xmm6, QWORD PTR .LC6[rip]
	.p2align 4
	.p2align 3
.L20:
	mov	rcx, rbx
	mov	edx, 4096
	call	"_ZL11bench_assocyy"
	mov	rcx, rbx
	mov	edx, 4160
	movsd	QWORD PTR 56[rsp], xmm0
	call	"_ZL11bench_assocyy"
	mov	r8, QWORD PTR 56[rsp]
	mov	rdx, rbx
	lea	rcx, .LC5[rip]
	movq	r9, xmm0
	add	rbx, 1
	mulsd	xmm0, xmm6
	movq	xmm3, r9
	movq	xmm2, r8
	movsd	QWORD PTR 40[rsp], xmm0
	movq	xmm0, r8
	mulsd	xmm0, xmm6
	movsd	QWORD PTR 32[rsp], xmm0
	call	__mingw_printf
	cmp	rbx, 21
	jne	.L20
	movaps	xmm6, XMMWORD PTR 64[rsp]
	xor	eax, eax
	add	rsp, 80
	pop	rbx
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	966823146
	.long	1177108057
	.align 8
.LC1:
	.long	0
	.long	-1074790400
	.align 8
.LC2:
	.long	0
	.long	1104006501
	.align 8
.LC3:
	.long	0
	.long	1098060496
	.align 8
.LC6:
	.long	2061584302
	.long	1074769428
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
