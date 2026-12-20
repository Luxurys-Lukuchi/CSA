	.file	"align.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.def	"_Z12sum_avx2_rawPKhy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z12sum_avx2_rawPKhy.constprop.0"
"_Z12sum_avx2_rawPKhy.constprop.0":
.LFB14599:
	.seh_endprologue
	vpxor	xmm2, xmm2, xmm2
	vmovaps	ymm1, ymm2
	vmovaps	ymm0, ymm2
	vmovaps	ymm3, ymm2
	lea	rax, 67108864[rcx]
	.p2align 5
	.p2align 4
	.p2align 3
.L2:
	vaddps	ymm2, ymm2, YMMWORD PTR [rcx]
	vaddps	ymm3, ymm3, YMMWORD PTR 32[rcx]
	sub	rcx, -128
	vaddps	ymm0, ymm0, YMMWORD PTR -64[rcx]
	vaddps	ymm1, ymm1, YMMWORD PTR -32[rcx]
	cmp	rax, rcx
	jne	.L2
	vaddps	ymm2, ymm2, ymm3
	vaddps	ymm1, ymm0, ymm1
	vaddps	ymm1, ymm1, ymm2
	vshufps	xmm3, xmm1, xmm1, 85
	vshufps	xmm2, xmm1, xmm1, 255
	vaddss	xmm0, xmm1, xmm3
	vunpckhps	xmm3, xmm1, xmm1
	vextractf128	xmm1, ymm1, 0x1
	vaddss	xmm0, xmm0, xmm3
	vaddss	xmm0, xmm0, xmm2
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm1
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	vzeroupper
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z12sum_avx2_rawPKhy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z12sum_avx2_rawPKhy.constprop.1"
"_Z12sum_avx2_rawPKhy.constprop.1":
.LFB14600:
	.seh_endprologue
	vpxor	xmm2, xmm2, xmm2
	vmovaps	ymm1, ymm2
	vmovaps	ymm0, ymm2
	vmovaps	ymm3, ymm2
	lea	rax, 262144[rcx]
	.p2align 5
	.p2align 4
	.p2align 3
.L6:
	vaddps	ymm2, ymm2, YMMWORD PTR [rcx]
	vaddps	ymm3, ymm3, YMMWORD PTR 32[rcx]
	sub	rcx, -128
	vaddps	ymm0, ymm0, YMMWORD PTR -64[rcx]
	vaddps	ymm1, ymm1, YMMWORD PTR -32[rcx]
	cmp	rax, rcx
	jne	.L6
	vaddps	ymm2, ymm2, ymm3
	vaddps	ymm1, ymm0, ymm1
	vaddps	ymm1, ymm1, ymm2
	vshufps	xmm3, xmm1, xmm1, 85
	vshufps	xmm2, xmm1, xmm1, 255
	vaddss	xmm0, xmm1, xmm3
	vunpckhps	xmm3, xmm1, xmm1
	vextractf128	xmm1, ymm1, 0x1
	vaddss	xmm0, xmm0, xmm3
	vaddss	xmm0, xmm0, xmm2
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm1
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	vzeroupper
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z12sum_avx2_rawPKhy.constprop.2";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z12sum_avx2_rawPKhy.constprop.2"
"_Z12sum_avx2_rawPKhy.constprop.2":
.LFB14601:
	.seh_endprologue
	vpxor	xmm2, xmm2, xmm2
	vmovaps	ymm1, ymm2
	vmovaps	ymm0, ymm2
	vmovaps	ymm3, ymm2
	lea	rax, 16384[rcx]
	.p2align 5
	.p2align 4
	.p2align 3
.L9:
	vaddps	ymm2, ymm2, YMMWORD PTR [rcx]
	vaddps	ymm3, ymm3, YMMWORD PTR 32[rcx]
	sub	rcx, -128
	vaddps	ymm0, ymm0, YMMWORD PTR -64[rcx]
	vaddps	ymm1, ymm1, YMMWORD PTR -32[rcx]
	cmp	rax, rcx
	jne	.L9
	vaddps	ymm2, ymm2, ymm3
	vaddps	ymm1, ymm0, ymm1
	vaddps	ymm1, ymm1, ymm2
	vshufps	xmm3, xmm1, xmm1, 85
	vshufps	xmm2, xmm1, xmm1, 255
	vaddss	xmm0, xmm1, xmm3
	vunpckhps	xmm3, xmm1, xmm1
	vextractf128	xmm1, ymm1, 0x1
	vaddss	xmm0, xmm0, xmm3
	vaddss	xmm0, xmm0, xmm2
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm1
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	vzeroupper
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z12sum_avx2_rawPKhy"
	.def	"_Z12sum_avx2_rawPKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z12sum_avx2_rawPKhy"
