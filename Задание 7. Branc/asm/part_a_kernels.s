	.file	"part_a_kernels.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z8sum_cmovPKiyi"
	.def	"_Z8sum_cmovPKiyi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z8sum_cmovPKiyi"
"_Z8sum_cmovPKiyi":
.LFB17:
	.seh_endprologue
	test	rdx, rdx
	je	.L5
	lea	r10, [rcx+rdx*4]
	xor	edx, edx
	.p2align 5
	.p2align 4
	.p2align 3
.L4:
	movsxd	rax, DWORD PTR [rcx]
	mov	r9, rax
	add	rax, rdx
	cmp	r9d, r8d
	cmovl	rdx, rax
	add	rcx, 4
	cmp	rcx, r10
	jne	.L4
	mov	rax, rdx
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	xor	edx, edx
	mov	rax, rdx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z9sum_arithPKiyi"
	.def	"_Z9sum_arithPKiyi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z9sum_arithPKiyi"
"_Z9sum_arithPKiyi":
.LFB18:
	.seh_endprologue
	test	rdx, rdx
	je	.L11
	lea	r10, [rcx+rdx*4]
	xor	r9d, r9d
	xor	edx, edx
	.p2align 5
	.p2align 4
	.p2align 3
.L10:
	movsxd	rax, DWORD PTR [rcx]
	cmp	eax, r8d
	cmovge	rax, r9
	add	rcx, 4
	add	rdx, rax
	cmp	r10, rcx
	jne	.L10
	mov	rax, rdx
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	xor	edx, edx
	mov	rax, rdx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z7sum_allPKiy"
	.def	"_Z7sum_allPKiy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z7sum_allPKiy"
"_Z7sum_allPKiy":
.LFB19:
	.seh_endprologue
	test	rdx, rdx
	je	.L16
	lea	r8, [rcx+rdx*4]
	xor	eax, eax
	.p2align 4
	.p2align 4
	.p2align 3
.L15:
	movsxd	rdx, DWORD PTR [rcx]
	add	rcx, 4
	add	rax, rdx
	cmp	rcx, r8
	jne	.L15
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	xor	eax, eax
	ret
	.seh_endproc
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
