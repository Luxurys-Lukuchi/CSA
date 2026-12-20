	.file	"bandwidth.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z10bench_readPKyy"
	.def	"_Z10bench_readPKyy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z10bench_readPKyy"
"_Z10bench_readPKyy":
.LFB13450:
	sub	rsp, 136
	.seh_stackalloc	136
	.seh_endprologue
	vpxor	xmm0, xmm0, xmm0
	vmovdqa	ymm1, ymm0
	vmovdqu	YMMWORD PTR [rsp], ymm0
	vmovdqu	YMMWORD PTR 32[rsp], ymm0
	vmovdqu	YMMWORD PTR 64[rsp], ymm0
	vmovdqu	YMMWORD PTR 96[rsp], ymm0
	test	rdx, rdx
	je	.L4
	dec	rdx
	xor	eax, eax
	vmovdqa	ymm2, ymm0
	vmovdqa	ymm3, ymm0
	shr	rdx, 4
	inc	rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L3:
	inc	rax
	vpaddq	ymm0, ymm0, YMMWORD PTR [rcx]
	vpaddq	ymm3, ymm3, YMMWORD PTR 32[rcx]
	sub	rcx, -128
	vpaddq	ymm2, ymm2, YMMWORD PTR -64[rcx]
	vpaddq	ymm1, ymm1, YMMWORD PTR -32[rcx]
	cmp	rax, rdx
	jb	.L3
	vmovdqu	YMMWORD PTR [rsp], ymm0
	vmovdqu	YMMWORD PTR 32[rsp], ymm3
	vmovdqu	YMMWORD PTR 64[rsp], ymm2
	vmovdqu	YMMWORD PTR 96[rsp], ymm1
.L4:
	vmovdqu	ymm0, YMMWORD PTR 32[rsp]
	vpaddq	ymm0, ymm0, YMMWORD PTR [rsp]
	vpaddq	ymm0, ymm0, YMMWORD PTR 64[rsp]
	vpaddq	ymm0, ymm0, YMMWORD PTR 96[rsp]
	vextracti128	xmm1, ymm0, 0x1
	vpaddq	xmm0, xmm1, xmm0
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 136
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z11bench_writePyyy"
	.def	"_Z11bench_writePyyy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z11bench_writePyyy"
"_Z11bench_writePyyy":
.LFB13451:
	.seh_endprologue
	mov	r10, rcx
	test	rdx, rdx
	je	.L18
	lea	rax, -1[rdx]
	cmp	rax, 2
	jbe	.L12
	vmovdqa	ymm0, YMMWORD PTR .LC0[rip]
	vpbroadcastq	ymm2, QWORD PTR .LC2[rip]
	mov	r9, rdx
	mov	rax, rcx
	shr	r9, 2
	vmovq	xmm4, r8
	mov	rcx, r9
	vpbroadcastq	ymm3, xmm4
	sal	rcx, 5
	add	rcx, r10
	.p2align 5
	.p2align 4
	.p2align 3
.L11:
	vpaddq	ymm1, ymm3, ymm0
	add	rax, 32
	vpaddq	ymm0, ymm0, ymm2
	vmovdqu	YMMWORD PTR -32[rax], ymm1
	cmp	rax, rcx
	jne	.L11
	lea	rax, 0[0+r9*4]
	cmp	rdx, rax
	je	.L19
	vzeroupper
.L10:
	lea	rcx, [r8+rax]
	mov	QWORD PTR [r10+rax*8], rcx
	lea	rcx, 1[rax]
	cmp	rcx, rdx
	jnb	.L18
	add	rcx, r8
	mov	QWORD PTR 8[r10+rax*8], rcx
	lea	rcx, 2[rax]
	cmp	rcx, rdx
	jnb	.L18
	add	r8, rcx
	mov	QWORD PTR 16[r10+rax*8], r8
.L18:
	ret
	.p2align 4
	.p2align 3
.L19:
	vzeroupper
	ret
.L12:
	xor	eax, eax
	jmp	.L10
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC6:
	.ascii "basic_string: construction from null is not valid\0"
.LC7:
	.ascii "stoull\0"
