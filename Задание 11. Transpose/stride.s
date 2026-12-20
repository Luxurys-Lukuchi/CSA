	.file	"stride.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.def	"_Z11scan_stridePKhyyy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z11scan_stridePKhyyy.constprop.0"
"_Z11scan_stridePKhyyy.constprop.0":
.LFB14603:
	.seh_endprologue
	cmp	r8, 1
	jne	.L9
	lea	rax, [rcx+rdx]
	vpxor	xmm3, xmm3, xmm3
	lea	rdx, 268435456[rcx]
	.p2align 4
	.p2align 3
.L5:
	vmovdqu	ymm1, YMMWORD PTR [rax]
	add	rax, 32
	vpmovzxbw	ymm2, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpmovzxwd	ymm5, xmm2
	vextracti128	xmm2, ymm2, 0x1
	vpmovzxbw	ymm1, xmm1
	vpmovzxdq	ymm0, xmm5
	vextracti128	xmm5, ymm5, 0x1
	vpmovzxwd	ymm2, xmm2
	vpmovzxwd	ymm4, xmm1
	vpmovzxdq	ymm5, xmm5
	vextracti128	xmm1, ymm1, 0x1
	vpaddq	ymm0, ymm0, ymm5
	vpmovzxdq	ymm5, xmm2
	vextracti128	xmm2, ymm2, 0x1
	vpmovzxwd	ymm1, xmm1
	vpmovzxdq	ymm2, xmm2
	vpaddq	ymm0, ymm0, ymm5
	vpaddq	ymm0, ymm0, ymm2
	vpmovzxdq	ymm2, xmm4
	vextracti128	xmm4, ymm4, 0x1
	vpaddq	ymm0, ymm0, ymm2
	vpmovzxdq	ymm4, xmm4
	vpmovzxdq	ymm2, xmm1
	vpaddq	ymm0, ymm0, ymm4
	vextracti128	xmm1, ymm1, 0x1
	vpaddq	ymm0, ymm0, ymm2
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm0, ymm0, ymm1
	vpaddq	ymm3, ymm3, ymm0
	cmp	rdx, rax
	jne	.L5
	vextracti128	xmm0, ymm3, 0x1
	vpaddq	xmm0, xmm0, xmm3
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	ret
	.p2align 4
	.p2align 3
.L9:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L3:
	movzx	r9d, BYTE PTR [rcx+rdx]
	add	rdx, r8
	add	rax, r9
	cmp	rdx, 268435455
	jbe	.L3
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z11scan_stridePKhyyy"
	.def	"_Z11scan_stridePKhyyy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z11scan_stridePKhyyy"
"_Z11scan_stridePKhyyy":
.LFB13450:
	push	rbx
	.seh_pushreg	rbx
	.seh_endprologue
	mov	r10, rcx
	mov	rcx, rdx
	cmp	r8, rdx
	jnb	.L17
	cmp	r9, 1
	jne	.L22
	mov	r9, rdx
	vpxor	xmm3, xmm3, xmm3
	sub	r9, r8
	lea	rax, -1[r9]
	cmp	rax, 30
	jbe	.L18
	mov	r11, r9
	lea	rax, [r10+r8]
	and	r11, -32
	lea	rdx, [rax+r11]
	.p2align 4
	.p2align 3
.L15:
	vmovdqu	ymm1, YMMWORD PTR [rax]
	add	rax, 32
	vpmovzxbw	ymm2, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpmovzxwd	ymm5, xmm2
	vextracti128	xmm2, ymm2, 0x1
	vpmovzxbw	ymm1, xmm1
	vpmovzxdq	ymm0, xmm5
	vextracti128	xmm5, ymm5, 0x1
	vpmovzxwd	ymm2, xmm2
	vpmovzxwd	ymm4, xmm1
	vpmovzxdq	ymm5, xmm5
	vextracti128	xmm1, ymm1, 0x1
	vpaddq	ymm0, ymm0, ymm5
	vpmovzxdq	ymm5, xmm2
	vextracti128	xmm2, ymm2, 0x1
	vpmovzxwd	ymm1, xmm1
	vpmovzxdq	ymm2, xmm2
	vpaddq	ymm0, ymm0, ymm5
	vpaddq	ymm0, ymm0, ymm2
	vpmovzxdq	ymm2, xmm4
	vextracti128	xmm4, ymm4, 0x1
	vpaddq	ymm0, ymm0, ymm2
	vpmovzxdq	ymm4, xmm4
	vpmovzxdq	ymm2, xmm1
	vpaddq	ymm0, ymm0, ymm4
	vextracti128	xmm1, ymm1, 0x1
	vpaddq	ymm0, ymm0, ymm2
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm0, ymm0, ymm1
	vpaddq	ymm3, ymm3, ymm0
	cmp	rax, rdx
	jne	.L15
	vextracti128	xmm0, ymm3, 0x1
	vpaddq	xmm0, xmm0, xmm3
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm1, xmm0, xmm1
	vmovq	rax, xmm1
	cmp	r9, r11
	je	.L21
	lea	rdx, [r8+r11]
	vmovdqa	xmm2, xmm0
	vzeroupper
