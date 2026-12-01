	.file	"part_a_branchy.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z11sum_branchyPKiyi"
	.def	"_Z11sum_branchyPKiyi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z11sum_branchyPKiyi"
"_Z11sum_branchyPKiyi":
.LFB17:
	.seh_endprologue
	test	rdx, rdx
	je	.L5
	lea	r9, [rcx+rdx*4]
	xor	edx, edx
	.p2align 5
	.p2align 4
	.p2align 3
.L4:
	movsxd	rax, DWORD PTR [rcx]
	cmp	eax, r8d
	jge	.L3
	add	rdx, rax
.L3:
	add	rcx, 4
	cmp	rcx, r9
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
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