"_Z12sum_avx2_rawPKhy":
.LFB13450:
	.seh_endprologue
	sal	rdx, 2
	cmp	rdx, 127
	jbe	.L14
	vpxor	xmm2, xmm2, xmm2
	mov	r8d, 128
	vmovaps	ymm1, ymm2
	vmovaps	ymm0, ymm2
	vmovaps	ymm3, ymm2
	sub	r8, rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L13:
	vaddps	ymm2, ymm2, YMMWORD PTR [rcx]
	vaddps	ymm3, ymm3, YMMWORD PTR 32[rcx]
	sub	rcx, -128
	vaddps	ymm0, ymm0, YMMWORD PTR -64[rcx]
	vaddps	ymm1, ymm1, YMMWORD PTR -32[rcx]
	lea	rax, [r8+rcx]
	cmp	rdx, rax
	jnb	.L13
	vaddps	ymm2, ymm2, ymm3
	vaddps	ymm1, ymm0, ymm1
	vaddps	ymm1, ymm1, ymm2
	vshufps	xmm0, xmm1, xmm1, 85
	vunpckhps	xmm3, xmm1, xmm1
	vshufps	xmm2, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm1
	vextractf128	xmm1, ymm1, 0x1
	vaddss	xmm0, xmm0, xmm3
	vaddss	xmm0, xmm0, xmm2
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm1
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	vzeroupper
	ret
	.p2align 4
	.p2align 3
.L14:
	vxorps	xmm0, xmm0, xmm0
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC4:
	.ascii "=== STRUCT LAYOUT ===\12\0"
	.align 8
.LC5:
	.ascii "struct,sizeof,alignof,sum_fields,padding_bytes\12\0"
.LC6:
	.ascii "BadOrder,%zu,%zu,14,%zu\12\0"
.LC7:
	.ascii "GoodOrder,%zu,%zu,14,%zu\12\0"
.LC8:
	.ascii "PointAoS,%zu,%zu,12,%zu\12\0"
.LC9:
	.ascii "SmallMix,%zu,%zu,4,%zu\12\0"
.LC10:
	.ascii "CacheAligned,%zu,%zu,12,%zu\12\0"
.LC11:
	.ascii "PackedBad,%zu,%zu,14,%zu\12\0"
.LC12:
	.ascii "=== ALIGNMENT BENCH ===\12\0"
	.align 8
.LC13:
	.ascii "level,size_kb,offset_bytes,bw_gbs,rel_to_64B\12\0"
.LC23:
	.ascii "L1d\0"
.LC24:
	.ascii "%s,%zu,%zu,%.2f,%.3f\12\0"
.LC26:
	.ascii "L2\0"
