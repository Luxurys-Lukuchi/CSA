	.file	"transpose.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.def	"_ZL18transpose_rec_implPfPKfiiiii";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZL18transpose_rec_implPfPKfiiiii"
"_ZL18transpose_rec_implPfPKfiiiii":
.LFB14052:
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
	sub	rsp, 64
	.seh_stackalloc	64
	.seh_endprologue
	mov	edi, DWORD PTR 160[rsp]
	mov	esi, DWORD PTR 176[rsp]
	mov	r14d, DWORD PTR 168[rsp]
	mov	eax, edi
	mov	rbp, rdx
	mov	edx, esi
	mov	r13, rcx
	sub	eax, r9d
	movsxd	r12, r8d
	sub	edx, r14d
	cmp	eax, 32
	jg	.L4
	mov	ebx, r9d
	cmp	edx, 32
	jle	.L2
	.p2align 4
	.p2align 3
.L4:
	cmp	eax, edx
	jge	.L30
	mov	ebx, edx
	mov	DWORD PTR 40[rsp], r14d
	mov	DWORD PTR 32[rsp], edi
	mov	r8d, r12d
	shr	ebx, 31
	mov	rcx, r13
	mov	DWORD PTR 152[rsp], r9d
	add	ebx, edx
	mov	rdx, rbp
	sar	ebx
	add	ebx, r14d
	mov	DWORD PTR 48[rsp], ebx
	mov	r14d, ebx
	call	"_ZL18transpose_rec_implPfPKfiiiii"
	mov	edx, esi
	mov	eax, edi
	mov	r9d, DWORD PTR 152[rsp]
	sub	edx, ebx
	sub	eax, r9d
	cmp	edx, 32
	jg	.L4
	cmp	eax, 32
	jg	.L4
	mov	ebx, r9d
	.p2align 4
	.p2align 3
.L2:
	cmp	edi, ebx
	jle	.L28
	cmp	esi, r14d
	jle	.L28
	movsxd	rdx, r14d
	mov	rax, r12
	movsxd	r9, ebx
	lea	r8, 0[0+r12*4]
	imul	rax, rdx
	sub	esi, r14d
	imul	r12, r9
	add	rax, r9
	lea	r11, 0[r13+rax*4]
	lea	rax, [r12+rdx]
	add	rax, rsi
	neg	rsi
	lea	rcx, 0[rbp+rax*4]
	lea	r10, 0[0+rsi*4]
	.p2align 4
	.p2align 3
.L7:
	lea	rax, [rcx+r10]
	mov	rdx, r11
	.p2align 5
	.p2align 4
	.p2align 3
.L6:
	vmovss	xmm0, DWORD PTR [rax]
	add	rax, 4
	vmovss	DWORD PTR [rdx], xmm0
	add	rdx, r8
	cmp	rcx, rax
	jne	.L6
	inc	r9
	add	r11, 4
	add	rcx, r8
	cmp	edi, r9d
	jg	.L7
.L28:
	add	rsp, 64
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	ret
	.p2align 4
	.p2align 3
.L30:
	mov	ebx, eax
	mov	rdx, rbp
	mov	DWORD PTR 48[rsp], esi
	mov	DWORD PTR 40[rsp], r14d
	shr	ebx, 31
	mov	r8d, r12d
	mov	rcx, r13
	add	ebx, eax
	sar	ebx
	add	ebx, r9d
	mov	DWORD PTR 32[rsp], ebx
	call	"_ZL18transpose_rec_implPfPKfiiiii"
	mov	eax, edi
	mov	edx, esi
	sub	eax, ebx
	sub	edx, r14d
	cmp	eax, 32
	jg	.L15
	cmp	edx, 32
	jle	.L2
.L15:
	mov	r9d, ebx
	jmp	.L4
	.seh_endproc
	.p2align 4
	.def	"_ZL18transpose_rec_implPfPKfiiiii.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZL18transpose_rec_implPfPKfiiiii.constprop.0"
"_ZL18transpose_rec_implPfPKfiiiii.constprop.0":
.LFB15360:
	push	r15
	.seh_pushreg	r15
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
	sub	rsp, 104
	.seh_stackalloc	104
	vmovaps	XMMWORD PTR 64[rsp], xmm6
	.seh_savexmm	xmm6, 64
	vmovaps	XMMWORD PTR 80[rsp], xmm7
	.seh_savexmm	xmm7, 80
	.seh_endprologue
	mov	ebx, DWORD PTR 216[rsp]
	mov	r12d, DWORD PTR 208[rsp]
	mov	eax, r9d
	mov	rdi, rdx
	mov	edx, ebx
	mov	rsi, rcx
	sub	eax, r8d
	mov	ebp, r9d
	sub	edx, r12d
	cmp	eax, 32
	jg	.L34
	mov	r13d, r8d
	cmp	edx, 32
	jle	.L32
	.p2align 4
	.p2align 3
