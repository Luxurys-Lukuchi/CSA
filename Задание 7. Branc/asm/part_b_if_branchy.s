	.file	"part_b_if.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z10absdiff_ifii"
	.def	"_Z10absdiff_ifii";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z10absdiff_ifii"
"_Z10absdiff_ifii":
.LFB5:
	.seh_endprologue
	cmp	ecx, edx
	jl	.L5
	mov	eax, ecx
	sub	eax, edx
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	mov	eax, edx
	sub	eax, ecx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z7relu_ifi"
	.def	"_Z7relu_ifi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z7relu_ifi"
"_Z7relu_ifi":
.LFB6:
	.seh_endprologue
	xor	eax, eax
	test	ecx, ecx
	cmovns	eax, ecx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z6max_ifii"
	.def	"_Z6max_ifii";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z6max_ifii"
"_Z6max_ifii":
.LFB7:
	.seh_endprologue
	cmp	ecx, edx
	mov	eax, edx
	cmovge	eax, ecx
	ret
	.seh_endproc
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