.LC8:
	.ascii "alloc failed for %zu KB\12\0"
.LC11:
	.ascii "%zu,%zu,%.2f,%.2f,%zu\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB13452:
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
	sub	rsp, 192
	.seh_stackalloc	192
	vmovaps	XMMWORD PTR 96[rsp], xmm6
	.seh_savexmm	xmm6, 96
	vmovaps	XMMWORD PTR 112[rsp], xmm7
	.seh_savexmm	xmm7, 112
	vmovaps	XMMWORD PTR 128[rsp], xmm8
	.seh_savexmm	xmm8, 128
	vmovaps	XMMWORD PTR 144[rsp], xmm9
	.seh_savexmm	xmm9, 144
	vmovaps	XMMWORD PTR 160[rsp], xmm10
	.seh_savexmm	xmm10, 160
	vmovaps	XMMWORD PTR 176[rsp], xmm11
	.seh_savexmm	xmm11, 176
	.seh_endprologue
	vxorps	xmm6, xmm6, xmm6
	mov	ebx, ecx
	mov	rsi, rdx
	call	"__main"
.LEHB0:
	call	[QWORD PTR __imp_GetCurrentThread[rip]]
	mov	rcx, rax
	mov	edx, 1
	call	[QWORD PTR __imp_SetThreadAffinityMask[rip]]
.LEHE0:
	cmp	ebx, 1
	jle	.L21
	mov	rsi, QWORD PTR 8[rsi]
	lea	rdi, 80[rsp]
	mov	QWORD PTR 64[rsp], rdi
	test	rsi, rsi
	je	.L68
	mov	rcx, rsi
	call	"strlen"
	mov	rbx, rax
	cmp	rax, 15
	ja	.L69
	cmp	rax, 1
	je	.L70
	test	rax, rax
	jne	.L71
.L26:
	mov	rax, QWORD PTR 64[rsp]
	mov	BYTE PTR [rax+rbx], 0
	mov	QWORD PTR 72[rsp], rbx
	mov	rsi, QWORD PTR 64[rsp]
	mov	rbx, QWORD PTR __imp__errno[rip]
.LEHB1:
	call	rbx
	mov	ebp, DWORD PTR [rax]
	call	rbx
.LEHE1:
	xor	ecx, ecx
	lea	rdx, 56[rsp]
	mov	r8d, 10
	mov	DWORD PTR [rax], ecx
	mov	rcx, rsi
	call	"strtoull"
	cmp	rsi, QWORD PTR 56[rsp]
	mov	r13, rax
	je	.L72
.LEHB2:
	call	rbx
.LEHE2:
	cmp	DWORD PTR [rax], 34
	je	.L73
	call	rbx
	cmp	DWORD PTR [rax], 0
	je	.L74
.L29:
	mov	rcx, QWORD PTR 64[rsp]
	cmp	rcx, rdi
	je	.L30
	mov	rax, QWORD PTR 80[rsp]
	lea	rdx, 1[rax]
	call	"_ZdlPvy"
.L30:
	mov	r12, r13
	mov	edx, 64
	sal	r12, 10
	mov	rcx, r12
.LEHB3:
	call	[QWORD PTR __imp__aligned_malloc[rip]]
	mov	rbx, rax
	test	rax, rax
	je	.L50
	mov	rdi, r12
	xor	edx, edx
	mov	rcx, rax
	mov	r8d, 12345
	shr	rdi, 3
	mov	QWORD PTR 64[rsp], rdx
	mov	rdx, rdi
	call	"_Z11bench_writePyyy"
	mov	rcx, rbx
	call	"_Z10bench_readPKyy"
	xor	QWORD PTR 64[rsp], rax
	cmp	r13, 512
	ja	.L52
	vmovsd	xmm0, QWORD PTR .LC3[rip]
.L37:
	test	r12, r12
	js	.L38
.L66:
	vcvtsi2sd	xmm8, xmm6, r12
.L39:
	vdivsd	xmm0, xmm0, xmm8
	vmovsd	xmm1, QWORD PTR .LC9[rip]
	vcomisd	xmm0, xmm1
	jnb	.L40
	vcvttsd2si	rbp, xmm0