.LC28:
	.ascii "DRAM\0"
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
	sub	rsp, 432
	.seh_stackalloc	432
	vmovaps	XMMWORD PTR 304[rsp], xmm6
	.seh_savexmm	xmm6, 304
	vmovaps	XMMWORD PTR 320[rsp], xmm7
	.seh_savexmm	xmm7, 320
	vmovaps	XMMWORD PTR 336[rsp], xmm8
	.seh_savexmm	xmm8, 336
	vmovaps	XMMWORD PTR 352[rsp], xmm9
	.seh_savexmm	xmm9, 352
	vmovaps	XMMWORD PTR 368[rsp], xmm10
	.seh_savexmm	xmm10, 368
	vmovaps	XMMWORD PTR 384[rsp], xmm11
	.seh_savexmm	xmm11, 384
	vmovaps	XMMWORD PTR 400[rsp], xmm12
	.seh_savexmm	xmm12, 400
	vmovaps	XMMWORD PTR 416[rsp], xmm13
	.seh_savexmm	xmm13, 416
	.seh_endprologue
	vpbroadcastq	ymm7, QWORD PTR .LC29[rip]
	vxorps	xmm8, xmm8, xmm8
	vmovdqu	YMMWORD PTR 208[rsp], ymm7
	vpbroadcastq	ymm7, QWORD PTR .LC30[rip]
	vmovdqu	YMMWORD PTR 144[rsp], ymm7
	vpbroadcastq	ymm7, QWORD PTR .LC31[rip]
	vmovdqu	YMMWORD PTR 112[rsp], ymm7
	vbroadcastss	ymm7, DWORD PTR .LC19[rip]
	vmovups	YMMWORD PTR 80[rsp], ymm7
	vzeroupper
	call	"__main"
	call	[QWORD PTR __imp_GetCurrentThread[rip]]
	mov	edx, 1
	mov	rcx, rax
	call	[QWORD PTR __imp_SetThreadAffinityMask[rip]]
	lea	rcx, .LC4[rip]
	call	__mingw_printf
	lea	rcx, .LC5[rip]
	call	__mingw_printf
	mov	r9d, 10
	mov	r8d, 8
	mov	edx, 24
	lea	rcx, .LC6[rip]
	call	__mingw_printf
	mov	r9d, 2
	mov	r8d, 8
	mov	edx, 16
	lea	rcx, .LC7[rip]
	call	__mingw_printf
	xor	r9d, r9d
	mov	r8d, 4
	mov	edx, 12
	lea	rcx, .LC8[rip]
	call	__mingw_printf
	mov	r9d, 2
	mov	r8d, 2
	mov	edx, 6
	lea	rcx, .LC9[rip]
	call	__mingw_printf
	mov	r9d, 52
	mov	r8d, 64
	mov	edx, 64
	lea	rcx, .LC10[rip]
	call	__mingw_printf
	xor	r9d, r9d
	mov	r8d, 1
	mov	edx, 14
	lea	rcx, .LC11[rip]
	call	__mingw_printf
	lea	rcx, .LC12[rip]
	call	__mingw_printf
	lea	rcx, .LC13[rip]
	call	__mingw_printf
	mov	rsi, QWORD PTR __imp__aligned_malloc[rip]
	mov	edx, 64
	mov	ecx, 16512
	call	rsi
	mov	r14, rax
	test	rax, rax
	je	.L17
	vmovdqa	ymm0, YMMWORD PTR .LC14[rip]
	vmovdqa	ymm5, YMMWORD PTR .LC2[rip]
	lea	rbp, 256[rsp]
	vxorpd	xmm10, xmm10, xmm10
	vmovups	ymm1, YMMWORD PTR 80[rsp]
	vmovsd	xmm9, QWORD PTR .LC3[rip]
	lea	rbx, .LC24[rip]
	vmovsd	xmm7, QWORD PTR .LC21[rip]
	vmovsd	xmm11, QWORD PTR .LC22[rip]
	vmovdqu	YMMWORD PTR 256[rsp], ymm0
	vmovdqa	xmm0, XMMWORD PTR .LC15[rip]
	vmovdqu	YMMWORD PTR 176[rsp], ymm5
	vmovups	YMMWORD PTR 48[rsp], ymm1
	vmovdqa	XMMWORD PTR 288[rsp], xmm0
	.p2align 4
	.p2align 3
.L24:
	vmovdqu	ymm4, YMMWORD PTR 176[rsp]
	vmovups	ymm1, YMMWORD PTR 48[rsp]
	mov	r13, QWORD PTR 0[rbp]
	lea	r12, [r14+r13]
	mov	rax, r12
	lea	rdx, 16384[r12]
	.p2align 4
	.p2align 3
.L18:
	vpaddq	ymm3, ymm4, YMMWORD PTR .LC17[rip]
	vpand	ymm2, ymm4, YMMWORD PTR .LC16[rip]
	add	rax, 32
	vpand	ymm3, ymm3, YMMWORD PTR .LC16[rip]
	vpaddq	ymm4, ymm4, YMMWORD PTR .LC20[rip]
	vperm2i128	ymm0, ymm2, ymm3, 32
	vperm2i128	ymm2, ymm2, ymm3, 49
	vpshufd	ymm0, ymm0, 216
	vpshufd	ymm2, ymm2, 216
	vpunpcklqdq	ymm0, ymm0, ymm2
	vcvtdq2ps	ymm0, ymm0
	vmulps	ymm0, ymm0, ymm1
	vmovdqu	YMMWORD PTR -32[rax], ymm0
	cmp	rax, rdx
	jne	.L18
	mov	rcx, r12
	vzeroupper
	mov	edi, 7
	call	"_Z12sum_avx2_rawPKhy.constprop.2"
	vmovss	DWORD PTR 252[rsp], xmm0
	vmovapd	xmm12, xmm9
	.p2align 4
	.p2align 3