.L14:
	sub	r9, r11
	lea	rbx, -1[r9]
	cmp	rbx, 14
	jbe	.L16
	add	r11, r10
	vmovdqu	xmm1, XMMWORD PTR [r11+r8]
	mov	r8, r9
	and	r8, -16
	and	r9d, 15
	vpmovzxbw	xmm0, xmm1
	vpsrldq	xmm1, xmm1, 8
	vpmovzxbw	xmm1, xmm1
	vpmovzxwd	xmm3, xmm0
	vpsrldq	xmm0, xmm0, 8
	vpmovzxwd	xmm0, xmm0
	vpmovzxwd	xmm5, xmm1
	vpmovzxdq	xmm4, xmm3
	vpsrldq	xmm3, xmm3, 8
	vpmovzxdq	xmm3, xmm3
	vpsrldq	xmm1, xmm1, 8
	vpaddq	xmm3, xmm4, xmm3
	vpmovzxwd	xmm1, xmm1
	vpaddq	xmm2, xmm3, xmm2
	vpmovzxdq	xmm3, xmm0
	vpsrldq	xmm0, xmm0, 8
	vpmovzxdq	xmm0, xmm0
	vpaddq	xmm2, xmm3, xmm2
	vpaddq	xmm0, xmm0, xmm2
	vpmovzxdq	xmm2, xmm5
	vpaddq	xmm2, xmm2, xmm0
	vpsrldq	xmm0, xmm5, 8
	vpmovzxdq	xmm0, xmm0
	vpaddq	xmm0, xmm0, xmm2
	vpmovzxdq	xmm2, xmm1
	vpaddq	xmm2, xmm2, xmm0
	vpsrldq	xmm0, xmm1, 8
	vpmovzxdq	xmm0, xmm0
	vpaddq	xmm0, xmm0, xmm2
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	je	.L10
	add	rdx, r8
