	.file	"matmul.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.def	"_Z10matmul_ikjPfPKfS1_i.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z10matmul_ikjPfPKfS1_i.constprop.0"
"_Z10matmul_ikjPfPKfS1_i.constprop.0":
.LFB15161:
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 40
	.seh_stackalloc	40
	.seh_endprologue
	mov	rbx, rdx
	mov	rsi, r8
	xor	edx, edx
	mov	r8d, 4194304
	call	"memset"
	mov	r11, rbx
	lea	r10, 4194304[rsi]
	xor	ebx, ebx
	mov	rdx, rax
	.p2align 4
	.p2align 3
.L4:
	mov	rcx, rsi
	mov	r9, r11
	.p2align 4
	.p2align 3
.L3:
	vbroadcastss	ymm2, DWORD PTR [r9]
	vbroadcastss	ymm1, DWORD PTR 4[r9]
	lea	r8, 4096[rcx]
	xor	eax, eax
	.p2align 6
	.p2align 4
	.p2align 3
.L2:
	vmovups	ymm0, YMMWORD PTR [rcx+rax]
	vfmadd213ps	ymm0, ymm2, YMMWORD PTR [rdx+rax]
	vfmadd231ps	ymm0, ymm1, YMMWORD PTR [r8+rax]
	vmovups	YMMWORD PTR [rdx+rax], ymm0
	add	rax, 32
	cmp	rax, 4096
	jne	.L2
	add	rcx, 8192
	add	r9, 8
	cmp	r10, rcx
	jne	.L3
	add	rbx, 1024
	add	rdx, 4096
	add	r11, 4096
	cmp	rbx, 1048576
	jne	.L4
	vzeroupper
	add	rsp, 40
	pop	rbx
	pop	rsi
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z10matmul_ijkPfPKfS1_i.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z10matmul_ijkPfPKfS1_i.constprop.0"
"_Z10matmul_ijkPfPKfS1_i.constprop.0":
.LFB15162:
	push	rbp
	.seh_pushreg	rbp
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	.seh_endprologue
	lea	rbx, 4096[rcx]
	mov	rsi, r8
	mov	r10, rdx
	mov	r8, rcx
	mov	r11, rbx
	lea	rbp, 4194304[rdx]
	.p2align 4
	.p2align 3
.L10:
	mov	r9, rsi
	lea	rcx, 4194304[rsi]
	.p2align 4
	.p2align 3
.L14:
	mov	rdx, r10
	mov	rax, r9
	vxorps	xmm1, xmm1, xmm1
	.p2align 5
	.p2align 4
	.p2align 3
.L11:
	vbroadcastss	ymm0, DWORD PTR [rdx]
	add	rax, 4096
	add	rdx, 4
	vmulps	ymm0, ymm0, YMMWORD PTR -4096[rax]
	vaddps	ymm1, ymm1, ymm0
	cmp	rax, rcx
	jne	.L11
	vmovups	YMMWORD PTR [r8], ymm1
	add	r8, 32
	add	r9, 32
	lea	rcx, 32[rax]
	cmp	r8, r11
	jne	.L14
	add	r10, 4096
	add	r11, 4096
	mov	r8, rbx
	cmp	rbp, r10
	je	.L16
	add	rbx, 4096
	jmp	.L10
.L16:
	vzeroupper
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z10matmul_ijkPfPKfS1_i"
	.def	"_Z10matmul_ijkPfPKfS1_i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z10matmul_ijkPfPKfS1_i"
"_Z10matmul_ijkPfPKfS1_i":
.LFB13859:
	push	r15
	.seh_pushreg	r15
	push	r14
	.seh_pushreg	r14
	push	r13
	.seh_pushreg	r13
	push	r12
	.seh_pushreg	r12
	push	rbp
	.seh_pushreg	rbp
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 24
	.seh_stackalloc	24
	.seh_endprologue
	mov	rbp, rcx
	mov	r12, rdx
	mov	r13, r8
	mov	ebx, r9d
	test	r9d, r9d
	jle	.L32
	mov	esi, ebx
	mov	ecx, r9d
	mov	rdi, rdx
	xor	r14d, r14d
	shr	esi
	lea	r15, 0[0+rcx*4]
	lea	r9, 0[0+rcx*8]
	xor	edx, edx
	mov	eax, esi
	mov	QWORD PTR 8[rsp], r15
	add	esi, esi
	sal	rax, 3
	mov	QWORD PTR [rsp], rax
	.p2align 4
	.p2align 3