.L34:
	cmp	eax, edx
	jge	.L67
	mov	r13d, edx
	mov	DWORD PTR 32[rsp], r12d
	mov	r9d, ebp
	mov	rcx, rsi
	shr	r13d, 31
	mov	DWORD PTR 192[rsp], r8d
	add	r13d, edx
	mov	rdx, rdi
	sar	r13d
	add	r13d, r12d
	mov	DWORD PTR 40[rsp], r13d
	mov	r12d, r13d
	call	"_ZL18transpose_rec_implPfPKfiiiii.constprop.0"
	mov	eax, ebp
	mov	edx, ebx
	mov	r8d, DWORD PTR 192[rsp]
	sub	edx, r13d
	sub	eax, r8d
	cmp	eax, 32
	jg	.L34
	cmp	edx, 32
	jg	.L34
	mov	r13d, r8d
	.p2align 4
	.p2align 3
.L32:
	cmp	ebp, r13d
	jle	.L66
	cmp	ebx, r12d
	jle	.L66
	movsxd	r8, r13d
	mov	r15d, ebx
	movsxd	rax, r12d
	mov	DWORD PTR 208[rsp], r12d
	sub	r15d, r12d
	mov	rdx, r8
	sal	rdx, 12
	mov	r13d, r15d
	add	rdx, rax
	shr	r13d, 3
	sal	rax, 12
	add	rax, r8
	mov	r14d, r13d
	sal	r13d, 3
	lea	r11, [rdi+rdx*4]
	lea	r9, [rsi+rax*4]
	lea	eax, 0[r13+r12]
	lea	edx, -1[r15]
	sal	r14, 5
	mov	DWORD PTR 60[rsp], eax
	.p2align 4
	.p2align 3
.L41:
	mov	r10, r8
	sal	r10, 12
	cmp	edx, 6
	jbe	.L47
.L39:
	lea	r12, [r14+r11]
	mov	rcx, r9
	mov	rax, r11
	.p2align 4
	.p2align 3
.L37:
	vmovss	xmm1, DWORD PTR 24[rax]
	vmovss	xmm2, DWORD PTR 20[rax]
	add	rax, 32
	add	rcx, 131072
	vmovss	xmm3, DWORD PTR -16[rax]
	vmovss	xmm4, DWORD PTR -20[rax]
	vmovss	xmm5, DWORD PTR -24[rax]
	vmovss	xmm6, DWORD PTR -28[rax]
	vmovss	xmm0, DWORD PTR -4[rax]
	vmovss	xmm7, DWORD PTR -32[rax]
	vmovss	DWORD PTR -49152[rcx], xmm2
	vmovss	DWORD PTR -32768[rcx], xmm1
	vmovss	DWORD PTR -81920[rcx], xmm4
	vmovss	DWORD PTR -65536[rcx], xmm3
	vmovss	DWORD PTR -114688[rcx], xmm6
	vmovss	DWORD PTR -98304[rcx], xmm5
	vmovss	DWORD PTR -131072[rcx], xmm7
	vmovss	DWORD PTR -16384[rcx], xmm0
	cmp	r12, rax
	jne	.L37
	cmp	r13d, r15d
	je	.L38
	mov	eax, DWORD PTR 60[rsp]
.L36:
	movsxd	r12, eax
	mov	rcx, r12
	add	r12, r10
	vmovss	xmm0, DWORD PTR [rdi+r12*4]
	sal	rcx, 12
	lea	r12d, 1[rax]
	add	rcx, r8
	vmovss	DWORD PTR [rsi+rcx*4], xmm0
	cmp	ebx, r12d
	jle	.L40
	movsxd	r12, r12d
	add	r12, r10
	vmovss	xmm0, DWORD PTR [rdi+r12*4]
	lea	r12d, 2[rax]
	vmovss	DWORD PTR 16384[rsi+rcx*4], xmm0
	cmp	ebx, r12d
	jle	.L40
	movsxd	r12, r12d
	add	r12, r10
	vmovss	xmm0, DWORD PTR [rdi+r12*4]
	lea	r12d, 3[rax]
	vmovss	DWORD PTR 32768[rsi+rcx*4], xmm0
	cmp	ebx, r12d
	jle	.L40
	movsxd	r12, r12d
	add	r12, r10
	vmovss	xmm0, DWORD PTR [rdi+r12*4]
	lea	r12d, 4[rax]
	vmovss	DWORD PTR 49152[rsi+rcx*4], xmm0
	cmp	ebx, r12d
	jle	.L40
	movsxd	r12, r12d
	add	r12, r10
	vmovss	xmm0, DWORD PTR [rdi+r12*4]
	lea	r12d, 5[rax]
	vmovss	DWORD PTR 65536[rsi+rcx*4], xmm0
	cmp	ebx, r12d
	jle	.L40
	movsxd	r12, r12d
	add	eax, 6
	add	r12, r10
	vmovss	xmm0, DWORD PTR [rdi+r12*4]
	vmovss	DWORD PTR 81920[rsi+rcx*4], xmm0
	cmp	ebx, eax
	jle	.L40
	cdqe
	add	rax, r10
	vmovss	xmm0, DWORD PTR [rdi+rax*4]
	vmovss	DWORD PTR 98304[rsi+rcx*4], xmm0
.L40:
	inc	r8
	add	r11, 16384
	add	r9, 4
	cmp	ebp, r8d
	jg	.L41
.L66:
	vmovaps	xmm6, XMMWORD PTR 64[rsp]
	vmovaps	xmm7, XMMWORD PTR 80[rsp]
	add	rsp, 104
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	ret
	.p2align 4
	.p2align 3
