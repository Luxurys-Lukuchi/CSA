	.file	"part_b_branchless.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z15absdiff_ternaryii"
	.def	"_Z15absdiff_ternaryii";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z15absdiff_ternaryii"
"_Z15absdiff_ternaryii":
.LFB5:
	.seh_endprologue
	mov	r8d, edx
	mov	eax, ecx
	sub	r8d, ecx
	sub	eax, edx
	cmp	ecx, edx
	cmovl	eax, r8d
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z12absdiff_maskii"
	.def	"_Z12absdiff_maskii";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z12absdiff_maskii"
"_Z12absdiff_maskii":
.LFB6:
	.seh_endprologue
	sub	ecx, edx
	mov	edx, ecx
	sar	edx, 31
	xor	ecx, edx
	mov	eax, ecx
	sub	eax, edx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z12relu_ternaryi"
	.def	"_Z12relu_ternaryi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z12relu_ternaryi"
"_Z12relu_ternaryi":
.LFB7:
	.seh_endprologue
	xor	eax, eax
	test	ecx, ecx
	cmovns	eax, ecx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z9relu_maski"
	.def	"_Z9relu_maski";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z9relu_maski"
"_Z9relu_maski":
.LFB8:
	.seh_endprologue
	xor	eax, eax
	test	ecx, ecx
	cmovns	eax, ecx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z11max_ternaryii"
	.def	"_Z11max_ternaryii";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z11max_ternaryii"
"_Z11max_ternaryii":
.LFB9:
	.seh_endprologue
	cmp	ecx, edx
	mov	eax, edx
	cmovge	eax, ecx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z8max_maskii"
	.def	"_Z8max_maskii";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z8max_maskii"
"_Z8max_maskii":
.LFB10:
	.seh_endprologue
	mov	eax, ecx
	sub	eax, edx
	cdq
	and	edx, eax
	mov	eax, ecx
	sub	eax, edx
	ret
	.seh_endproc
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