.L19:
	mov	rax, QWORD PTR [rsp]
	mov	r15, r13
	xor	r11d, r11d
	lea	r10, [rax+rdi]
	.p2align 4
	.p2align 3
.L21:
	cmp	ebx, 1
	je	.L27
.L25:
	mov	r8, rdi
	mov	rax, r15
	vxorps	xmm1, xmm1, xmm1
	.p2align 6
	.p2align 4
	.p2align 3
.L23:
	vmovss	xmm0, DWORD PTR [rax]
	vmovq	xmm2, QWORD PTR [r8]
	add	r8, 8
	vinsertps	xmm0, xmm0, DWORD PTR [rax+rcx*4], 0x10
	add	rax, r9
	vmovq	xmm0, xmm0
	vmulps	xmm0, xmm0, xmm2
	vaddss	xmm1, xmm1, xmm0
	vmovshdup	xmm0, xmm0
	vaddss	xmm1, xmm0, xmm1
	cmp	r8, r10
	jne	.L23
	cmp	esi, ebx
	je	.L20
	mov	eax, esi
.L26:
	mov	r8, rcx
	add	r15, 4
	imul	r8, rax
	add	rax, rdx
	add	r8, r11
	vmovss	xmm3, DWORD PTR 0[r13+r8*4]
	vfmadd231ss	xmm1, xmm3, DWORD PTR [r12+rax*4]
	vmovss	DWORD PTR 0[rbp+r11*4], xmm1
	inc	r11
	cmp	rcx, r11
	jne	.L21
.L22:
	mov	rax, QWORD PTR 8[rsp]
	inc	r14d
	add	rdx, rcx
	add	rbp, rax
	add	rdi, rax
	cmp	ebx, r14d
	jne	.L19
.L32:
	add	rsp, 24
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	ret
	.p2align 4
	.p2align 3
.L20:
	vmovss	DWORD PTR 0[rbp+r11*4], xmm1
	inc	r11
	add	r15, 4
	cmp	rcx, r11
	jne	.L25
	jmp	.L22
	.p2align 4
	.p2align 3
.L27:
	xor	eax, eax
	vxorps	xmm1, xmm1, xmm1
	jmp	.L26
	.seh_endproc
	.p2align 4
	.globl	"_Z10matmul_ikjPfPKfS1_i"
	.def	"_Z10matmul_ikjPfPKfS1_i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z10matmul_ikjPfPKfS1_i"
"_Z10matmul_ikjPfPKfS1_i":
.LFB13860:
	push	r15
	.seh_pushreg	r15
	push	r14
	.seh_pushreg	r14
	push	r13
	.seh_pushreg	r13
	push	r12
	.seh_pushreg	r12
	push	rbp
	.seh_pushreg	rbp
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 136
	.seh_stackalloc	136
	vmovaps	XMMWORD PTR 112[rsp], xmm6
	.seh_savexmm	xmm6, 112
	.seh_endprologue
	mov	rbx, r8
	movsxd	r8, r9d
	mov	QWORD PTR 216[rsp], rdx
	xor	edx, edx
	mov	rsi, r8
	mov	QWORD PTR 40[rsp], r8
	mov	r15, rcx
	imul	r8, r8
	sal	r8, 2
	call	"memset"
	test	esi, esi
	jle	.L59
	mov	rdx, QWORD PTR 216[rsp]
	lea	rdi, 0[0+rsi*4]
	lea	rax, 0[0+rsi*8]
	xor	r12d, r12d
	mov	QWORD PTR 72[rsp], rax
	lea	rax, [rdi+rbx]
	mov	DWORD PTR 88[rsp], 0
	mov	QWORD PTR 96[rsp], rdi
	mov	QWORD PTR 104[rsp], rax
	lea	eax, -1[rsi]
	mov	DWORD PTR 60[rsp], eax
	mov	rax, r15
	mov	QWORD PTR 64[rsp], rdx
	lea	edx, -3[rsi]
	shr	edx
	add	edx, 2
	add	rdx, rdx
	mov	QWORD PTR 80[rsp], rdx
	mov	edx, esi
	shr	edx, 3
	mov	r9d, edx
	mov	DWORD PTR 92[rsp], edx
	sal	r9, 5
	.p2align 4
	.p2align 3