.L67:
	mov	r13d, eax
	mov	rdx, rdi
	mov	DWORD PTR 40[rsp], ebx
	mov	DWORD PTR 32[rsp], r12d
	shr	r13d, 31
	mov	rcx, rsi
	add	r13d, eax
	sar	r13d
	add	r13d, r8d
	mov	r9d, r13d
	call	"_ZL18transpose_rec_implPfPKfiiiii.constprop.0"
	mov	eax, ebp
	mov	edx, ebx
	sub	eax, r13d
	sub	edx, r12d
	cmp	eax, 32
	jg	.L50
	cmp	edx, 32
	jle	.L32
.L50:
	mov	r8d, r13d
	jmp	.L34
	.p2align 4
	.p2align 3
.L38:
	inc	r8
	cmp	ebp, r8d
	jle	.L66
	mov	r10, r8
	add	r11, 16384
	add	r9, 4
	sal	r10, 12
	jmp	.L39
.L47:
	mov	eax, DWORD PTR 208[rsp]
	jmp	.L36
	.seh_endproc
	.p2align 4
	.def	"_Z13transpose_recPfPKfi.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z13transpose_recPfPKfi.constprop.0"
"_Z13transpose_recPfPKfi.constprop.0":
.LFB15361:
	sub	rsp, 56
	.seh_stackalloc	56
	.seh_endprologue
	mov	r9d, 4096
	xor	r8d, r8d
	mov	DWORD PTR 40[rsp], 4096
	mov	DWORD PTR 32[rsp], 0
	call	"_ZL18transpose_rec_implPfPKfiiiii.constprop.0"
	nop
	add	rsp, 56
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z15transpose_blockPfPKfii.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z15transpose_blockPfPKfii.constprop.0"
"_Z15transpose_blockPfPKfii.constprop.0":
.LFB15362:
	push	r15
	.seh_pushreg	r15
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
	sub	rsp, 104
	.seh_stackalloc	104
	vmovaps	XMMWORD PTR 64[rsp], xmm6
	.seh_savexmm	xmm6, 64
	vmovaps	XMMWORD PTR 80[rsp], xmm7
	.seh_savexmm	xmm7, 80
	.seh_endprologue
	movsxd	r13, r8d
	mov	r12, rdx
	mov	DWORD PTR 192[rsp], r8d
	mov	QWORD PTR 32[rsp], 0
	lea	rax, 0[0+r13*4]
	mov	QWORD PTR 40[rsp], r13
	mov	QWORD PTR 56[rsp], rax
	mov	rax, r13
	mov	r13, rcx
	sal	rax, 14
	mov	QWORD PTR 48[rsp], rax
.L79:
	mov	rdi, QWORD PTR 32[rsp]
	mov	eax, 4096
	mov	ebp, DWORD PTR 192[rsp]
	add	ebp, edi
	cmp	ebp, eax
	cmovg	ebp, eax
	cmp	ebp, edi
	jle	.L70
	mov	rax, rdi
	xor	r14d, r14d
	sal	rax, 14
	lea	r15, [r12+rax]
	lea	rax, 0[r13+rdi*4]
	.p2align 4
	.p2align 3
.L78:
	mov	edx, DWORD PTR 192[rsp]
	mov	ecx, 4096
	add	edx, r14d
	cmp	edx, ecx
	cmovg	edx, ecx
	cmp	edx, r14d
	jle	.L71
	mov	edi, edx
	mov	r9, QWORD PTR 32[rsp]
	mov	DWORD PTR 28[rsp], r14d
	mov	r11, rax
	sub	edi, r14d
	mov	r10, r15
	mov	QWORD PTR [rsp], r15
	mov	QWORD PTR 8[rsp], rax
	mov	ebx, edi
	lea	ecx, -1[rdi]
	mov	QWORD PTR 16[rsp], r14
	shr	ebx, 3
	mov	esi, ebx
	sal	ebx, 3
	lea	r8d, [rbx+r14]
	sal	rsi, 5
	mov	DWORD PTR 24[rsp], r8d
	.p2align 4
	.p2align 3
.L77:
	mov	r15, r9
	sal	r15, 12
	cmp	ecx, 6
	jbe	.L80
.L75:
	lea	r14, [rsi+r10]
	mov	r8, r11
	mov	rax, r10
	.p2align 4
	.p2align 3
.L73:
	vmovss	xmm1, DWORD PTR 24[rax]
	vmovss	xmm2, DWORD PTR 20[rax]
	add	rax, 32
	add	r8, 131072
	vmovss	xmm3, DWORD PTR -16[rax]
	vmovss	xmm4, DWORD PTR -20[rax]
	vmovss	xmm5, DWORD PTR -24[rax]
	vmovss	xmm6, DWORD PTR -28[rax]
	vmovss	xmm0, DWORD PTR -4[rax]
	vmovss	xmm7, DWORD PTR -32[rax]
	vmovss	DWORD PTR -49152[r8], xmm2
	vmovss	DWORD PTR -32768[r8], xmm1
	vmovss	DWORD PTR -81920[r8], xmm4
	vmovss	DWORD PTR -65536[r8], xmm3
	vmovss	DWORD PTR -114688[r8], xmm6
	vmovss	DWORD PTR -98304[r8], xmm5
	vmovss	DWORD PTR -131072[r8], xmm7
	vmovss	DWORD PTR -16384[r8], xmm0
	cmp	r14, rax
	jne	.L73
	cmp	edi, ebx
	je	.L74
	mov	eax, DWORD PTR 24[rsp]
