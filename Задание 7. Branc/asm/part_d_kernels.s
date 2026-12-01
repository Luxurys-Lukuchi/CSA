	.file	"part_d_kernels.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z10lb_branchyPKiyi"
	.def	"_Z10lb_branchyPKiyi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z10lb_branchyPKiyi"
"_Z10lb_branchyPKiyi":
.LFB17:
	.seh_endprologue
	xor	r9d, r9d
	mov	r10, rdx
	jmp	.L3
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L4:
	mov	rax, r10
	sub	rax, r9
	shr	rax
	add	rax, r9
	cmp	DWORD PTR [rcx+rax*4], r8d
	jl	.L9
	mov	r10, rax
.L3:
	cmp	r9, r10
	jb	.L4
	cmp	r9, rdx
	jnb	.L7
	mov	eax, DWORD PTR [rcx+r9*4]
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	lea	r9, 1[rax]
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L7:
	mov	eax, 2147483647
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z13lb_branchlessPKiyi"
	.def	"_Z13lb_branchlessPKiyi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z13lb_branchlessPKiyi"
"_Z13lb_branchlessPKiyi":
.LFB18:
	push	rbx
	.seh_pushreg	rbx
	.seh_endprologue
	mov	rbx, rcx
	cmp	rdx, 1
	jbe	.L14
	mov	rax, rdx
	mov	r9, rcx
	xor	r11d, r11d
	.p2align 5
	.p2align 4
	.p2align 3
.L12:
	mov	rcx, rax
	mov	r10, r11
	shr	rcx
	cmp	DWORD PTR -4[r9+rcx*4], r8d
	cmovl	r10, rcx
	sub	rax, rcx
	lea	r9, [r9+r10*4]
	cmp	rax, 1
	ja	.L12
	mov	rcx, r9
	sub	rcx, rbx
	sar	rcx, 2
.L11:
	xor	eax, eax
	cmp	DWORD PTR [r9], r8d
	setl	al
	add	rax, rcx
	mov	ecx, 2147483647
	cmp	rax, rdx
	jnb	.L10
	mov	ecx, DWORD PTR [rbx+rax*4]
.L10:
	mov	eax, ecx
	pop	rbx
	ret
	.p2align 4,,10
	.p2align 3
.L14:
	mov	r9, rcx
	xor	ecx, ecx
	jmp	.L11
	.seh_endproc
	.p2align 4
	.globl	"_Z22lb_branchless_prefetchPKiyi"
	.def	"_Z22lb_branchless_prefetchPKiyi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z22lb_branchless_prefetchPKiyi"
"_Z22lb_branchless_prefetchPKiyi":
.LFB19:
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	.seh_endprologue
	mov	rbx, rcx
	mov	rsi, rdx
	mov	rcx, rdx
	mov	rdx, rbx
	cmp	rsi, 2
	jbe	.L18
	xor	r11d, r11d
	.p2align 6
	.p2align 4
	.p2align 3
.L19:
	mov	rax, rcx
	shr	rax
	sub	rcx, rax
	lea	r10, -1[rax]
	mov	r9, rcx
	shr	r9
	prefetchnta	-4[rdx+r9*4]
	add	r9, r10
	cmp	DWORD PTR [rdx+r10*4], r8d
	cmovge	rax, r11
	prefetchnta	[rdx+r9*4]
	lea	rdx, [rdx+rax*4]
	cmp	rcx, 2
	ja	.L19
.L18:
	cmp	rcx, 2
	jne	.L20
	xor	eax, eax
	cmp	r8d, DWORD PTR [rdx]
	setg	al
	lea	rdx, [rdx+rax*4]
.L20:
	mov	rax, rdx
	sub	rax, rbx
	sar	rax, 2
	cmp	DWORD PTR [rdx], r8d
	setl	dl
	movzx	edx, dl
	add	rax, rdx
	mov	edx, 2147483647
	cmp	rax, rsi
	jnb	.L17
	mov	edx, DWORD PTR [rbx+rax*4]
.L17:
	mov	eax, edx
	pop	rbx
	pop	rsi
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z12lb_eytzingerPKiyi"
	.def	"_Z12lb_eytzingerPKiyi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z12lb_eytzingerPKiyi"
"_Z12lb_eytzingerPKiyi":
.LFB20:
	.seh_endprologue
	mov	eax, 1
	mov	r9, rcx
	test	rdx, rdx
	je	.L28
	.p2align 5
	.p2align 4
	.p2align 3
.L26:
	mov	rcx, rax
	sal	rcx, 6
	prefetchnta	[r9+rcx]
	xor	ecx, ecx
	cmp	DWORD PTR [r9+rax*4], r8d
	setl	cl
	lea	rax, [rcx+rax*2]
	cmp	rdx, rax
	jnb	.L26
	mov	rcx, rax
	mov	rdx, -1
	not	rcx
	bsf	rcx, rcx
	cmove	rcx, rdx
	add	rcx, 1
	shr	rax, cl
	test	rax, rax
	je	.L28
	mov	eax, DWORD PTR [r9+rax*4]
	ret
	.p2align 4,,10
	.p2align 3
.L28:
	mov	eax, 2147483647
	ret
	.seh_endproc
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