.L49:
	cmp	esi, 2
	jle	.L50
	mov	edi, DWORD PTR 92[rsp]
	mov	r8, QWORD PTR 104[rsp]
	xor	edx, edx
	mov	r11d, 2
	mov	QWORD PTR 48[rsp], rax
	lea	r14d, 0[0+rdi*8]
	.p2align 4
	.p2align 3
.L40:
	mov	rdi, QWORD PTR 64[rsp]
	vmovss	xmm6, DWORD PTR -8[rdi+r11*4]
	vmovss	xmm5, DWORD PTR -4[rdi+r11*4]
	mov	rdi, QWORD PTR 40[rsp]
	add	rdi, rdx
	cmp	DWORD PTR 60[rsp], 6
	vbroadcastss	ymm4, xmm6
	vbroadcastss	ymm3, xmm5
	jbe	.L51
	mov	rax, QWORD PTR 48[rsp]
	lea	r10, [rbx+rdx*4]
	vmovaps	ymm2, ymm4
	vmovaps	ymm1, ymm3
	xor	ecx, ecx
	.p2align 5
	.p2align 4
	.p2align 3
.L37:
	vmovups	ymm0, YMMWORD PTR [r10+rcx]
	vfmadd213ps	ymm0, ymm2, YMMWORD PTR [rax+rcx]
	vfmadd231ps	ymm0, ymm1, YMMWORD PTR [r8+rcx]
	vmovups	YMMWORD PTR [rax+rcx], ymm0
	add	rcx, 32
	cmp	rcx, r9
	jne	.L37
	mov	QWORD PTR 48[rsp], rax
	mov	ecx, r14d
	cmp	esi, r14d
	je	.L38
	mov	r10d, r14d
.L36:
	mov	ebp, esi
	sub	ebp, ecx
	lea	r13d, -1[rbp]
	cmp	r13d, 2
	jbe	.L39
	lea	r13, [r12+rcx]
	lea	rax, [rdi+rcx]
	add	rcx, rdx
	vmovups	xmm1, XMMWORD PTR [r15+r13*4]
	vfmadd132ps	xmm4, xmm1, XMMWORD PTR [rbx+rcx*4]
	mov	ecx, ebp
	and	ecx, -4
	and	ebp, 3
	vfmadd132ps	xmm3, xmm4, XMMWORD PTR [rbx+rax*4]
	vmovups	XMMWORD PTR [r15+r13*4], xmm3
	je	.L38
	add	r10d, ecx
.L39:
	movsxd	rcx, r10d
	lea	rbp, [rcx+r12]
	lea	r13, [rdi+rcx]
	add	rcx, rdx
	vmovss	xmm0, DWORD PTR [rbx+rcx*4]
	lea	rbp, [r15+rbp*4]
	lea	ecx, 1[r10]
	vfmadd213ss	xmm0, xmm6, DWORD PTR 0[rbp]
	vfmadd231ss	xmm0, xmm5, DWORD PTR [rbx+r13*4]
	vmovss	DWORD PTR 0[rbp], xmm0
	cmp	esi, ecx
	jle	.L38
	lea	rbp, [rcx+r12]
	lea	r13, [rcx+rdi]
	add	rcx, rdx
	add	r10d, 2
	lea	rbp, [r15+rbp*4]
	vmovss	xmm0, DWORD PTR [rbx+rcx*4]
	vfmadd213ss	xmm0, xmm6, DWORD PTR 0[rbp]
	vfmadd231ss	xmm0, xmm5, DWORD PTR [rbx+r13*4]
	vmovss	DWORD PTR 0[rbp], xmm0
	cmp	esi, r10d
	jle	.L38
	lea	rcx, [r12+r10]
	lea	rbp, [rdi+r10]
	add	r10, rdx
	vmovss	xmm3, DWORD PTR [r15+rcx*4]
	vfmadd132ss	xmm6, xmm3, DWORD PTR [rbx+r10*4]
	vfmadd132ss	xmm5, xmm6, DWORD PTR [rbx+rbp*4]
	vmovss	DWORD PTR [r15+rcx*4], xmm5