.L72:
	movsxd	r14, eax
	mov	r8, r14
	add	r14, r15
	vmovss	xmm0, DWORD PTR [r12+r14*4]
	sal	r8, 12
	lea	r14d, 1[rax]
	add	r8, r9
	vmovss	DWORD PTR 0[r13+r8*4], xmm0
	cmp	edx, r14d
	jle	.L76
	movsxd	r14, r14d
	add	r14, r15
	vmovss	xmm0, DWORD PTR [r12+r14*4]
	lea	r14d, 2[rax]
	vmovss	DWORD PTR 16384[r13+r8*4], xmm0
	cmp	edx, r14d
	jle	.L76
	movsxd	r14, r14d
	add	r14, r15
	vmovss	xmm0, DWORD PTR [r12+r14*4]
	lea	r14d, 3[rax]
	vmovss	DWORD PTR 32768[r13+r8*4], xmm0
	cmp	edx, r14d
	jle	.L76
	movsxd	r14, r14d
	add	r14, r15
	vmovss	xmm0, DWORD PTR [r12+r14*4]
	lea	r14d, 4[rax]
	vmovss	DWORD PTR 49152[r13+r8*4], xmm0
	cmp	edx, r14d
	jle	.L76
	movsxd	r14, r14d
	add	r14, r15
	vmovss	xmm0, DWORD PTR [r12+r14*4]
	lea	r14d, 5[rax]
	vmovss	DWORD PTR 65536[r13+r8*4], xmm0
	cmp	edx, r14d
	jle	.L76
	movsxd	r14, r14d
	add	eax, 6
	add	r14, r15
	vmovss	xmm0, DWORD PTR [r12+r14*4]
	vmovss	DWORD PTR 81920[r13+r8*4], xmm0
	cmp	edx, eax
	jle	.L76
	cdqe
	add	rax, r15
	vmovss	xmm0, DWORD PTR [r12+rax*4]
	vmovss	DWORD PTR 98304[r13+r8*4], xmm0
.L76:
	inc	r9
	add	r10, 16384
	add	r11, 4
	cmp	ebp, r9d
	jg	.L77
.L85:
	mov	r15, QWORD PTR [rsp]
	mov	rax, QWORD PTR 8[rsp]
	mov	r14, QWORD PTR 16[rsp]
.L71:
	add	r14, QWORD PTR 40[rsp]
	add	r15, QWORD PTR 56[rsp]
	add	rax, QWORD PTR 48[rsp]
	cmp	r14d, 4095
	jle	.L78
.L70:
	mov	rdi, QWORD PTR 40[rsp]
	add	QWORD PTR 32[rsp], rdi
	cmp	DWORD PTR 32[rsp], 4095
	jle	.L79
	vmovaps	xmm6, XMMWORD PTR 64[rsp]
	vmovaps	xmm7, XMMWORD PTR 80[rsp]
	add	rsp, 104
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	ret
	.p2align 4
	.p2align 3
.L74:
	inc	r9
	cmp	ebp, r9d
	jle	.L85
	mov	r15, r9
	add	r10, 16384
	add	r11, 4
	sal	r15, 12
	jmp	.L75
.L80:
	mov	eax, DWORD PTR 28[rsp]
	jmp	.L72
	.seh_endproc
	.p2align 4
	.def	"_Z15transpose_naivePfPKfi.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z15transpose_naivePfPKfi.constprop.0"
"_Z15transpose_naivePfPKfi.constprop.0":
.LFB15363:
	sub	rsp, 40
	.seh_stackalloc	40
	vmovaps	XMMWORD PTR [rsp], xmm6
	.seh_savexmm	xmm6, 0
	vmovaps	XMMWORD PTR 16[rsp], xmm7
	.seh_savexmm	xmm7, 16
	.seh_endprologue
	lea	r9, 67108864[rcx]
	lea	r10, 67125248[rcx]
	.p2align 4
	.p2align 3
.L87:
	mov	r8, rdx
	mov	rax, rcx
	.p2align 4
	.p2align 3
.L88:
	vmovss	xmm1, DWORD PTR 24[r8]
	vmovss	xmm2, DWORD PTR 20[r8]
	add	rax, 131072
	add	r8, 32
	vmovss	xmm3, DWORD PTR -16[r8]
	vmovss	xmm4, DWORD PTR -20[r8]
	vmovss	xmm5, DWORD PTR -24[r8]
	vmovss	xmm6, DWORD PTR -28[r8]
	vmovss	xmm0, DWORD PTR -4[r8]
	vmovss	xmm7, DWORD PTR -32[r8]
	vmovss	DWORD PTR -49152[rax], xmm2
	vmovss	DWORD PTR -32768[rax], xmm1
	vmovss	DWORD PTR -81920[rax], xmm4
	vmovss	DWORD PTR -65536[rax], xmm3
	vmovss	DWORD PTR -114688[rax], xmm6
	vmovss	DWORD PTR -98304[rax], xmm5
	vmovss	DWORD PTR -131072[rax], xmm7
	vmovss	DWORD PTR -16384[rax], xmm0
	cmp	rax, r9
	jne	.L88
	lea	r9, 4[rax]
	add	rdx, 16384
	add	rcx, 4
	cmp	r9, r10
	jne	.L87
	vmovaps	xmm6, XMMWORD PTR [rsp]
	vmovaps	xmm7, XMMWORD PTR 16[rsp]
	add	rsp, 40
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z15transpose_naivePfPKfi"
	.def	"_Z15transpose_naivePfPKfi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z15transpose_naivePfPKfi"
