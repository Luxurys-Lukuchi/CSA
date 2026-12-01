	.file	"part_b_shortcircuit.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z12cond_branchyiPi"
	.def	"_Z12cond_branchyiPi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z12cond_branchyiPi"
"_Z12cond_branchyiPi":
.LFB17:
	.seh_endprologue
	test	rdx, rdx
	je	.L1
	test	ecx, ecx
	jle	.L1
	add	DWORD PTR [rdx], ecx
.L1:
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z9cond_gotoiPi"
	.def	"_Z9cond_gotoiPi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z9cond_gotoiPi"
"_Z9cond_gotoiPi":
.LFB18:
	.seh_endprologue
	test	ecx, ecx
	jle	.L10
	test	rdx, rdx
	je	.L10
	add	DWORD PTR [rdx], ecx
.L11:
.L10:
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z15cond_branchlessiPi"
	.def	"_Z15cond_branchlessiPi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z15cond_branchlessiPi"
"_Z15cond_branchlessiPi":
.LFB19:
	.seh_endprologue
	test	rdx, rdx
	je	.L12
	xor	eax, eax
	test	ecx, ecx
	cmovs	ecx, eax
	add	DWORD PTR [rdx], ecx
.L12:
	ret
	.seh_endproc
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