.L38:
	mov	rdx, QWORD PTR 40[rsp]
	lea	rcx, 2[r11]
	add	r8, QWORD PTR 72[rsp]
	add	rdx, rdi
	cmp	QWORD PTR 80[rsp], rcx
	je	.L60
	mov	r11, rcx
	jmp	.L40
	.p2align 4
	.p2align 3
.L60:
	mov	rax, QWORD PTR 48[rsp]
.L35:
	mov	edx, r11d
	mov	r11, QWORD PTR 40[rsp]
	mov	edi, DWORD PTR 92[rsp]
	lea	r14, 0[0+r12*4]
	add	r14, QWORD PTR 216[rsp]
	lea	rcx, [r15+r12*4]
	imul	r11, rdx
	lea	r13d, 0[0+rdi*8]
.L48:
	cmp	DWORD PTR 60[rsp], 6
	vmovss	xmm2, DWORD PTR [r14+rdx*4]
	jbe	.L53
	mov	r10d, r13d
.L45:
	lea	rdi, [rbx+r11*4]
	vbroadcastss	ymm1, xmm2
	xor	r8d, r8d
	.p2align 5
	.p2align 4
	.p2align 3
.L42:
	vmovups	ymm0, YMMWORD PTR [rdi+r8]
	vfmadd213ps	ymm0, ymm1, YMMWORD PTR [rcx+r8]
	vmovups	YMMWORD PTR [rcx+r8], ymm0
	add	r8, 32
	cmp	r9, r8
	jne	.L42
	cmp	r13d, esi
	je	.L43
	mov	r8d, r13d
.L41:
	mov	edi, esi
	sub	edi, r10d
	lea	ebp, -1[rdi]
	cmp	ebp, 2
	jbe	.L46
	mov	r10d, r10d
	vbroadcastss	xmm0, xmm2
	lea	rbp, [r10+r12]
	add	r10, r11
	lea	rbp, [r15+rbp*4]
	vmovups	xmm4, XMMWORD PTR 0[rbp]
	vfmadd132ps	xmm0, xmm4, XMMWORD PTR [rbx+r10*4]
	mov	r10d, edi
	and	r10d, -4
	and	edi, 3
	vmovups	XMMWORD PTR 0[rbp], xmm0
	je	.L47
	add	r8d, r10d
.L46:
	movsxd	r10, r8d
	lea	rdi, [r10+r12]
	add	r10, r11
	vmovss	xmm0, DWORD PTR [rbx+r10*4]
	lea	r10d, 1[r8]
	vfmadd213ss	xmm0, xmm2, DWORD PTR [r15+rdi*4]
	vmovss	DWORD PTR [r15+rdi*4], xmm0
	cmp	esi, r10d
	jle	.L47
	lea	rdi, [r10+r12]
	add	r10, r11
	add	r8d, 2
	vmovss	xmm0, DWORD PTR [rbx+r10*4]
	vfmadd213ss	xmm0, xmm2, DWORD PTR [r15+rdi*4]
	vmovss	DWORD PTR [r15+rdi*4], xmm0
	cmp	esi, r8d
	jle	.L47
	lea	r10, [r8+r12]
	add	r8, r11
	vmovss	xmm4, DWORD PTR [r15+r10*4]
	vfmadd132ss	xmm2, xmm4, DWORD PTR [rbx+r8*4]
	vmovss	DWORD PTR [r15+r10*4], xmm2
.L47:
	inc	rdx
	add	r11, QWORD PTR 40[rsp]
	cmp	esi, edx
	jg	.L48