.L22:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	edx, 200000
	vxorps	xmm6, xmm6, xmm6
	vcvtsi2sd	xmm13, xmm8, rax
	vdivsd	xmm13, xmm13, xmm7
	.p2align 4
	.p2align 3
.L19:
	mov	rcx, r12
	call	"_Z12sum_avx2_rawPKhy.constprop.2"
	vaddss	xmm6, xmm6, xmm0
	dec	rdx
	jne	.L19
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vaddss	xmm6, xmm6, DWORD PTR 252[rsp]
	dec	edi
	vcvtsi2sd	xmm0, xmm8, rax
	vdivsd	xmm0, xmm0, xmm7
	vmovss	DWORD PTR 252[rsp], xmm6
	vsubsd	xmm0, xmm0, xmm13
	vminsd	xmm2, xmm0, xmm12
	vmovapd	xmm12, xmm2
	jne	.L22
	vdivsd	xmm2, xmm11, xmm2
	test	r13, r13
	jne	.L23
	vmovapd	xmm10, xmm2
.L23:
	vmovsd	QWORD PTR 32[rsp], xmm2
	mov	r9, r13
	mov	r8d, 16
	lea	rdx, .LC23[rip]
	mov	rcx, rbx
	add	rbp, 8
	vdivsd	xmm0, xmm2, xmm10
	vmovsd	QWORD PTR 40[rsp], xmm0
	call	__mingw_printf
	lea	rax, 304[rsp]
	cmp	rbp, rax
	jne	.L24
	mov	rcx, r14
	call	[QWORD PTR __imp__aligned_free[rip]]
.L17:
	mov	edx, 64
	mov	ecx, 262272
	call	rsi
	mov	r14, rax
	test	rax, rax
	je	.L25
	vmovdqa	ymm0, YMMWORD PTR .LC14[rip]
	vmovdqa	ymm7, YMMWORD PTR .LC2[rip]
	lea	rbp, 256[rsp]
	vxorpd	xmm10, xmm10, xmm10
	vmovups	ymm1, YMMWORD PTR 80[rsp]
	vmovsd	xmm9, QWORD PTR .LC3[rip]
	lea	rbx, .LC24[rip]
	vmovsd	xmm11, QWORD PTR .LC25[rip]
	vmovdqu	YMMWORD PTR 256[rsp], ymm0
	vmovdqa	xmm0, XMMWORD PTR .LC15[rip]
	vmovdqu	YMMWORD PTR 176[rsp], ymm7
	vmovsd	xmm7, QWORD PTR .LC21[rip]
	vmovups	YMMWORD PTR 48[rsp], ymm1
	vmovdqa	XMMWORD PTR 288[rsp], xmm0
	.p2align 4
	.p2align 3
.L32:
	vmovdqu	ymm4, YMMWORD PTR 176[rsp]
	vmovups	ymm1, YMMWORD PTR 48[rsp]
	mov	r13, QWORD PTR 0[rbp]
	lea	r12, [r14+r13]
	mov	rax, r12
	lea	rdx, 262144[r12]
	.p2align 4
	.p2align 3
.L26:
	vpaddq	ymm3, ymm4, YMMWORD PTR .LC17[rip]
	vpand	ymm2, ymm4, YMMWORD PTR .LC16[rip]
	add	rax, 32
	vpand	ymm3, ymm3, YMMWORD PTR .LC16[rip]
	vpaddq	ymm4, ymm4, YMMWORD PTR .LC20[rip]
	vperm2i128	ymm0, ymm2, ymm3, 32
	vperm2i128	ymm2, ymm2, ymm3, 49
	vpshufd	ymm0, ymm0, 216
	vpshufd	ymm2, ymm2, 216
	vpunpcklqdq	ymm0, ymm0, ymm2
	vcvtdq2ps	ymm0, ymm0
	vmulps	ymm0, ymm0, ymm1
	vmovdqu	YMMWORD PTR -32[rax], ymm0
	cmp	rdx, rax
	jne	.L26
	mov	rcx, r12
	vzeroupper
	mov	edi, 7
	call	"_Z12sum_avx2_rawPKhy.constprop.1"
	vmovss	DWORD PTR 248[rsp], xmm0
	vmovapd	xmm12, xmm9
	.p2align 4
	.p2align 3