"_Z15transpose_naivePfPKfi":
.LFB14050:
	.seh_endprologue
	test	r8d, r8d
	jle	.L97
	mov	r11d, r8d
	xor	r10d, r10d
	lea	r9, 0[0+r11*4]
	lea	r8, [rdx+r9]
	.p2align 4
	.p2align 3
.L94:
	mov	rax, r8
	mov	rdx, rcx
	sub	rax, r9
	.p2align 5
	.p2align 4
	.p2align 3
.L95:
	vmovss	xmm0, DWORD PTR [rax]
	add	rax, 4
	vmovss	DWORD PTR [rdx], xmm0
	add	rdx, r9
	cmp	r8, rax
	jne	.L95
	inc	r10
	add	rcx, 4
	add	r8, r9
	cmp	r11, r10
	jne	.L94
.L97:
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z15transpose_blockPfPKfii"
	.def	"_Z15transpose_blockPfPKfii";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z15transpose_blockPfPKfii"
"_Z15transpose_blockPfPKfii":
.LFB14051:
	push	r15
	.seh_pushreg	r15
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
	sub	rsp, 24
	.seh_stackalloc	24
	.seh_endprologue
	mov	QWORD PTR 104[rsp], rdx
	mov	esi, r8d
	mov	r12d, r9d
	test	r8d, r8d
	jle	.L110
	movsxd	r13, r9d
	mov	r8d, r8d
	xor	ebp, ebp
	xor	r14d, r14d
	mov	r15, r13
	imul	r15, r8
	sal	r8, 2
.L105:
	lea	ebx, [r12+rbp]
	cmp	ebx, esi
	cmovg	ebx, esi
	cmp	ebx, ebp
	jle	.L100
	lea	rax, [rcx+rbp*4]
	xor	edi, edi
	mov	rdx, rbp
	mov	QWORD PTR 96[rsp], rcx
	mov	QWORD PTR 8[rsp], rax
	xor	eax, eax
	.p2align 4
	.p2align 3
.L104:
	lea	ecx, [r12+rax]
	cmp	ecx, esi
	cmovg	ecx, esi
	mov	ebp, ecx
	cmp	ecx, eax
	jle	.L101
	mov	rcx, QWORD PTR 8[rsp]
	mov	r10, QWORD PTR 104[rsp]
	sub	ebp, eax
	mov	QWORD PTR [rsp], rax
	lea	r11, [rcx+rdi*4]
	lea	rcx, [rax+r14]
	add	rcx, rbp
	neg	rbp
	lea	r9, [r10+rcx*4]
	sal	rbp, 2
	mov	r10, rdx
	.p2align 4
	.p2align 3
.L103:
	lea	rax, [r9+rbp]
	mov	rcx, r11
	.p2align 5
	.p2align 4
	.p2align 3
.L102:
	vmovss	xmm0, DWORD PTR [rax]
	add	rax, 4
	vmovss	DWORD PTR [rcx], xmm0
	add	rcx, r8
	cmp	rax, r9
	jne	.L102
	inc	r10
	add	r11, 4
	add	r9, r8
	cmp	ebx, r10d
	jg	.L103
	mov	rax, QWORD PTR [rsp]
.L101:
	add	rax, r13
	add	rdi, r15
	cmp	esi, eax
	jg	.L104
	mov	rcx, QWORD PTR 96[rsp]
	mov	rbp, rdx
.L100:
	add	rbp, r13
	add	r14, r15
	cmp	esi, ebp
	jg	.L105
.L110:
	add	rsp, 24
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z13transpose_recPfPKfi"
	.def	"_Z13transpose_recPfPKfi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z13transpose_recPfPKfi"
"_Z13transpose_recPfPKfi":
.LFB14053:
	sub	rsp, 72
	.seh_stackalloc	72
	.seh_endprologue
	xor	r9d, r9d
	mov	DWORD PTR 48[rsp], r8d
	mov	DWORD PTR 40[rsp], 0
	mov	DWORD PTR 32[rsp], r8d
	call	"_ZL18transpose_rec_implPfPKfiiiii"
	nop
	add	rsp, 72
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC8:
	.ascii "naive\0"
.LC9:
	.ascii "block\0"
.LC10:
	.ascii "rec\0"
	.align 8
.LC11:
	.ascii "done %s reps=%d b=%d chk=%.1f\12\0"
	.align 8
.LC12:
	.ascii "method,b,time_ms,eff_bw_gbs,speedup\12\0"
.LC14:
	.ascii "block %d verify failed!\12\0"
.LC17:
	.ascii "block,%d,%.2f,%.2f,%.2f\12\0"
.LC18:
	.ascii "rec verify failed!\12\0"
.LC19:
	.ascii "rec,32,%.2f,%.2f,%.2f\12\0"
