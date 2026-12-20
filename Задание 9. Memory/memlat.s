	.file	"memlat.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z5chasePKyyy"
	.def	"_Z5chasePKyyy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z5chasePKyyy"
"_Z5chasePKyyy":
.LFB13642:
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
	.def	"_ZL12measure_modePKyydiRy";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZL12measure_modePKyydiRy"
"_ZL12measure_modePKyydiRy":
.LFB13643:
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
	sub	rsp, 96
	.seh_stackalloc	96
	movaps	XMMWORD PTR 48[rsp], xmm6
	.seh_savexmm	xmm6, 48
	movaps	XMMWORD PTR 64[rsp], xmm7
	.seh_savexmm	xmm7, 64
	movaps	XMMWORD PTR 80[rsp], xmm8
	.seh_savexmm	xmm8, 80
	.seh_endprologue
	pxor	xmm6, xmm6
	mov	r8, rdx
	xor	edx, edx
	mov	r12d, r9d
	mov	rbp, rcx
	mov	QWORD PTR 40[rsp], 0
	movapd	xmm7, xmm2
	call	"_Z5chasePKyyy"
	xor	QWORD PTR 40[rsp], rax
	cmp	r8, 65536
	sbb	rsi, rsi
	mov	rbx, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	and	esi, 150000
	mov	rdx, rbx
	mov	rcx, rbp
	add	rsi, 50000
	cvtsi2sd	xmm6, rax
	movsd	xmm8, QWORD PTR .LC1[rip]
	mov	r8, rsi
	call	"_Z5chasePKyyy"
	divsd	xmm6, xmm8
	mov	rbx, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm0, xmm0
	movapd	xmm2, xmm7
	movsd	xmm3, QWORD PTR .LC2[rip]
	cvtsi2sd	xmm0, rax
	xor	QWORD PTR 40[rsp], rbx
	divsd	xmm0, xmm8
	subsd	xmm0, xmm6
	maxsd	xmm3, xmm0
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rsi
	divsd	xmm2, xmm3
	mulsd	xmm2, xmm0
	movsd	xmm0, QWORD PTR .LC3[rip]
	comisd	xmm2, xmm0
	jnb	.L13
	cvttsd2si	rdi, xmm2
.L14:
	mov	eax, 150000000
	movsd	xmm7, QWORD PTR .LC0[rip]
	cmp	rdi, rax
	cmova	rdi, rax
	mov	eax, 200000
	cmp	rdi, rax
	cmovb	rdi, rax
	mov	rax, QWORD PTR 176[rsp]
	xor	esi, esi
	mov	QWORD PTR [rax], rdi
	.p2align 4
	.p2align 3
.L17:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm6, xmm6
	mov	rdx, rbx
	mov	r8, rdi
	mov	rcx, rbp
	cvtsi2sd	xmm6, rax
	add	esi, 1
	call	"_Z5chasePKyyy"
	divsd	xmm6, xmm8
	mov	rbx, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm1, xmm1
	xor	QWORD PTR 40[rsp], rbx
	cvtsi2sd	xmm1, rax
	divsd	xmm1, xmm8
	subsd	xmm1, xmm6
	movapd	xmm0, xmm1
	minsd	xmm0, xmm7
	movapd	xmm7, xmm0
	cmp	r12d, esi
	jne	.L17
	mulsd	xmm0, xmm8
	pxor	xmm1, xmm1
	movaps	xmm6, XMMWORD PTR 48[rsp]
	movaps	xmm7, XMMWORD PTR 64[rsp]
	cvtsi2sd	xmm1, rdi
	movaps	xmm8, XMMWORD PTR 80[rsp]
	divsd	xmm0, xmm1
	add	rsp, 96
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	ret
.L13:
	subsd	xmm2, xmm0
	cvttsd2si	rdi, xmm2
	btc	rdi, 63
	jmp	.L14
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC4:
	.ascii "basic_string: construction from null is not valid\0"
.LC5:
	.ascii "stoull\0"
.LC6:
	.ascii "alloc failed for %zu KB\12\0"
	.align 8
.LC9:
	.ascii "%zu,%zu,%.3f,%.2f,%.3f,%.2f,%zu\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB13644:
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
	add	rsp, -128
	.seh_stackalloc	128
	.seh_endprologue
	mov	ebx, ecx
	mov	rsi, rdx
	call	"__main"
.LEHB0:
	call	[QWORD PTR __imp_GetCurrentThread[rip]]
	mov	edx, 1
	mov	rcx, rax
	call	[QWORD PTR __imp_SetThreadAffinityMask[rip]]