.L30:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	edx, 10000
	vxorps	xmm6, xmm6, xmm6
	vcvtsi2sd	xmm13, xmm8, rax
	vdivsd	xmm13, xmm13, xmm7
	.p2align 4
	.p2align 3
.L27:
	mov	rcx, r12
	call	"_Z12sum_avx2_rawPKhy.constprop.1"
	vaddss	xmm6, xmm6, xmm0
	dec	rdx
	jne	.L27
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vaddss	xmm6, xmm6, DWORD PTR 248[rsp]
	dec	edi
	vcvtsi2sd	xmm0, xmm8, rax
	vdivsd	xmm0, xmm0, xmm7
	vmovss	DWORD PTR 248[rsp], xmm6
	vsubsd	xmm0, xmm0, xmm13
	vminsd	xmm2, xmm0, xmm12
	vmovapd	xmm12, xmm2
	jne	.L30
	vdivsd	xmm2, xmm11, xmm2
	test	r13, r13
	jne	.L31
	vmovapd	xmm10, xmm2
.L31:
	vmovsd	QWORD PTR 32[rsp], xmm2
	mov	r9, r13
	mov	r8d, 256
	lea	rdx, .LC26[rip]
	mov	rcx, rbx
	add	rbp, 8
	vdivsd	xmm0, xmm2, xmm10
	vmovsd	QWORD PTR 40[rsp], xmm0
	call	__mingw_printf
	lea	rax, 304[rsp]
	cmp	rax, rbp
	jne	.L32
	mov	rcx, r14
	call	[QWORD PTR __imp__aligned_free[rip]]
.L25:
	mov	edx, 64
	mov	ecx, 67108992
	call	rsi
	mov	r13, rax
	test	rax, rax
	je	.L33
	vmovdqu	ymm5, YMMWORD PTR 112[rsp]
	vmovdqa	ymm0, YMMWORD PTR .LC14[rip]
	lea	rbp, 256[rsp]
	vxorpd	xmm10, xmm10, xmm10
	vmovdqa	ymm7, YMMWORD PTR .LC2[rip]
	vmovups	ymm1, YMMWORD PTR 80[rsp]
	lea	rbx, .LC24[rip]
	vmovsd	xmm9, QWORD PTR .LC3[rip]
	vmovsd	xmm11, QWORD PTR .LC27[rip]
	vmovdqu	YMMWORD PTR 48[rsp], ymm5
	vmovdqu	ymm5, YMMWORD PTR 144[rsp]
	vmovdqu	YMMWORD PTR 256[rsp], ymm0
	vmovdqa	xmm0, XMMWORD PTR .LC15[rip]
	vmovdqu	YMMWORD PTR 176[rsp], ymm7
	vmovups	YMMWORD PTR 144[rsp], ymm1
	vmovsd	xmm7, QWORD PTR .LC21[rip]
	vmovdqu	YMMWORD PTR 80[rsp], ymm5
	vmovdqu	ymm5, YMMWORD PTR 208[rsp]
	vmovdqa	XMMWORD PTR 288[rsp], xmm0
	vmovdqu	YMMWORD PTR 112[rsp], ymm5
	.p2align 4
	.p2align 3
.L40:
	vmovdqu	ymm3, YMMWORD PTR 176[rsp]
	mov	r12, QWORD PTR 0[rbp]
	lea	rsi, 0[r13+r12]
	mov	rax, rsi
	lea	rdx, 67108864[rsi]
	.p2align 4
	.p2align 3