.LC20:
	.ascii "naive verify failed!\12\0"
.LC21:
	.ascii "naive,0,%.2f,%.2f,1.00\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB14056:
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
	sub	rsp, 224
	.seh_stackalloc	224
	vmovaps	XMMWORD PTR 112[rsp], xmm6
	.seh_savexmm	xmm6, 112
	vmovaps	XMMWORD PTR 128[rsp], xmm7
	.seh_savexmm	xmm7, 128
	vmovaps	XMMWORD PTR 144[rsp], xmm8
	.seh_savexmm	xmm8, 144
	vmovaps	XMMWORD PTR 160[rsp], xmm9
	.seh_savexmm	xmm9, 160
	vmovaps	XMMWORD PTR 176[rsp], xmm10
	.seh_savexmm	xmm10, 176
	vmovaps	XMMWORD PTR 192[rsp], xmm11
	.seh_savexmm	xmm11, 192
	vmovaps	XMMWORD PTR 208[rsp], xmm12
	.seh_savexmm	xmm12, 208
	.seh_endprologue
	mov	edi, ecx
	mov	rbp, rdx
	call	"__main"
	call	[QWORD PTR __imp_GetCurrentThread[rip]]
	mov	rcx, rax
	mov	edx, 1
	call	[QWORD PTR __imp_SetThreadAffinityMask[rip]]
	mov	rbx, QWORD PTR __imp__aligned_malloc[rip]
	mov	edx, 64
	mov	ecx, 67108864
	call	rbx
	mov	edx, 64
	mov	rsi, rax
	mov	ecx, 67108864
	call	rbx
	mov	rbx, rax
	test	rsi, rsi
	je	.L152
	test	rax, rax
	je	.L152
	lea	rax, -4[rax]
	vpxor	xmm5, xmm5, xmm5
	sub	rax, rsi
	vmovaps	xmm6, xmm5
	cmp	rax, 24
	jbe	.L153
	vmovdqa	ymm2, YMMWORD PTR .LC0[rip]
	vbroadcastss	ymm9, DWORD PTR .LC5[rip]
	xor	eax, eax
	vmovdqa	ymm4, YMMWORD PTR .LC2[rip]
	vmovdqa	ymm8, YMMWORD PTR .LC3[rip]
	vmovdqa	ymm7, YMMWORD PTR .LC6[rip]
	.p2align 4
	.p2align 3
.L115:
	vpsllq	ymm0, ymm2, 2
	vpaddq	ymm0, ymm0, ymm2
	vpaddq	ymm3, ymm2, ymm8
	vpsllq	ymm0, ymm0, 3
	vpaddq	ymm0, ymm0, ymm2
	vpsllq	ymm0, ymm0, 7
	vpsubq	ymm0, ymm0, ymm2
	vpsllq	ymm0, ymm0, 2
	vpsubq	ymm0, ymm0, ymm2
	vpsllq	ymm1, ymm0, 5
	vpsubq	ymm0, ymm1, ymm0
	vpsllq	ymm1, ymm0, 8
	vpsubq	ymm1, ymm1, ymm0
	vpsllq	ymm0, ymm3, 2
	vpaddq	ymm0, ymm0, ymm3
	vpsllq	ymm0, ymm0, 3
	vpaddq	ymm0, ymm0, ymm3
	vpsllq	ymm1, ymm1, 4
	vpaddq	ymm1, ymm1, ymm2
	vpsllq	ymm0, ymm0, 7
	vpsubq	ymm0, ymm0, ymm3
	vpand	ymm1, ymm1, ymm4
	vpaddq	ymm2, ymm2, ymm7
	vpsllq	ymm0, ymm0, 2
	vpsubq	ymm0, ymm0, ymm3
	vpsllq	ymm10, ymm0, 5
	vpsubq	ymm10, ymm10, ymm0
	vpsllq	ymm0, ymm10, 8
	vpsubq	ymm0, ymm0, ymm10
	vpsllq	ymm0, ymm0, 4
	vpaddq	ymm0, ymm0, ymm3
	vpand	ymm0, ymm0, ymm4
	vperm2i128	ymm3, ymm1, ymm0, 32
	vperm2i128	ymm1, ymm1, ymm0, 49
	vpshufd	ymm1, ymm1, 216
	vpshufd	ymm0, ymm3, 216
	vpunpcklqdq	ymm0, ymm0, ymm1
	vcvtdq2ps	ymm0, ymm0
	vmulps	ymm0, ymm0, ymm9
	vmovups	YMMWORD PTR [rsi+rax], ymm0
	vmovups	YMMWORD PTR [rbx+rax], ymm5
	add	rax, 32
	cmp	rax, 67108864
	jne	.L115
	vzeroupper
.L116:
	cmp	edi, 1
	jle	.L117
	mov	r12, QWORD PTR 8[rbp]
	cmp	edi, 2
	jne	.L174
	mov	r13d, 10
	mov	r14d, 32
.L118:
	xor	edi, edi
	jmp	.L124
	.p2align 4
	.p2align 3
.L121:
	lea	rdx, .LC9[rip]
	mov	rcx, r12
	call	"strcmp"
	test	eax, eax
	je	.L175
	lea	rdx, .LC10[rip]
	mov	rcx, r12
	call	"strcmp"
	test	eax, eax
	je	.L176