.LEHE0:
	cmp	ebx, 1
	jle	.L45
	mov	rsi, QWORD PTR 8[rsi]
	lea	rbp, 112[rsp]
	mov	QWORD PTR 96[rsp], rbp
	test	rsi, rsi
	je	.L64
	mov	rcx, rsi
	call	"strlen"
	mov	rbx, rax
	cmp	rax, 15
	ja	.L65
	cmp	rax, 1
	je	.L66
	test	rax, rax
	jne	.L67
.L28:
	mov	rax, QWORD PTR 96[rsp]
	mov	BYTE PTR [rax+rbx], 0
	mov	rsi, QWORD PTR 96[rsp]
	mov	QWORD PTR 104[rsp], rbx
	mov	rbx, QWORD PTR __imp__errno[rip]
.LEHB1:
	call	rbx
	mov	r12d, DWORD PTR [rax]
	call	rbx
.LEHE1:
	xor	edx, edx
	mov	r8d, 10
	mov	rcx, rsi
	mov	DWORD PTR [rax], edx
	lea	rdx, 88[rsp]
	call	"strtoull"
	mov	rdi, rax
	cmp	rsi, QWORD PTR 88[rsp]
	je	.L68
.LEHB2:
	call	rbx
.LEHE2:
	cmp	DWORD PTR [rax], 34
	je	.L69
	call	rbx
	cmp	DWORD PTR [rax], 0
	je	.L70
.L31:
	mov	rcx, QWORD PTR 96[rsp]
	cmp	rcx, rbp
	je	.L23
	mov	rax, QWORD PTR 112[rsp]
	lea	rdx, 1[rax]
	call	"_ZdlPvy"
.L23:
	mov	rsi, rdi
	mov	edx, 4096
	sal	rsi, 10
	mov	rcx, rsi
.LEHB3:
	call	[QWORD PTR __imp__aligned_malloc[rip]]
	mov	rbp, rax
	test	rax, rax
	je	.L71
	movabs	rcx, 88172645463325252
	mov	r12, rsi
	xor	rcx, rsi
	shr	r12, 3
	mov	QWORD PTR "_ZL9rng_state"[rip], rcx
	je	.L39
	xor	eax, eax
.L40:
	mov	QWORD PTR 0[rbp+rax*8], rax
	lea	rdx, 1[rax]
	add	rax, 2
	mov	QWORD PTR 0[rbp+rdx*8], rdx
	cmp	r12, rax
	jne	.L40
.L39:
	lea	r9, -1[r12]
	mov	rbx, r9
	.p2align 4
	.p2align 3
.L41:
	mov	rdx, rcx
	mov	r8, QWORD PTR 0[rbp+rbx*8]
	sal	rdx, 13
	xor	rdx, rcx
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	xor	edx, edx
	mov	rcx, rax
	sal	rcx, 17
	xor	rcx, rax
	mov	rax, rcx
	div	rbx
	lea	rax, 0[rbp+rdx*8]
	mov	rdx, QWORD PTR [rax]
	mov	QWORD PTR 0[rbp+rbx*8], rdx
	mov	QWORD PTR [rax], r8
	sub	rbx, 1
	jne	.L41
	mov	r10, rdi
	mov	QWORD PTR "_ZL9rng_state"[rip], rcx
	lea	rcx, 0[rbp+r9*8]
	movsd	xmm2, QWORD PTR .LC7[rip]
	sal	r10, 10
	mov	r9d, 5
	sub	rcx, r10
	mov	QWORD PTR 16[rcx], rdx
	mov	rdx, r12
	mov	rcx, rbp
	mov	QWORD PTR [rax], r8
	lea	rax, 88[rsp]
	mov	QWORD PTR 32[rsp], rax
	call	"_ZL12measure_modePKyydiRy"
	movapd	xmm3, xmm0
	test	r12, r12
	je	.L42
	mov	rax, rbp
	jmp	.L44
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L72:
	mov	QWORD PTR [rax], rbx
	add	rax, 8
.L44:
	add	rbx, 1
	cmp	rbx, r12
	jne	.L72
	mov	QWORD PTR [rax], 0