.L44:
	inc	DWORD PTR 88[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	mov	edx, DWORD PTR 88[rsp]
	add	r12, QWORD PTR 40[rsp]
	add	QWORD PTR 64[rsp], rcx
	add	rax, rcx
	cmp	esi, edx
	jne	.L49
	vzeroupper
.L59:
	vmovaps	xmm6, XMMWORD PTR 112[rsp]
	add	rsp, 136
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	ret
.L51:
	xor	ecx, ecx
	xor	r10d, r10d
	jmp	.L36
.L43:
	inc	rdx
	cmp	r13d, edx
	jle	.L44
	vmovss	xmm2, DWORD PTR [r14+rdx*4]
	add	r11, QWORD PTR 40[rsp]
	jmp	.L45
.L53:
	xor	r10d, r10d
	xor	r8d, r8d
	jmp	.L41
.L50:
	xor	r11d, r11d
	jmp	.L35
	.seh_endproc
	.section .rdata,"dr"
.LC11:
	.ascii "ijk\0"
.LC12:
	.ascii "done %s reps=%d chk=%.3f\12\0"
	.align 8
.LC15:
	.ascii "order,n,time_ms,gflops,speedup,max_diff\12\0"
.LC18:
	.ascii "ijk,%d,%.2f,%.2f,1.00,%.6f\12\0"
.LC19:
	.ascii "ikj,%d,%.2f,%.2f,%.2f,%.6f\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB13861:
	push	r14
	.seh_pushreg	r14
	push	r13
	.seh_pushreg	r13
	push	r12
	.seh_pushreg	r12
	push	rbp
	.seh_pushreg	rbp
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 160
	.seh_stackalloc	160
	vmovaps	XMMWORD PTR 48[rsp], xmm6
	.seh_savexmm	xmm6, 48
	vmovaps	XMMWORD PTR 64[rsp], xmm7
	.seh_savexmm	xmm7, 64
	vmovaps	XMMWORD PTR 80[rsp], xmm8
	.seh_savexmm	xmm8, 80
	vmovaps	XMMWORD PTR 96[rsp], xmm9
	.seh_savexmm	xmm9, 96
	vmovaps	XMMWORD PTR 112[rsp], xmm10
	.seh_savexmm	xmm10, 112
	vmovaps	XMMWORD PTR 128[rsp], xmm11
	.seh_savexmm	xmm11, 128
	vmovaps	XMMWORD PTR 144[rsp], xmm12
	.seh_savexmm	xmm12, 144
	.seh_endprologue
	mov	r12d, ecx
	mov	QWORD PTR 232[rsp], rdx
	call	"__main"
	call	[QWORD PTR __imp_GetCurrentThread[rip]]
	mov	rcx, rax
	mov	edx, 1
	call	[QWORD PTR __imp_SetThreadAffinityMask[rip]]
	mov	rsi, QWORD PTR __imp__aligned_malloc[rip]
	mov	edx, 64
	mov	ecx, 4194304
	call	rsi
	mov	rdi, rax
	mov	edx, 64
	mov	ecx, 4194304
	call	rsi
	mov	rbp, rax
	mov	edx, 64
	mov	ecx, 4194304
	call	rsi
	mov	rbx, rax
	mov	edx, 64
	mov	ecx, 4194304
	call	rsi
	mov	rsi, rax
	test	rdi, rdi
	je	.L65
	test	rbp, rbp
	je	.L65
	test	rbx, rbx
	je	.L65
	test	rax, rax
	je	.L65
	lea	rcx, -4[rbp]
	lea	rdx, -4[rbx]
	lea	rax, -4[rax]
	vpxor	xmm7, xmm7, xmm7
	sub	rcx, rdi
	mov	r8, rdx
	vmovaps	xmm6, xmm7
	cmp	rcx, 24
	seta	cl
	sub	r8, rdi
	cmp	r8, 24
	seta	r8b
	and	ecx, r8d
	mov	r8, rax
	sub	r8, rbp
	cmp	r8, 24
	seta	r8b
	test	cl, r8b
	je	.L83
	sub	rdx, rbp
	mov	rcx, rax
	cmp	rdx, 24
	seta	dl
	sub	rcx, rdi
	cmp	rcx, 24
	seta	cl
	sub	rax, rbx
	and	edx, ecx
	cmp	rax, 24
	seta	al
	test	dl, al
	je	.L83
	vmovdqa	ymm2, YMMWORD PTR .LC1[rip]
	vbroadcastss	ymm9, DWORD PTR .LC8[rip]
	xor	eax, eax
	vmovdqa	ymm11, YMMWORD PTR .LC4[rip]
	vmovdqa	ymm5, YMMWORD PTR .LC5[rip]
	vmovdqa	ymm4, YMMWORD PTR .LC6[rip]
	vmovdqa	ymm8, YMMWORD PTR .LC9[rip]
	vmovdqa	ymm10, YMMWORD PTR .LC10[rip]
	.p2align 4
	.p2align 3
.L67:
	vpsrlq	ymm1, ymm2, 32
	vpaddq	ymm3, ymm2, ymm11
	vpmuludq	ymm0, ymm2, ymm5
	vpmuludq	ymm1, ymm1, ymm5
	vpmuludq	ymm12, ymm3, ymm5
	vpsllq	ymm1, ymm1, 32
	vpaddq	ymm0, ymm0, ymm1
	vpsrlq	ymm1, ymm3, 32
	vpmuludq	ymm1, ymm1, ymm5
	vpand	ymm0, ymm0, ymm4
	vpsllq	ymm1, ymm1, 32
	vpaddq	ymm12, ymm12, ymm1
	vpand	ymm12, ymm12, ymm4
	vperm2i128	ymm1, ymm0, ymm12, 32
	vperm2i128	ymm12, ymm0, ymm12, 49
	vpshufd	ymm0, ymm1, 216
	vpshufd	ymm1, ymm12, 216
	vpunpcklqdq	ymm0, ymm0, ymm1
	vcvtdq2ps	ymm0, ymm0
	vmulps	ymm0, ymm0, ymm9
	vmovups	YMMWORD PTR [rdi+rax], ymm0
	vpsllq	ymm0, ymm2, 2
	vpaddq	ymm0, ymm0, ymm2
	vpsllq	ymm0, ymm0, 3
	vpaddq	ymm0, ymm0, ymm2
	vpsllq	ymm0, ymm0, 7
	vpsubq	ymm0, ymm0, ymm2
	vpsllq	ymm0, ymm0, 2
	vpsubq	ymm0, ymm0, ymm2
	vpsllq	ymm1, ymm0, 5
	vpsubq	ymm1, ymm1, ymm0
	vpsllq	ymm0, ymm1, 8
	vpsubq	ymm0, ymm0, ymm1
	vpsllq	ymm1, ymm3, 2
	vpaddq	ymm1, ymm1, ymm3
	vpsllq	ymm1, ymm1, 3
	vpaddq	ymm1, ymm1, ymm3
	vpsllq	ymm0, ymm0, 4
	vpaddq	ymm0, ymm0, ymm2
	vpsllq	ymm1, ymm1, 7
	vpsubq	ymm1, ymm1, ymm3
	vpaddq	ymm0, ymm0, ymm8
	vpaddq	ymm2, ymm2, ymm10
	vpsllq	ymm1, ymm1, 2
	vpsubq	ymm1, ymm1, ymm3
	vpand	ymm0, ymm0, ymm4
	vpsllq	ymm12, ymm1, 5
	vpsubq	ymm12, ymm12, ymm1
	vpsllq	ymm1, ymm12, 8
	vpsubq	ymm1, ymm1, ymm12
	vpsllq	ymm1, ymm1, 4
	vpaddq	ymm1, ymm1, ymm3
	vpaddq	ymm1, ymm1, ymm8
	vpand	ymm1, ymm1, ymm4
	vperm2i128	ymm3, ymm0, ymm1, 32
	vperm2i128	ymm1, ymm0, ymm1, 49
	vpshufd	ymm1, ymm1, 216
	vpshufd	ymm0, ymm3, 216
	vpunpcklqdq	ymm0, ymm0, ymm1
	vcvtdq2ps	ymm0, ymm0
	vmulps	ymm0, ymm0, ymm9
	vmovups	YMMWORD PTR 0[rbp+rax], ymm0
	vmovups	YMMWORD PTR [rbx+rax], ymm7
	vmovups	YMMWORD PTR [rsi+rax], ymm7
	add	rax, 32
	cmp	rax, 4194304
	jne	.L67
	vzeroupper
.L68:
	cmp	r12d, 1
	jg	.L101
	vmovsd	xmm10, QWORD PTR .LC2[rip]
	vmovsd	xmm8, QWORD PTR .LC13[rip]
	mov	r12d, 3
.L69:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	r8, rbp
	mov	rdx, rdi
	mov	rcx, rsi
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm7, xmm0, xmm8
	call	"_Z10matmul_ijkPfPKfS1_i.constprop.0"
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vcvtsi2sd	xmm0, xmm6, rax
	dec	r12d
	vdivsd	xmm0, xmm0, xmm8
	vsubsd	xmm0, xmm0, xmm7
	vminsd	xmm9, xmm0, xmm10
	vmovapd	xmm10, xmm9
	jne	.L69
	mov	r8, rbp
	mov	rdx, rdi
	mov	rcx, rbx
	mov	r12d, 5
	call	"_Z10matmul_ikjPfPKfS1_i.constprop.0"
	vmovsd	xmm11, QWORD PTR .LC2[rip]
.L81:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	r8, rbp
	mov	rdx, rdi
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm7, xmm0, xmm8
	call	"_Z10matmul_ikjPfPKfS1_i.constprop.0"
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vcvtsi2sd	xmm0, xmm6, rax
	dec	r12d
	vdivsd	xmm0, xmm0, xmm8
	vsubsd	xmm0, xmm0, xmm7
	vminsd	xmm10, xmm0, xmm11
	vmovapd	xmm11, xmm10
	jne	.L81
	xor	eax, eax
	vxorpd	xmm7, xmm7, xmm7
	.p2align 6
	.p2align 4
	.p2align 3
.L82:
	vcvtss2sd	xmm0, xmm6, DWORD PTR [rbx+rax*4]
	vcvtss2sd	xmm1, xmm6, DWORD PTR [rsi+rax*4]
	inc	rax
	vsubsd	xmm0, xmm0, xmm1
	vandpd	xmm0, xmm0, XMMWORD PTR .LC14[rip]
	vmaxsd	xmm7, xmm0, xmm7
	cmp	rax, 1048576
	jne	.L82
	lea	rcx, .LC15[rip]
	call	__mingw_printf
	vmovsd	xmm6, QWORD PTR .LC16[rip]
	mov	edx, 1024
	lea	rcx, .LC18[rip]
	vmovsd	xmm11, QWORD PTR .LC17[rip]
	vmovsd	QWORD PTR 32[rsp], xmm7
	vdivsd	xmm3, xmm6, xmm9
	vmulsd	xmm5, xmm9, xmm11
	vmovq	r8, xmm5
	vmovapd	xmm2, xmm5
	vdivsd	xmm4, xmm3, xmm8
	vmovq	r9, xmm4
	vmovapd	xmm3, xmm4
	call	__mingw_printf
	mov	edx, 1024
	lea	rcx, .LC19[rip]
	vdivsd	xmm6, xmm6, xmm10
	vmovsd	QWORD PTR 40[rsp], xmm7
	vdivsd	xmm9, xmm9, xmm10
	vdivsd	xmm6, xmm6, xmm8
	vmovsd	QWORD PTR 32[rsp], xmm9
	vmovq	r9, xmm6
	vmulsd	xmm6, xmm10, xmm11
	vmovq	xmm3, r9
	vmovq	r8, xmm6
	vmovapd	xmm2, xmm6
	call	__mingw_printf
.L100:
	mov	rcx, rdi
	mov	rdi, QWORD PTR __imp__aligned_free[rip]
	call	rdi
	mov	rcx, rbp
	call	rdi
	mov	rcx, rbx
	call	rdi
	mov	rcx, rsi
	call	rdi
	xor	eax, eax
	jmp	.L61
.L65:
	mov	eax, 1
.L61:
	vmovaps	xmm6, XMMWORD PTR 48[rsp]
	vmovaps	xmm7, XMMWORD PTR 64[rsp]
	vmovaps	xmm8, XMMWORD PTR 80[rsp]
	vmovaps	xmm9, XMMWORD PTR 96[rsp]
	vmovaps	xmm10, XMMWORD PTR 112[rsp]
	vmovaps	xmm11, XMMWORD PTR 128[rsp]
	vmovaps	xmm12, XMMWORD PTR 144[rsp]
	add	rsp, 160
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	ret
.L101:
	mov	rax, QWORD PTR 232[rsp]
	mov	r13d, 1
	mov	r14, QWORD PTR 8[rax]
	cmp	r12d, 2
	je	.L70
	mov	rcx, QWORD PTR 16[rax]
	call	"atoi"
	mov	r13d, eax
	test	eax, eax
	jle	.L71
.L70:
	xor	r12d, r12d
	.p2align 4
	.p2align 3
.L75:
	lea	rdx, .LC11[rip]
	mov	rcx, r14
	call	"strcmp"
	mov	r8, rbp
	mov	rdx, rdi
	mov	rcx, rbx
	test	eax, eax
	jne	.L72
	call	"_Z10matmul_ijkPfPKfS1_i.constprop.0"
	inc	r12d
	cmp	r13d, r12d
	jne	.L75
.L71:
	vcvtss2sd	xmm6, xmm6, DWORD PTR 49380[rbx]
	mov	r8d, r13d
	mov	rdx, r14
	lea	rcx, .LC12[rip]
	vmovq	r9, xmm6
	vmovapd	xmm3, xmm6
	call	__mingw_printf
	jmp	.L100
	.p2align 4
	.p2align 3
.L72:
	call	"_Z10matmul_ikjPfPKfS1_i.constprop.0"
	inc	r12d
	cmp	r13d, r12d
	jne	.L75
	jmp	.L71
.L83:
	vmovss	xmm1, DWORD PTR .LC8[rip]
	movabs	rcx, 18581050327
	xor	edx, edx
	xor	eax, eax
	mov	r9d, 2654435761
	.p2align 4
	.p2align 3
.L66:
	movzx	r8d, dl
	add	rdx, 1315423911
	vcvtsi2ss	xmm0, xmm6, r8
	vmulss	xmm0, xmm0, xmm1
	movzx	r8d, cl
	add	rcx, r9
	vmovss	DWORD PTR [rdi+rax*4], xmm0
	vcvtsi2ss	xmm0, xmm6, r8
	vmulss	xmm0, xmm0, xmm1
	vmovss	DWORD PTR 0[rbp+rax*4], xmm0
	mov	DWORD PTR [rbx+rax*4], 0x00000000
	mov	DWORD PTR [rsi+rax*4], 0x00000000
	inc	rax
	cmp	rax, 1048576
	jne	.L66
	jmp	.L68
	.seh_endproc
	.section .rdata,"dr"
	.align 32
.LC1:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.align 8
.LC2:
	.long	966823146
	.long	1177108057
	.align 32
.LC4:
	.quad	4
	.quad	4
	.quad	4
	.quad	4
	.align 32
.LC5:
	.quad	1315423911
	.quad	1315423911
	.quad	1315423911
	.quad	1315423911
	.align 32
.LC6:
	.quad	255
	.quad	255
	.quad	255
	.quad	255
	.align 4
.LC8:
	.long	1008981770
	.align 32
.LC9:
	.quad	18581050327
	.quad	18581050327
	.quad	18581050327
	.quad	18581050327
	.align 32
.LC10:
	.quad	8
	.quad	8
	.quad	8
	.quad	8
	.align 8
.LC13:
	.long	0
	.long	1104006501
	.align 16
.LC14:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 8
.LC16:
	.long	0
	.long	1105199104
	.align 8
.LC17:
	.long	0
	.long	1083129856
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"memset";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
	.def	"atoi";	.scl	2;	.type	32;	.endef
	.def	"strcmp";	.scl	2;	.type	32;	.endef