.L122:
	inc	edi
	cmp	r13d, edi
	jle	.L120
.L124:
	lea	rdx, .LC8[rip]
	mov	rcx, r12
	call	"strcmp"
	test	eax, eax
	jne	.L121
	mov	rdx, rsi
	mov	rcx, rbx
	call	"_Z15transpose_naivePfPKfi.constprop.0"
	inc	edi
	cmp	r13d, edi
	jg	.L124
.L120:
	vcvtss2sd	xmm6, xmm6, DWORD PTR 49380[rbx]
	mov	r9d, r14d
	mov	r8d, r13d
	mov	rdx, r12
	lea	rcx, .LC11[rip]
	vmovlpd	QWORD PTR 32[rsp], xmm6
	call	__mingw_printf
.L173:
	mov	rcx, rsi
	mov	rsi, QWORD PTR __imp__aligned_free[rip]
	call	rsi
	mov	rcx, rbx
	call	rsi
	xor	eax, eax
.L112:
	vmovaps	xmm6, XMMWORD PTR 112[rsp]
	vmovaps	xmm7, XMMWORD PTR 128[rsp]
	vmovaps	xmm8, XMMWORD PTR 144[rsp]
	vmovaps	xmm9, XMMWORD PTR 160[rsp]
	vmovaps	xmm10, XMMWORD PTR 176[rsp]
	vmovaps	xmm11, XMMWORD PTR 192[rsp]
	vmovaps	xmm12, XMMWORD PTR 208[rsp]
	add	rsp, 224
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	ret
.L117:
	lea	rcx, .LC12[rip]
	mov	edi, 5
	call	__mingw_printf
	mov	r8d, 4096
	mov	rdx, rsi
	mov	rcx, rbx
	call	"_Z15transpose_naivePfPKfi"
	vmovsd	xmm9, QWORD PTR .LC1[rip]
	vmovsd	xmm7, QWORD PTR .LC13[rip]
	vmovapd	xmm10, xmm9
	vzeroupper
	.p2align 4
	.p2align 3
.L128:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	r8d, 4096
	mov	rdx, rsi
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm8, xmm0, xmm7
	call	"_Z15transpose_naivePfPKfi"
	vzeroupper
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm0, xmm0, xmm7
	vsubsd	xmm0, xmm0, xmm8
	vminsd	xmm8, xmm0, xmm10
	dec	edi
	vmovapd	xmm10, xmm8
	jne	.L128
	lea	r13, 67239936[rbx]
	xor	r8d, r8d
	mov	rcx, r13
.L129:
	mov	rdx, r8
	lea	rax, -67239936[rcx]
	sal	rdx, 14
	add	rdx, rsi
	.p2align 4
	.p2align 3
.L132:
	vmovss	xmm0, DWORD PTR [rax]
	vucomiss	xmm0, DWORD PTR [rdx]
	jp	.L130
	jne	.L130
	add	rax, 311296
	add	rdx, 76
	cmp	rax, rcx
	jne	.L132
	add	r8, 17
	lea	rcx, 68[rax]
	cmp	r8, 4097
	jne	.L129
	vmovsd	xmm10, QWORD PTR .LC15[rip]
	vmulsd	xmm1, xmm8, QWORD PTR .LC16[rip]
	lea	rcx, .LC21[rip]
	lea	r12, 48[rsp]
	lea	r14, 67256324[rbx]
	vdivsd	xmm5, xmm10, xmm8
	vmovq	rdx, xmm1
	vmovq	r8, xmm5
	vmovapd	xmm2, xmm5
	call	__mingw_printf
	vmovdqa	ymm0, YMMWORD PTR .LC22[rip]
	vmovdqu	YMMWORD PTR 48[rsp], ymm0
	vmovdqa	ymm0, YMMWORD PTR .LC23[rip]
	vmovdqu	YMMWORD PTR 80[rsp], ymm0
	vzeroupper
	.p2align 4
	.p2align 3
.L142:
	mov	ebp, DWORD PTR [r12]
	mov	rdx, rsi
	mov	rcx, rbx
	mov	edi, 5
	vmovapd	xmm12, xmm9
	mov	r8d, ebp
	call	"_Z15transpose_blockPfPKfii.constprop.0"
	.p2align 4
	.p2align 3
.L136:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	r8d, ebp
	mov	rdx, rsi
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm11, xmm0, xmm7
	call	"_Z15transpose_blockPfPKfii.constprop.0"
	vzeroupper
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm0, xmm0, xmm7
	vsubsd	xmm0, xmm0, xmm11
	vminsd	xmm1, xmm0, xmm12
	dec	edi
	vmovapd	xmm12, xmm1
	jne	.L136
	mov	r8, rsi
	mov	rcx, r13
.L137:
	lea	rax, -67239936[rcx]
	mov	rdx, r8
	.p2align 4
	.p2align 3