.L41:
	vmovsd	xmm10, QWORD PTR .LC5[rip]
	vmovsd	xmm7, QWORD PTR .LC10[rip]
	mov	eax, 500000
	mov	r14d, 5
	cmp	rbp, rax
	cmova	rbp, rax
	mov	eax, 3
	cmp	rbp, rax
	cmovb	rbp, rax
.L45:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	esi, esi
	xor	r8d, r8d
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm9, xmm0, xmm7
	.p2align 4
	.p2align 3
.L42:
	mov	rdx, rdi
	mov	rcx, rbx
	call	"_Z10bench_readPKyy"
	add	rsi, rax
	inc	r8
	cmp	rbp, r8
	jne	.L42
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 64[rsp], rsi
	dec	r14d
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm0, xmm0, xmm7
	vsubsd	xmm0, xmm0, xmm9
	vminsd	xmm9, xmm0, xmm10
	vmovapd	xmm10, xmm9
	jne	.L45
	vmovsd	xmm10, QWORD PTR .LC5[rip]
	mov	rsi, rbp
	xor	r14d, r14d
.L49:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	r11, r14
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm11, xmm0, xmm7
	.p2align 4
	.p2align 3
.L46:
	mov	r8, r11
	mov	rdx, rdi
	mov	rcx, rbx
	call	"_Z11bench_writePyyy"
	inc	r11
	cmp	rsi, r11
	jne	.L46
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	add	r14, 1000000
	add	rsi, 1000000
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm0, xmm0, xmm7
	mov	rax, QWORD PTR 64[rsp]
	xor	rax, QWORD PTR [rbx]
	mov	QWORD PTR 64[rsp], rax
	vsubsd	xmm0, xmm0, xmm11
	vminsd	xmm1, xmm0, xmm10
	vmovapd	xmm10, xmm1
	cmp	r14, 5000000
	jne	.L49
	vcvtsi2sd	xmm6, xmm6, rbp
	vmulsd	xmm0, xmm6, xmm8
	mov	r8, r12
	mov	rdx, r13
	lea	rcx, .LC11[rip]
	mov	QWORD PTR 40[rsp], rbp
	vdivsd	xmm0, xmm0, xmm7
	vdivsd	xmm2, xmm0, xmm9
	vdivsd	xmm0, xmm0, xmm1
	vmovq	r9, xmm2
	vmovapd	xmm3, xmm2
	vmovsd	QWORD PTR 32[rsp], xmm0
	call	__mingw_printf
	mov	rcx, rbx
	call	[QWORD PTR __imp__aligned_free[rip]]
	xor	eax, eax
.L20:
	vmovaps	xmm6, XMMWORD PTR 96[rsp]
	vmovaps	xmm7, XMMWORD PTR 112[rsp]
	vmovaps	xmm8, XMMWORD PTR 128[rsp]
	vmovaps	xmm9, XMMWORD PTR 144[rsp]
	vmovaps	xmm10, XMMWORD PTR 160[rsp]
	vmovaps	xmm11, XMMWORD PTR 176[rsp]
	add	rsp, 192
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	ret
.L21:
	mov	edx, 64
	mov	ecx, 268435456
	call	[QWORD PTR __imp__aligned_malloc[rip]]
	mov	rbx, rax
	test	rax, rax
	je	.L75
	xor	eax, eax
	mov	edx, 33554432
	mov	rcx, rbx
	mov	r8d, 12345
	mov	QWORD PTR 64[rsp], rax
	call	"_Z11bench_writePyyy"
	mov	rcx, rbx
	mov	r13d, 262144
	call	"_Z10bench_readPKyy"
	mov	edi, 33554432
	mov	r12d, 268435456
	vmovsd	xmm0, QWORD PTR .LC4[rip]
	xor	QWORD PTR 64[rsp], rax
	jmp	.L66
.L40:
	vsubsd	xmm0, xmm0, xmm1
	vcvttsd2si	rbp, xmm0
	btc	rbp, 63
	jmp	.L41
.L38:
	mov	rax, r12
	shr	rax
	vcvtsi2sd	xmm8, xmm6, rax
	vaddsd	xmm8, xmm8, xmm8
	jmp	.L39