.L42:
	lea	rax, 96[rsp]
	mov	r9d, 3
	mov	rdx, r12
	mov	rcx, rbp
	mov	QWORD PTR 32[rsp], rax
	movsd	xmm2, QWORD PTR .LC8[rip]
	movsd	QWORD PTR 72[rsp], xmm3
	call	"_ZL12measure_modePKyydiRy"
	mov	rax, QWORD PTR 88[rsp]
	mov	r8, rsi
	mov	rdx, rdi
	movapd	xmm1, xmm0
	movsd	xmm3, QWORD PTR 72[rsp]
	movsd	xmm0, QWORD PTR .LC10[rip]
	lea	rcx, .LC9[rip]
	movapd	xmm2, xmm1
	mov	QWORD PTR 56[rsp], rax
	mulsd	xmm2, xmm0
	movsd	QWORD PTR 40[rsp], xmm1
	movq	r9, xmm3
	mulsd	xmm0, xmm3
	movsd	QWORD PTR 48[rsp], xmm2
	movsd	QWORD PTR 32[rsp], xmm0
	call	__mingw_printf
	mov	rcx, rbp
	call	[QWORD PTR __imp__aligned_free[rip]]
	xor	eax, eax
.L22:
	sub	rsp, -128
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	ret
.L45:
	mov	edi, 1024
	jmp	.L23
.L65:
	lea	rcx, 1[rax]
	call	"_Znwy"
.LEHE3:
	mov	QWORD PTR 112[rsp], rbx
	mov	QWORD PTR 96[rsp], rax
	mov	rcx, rax
.L26:
	mov	r8, rbx
	mov	rdx, rsi
	call	"memcpy"
	jmp	.L28
.L66:
	movzx	eax, BYTE PTR [rsi]
	mov	BYTE PTR 112[rsp], al
	jmp	.L28
.L70:
	call	rbx
	mov	DWORD PTR [rax], r12d
	jmp	.L31
.L71:
	mov	ecx, 2
.LEHB4:
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
	mov	r8, rdi
	lea	rdx, .LC6[rip]
	mov	rcx, rax
	call	__mingw_fprintf
	mov	eax, 1
	jmp	.L22
.L67:
	mov	rcx, rbp
	jmp	.L26
.L64:
	lea	rcx, .LC4[rip]
	call	"_ZSt19__throw_logic_errorPKc"
.LEHE4:
.L69:
	lea	rcx, .LC5[rip]
.LEHB5:
	call	"_ZSt20__throw_out_of_rangePKc"
.L68:
	lea	rcx, .LC5[rip]
	call	"_ZSt24__throw_invalid_argumentPKc"
.LEHE5:
.L47:
	mov	rsi, rax
	call	rbx
	cmp	DWORD PTR [rax], 0
	jne	.L36
	call	rbx
	mov	DWORD PTR [rax], r12d
.L36:
	lea	rcx, 96[rsp]
	call	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv"
	mov	rcx, rsi
.LEHB6:
	call	"_Unwind_Resume"
.LEHE6:
.L46:
	mov	rsi, rax
	jmp	.L36
	.seh_handler	"__gxx_personality_seh0", @unwind, @except
	.seh_handlerdata
.LLSDA13644:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13644-.LLSDACSB13644
.LLSDACSB13644:
	.uleb128 .LEHB0-.LFB13644
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB13644
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L46-.LFB13644
	.uleb128 0
	.uleb128 .LEHB2-.LFB13644
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L47-.LFB13644
	.uleb128 0
	.uleb128 .LEHB3-.LFB13644
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB13644
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB5-.LFB13644
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L47-.LFB13644
	.uleb128 0
	.uleb128 .LEHB6-.LFB13644
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
.LLSDACSE13644:
	.section	.text.startup,"x"
	.seh_endproc
	.data
	.align 8
"_ZL9rng_state":
	.quad	88172645463325252
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	966823146
	.long	1177108057
	.align 8
.LC1:
	.long	0
	.long	1104006501
	.align 8
.LC2:
	.long	-1598689907
	.long	1051772663
	.align 8
.LC3:
	.long	0
	.long	1138753536
	.align 8
.LC7:
	.long	0
	.long	1070596096
	.align 8
.LC8:
	.long	858993459
	.long	1069757235
	.align 8
.LC10:
	.long	2061584302
	.long	1074769428
	.def	"__gxx_personality_seh0";	.scl	2;	.type	32;	.endef
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
	.def	"strlen";	.scl	2;	.type	32;	.endef
	.def	"strtoull";	.scl	2;	.type	32;	.endef
	.def	"_ZdlPvy";	.scl	2;	.type	32;	.endef
	.def	"_Znwy";	.scl	2;	.type	32;	.endef
	.def	"memcpy";	.scl	2;	.type	32;	.endef
	.def	"_ZSt19__throw_logic_errorPKc";	.scl	2;	.type	32;	.endef
	.def	"_ZSt20__throw_out_of_rangePKc";	.scl	2;	.type	32;	.endef
	.def	"_ZSt24__throw_invalid_argumentPKc";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv";	.scl	2;	.type	32;	.endef
	.def	"_Unwind_Resume";	.scl	2;	.type	32;	.endef