.L16:
	movzx	r8d, BYTE PTR [r10+rdx]
	add	rax, r8
	lea	r8, 1[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 1[r10+rdx]
	add	rax, r8
	lea	r8, 2[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 2[r10+rdx]
	add	rax, r8
	lea	r8, 3[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 3[r10+rdx]
	add	rax, r8
	lea	r8, 4[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 4[r10+rdx]
	add	rax, r8
	lea	r8, 5[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 5[r10+rdx]
	add	rax, r8
	lea	r8, 6[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 6[r10+rdx]
	add	rax, r8
	lea	r8, 7[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 7[r10+rdx]
	add	rax, r8
	lea	r8, 8[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 8[r10+rdx]
	add	rax, r8
	lea	r8, 9[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 9[r10+rdx]
	add	rax, r8
	lea	r8, 10[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 10[r10+rdx]
	add	rax, r8
	lea	r8, 11[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 11[r10+rdx]
	add	rax, r8
	lea	r8, 12[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 12[r10+rdx]
	add	rax, r8
	lea	r8, 13[rdx]
	cmp	r8, rcx
	jnb	.L10
	movzx	r8d, BYTE PTR 13[r10+rdx]
	add	rdx, 14
	add	rax, r8
	cmp	rdx, rcx
	jnb	.L10
	movzx	edx, BYTE PTR [r10+rdx]
	add	rax, rdx
.L10:
	pop	rbx
	ret
	.p2align 4
	.p2align 3
.L22:
	xor	eax, eax
	.p2align 4
	.p2align 4
	.p2align 3
.L13:
	movzx	edx, BYTE PTR [r10+r8]
	add	r8, r9
	add	rax, rdx
	cmp	r8, rcx
	jb	.L13
	pop	rbx
	ret
	.p2align 4
	.p2align 3
.L17:
	xor	eax, eax
	pop	rbx
	ret
.L18:
	mov	rdx, r8
	vmovdqa	xmm2, xmm3
	xor	r11d, r11d
	xor	eax, eax
	jmp	.L14
.L21:
	vzeroupper
	pop	rbx
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC2:
	.ascii "basic_string: construction from null is not valid\0"
.LC3:
	.ascii "stoull\0"
.LC15:
	.ascii "%zu,%.3f,%.2f\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB13451:
	push	r14
	.seh_pushreg	r14
	push	rbp
	.seh_pushreg	rbp
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 240
	.seh_stackalloc	240
	vmovaps	XMMWORD PTR 80[rsp], xmm6
	.seh_savexmm	xmm6, 80
	vmovaps	XMMWORD PTR 96[rsp], xmm7
	.seh_savexmm	xmm7, 96
	vmovaps	XMMWORD PTR 112[rsp], xmm8
	.seh_savexmm	xmm8, 112
	vmovaps	XMMWORD PTR 128[rsp], xmm9
	.seh_savexmm	xmm9, 128
	vmovaps	XMMWORD PTR 144[rsp], xmm10
	.seh_savexmm	xmm10, 144
	vmovaps	XMMWORD PTR 160[rsp], xmm11
	.seh_savexmm	xmm11, 160
	vmovaps	XMMWORD PTR 176[rsp], xmm12
	.seh_savexmm	xmm12, 176
	vmovaps	XMMWORD PTR 192[rsp], xmm13
	.seh_savexmm	xmm13, 192
	vmovaps	XMMWORD PTR 208[rsp], xmm14
	.seh_savexmm	xmm14, 208
	vmovaps	XMMWORD PTR 224[rsp], xmm15
	.seh_savexmm	xmm15, 224
	.seh_endprologue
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
	jle	.L47
	mov	rsi, QWORD PTR 8[rsi]
	lea	rdi, 64[rsp]
	mov	QWORD PTR 48[rsp], rdi
	test	rsi, rsi
	je	.L60
	mov	rcx, rsi
	call	"strlen"
	mov	rbx, rax
	cmp	rax, 15
	ja	.L61
	cmp	rax, 1
	je	.L62
	test	rax, rax
	jne	.L63
.L29:
	mov	rax, QWORD PTR 48[rsp]
	mov	rsi, QWORD PTR __imp__errno[rip]
	mov	BYTE PTR [rax+rbx], 0
	mov	QWORD PTR 56[rsp], rbx
	mov	rbp, QWORD PTR 48[rsp]
.LEHB1:
	call	rsi
	mov	r14d, DWORD PTR [rax]
	call	rsi
.LEHE1:
	xor	edx, edx
	mov	r8d, 10
	mov	rcx, rbp
	mov	DWORD PTR [rax], edx
	lea	rdx, 40[rsp]
	call	"strtoull"
	cmp	rbp, QWORD PTR 40[rsp]
	mov	rbx, rax
	je	.L64
.LEHB2:
	call	rsi
.LEHE2:
	cmp	DWORD PTR [rax], 34
	je	.L65
	call	rsi
	cmp	DWORD PTR [rax], 0
	je	.L66
.L32:
	mov	rcx, QWORD PTR 48[rsp]
	cmp	rcx, rdi
	je	.L24
	mov	rax, QWORD PTR 64[rsp]
	lea	rdx, 1[rax]
	call	"_ZdlPvy"
.L24:
	mov	edx, 4096
	mov	ecx, 268435456
.LEHB3:
	call	[QWORD PTR __imp__aligned_malloc[rip]]
	mov	rsi, rax
	test	rax, rax
	je	.L48
	vmovdqa	ymm2, YMMWORD PTR .LC0[rip]
	vpbroadcastq	ymm15, QWORD PTR .LC16[rip]
	vpcmpeqd	ymm7, ymm7, ymm7
	lea	rcx, 268435456[rax]
	vpbroadcastq	ymm14, QWORD PTR .LC17[rip]
	vpbroadcastq	ymm13, QWORD PTR .LC18[rip]
	vpxor	xmm5, xmm5, xmm5
	vpsrlw	ymm7, ymm7, 8
	vpbroadcastq	ymm12, QWORD PTR .LC19[rip]
	vpbroadcastq	ymm11, QWORD PTR .LC20[rip]
	vpbroadcastq	ymm10, QWORD PTR .LC21[rip]
	vpbroadcastq	ymm9, QWORD PTR .LC22[rip]
	vpbroadcastq	ymm8, QWORD PTR .LC23[rip]
	.p2align 4
	.p2align 3
.L39:
	vpaddq	ymm1, ymm2, ymm15
	vpaddq	ymm4, ymm2, ymm13
	add	rax, 32
	vperm2i128	ymm0, ymm2, ymm1, 32
	vperm2i128	ymm1, ymm2, ymm1, 49
	vpaddq	ymm6, ymm2, ymm9
	vpshufd	ymm1, ymm1, 216
	vpshufd	ymm0, ymm0, 216
	vpunpcklqdq	ymm0, ymm0, ymm1
	vpaddq	ymm1, ymm2, ymm14
	vperm2i128	ymm3, ymm1, ymm4, 32
	vperm2i128	ymm1, ymm1, ymm4, 49
	vpaddq	ymm4, ymm2, ymm11
	vpshufd	ymm1, ymm1, 216
	vpshufd	ymm3, ymm3, 216
	vpunpcklqdq	ymm3, ymm3, ymm1
	vpblendw	ymm1, ymm0, ymm5, 170
	vpblendw	ymm3, ymm3, ymm5, 170
	vpackusdw	ymm1, ymm1, ymm3
	vpaddq	ymm3, ymm2, ymm12
	vperm2i128	ymm0, ymm3, ymm4, 32
	vperm2i128	ymm3, ymm3, ymm4, 49
	vpaddq	ymm4, ymm2, ymm10
	vpermq	ymm1, ymm1, 216
	vpshufd	ymm3, ymm3, 216
	vpshufd	ymm0, ymm0, 216
	vpand	ymm1, ymm7, ymm1
	vpaddq	ymm2, ymm2, ymm8
	vpunpcklqdq	ymm0, ymm0, ymm3
	vperm2i128	ymm3, ymm4, ymm6, 32
	vperm2i128	ymm4, ymm4, ymm6, 49
	vpshufd	ymm3, ymm3, 216
	vpshufd	ymm4, ymm4, 216
	vpblendw	ymm0, ymm0, ymm5, 170
	vpunpcklqdq	ymm3, ymm3, ymm4
	vpblendw	ymm3, ymm3, ymm5, 170
	vpackusdw	ymm0, ymm0, ymm3
	vpermq	ymm0, ymm0, 216
	vpand	ymm0, ymm7, ymm0
	vpackuswb	ymm0, ymm1, ymm0
	vpermq	ymm0, ymm0, 216
	vmovdqu	YMMWORD PTR -32[rax], ymm0
	cmp	rax, rcx
	jne	.L39
	vxorps	xmm7, xmm7, xmm7
	mov	QWORD PTR 48[rsp], 0
	cmp	rbx, 511
	ja	.L49
	vmovsd	xmm6, QWORD PTR .LC1[rip]
	mov	edi, 5
	vmovsd	xmm9, QWORD PTR .LC13[rip]
	vzeroupper
.L41:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	edx, edx
	mov	r8, rbx
	mov	rcx, rsi
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm8, xmm0, xmm9
	call	"_Z11scan_stridePKhyyy.constprop.0"
	mov	rbp, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 48[rsp], rbp
	dec	edi
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm9
	vsubsd	xmm0, xmm0, xmm8
	vminsd	xmm6, xmm0, xmm6
	jne	.L41
.L42:
	vmovsd	xmm0, QWORD PTR .LC14[rip]
	vdivsd	xmm3, xmm0, xmm6
	vmulsd	xmm6, xmm6, xmm9
	vdivsd	xmm5, xmm3, xmm9
	vmovq	r9, xmm5
	test	rbx, rbx
	js	.L45
	vcvtsi2sd	xmm7, xmm7, rbx
.L46:
	vdivsd	xmm0, xmm0, xmm7
	vmovq	xmm3, r9
	mov	rdx, rbx
	lea	rcx, .LC15[rip]
	vdivsd	xmm7, xmm6, xmm0
	vmovq	r8, xmm7
	vmovapd	xmm2, xmm7
	call	__mingw_printf
	mov	rcx, rsi
	call	[QWORD PTR __imp__aligned_free[rip]]
	xor	eax, eax
.L23:
	vmovaps	xmm6, XMMWORD PTR 80[rsp]
	vmovaps	xmm7, XMMWORD PTR 96[rsp]
	vmovaps	xmm8, XMMWORD PTR 112[rsp]
	vmovaps	xmm9, XMMWORD PTR 128[rsp]
	vmovaps	xmm10, XMMWORD PTR 144[rsp]
	vmovaps	xmm11, XMMWORD PTR 160[rsp]
	vmovaps	xmm12, XMMWORD PTR 176[rsp]
	vmovaps	xmm13, XMMWORD PTR 192[rsp]
	vmovaps	xmm14, XMMWORD PTR 208[rsp]
	vmovaps	xmm15, XMMWORD PTR 224[rsp]
	add	rsp, 240
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r14
	ret
.L47:
	mov	ebx, 64
	jmp	.L24
.L49:
	xor	edi, edi
	vmovsd	xmm6, QWORD PTR .LC1[rip]
	vmovsd	xmm9, QWORD PTR .LC13[rip]
	vzeroupper
.L40:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, rdi
	mov	r8, rbx
	mov	rcx, rsi
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm8, xmm0, xmm9
	call	"_Z11scan_stridePKhyyy.constprop.0"
	add	rdi, 64
	mov	rbp, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 48[rsp], rbp
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm9
	vsubsd	xmm0, xmm0, xmm8
	vminsd	xmm1, xmm0, xmm6
	vmovapd	xmm6, xmm1
	cmp	rdi, 320
	jne	.L40
	jmp	.L42
.L45:
	mov	rax, rbx
	mov	rdx, rbx
	shr	rax
	and	edx, 1
	or	rax, rdx
	vcvtsi2sd	xmm7, xmm7, rax
	vaddsd	xmm7, xmm7, xmm7
	jmp	.L46
.L61:
	lea	rcx, 1[rax]
	call	"_Znwy"
.LEHE3:
	mov	QWORD PTR 64[rsp], rbx
	mov	rcx, rax
	mov	QWORD PTR 48[rsp], rax
.L27:
	mov	r8, rbx
	mov	rdx, rsi
	call	"memcpy"
	jmp	.L29
.L66:
	call	rsi
	mov	DWORD PTR [rax], r14d
	jmp	.L32
.L62:
	movzx	eax, BYTE PTR [rsi]
	mov	BYTE PTR 64[rsp], al
	jmp	.L29
.L48:
	mov	eax, 1
	jmp	.L23
.L63:
	mov	rcx, rdi
	jmp	.L27
.L64:
	lea	rcx, .LC3[rip]
.LEHB4:
	call	"_ZSt24__throw_invalid_argumentPKc"
.LEHE4:
.L51:
	vzeroupper
	mov	rbx, rax
	call	rsi
	cmp	DWORD PTR [rax], 0
	jne	.L37
	call	rsi
	mov	DWORD PTR [rax], r14d
.L37:
	lea	rcx, 48[rsp]
	call	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv"
	mov	rcx, rbx
.LEHB5:
	call	"_Unwind_Resume"
.LEHE5:
.L65:
	lea	rcx, .LC3[rip]
.LEHB6:
	call	"_ZSt20__throw_out_of_rangePKc"
.LEHE6:
.L60:
	lea	rcx, .LC2[rip]
.LEHB7:
	call	"_ZSt19__throw_logic_errorPKc"
.LEHE7:
.L50:
	mov	rbx, rax
	vzeroupper
	jmp	.L37
	.seh_handler	"__gxx_personality_seh0", @unwind, @except
	.seh_handlerdata
.LLSDA13451:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13451-.LLSDACSB13451
.LLSDACSB13451:
	.uleb128 .LEHB0-.LFB13451
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB13451
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L50-.LFB13451
	.uleb128 0
	.uleb128 .LEHB2-.LFB13451
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L51-.LFB13451
	.uleb128 0
	.uleb128 .LEHB3-.LFB13451
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB13451
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L51-.LFB13451
	.uleb128 0
	.uleb128 .LEHB5-.LFB13451
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB6-.LFB13451
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L51-.LFB13451
	.uleb128 0
	.uleb128 .LEHB7-.LFB13451
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
.LLSDACSE13451:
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
.LC1:
	.long	966823146
	.long	1177108057
	.align 8
.LC13:
	.long	0
	.long	1104006501
	.align 8
.LC14:
	.long	0
	.long	1102053376
	.align 8
.LC16:
	.quad	4
	.align 8
.LC17:
	.quad	8
	.align 8
.LC18:
	.quad	12
	.align 8
.LC19:
	.quad	16
	.align 8
.LC20:
	.quad	20
	.align 8
.LC21:
	.quad	24
	.align 8
.LC22:
	.quad	28
	.align 8
.LC23:
	.quad	32
	.def	"__gxx_personality_seh0";	.scl	2;	.type	32;	.endef
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"strlen";	.scl	2;	.type	32;	.endef
	.def	"strtoull";	.scl	2;	.type	32;	.endef
	.def	"_ZdlPvy";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
	.def	"_Znwy";	.scl	2;	.type	32;	.endef
	.def	"memcpy";	.scl	2;	.type	32;	.endef
	.def	"_ZSt24__throw_invalid_argumentPKc";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv";	.scl	2;	.type	32;	.endef
	.def	"_Unwind_Resume";	.scl	2;	.type	32;	.endef
	.def	"_ZSt20__throw_out_of_rangePKc";	.scl	2;	.type	32;	.endef
	.def	"_ZSt19__throw_logic_errorPKc";	.scl	2;	.type	32;	.endef