.L140:
	vmovss	xmm0, DWORD PTR [rax]
	vucomiss	xmm0, DWORD PTR [rdx]
	jp	.L138
	jne	.L138
	add	rax, 311296
	add	rdx, 76
	cmp	rax, rcx
	jne	.L140
	lea	rcx, 68[rax]
	add	r8, 278528
	cmp	rcx, r14
	jne	.L137
	vdivsd	xmm5, xmm10, xmm1
	mov	edx, ebp
	lea	rcx, .LC17[rip]
	add	r12, 4
	vmovq	r9, xmm5
	vmulsd	xmm5, xmm1, QWORD PTR .LC16[rip]
	vdivsd	xmm1, xmm8, xmm1
	vmovq	xmm3, r9
	vmovq	r8, xmm5
	vmovapd	xmm2, xmm5
	vmovsd	QWORD PTR 32[rsp], xmm1
	call	__mingw_printf
	lea	rax, 112[rsp]
	cmp	r12, rax
	jne	.L142
	mov	r8d, 4096
	mov	rdx, rsi
	mov	rcx, rbx
	mov	edi, 5
	call	"_Z13transpose_recPfPKfi"
	.p2align 4
	.p2align 3
.L145:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	r8d, 4096
	mov	rdx, rsi
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm11, xmm0, xmm7
	call	"_Z13transpose_recPfPKfi"
	vzeroupper
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm0, xmm0, xmm7
	vsubsd	xmm0, xmm0, xmm11
	vminsd	xmm1, xmm0, xmm9
	dec	edi
	vmovapd	xmm9, xmm1
	jne	.L145
	xor	ecx, ecx
.L146:
	mov	rdx, rcx
	lea	rax, -67239936[r13]
	sal	rdx, 14
	add	rdx, rsi
	.p2align 4
	.p2align 3
.L149:
	vmovss	xmm0, DWORD PTR [rax]
	vucomiss	xmm0, DWORD PTR [rdx]
	jp	.L147
	jne	.L147
	add	rax, 311296
	add	rdx, 76
	cmp	r13, rax
	jne	.L149
	add	rcx, 17
	add	r13, 68
	cmp	rcx, 4097
	jne	.L146
	vdivsd	xmm6, xmm8, xmm1
	lea	rcx, .LC19[rip]
	vmovq	r9, xmm6
	vdivsd	xmm6, xmm10, xmm1
	vmulsd	xmm1, xmm1, QWORD PTR .LC16[rip]
	vmovq	xmm3, r9
	vmovq	rdx, xmm1
	vmovq	r8, xmm6
	vmovapd	xmm2, xmm6
	call	__mingw_printf
	jmp	.L173
	.p2align 4
	.p2align 3
.L175:
	mov	r8d, r14d
	mov	rdx, rsi
	mov	rcx, rbx
	call	"_Z15transpose_blockPfPKfii.constprop.0"
	jmp	.L122
.L176:
	mov	rdx, rsi
	mov	rcx, rbx
	call	"_Z13transpose_recPfPKfi.constprop.0"
	jmp	.L122
.L152:
	mov	eax, 1
	jmp	.L112
.L174:
	mov	rcx, QWORD PTR 16[rbp]
	mov	r14d, 32
	call	"atoi"
	mov	r13d, eax
	cmp	edi, 3
	je	.L119
	mov	rcx, QWORD PTR 24[rbp]
	call	"atoi"
	mov	r14d, eax
.L119:
	test	r13d, r13d
	jg	.L118
	jmp	.L120
.L153:
	vmovss	xmm1, DWORD PTR .LC5[rip]
	xor	edx, edx
	xor	eax, eax
	mov	r8d, 2654435761
	.p2align 6
	.p2align 4
	.p2align 3
.L114:
	movzx	ecx, dx
	add	rdx, r8
	vcvtsi2ss	xmm0, xmm6, rcx
	vmulss	xmm0, xmm0, xmm1
	vmovss	DWORD PTR [rsi+rax*4], xmm0
	mov	DWORD PTR [rbx+rax*4], 0x00000000
	inc	rax
	cmp	rax, 16777216
	jne	.L114
	jmp	.L116
.L138:
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
	mov	r8d, ebp
	lea	rdx, .LC14[rip]
	mov	rcx, rax
	call	__mingw_fprintf
.L151:
	mov	eax, 2
	jmp	.L112
.L130:
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
	lea	rdx, .LC20[rip]
	mov	rcx, rax
	call	__mingw_fprintf
	jmp	.L151
.L147:
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
	lea	rdx, .LC18[rip]
	mov	rcx, rax
	call	__mingw_fprintf
	jmp	.L151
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
	.align 32
.LC2:
	.quad	65535
	.quad	65535
	.quad	65535
	.quad	65535
	.align 32
.LC3:
	.quad	4
	.quad	4
	.quad	4
	.quad	4
	.align 4
.LC5:
	.long	981668463
	.align 32
.LC6:
	.quad	8
	.quad	8
	.quad	8
	.quad	8
	.align 8
.LC13:
	.long	0
	.long	1104006501
	.align 8
.LC15:
	.long	-400107883
	.long	1069624843
	.align 8
.LC16:
	.long	0
	.long	1083129856
	.align 32
.LC22:
	.long	4
	.long	8
	.long	13
	.long	16
	.long	24
	.long	32
	.long	37
	.long	48
	.align 32
.LC23:
	.long	64
	.long	96
	.long	100
	.long	128
	.long	192
	.long	256
	.long	300
	.long	512
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"strcmp";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
	.def	"atoi";	.scl	2;	.type	32;	.endef