.L34:
	vmovdqu	ymm5, YMMWORD PTR 48[rsp]
	vpaddq	ymm2, ymm3, YMMWORD PTR 80[rsp]
	add	rax, 32
	vpand	ymm1, ymm3, ymm5
	vpand	ymm2, ymm2, ymm5
	vpaddq	ymm3, ymm3, YMMWORD PTR 112[rsp]
	vperm2i128	ymm0, ymm1, ymm2, 32
	vperm2i128	ymm1, ymm1, ymm2, 49
	vpshufd	ymm0, ymm0, 216
	vpshufd	ymm1, ymm1, 216
	vpunpcklqdq	ymm0, ymm0, ymm1
	vcvtdq2ps	ymm0, ymm0
	vmulps	ymm0, ymm0, YMMWORD PTR 144[rsp]
	vmovdqu	YMMWORD PTR -32[rax], ymm0
	cmp	rdx, rax
	jne	.L34
	mov	rcx, rsi
	vzeroupper
	mov	edi, 7
	call	"_Z12sum_avx2_rawPKhy.constprop.0"
	vmovss	DWORD PTR 244[rsp], xmm0
	vmovapd	xmm12, xmm9
	.p2align 4
	.p2align 3
.L38:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	edx, 10
	vxorps	xmm6, xmm6, xmm6
	vcvtsi2sd	xmm13, xmm8, rax
	vdivsd	xmm13, xmm13, xmm7
	.p2align 4
	.p2align 3
.L35:
	mov	rcx, rsi
	call	"_Z12sum_avx2_rawPKhy.constprop.0"
	vaddss	xmm6, xmm6, xmm0
	dec	rdx
	jne	.L35
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vaddss	xmm6, xmm6, DWORD PTR 244[rsp]
	dec	edi
	vcvtsi2sd	xmm0, xmm8, rax
	vdivsd	xmm0, xmm0, xmm7
	vmovss	DWORD PTR 244[rsp], xmm6
	vsubsd	xmm0, xmm0, xmm13
	vminsd	xmm2, xmm0, xmm12
	vmovapd	xmm12, xmm2
	jne	.L38
	vdivsd	xmm2, xmm11, xmm2
	test	r12, r12
	jne	.L39
	vmovapd	xmm10, xmm2
.L39:
	vmovsd	QWORD PTR 32[rsp], xmm2
	mov	r9, r12
	mov	r8d, 65536
	lea	rdx, .LC28[rip]
	mov	rcx, rbx
	add	rbp, 8
	vdivsd	xmm0, xmm2, xmm10
	vmovsd	QWORD PTR 40[rsp], xmm0
	call	__mingw_printf
	lea	rax, 304[rsp]
	cmp	rax, rbp
	jne	.L40
	mov	rcx, r13
	call	[QWORD PTR __imp__aligned_free[rip]]
	nop
.L33:
	vmovaps	xmm6, XMMWORD PTR 304[rsp]
	vmovaps	xmm7, XMMWORD PTR 320[rsp]
	xor	eax, eax
	vmovaps	xmm8, XMMWORD PTR 336[rsp]
	vmovaps	xmm9, XMMWORD PTR 352[rsp]
	vmovaps	xmm10, XMMWORD PTR 368[rsp]
	vmovaps	xmm11, XMMWORD PTR 384[rsp]
	vmovaps	xmm12, XMMWORD PTR 400[rsp]
	vmovaps	xmm13, XMMWORD PTR 416[rsp]
	add	rsp, 432
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 32
.LC2:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.align 8
.LC3:
	.long	966823146
	.long	1177108057
	.align 32
.LC14:
	.quad	0
	.quad	1
	.quad	4
	.quad	16
	.align 16
.LC15:
	.quad	32
	.quad	60
	.align 32
.LC16:
	.quad	255
	.quad	255
	.quad	255
	.quad	255
	.align 32
.LC17:
	.quad	4
	.quad	4
	.quad	4
	.quad	4
	.align 4
.LC19:
	.long	1008981770
	.align 32
.LC20:
	.quad	8
	.quad	8
	.quad	8
	.quad	8
	.align 8
.LC21:
	.long	0
	.long	1104006501
	.align 8
.LC22:
	.long	-350469331
	.long	1074411234
	.align 8
.LC25:
	.long	-1998362383
	.long	1074067637
	.align 8
.LC27:
	.long	-500134854
	.long	1072003470
	.set	.LC29,.LC20
	.set	.LC30,.LC14+16
	.set	.LC31,.LC16
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