.L69:
	lea	rcx, 1[rax]
	call	"_Znwy"
.LEHE3:
	mov	QWORD PTR 80[rsp], rbx
	mov	rcx, rax
	mov	QWORD PTR 64[rsp], rax
.L24:
	mov	r8, rbx
	mov	rdx, rsi
	call	"memcpy"
	jmp	.L26
.L70:
	movzx	eax, BYTE PTR [rsi]
	mov	BYTE PTR 80[rsp], al
	jmp	.L26
.L74:
	call	rbx
	mov	DWORD PTR [rax], ebp
	jmp	.L29
.L75:
	mov	r13d, 262144
.L50:
	mov	ecx, 2
.LEHB4:
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
	mov	r8, r13
	lea	rdx, .LC8[rip]
	mov	rcx, rax
	call	__mingw_fprintf
	mov	eax, 1
	jmp	.L20
.L52:
	vmovsd	xmm0, QWORD PTR .LC4[rip]
	jmp	.L37
.L71:
	mov	rcx, rdi
	jmp	.L24
.L54:
	mov	rsi, rax
	vzeroupper
.L34:
	lea	rcx, 64[rsp]
	call	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv"
	mov	rcx, rsi
	call	"_Unwind_Resume"
.LEHE4:
.L72:
	lea	rcx, .LC7[rip]
.LEHB5:
	call	"_ZSt24__throw_invalid_argumentPKc"
.LEHE5:
.L55:
	vzeroupper
	mov	rsi, rax
	call	rbx
	cmp	DWORD PTR [rax], 0
	jne	.L34
	call	rbx
	mov	DWORD PTR [rax], ebp
	jmp	.L34
.L73:
	lea	rcx, .LC7[rip]
.LEHB6:
	call	"_ZSt20__throw_out_of_rangePKc"
.LEHE6:
.L68:
	lea	rcx, .LC6[rip]
.LEHB7:
	call	"_ZSt19__throw_logic_errorPKc"
	nop
.LEHE7:
	.seh_handler	"__gxx_personality_seh0", @unwind, @except
	.seh_handlerdata
.LLSDA13452:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13452-.LLSDACSB13452
.LLSDACSB13452:
	.uleb128 .LEHB0-.LFB13452
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB13452
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L54-.LFB13452
	.uleb128 0
	.uleb128 .LEHB2-.LFB13452
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L55-.LFB13452
	.uleb128 0
	.uleb128 .LEHB3-.LFB13452
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB13452
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB5-.LFB13452
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L55-.LFB13452
	.uleb128 0
	.uleb128 .LEHB6-.LFB13452
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L55-.LFB13452
	.uleb128 0
	.uleb128 .LEHB7-.LFB13452
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
.LLSDACSE13452:
	.section	.text.startup,"x"
	.seh_endproc
	.section .rdata,"dr"
	.align 32
.LC0:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.align 8
.LC2:
	.quad	4
	.align 8
.LC3:
	.long	0
	.long	1106103653
	.align 8
.LC4:
	.long	0
	.long	1105055077
	.align 8
.LC5:
	.long	966823146
	.long	1177108057
	.align 8
.LC9:
	.long	0
	.long	1138753536
	.align 8
.LC10:
	.long	0
	.long	1104006501
	.def	"__gxx_personality_seh0";	.scl	2;	.type	32;	.endef
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"strlen";	.scl	2;	.type	32;	.endef
	.def	"strtoull";	.scl	2;	.type	32;	.endef
	.def	"_ZdlPvy";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
	.def	"_Znwy";	.scl	2;	.type	32;	.endef
	.def	"memcpy";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv";	.scl	2;	.type	32;	.endef
	.def	"_Unwind_Resume";	.scl	2;	.type	32;	.endef
	.def	"_ZSt24__throw_invalid_argumentPKc";	.scl	2;	.type	32;	.endef
	.def	"_ZSt20__throw_out_of_rangePKc";	.scl	2;	.type	32;	.endef
	.def	"_ZSt19__throw_logic_errorPKc";	.scl	2;	.type	32;	.endef
