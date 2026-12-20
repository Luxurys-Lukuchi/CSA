	.file	"mlp.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.def	"_Z9chase_mlpILi1EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi1EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi1EEyPK4NodePjy.constprop.0":
.LFB14767:
	.seh_endprologue
	mov	eax, DWORD PTR [rdx]
	mov	r8d, 2000000
	.p2align 4
	.p2align 4
	.p2align 3
.L2:
	sal	rax, 6
	dec	r8
	mov	eax, DWORD PTR [rcx+rax]
	jne	.L2
	mov	DWORD PTR [rdx], eax
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi1EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi1EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi1EEyPK4NodePjy.constprop.1":
.LFB14768:
	.seh_endprologue
	mov	r8d, 50000
	xor	eax, eax
	.p2align 4
	.p2align 4
	.p2align 3
.L6:
	sal	rax, 6
	dec	r8
	mov	eax, DWORD PTR [rcx+rax]
	jne	.L6
	mov	DWORD PTR [rdx], eax
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi2EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi2EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi2EEyPK4NodePjy.constprop.0":
.LFB14769:
	.seh_endprologue
	mov	eax, DWORD PTR [rdx]
	mov	r8d, DWORD PTR 4[rdx]
	mov	r9d, 2000000
	.p2align 5
	.p2align 4
	.p2align 3
.L9:
	sal	rax, 6
	sal	r8, 6
	dec	r9
	mov	eax, DWORD PTR [rcx+rax]
	mov	r8d, DWORD PTR [rcx+r8]
	jne	.L9
	mov	DWORD PTR [rdx], eax
	add	rax, r8
	mov	DWORD PTR 4[rdx], r8d
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi2EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi2EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi2EEyPK4NodePjy.constprop.1":
.LFB14770:
	.seh_endprologue
	mov	eax, DWORD PTR [rdx]
	mov	r8d, DWORD PTR 4[rdx]
	mov	r9d, 50000
	.p2align 5
	.p2align 4
	.p2align 3
.L12:
	sal	rax, 6
	sal	r8, 6
	dec	r9
	mov	eax, DWORD PTR [rcx+rax]
	mov	r8d, DWORD PTR [rcx+r8]
	jne	.L12
	mov	DWORD PTR [rdx], eax
	add	rax, r8
	mov	DWORD PTR 4[rdx], r8d
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi4EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi4EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi4EEyPK4NodePjy.constprop.0":
.LFB14771:
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	.seh_endprologue
	mov	r8, QWORD PTR [rdx]
	mov	r11, rcx
	mov	rcx, QWORD PTR 8[rdx]
	mov	r10, rdx
	mov	eax, r8d
	mov	edx, 2000000
	shr	r8, 32
	mov	r9d, ecx
	shr	rcx, 32
	.p2align 6
	.p2align 4
	.p2align 3
.L15:
	mov	r8d, r8d
	mov	ecx, ecx
	sal	rax, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	dec	rdx
	mov	eax, DWORD PTR [r11+rax]
	mov	r8d, DWORD PTR [r11+r8]
	mov	r9d, DWORD PTR [r11+r9]
	mov	ecx, DWORD PTR [r11+rcx]
	jne	.L15
	mov	r11d, eax
	sal	r8, 32
	xor	esi, esi
	sal	rcx, 32
	or	r8, r11
	movabs	r11, -4294967296
	mov	rbx, r8
	mov	r8, rsi
	and	r8, r11
	vmovq	xmm2, rbx
	or	r8, r9
	mov	edx, r8d
	or	rdx, rcx
	vpinsrq	xmm0, xmm2, rdx, 1
	vmovdqu	XMMWORD PTR [r10], xmm0
	vpsrldq	xmm1, xmm0, 8
	vpmovzxdq	xmm0, xmm0
	vpmovzxdq	xmm1, xmm1
	vpaddq	xmm0, xmm1, xmm0
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	pop	rbx
	pop	rsi
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi4EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi4EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi4EEyPK4NodePjy.constprop.1":
.LFB14772:
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	.seh_endprologue
	mov	r8, QWORD PTR [rdx]
	mov	r11, rcx
	mov	rcx, QWORD PTR 8[rdx]
	mov	r10, rdx
	mov	eax, r8d
	mov	edx, 50000
	shr	r8, 32
	mov	r9d, ecx
	shr	rcx, 32
	.p2align 6
	.p2align 4
	.p2align 3
.L18:
	mov	r8d, r8d
	mov	ecx, ecx
	sal	rax, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	dec	rdx
	mov	eax, DWORD PTR [r11+rax]
	mov	r8d, DWORD PTR [r11+r8]
	mov	r9d, DWORD PTR [r11+r9]
	mov	ecx, DWORD PTR [r11+rcx]
	jne	.L18
	mov	r11d, eax
	sal	r8, 32
	xor	esi, esi
	sal	rcx, 32
	or	r8, r11
	movabs	r11, -4294967296
	mov	rbx, r8
	mov	r8, rsi
	and	r8, r11
	vmovq	xmm2, rbx
	or	r8, r9
	mov	edx, r8d
	or	rdx, rcx
	vpinsrq	xmm0, xmm2, rdx, 1
	vmovdqu	XMMWORD PTR [r10], xmm0
	vpsrldq	xmm1, xmm0, 8
	vpmovzxdq	xmm0, xmm0
	vpmovzxdq	xmm1, xmm1
	vpaddq	xmm0, xmm1, xmm0
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	pop	rbx
	pop	rsi
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi6EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi6EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi6EEyPK4NodePjy.constprop.0":
.LFB14773:
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 40
	.seh_stackalloc	40
	.seh_endprologue
	vmovdqu	xmm0, XMMWORD PTR [rdx]
	mov	ebx, 2000000
	mov	rsi, rdx
	mov	rdx, QWORD PTR 16[rdx]
	mov	r8, rcx
	vmovdqa	XMMWORD PTR [rsp], xmm0
	mov	r11d, DWORD PTR 4[rsp]
	mov	r10d, DWORD PTR 8[rsp]
	mov	QWORD PTR 16[rsp], rdx
	mov	ecx, edx
	vmovd	eax, xmm0
	shr	rdx, 32
	mov	r9d, DWORD PTR 12[rsp]
	.p2align 6
	.p2align 4
	.p2align 3
.L21:
	mov	edx, edx
	sal	rax, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	rcx, 6
	sal	rdx, 6
	dec	rbx
	mov	eax, DWORD PTR [r8+rax]
	mov	r11d, DWORD PTR [r8+r11]
	mov	r10d, DWORD PTR [r8+r10]
	mov	r9d, DWORD PTR [r8+r9]
	mov	ecx, DWORD PTR [r8+rcx]
	mov	edx, DWORD PTR [r8+rdx]
	jne	.L21
	mov	DWORD PTR [rsp], eax
	mov	DWORD PTR 4[rsp], r11d
	mov	DWORD PTR 8[rsp], r10d
	mov	DWORD PTR 12[rsp], r9d
	mov	DWORD PTR 16[rsi], ecx
	add	rcx, rdx
	mov	DWORD PTR 20[rsi], edx
	vmovdqa	xmm1, XMMWORD PTR [rsp]
	vmovdqu	XMMWORD PTR [rsi], xmm1
	vpsrldq	xmm0, xmm1, 8
	vpmovzxdq	xmm1, xmm1
	vpmovzxdq	xmm0, xmm0
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	add	rax, rcx
	add	rsp, 40
	pop	rbx
	pop	rsi
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi6EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi6EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi6EEyPK4NodePjy.constprop.1":
.LFB14774:
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 40
	.seh_stackalloc	40
	.seh_endprologue
	vmovdqu	xmm0, XMMWORD PTR [rdx]
	mov	ebx, 50000
	mov	rsi, rdx
	mov	rdx, QWORD PTR 16[rdx]
	mov	r8, rcx
	vmovdqa	XMMWORD PTR [rsp], xmm0
	mov	r11d, DWORD PTR 4[rsp]
	mov	r10d, DWORD PTR 8[rsp]
	mov	QWORD PTR 16[rsp], rdx
	mov	ecx, edx
	vmovd	eax, xmm0
	shr	rdx, 32
	mov	r9d, DWORD PTR 12[rsp]
	.p2align 6
	.p2align 4
	.p2align 3
.L24:
	mov	edx, edx
	sal	rax, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	rcx, 6
	sal	rdx, 6
	dec	rbx
	mov	eax, DWORD PTR [r8+rax]
	mov	r11d, DWORD PTR [r8+r11]
	mov	r10d, DWORD PTR [r8+r10]
	mov	r9d, DWORD PTR [r8+r9]
	mov	ecx, DWORD PTR [r8+rcx]
	mov	edx, DWORD PTR [r8+rdx]
	jne	.L24
	mov	DWORD PTR [rsp], eax
	mov	DWORD PTR 4[rsp], r11d
	mov	DWORD PTR 8[rsp], r10d
	mov	DWORD PTR 12[rsp], r9d
	mov	DWORD PTR 16[rsi], ecx
	add	rcx, rdx
	mov	DWORD PTR 20[rsi], edx
	vmovdqa	xmm1, XMMWORD PTR [rsp]
	vmovdqu	XMMWORD PTR [rsi], xmm1
	vpsrldq	xmm0, xmm1, 8
	vpmovzxdq	xmm1, xmm1
	vpmovzxdq	xmm0, xmm0
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	add	rax, rcx
	add	rsp, 40
	pop	rbx
	pop	rsi
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi8EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi8EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi8EEyPK4NodePjy.constprop.0":
.LFB14775:
	push	rbp
	.seh_pushreg	rbp
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 40
	.seh_stackalloc	40
	.seh_endprologue
	mov	edi, 2000000
	mov	rbp, rdx
	mov	rax, rcx
	mov	edx, DWORD PTR 28[rdx]
	mov	ecx, DWORD PTR 24[rbp]
	mov	r8d, DWORD PTR 20[rbp]
	mov	r9d, DWORD PTR 16[rbp]
	mov	r10d, DWORD PTR 12[rbp]
	mov	r11d, DWORD PTR 8[rbp]
	mov	ebx, DWORD PTR 4[rbp]
	mov	esi, DWORD PTR 0[rbp]
	.p2align 4
	.p2align 3
.L27:
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	dec	rdi
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	edx, DWORD PTR [rax+rdx]
	jne	.L27
	mov	DWORD PTR [rsp], esi
	mov	DWORD PTR 4[rsp], ebx
	mov	DWORD PTR 8[rsp], r11d
	mov	DWORD PTR 12[rsp], r10d
	mov	DWORD PTR 16[rsp], r9d
	mov	DWORD PTR 20[rsp], r8d
	mov	DWORD PTR 24[rsp], ecx
	mov	DWORD PTR 28[rsp], edx
	vmovdqu	ymm0, YMMWORD PTR [rsp]
	vextracti128	xmm1, ymm0, 0x1
	vmovdqu	YMMWORD PTR 0[rbp], ymm0
	vpmovzxdq	ymm0, xmm0
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm1, ymm1, ymm0
	vextracti128	xmm0, ymm1, 0x1
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 40
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi8EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi8EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi8EEyPK4NodePjy.constprop.1":
.LFB14776:
	push	rbp
	.seh_pushreg	rbp
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 40
	.seh_stackalloc	40
	.seh_endprologue
	mov	edi, 50000
	mov	rbp, rdx
	mov	rax, rcx
	mov	edx, DWORD PTR 28[rdx]
	mov	ecx, DWORD PTR 24[rbp]
	mov	r8d, DWORD PTR 20[rbp]
	mov	r9d, DWORD PTR 16[rbp]
	mov	r10d, DWORD PTR 12[rbp]
	mov	r11d, DWORD PTR 8[rbp]
	mov	ebx, DWORD PTR 4[rbp]
	mov	esi, DWORD PTR 0[rbp]
	.p2align 4
	.p2align 3
.L30:
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	dec	rdi
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	edx, DWORD PTR [rax+rdx]
	jne	.L30
	mov	DWORD PTR [rsp], esi
	mov	DWORD PTR 4[rsp], ebx
	mov	DWORD PTR 8[rsp], r11d
	mov	DWORD PTR 12[rsp], r10d
	mov	DWORD PTR 16[rsp], r9d
	mov	DWORD PTR 20[rsp], r8d
	mov	DWORD PTR 24[rsp], ecx
	mov	DWORD PTR 28[rsp], edx
	vmovdqu	ymm0, YMMWORD PTR [rsp]
	vextracti128	xmm1, ymm0, 0x1
	vmovdqu	YMMWORD PTR 0[rbp], ymm0
	vpmovzxdq	ymm0, xmm0
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm1, ymm1, ymm0
	vextracti128	xmm0, ymm1, 0x1
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 40
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi10EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi10EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi10EEyPK4NodePjy.constprop.0":
.LFB14777:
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
	sub	rsp, 56
	.seh_stackalloc	56
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR [rdx]
	mov	r12d, 2000000
	mov	r13, rdx
	mov	rax, rcx
	mov	rcx, QWORD PTR 16[rdx]
	mov	rdx, QWORD PTR 24[rdx]
	mov	QWORD PTR 8[rsp], r9
	mov	QWORD PTR [rsp], r8
	mov	edi, DWORD PTR 8[rsp]
	mov	ebp, DWORD PTR 4[rsp]
	mov	esi, DWORD PTR 12[rsp]
	mov	QWORD PTR 24[rsp], rdx
	mov	rdx, QWORD PTR 32[r13]
	mov	QWORD PTR 16[rsp], rcx
	mov	r10d, DWORD PTR 24[rsp]
	mov	ebx, DWORD PTR 16[rsp]
	mov	r11d, DWORD PTR 20[rsp]
	mov	r9d, DWORD PTR 28[rsp]
	mov	QWORD PTR 32[rsp], rdx
	mov	ecx, edx
	shr	rdx, 32
	.p2align 4
	.p2align 3
.L33:
	mov	r8d, r8d
	mov	edx, edx
	sal	rbp, 6
	sal	rdi, 6
	sal	r8, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	rcx, 6
	sal	rdx, 6
	dec	r12
	mov	r8d, DWORD PTR [rax+r8]
	mov	ebp, DWORD PTR [rax+rbp]
	mov	edi, DWORD PTR [rax+rdi]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	edx, DWORD PTR [rax+rdx]
	jne	.L33
	mov	DWORD PTR [rsp], r8d
	mov	DWORD PTR 4[rsp], ebp
	mov	DWORD PTR 8[rsp], edi
	mov	eax, ecx
	mov	DWORD PTR 12[rsp], esi
	mov	DWORD PTR 16[rsp], ebx
	mov	DWORD PTR 20[rsp], r11d
	add	rax, rdx
	mov	DWORD PTR 24[rsp], r10d
	mov	DWORD PTR 28[rsp], r9d
	mov	DWORD PTR 32[r13], ecx
	mov	DWORD PTR 36[r13], edx
	vmovdqu	ymm0, YMMWORD PTR [rsp]
	vextracti128	xmm1, ymm0, 0x1
	vmovdqu	YMMWORD PTR 0[r13], ymm0
	vpmovzxdq	ymm0, xmm0
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm1, ymm1, ymm0
	vextracti128	xmm0, ymm1, 0x1
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	r8, xmm0
	add	rax, r8
	vzeroupper
	add	rsp, 56
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi10EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi10EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi10EEyPK4NodePjy.constprop.1":
.LFB14778:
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
	sub	rsp, 56
	.seh_stackalloc	56
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR [rdx]
	mov	r12d, 50000
	mov	r13, rdx
	mov	rax, rcx
	mov	rcx, QWORD PTR 16[rdx]
	mov	rdx, QWORD PTR 24[rdx]
	mov	QWORD PTR 8[rsp], r9
	mov	QWORD PTR [rsp], r8
	mov	edi, DWORD PTR 8[rsp]
	mov	ebp, DWORD PTR 4[rsp]
	mov	esi, DWORD PTR 12[rsp]
	mov	QWORD PTR 24[rsp], rdx
	mov	rdx, QWORD PTR 32[r13]
	mov	QWORD PTR 16[rsp], rcx
	mov	r10d, DWORD PTR 24[rsp]
	mov	ebx, DWORD PTR 16[rsp]
	mov	r11d, DWORD PTR 20[rsp]
	mov	r9d, DWORD PTR 28[rsp]
	mov	QWORD PTR 32[rsp], rdx
	mov	ecx, edx
	shr	rdx, 32
	.p2align 4
	.p2align 3
.L36:
	mov	r8d, r8d
	mov	edx, edx
	sal	rbp, 6
	sal	rdi, 6
	sal	r8, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	rcx, 6
	sal	rdx, 6
	dec	r12
	mov	r8d, DWORD PTR [rax+r8]
	mov	ebp, DWORD PTR [rax+rbp]
	mov	edi, DWORD PTR [rax+rdi]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	edx, DWORD PTR [rax+rdx]
	jne	.L36
	mov	DWORD PTR [rsp], r8d
	mov	DWORD PTR 4[rsp], ebp
	mov	DWORD PTR 8[rsp], edi
	mov	eax, ecx
	mov	DWORD PTR 12[rsp], esi
	mov	DWORD PTR 16[rsp], ebx
	mov	DWORD PTR 20[rsp], r11d
	add	rax, rdx
	mov	DWORD PTR 24[rsp], r10d
	mov	DWORD PTR 28[rsp], r9d
	mov	DWORD PTR 32[r13], ecx
	mov	DWORD PTR 36[r13], edx
	vmovdqu	ymm0, YMMWORD PTR [rsp]
	vextracti128	xmm1, ymm0, 0x1
	vmovdqu	YMMWORD PTR 0[r13], ymm0
	vpmovzxdq	ymm0, xmm0
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm1, ymm1, ymm0
	vextracti128	xmm0, ymm1, 0x1
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	r8, xmm0
	add	rax, r8
	vzeroupper
	add	rsp, 56
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi12EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi12EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi12EEyPK4NodePjy.constprop.0":
.LFB14779:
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
	sub	rsp, 56
	.seh_stackalloc	56
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r14d, 2000000
	mov	r15, rdx
	mov	rax, rcx
	mov	rcx, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 24[rdx]
	vmovdqu	xmm0, XMMWORD PTR 32[r15]
	mov	QWORD PTR 8[rsp], r9
	mov	QWORD PTR 16[rsp], r8
	mov	r12d, DWORD PTR 8[rsp]
	mov	ebp, DWORD PTR 12[rsp]
	mov	edi, DWORD PTR 16[rsp]
	mov	QWORD PTR 24[rsp], rdx
	mov	QWORD PTR [rsp], rcx
	mov	esi, DWORD PTR 20[rsp]
	mov	r13d, DWORD PTR 4[rsp]
	mov	ebx, DWORD PTR 24[rsp]
	mov	r11d, DWORD PTR 28[rsp]
	vmovdqa	XMMWORD PTR 32[rsp], xmm0
	mov	r10d, DWORD PTR 36[rsp]
	mov	r9d, DWORD PTR 40[rsp]
	vmovd	edx, xmm0
	mov	r8d, DWORD PTR 44[rsp]
	.p2align 4
	.p2align 3
.L39:
	mov	ecx, ecx
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	sal	rcx, 6
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	rdx, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	dec	r14
	mov	ecx, DWORD PTR [rax+rcx]
	mov	r13d, DWORD PTR [rax+r13]
	mov	r12d, DWORD PTR [rax+r12]
	mov	ebp, DWORD PTR [rax+rbp]
	mov	edi, DWORD PTR [rax+rdi]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	edx, DWORD PTR [rax+rdx]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	jne	.L39
	mov	DWORD PTR [rsp], ecx
	mov	DWORD PTR 4[rsp], r13d
	mov	DWORD PTR 8[rsp], r12d
	mov	DWORD PTR 12[rsp], ebp
	mov	DWORD PTR 16[rsp], edi
	mov	DWORD PTR 20[rsp], esi
	mov	DWORD PTR 24[rsp], ebx
	mov	DWORD PTR 28[rsp], r11d
	mov	DWORD PTR 32[rsp], edx
	mov	DWORD PTR 36[rsp], r10d
	mov	DWORD PTR 40[rsp], r9d
	mov	DWORD PTR 44[rsp], r8d
	vmovdqu	ymm0, YMMWORD PTR [rsp]
	vextracti128	xmm1, ymm0, 0x1
	vpmovzxdq	ymm2, xmm0
	vmovdqu	YMMWORD PTR [r15], ymm0
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm1, ymm1, ymm2
	vmovdqa	xmm2, XMMWORD PTR 32[rsp]
	vmovdqu	XMMWORD PTR 32[r15], xmm2
	vpsrldq	xmm0, xmm2, 8
	vpmovzxdq	xmm2, xmm2
	vpmovzxdq	xmm0, xmm0
	vpaddq	xmm0, xmm0, xmm2
	vpaddq	xmm0, xmm0, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 56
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
	.def	"_Z9chase_mlpILi12EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi12EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi12EEyPK4NodePjy.constprop.1":
.LFB14780:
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
	sub	rsp, 56
	.seh_stackalloc	56
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r14d, 50000
	mov	r15, rdx
	mov	rax, rcx
	mov	rcx, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 24[rdx]
	vmovdqu	xmm0, XMMWORD PTR 32[r15]
	mov	QWORD PTR 8[rsp], r9
	mov	QWORD PTR 16[rsp], r8
	mov	r12d, DWORD PTR 8[rsp]
	mov	ebp, DWORD PTR 12[rsp]
	mov	edi, DWORD PTR 16[rsp]
	mov	QWORD PTR 24[rsp], rdx
	mov	QWORD PTR [rsp], rcx
	mov	esi, DWORD PTR 20[rsp]
	mov	r13d, DWORD PTR 4[rsp]
	mov	ebx, DWORD PTR 24[rsp]
	mov	r11d, DWORD PTR 28[rsp]
	vmovdqa	XMMWORD PTR 32[rsp], xmm0
	mov	r10d, DWORD PTR 36[rsp]
	mov	r9d, DWORD PTR 40[rsp]
	vmovd	edx, xmm0
	mov	r8d, DWORD PTR 44[rsp]
	.p2align 4
	.p2align 3
.L42:
	mov	ecx, ecx
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	sal	rcx, 6
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	rdx, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	dec	r14
	mov	ecx, DWORD PTR [rax+rcx]
	mov	r13d, DWORD PTR [rax+r13]
	mov	r12d, DWORD PTR [rax+r12]
	mov	ebp, DWORD PTR [rax+rbp]
	mov	edi, DWORD PTR [rax+rdi]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	edx, DWORD PTR [rax+rdx]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	jne	.L42
	mov	DWORD PTR [rsp], ecx
	mov	DWORD PTR 4[rsp], r13d
	mov	DWORD PTR 8[rsp], r12d
	mov	DWORD PTR 12[rsp], ebp
	mov	DWORD PTR 16[rsp], edi
	mov	DWORD PTR 20[rsp], esi
	mov	DWORD PTR 24[rsp], ebx
	mov	DWORD PTR 28[rsp], r11d
	mov	DWORD PTR 32[rsp], edx
	mov	DWORD PTR 36[rsp], r10d
	mov	DWORD PTR 40[rsp], r9d
	mov	DWORD PTR 44[rsp], r8d
	vmovdqu	ymm0, YMMWORD PTR [rsp]
	vextracti128	xmm1, ymm0, 0x1
	vpmovzxdq	ymm2, xmm0
	vmovdqu	YMMWORD PTR [r15], ymm0
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm1, ymm1, ymm2
	vmovdqa	xmm2, XMMWORD PTR 32[rsp]
	vmovdqu	XMMWORD PTR 32[r15], xmm2
	vpsrldq	xmm0, xmm2, 8
	vpmovzxdq	xmm2, xmm2
	vpmovzxdq	xmm0, xmm0
	vpaddq	xmm0, xmm0, xmm2
	vpaddq	xmm0, xmm0, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 56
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
	.def	"_Z9chase_mlpILi16EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi16EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi16EEyPK4NodePjy.constprop.0":
.LFB14781:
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
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r15, rdx
	mov	rax, rcx
	mov	rcx, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 24[rdx]
	mov	QWORD PTR 48[rsp], r8
	mov	r8, QWORD PTR 56[r15]
	mov	QWORD PTR 40[rsp], r9
	mov	r10, QWORD PTR 40[r15]
	mov	r9, QWORD PTR 48[r15]
	mov	r13d, DWORD PTR 40[rsp]
	mov	QWORD PTR 56[rsp], rdx
	mov	rdx, QWORD PTR 32[r15]
	mov	QWORD PTR 32[rsp], rcx
	mov	DWORD PTR 16[rsp], ecx
	mov	QWORD PTR 88[rsp], r8
	mov	QWORD PTR 72[rsp], r10
	mov	QWORD PTR 80[rsp], r9
	mov	r14d, DWORD PTR 36[rsp]
	mov	r12d, DWORD PTR 44[rsp]
	mov	QWORD PTR 64[rsp], rdx
	mov	DWORD PTR 12[rsp], edx
	mov	edx, DWORD PTR 88[rsp]
	mov	ebp, DWORD PTR 48[rsp]
	mov	edi, DWORD PTR 52[rsp]
	mov	esi, DWORD PTR 56[rsp]
	mov	ebx, DWORD PTR 60[rsp]
	mov	r11d, DWORD PTR 68[rsp]
	mov	r10d, DWORD PTR 72[rsp]
	mov	DWORD PTR 20[rsp], edx
	mov	r9d, DWORD PTR 76[rsp]
	mov	r8d, DWORD PTR 80[rsp]
	mov	ecx, DWORD PTR 84[rsp]
	mov	edx, DWORD PTR 92[rsp]
	mov	QWORD PTR 24[rsp], 2000000
	mov	QWORD PTR 184[rsp], r15
	.p2align 4
	.p2align 3
.L45:
	sal	r14, 6
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	mov	r15d, DWORD PTR 16[rsp]
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	r13d, DWORD PTR [rax+r13]
	mov	r12d, DWORD PTR [rax+r12]
	mov	ebp, DWORD PTR [rax+rbp]
	sal	r15, 6
	mov	edi, DWORD PTR [rax+rdi]
	mov	esi, DWORD PTR [rax+rsi]
	mov	r15d, DWORD PTR [rax+r15]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	edx, DWORD PTR [rax+rdx]
	mov	DWORD PTR 16[rsp], r15d
	mov	r15d, DWORD PTR 12[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 12[rsp], r15d
	mov	r15d, DWORD PTR 20[rsp]
	sal	r15, 6
	dec	QWORD PTR 24[rsp]
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 20[rsp], r15d
	jne	.L45
	mov	eax, DWORD PTR 16[rsp]
	mov	DWORD PTR 36[rsp], r14d
	mov	DWORD PTR 40[rsp], r13d
	mov	DWORD PTR 44[rsp], r12d
	mov	DWORD PTR 48[rsp], ebp
	mov	DWORD PTR 52[rsp], edi
	mov	DWORD PTR 56[rsp], esi
	mov	DWORD PTR 60[rsp], ebx
	mov	DWORD PTR 68[rsp], r11d
	mov	DWORD PTR 72[rsp], r10d
	mov	DWORD PTR 76[rsp], r9d
	mov	DWORD PTR 80[rsp], r8d
	mov	DWORD PTR 84[rsp], ecx
	mov	DWORD PTR 32[rsp], eax
	mov	DWORD PTR 92[rsp], edx
	vmovdqu	ymm0, YMMWORD PTR 32[rsp]
	mov	eax, DWORD PTR 12[rsp]
	mov	r15, QWORD PTR 184[rsp]
	mov	DWORD PTR 64[rsp], eax
	mov	eax, DWORD PTR 20[rsp]
	vmovdqu	YMMWORD PTR [r15], ymm0
	mov	DWORD PTR 88[rsp], eax
	vpmovzxdq	ymm2, xmm0
	vextracti128	xmm1, ymm0, 0x1
	vpmovzxdq	ymm1, xmm1
	vmovdqu	ymm0, YMMWORD PTR 64[rsp]
	vpaddq	ymm2, ymm2, ymm1
	vmovdqu	YMMWORD PTR 32[r15], ymm0
	vpmovzxdq	ymm1, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vpaddq	ymm1, ymm1, ymm2
	vpmovzxdq	ymm0, xmm0
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm0, 0x1
	vpaddq	xmm0, xmm1, xmm0
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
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
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi16EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi16EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi16EEyPK4NodePjy.constprop.1":
.LFB14782:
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
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r15, rdx
	mov	rax, rcx
	mov	rcx, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 24[rdx]
	mov	QWORD PTR 48[rsp], r8
	mov	r8, QWORD PTR 56[r15]
	mov	QWORD PTR 40[rsp], r9
	mov	r10, QWORD PTR 40[r15]
	mov	r9, QWORD PTR 48[r15]
	mov	r13d, DWORD PTR 40[rsp]
	mov	QWORD PTR 56[rsp], rdx
	mov	rdx, QWORD PTR 32[r15]
	mov	QWORD PTR 32[rsp], rcx
	mov	DWORD PTR 16[rsp], ecx
	mov	QWORD PTR 88[rsp], r8
	mov	QWORD PTR 72[rsp], r10
	mov	QWORD PTR 80[rsp], r9
	mov	r14d, DWORD PTR 36[rsp]
	mov	r12d, DWORD PTR 44[rsp]
	mov	QWORD PTR 64[rsp], rdx
	mov	DWORD PTR 12[rsp], edx
	mov	edx, DWORD PTR 88[rsp]
	mov	ebp, DWORD PTR 48[rsp]
	mov	edi, DWORD PTR 52[rsp]
	mov	esi, DWORD PTR 56[rsp]
	mov	ebx, DWORD PTR 60[rsp]
	mov	r11d, DWORD PTR 68[rsp]
	mov	r10d, DWORD PTR 72[rsp]
	mov	DWORD PTR 20[rsp], edx
	mov	r9d, DWORD PTR 76[rsp]
	mov	r8d, DWORD PTR 80[rsp]
	mov	ecx, DWORD PTR 84[rsp]
	mov	edx, DWORD PTR 92[rsp]
	mov	QWORD PTR 24[rsp], 50000
	mov	QWORD PTR 184[rsp], r15
	.p2align 4
	.p2align 3
.L48:
	sal	r14, 6
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	mov	r15d, DWORD PTR 16[rsp]
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	r13d, DWORD PTR [rax+r13]
	mov	r12d, DWORD PTR [rax+r12]
	mov	ebp, DWORD PTR [rax+rbp]
	sal	r15, 6
	mov	edi, DWORD PTR [rax+rdi]
	mov	esi, DWORD PTR [rax+rsi]
	mov	r15d, DWORD PTR [rax+r15]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	edx, DWORD PTR [rax+rdx]
	mov	DWORD PTR 16[rsp], r15d
	mov	r15d, DWORD PTR 12[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 12[rsp], r15d
	mov	r15d, DWORD PTR 20[rsp]
	sal	r15, 6
	dec	QWORD PTR 24[rsp]
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 20[rsp], r15d
	jne	.L48
	mov	eax, DWORD PTR 16[rsp]
	mov	DWORD PTR 36[rsp], r14d
	mov	DWORD PTR 40[rsp], r13d
	mov	DWORD PTR 44[rsp], r12d
	mov	DWORD PTR 48[rsp], ebp
	mov	DWORD PTR 52[rsp], edi
	mov	DWORD PTR 56[rsp], esi
	mov	DWORD PTR 60[rsp], ebx
	mov	DWORD PTR 68[rsp], r11d
	mov	DWORD PTR 72[rsp], r10d
	mov	DWORD PTR 76[rsp], r9d
	mov	DWORD PTR 80[rsp], r8d
	mov	DWORD PTR 84[rsp], ecx
	mov	DWORD PTR 32[rsp], eax
	mov	DWORD PTR 92[rsp], edx
	vmovdqu	ymm0, YMMWORD PTR 32[rsp]
	mov	eax, DWORD PTR 12[rsp]
	mov	r15, QWORD PTR 184[rsp]
	mov	DWORD PTR 64[rsp], eax
	mov	eax, DWORD PTR 20[rsp]
	vmovdqu	YMMWORD PTR [r15], ymm0
	mov	DWORD PTR 88[rsp], eax
	vpmovzxdq	ymm2, xmm0
	vextracti128	xmm1, ymm0, 0x1
	vpmovzxdq	ymm1, xmm1
	vmovdqu	ymm0, YMMWORD PTR 64[rsp]
	vpaddq	ymm2, ymm2, ymm1
	vmovdqu	YMMWORD PTR 32[r15], ymm0
	vpmovzxdq	ymm1, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vpaddq	ymm1, ymm1, ymm2
	vpmovzxdq	ymm0, xmm0
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm0, 0x1
	vpaddq	xmm0, xmm1, xmm0
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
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
	.seh_endproc
	.p2align 4
	.def	"_Z9chase_mlpILi20EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi20EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi20EEyPK4NodePjy.constprop.0":
.LFB14783:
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
	sub	rsp, 136
	.seh_stackalloc	136
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r15, rdx
	mov	QWORD PTR 208[rsp], rcx
	mov	rcx, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 24[rdx]
	vmovdqu	xmm0, XMMWORD PTR 64[r15]
	mov	QWORD PTR 56[rsp], r9
	mov	QWORD PTR 64[rsp], r8
	mov	r10, QWORD PTR 40[r15]
	mov	r9, QWORD PTR 48[r15]
	mov	QWORD PTR 72[rsp], rdx
	mov	r8, QWORD PTR 56[r15]
	mov	rdx, QWORD PTR 32[r15]
	mov	QWORD PTR 48[rsp], rcx
	mov	DWORD PTR 24[rsp], ecx
	mov	r14d, DWORD PTR 52[rsp]
	mov	QWORD PTR 88[rsp], r10
	mov	QWORD PTR 96[rsp], r9
	mov	r13d, DWORD PTR 56[rsp]
	mov	r12d, DWORD PTR 60[rsp]
	mov	QWORD PTR 80[rsp], rdx
	mov	QWORD PTR 104[rsp], r8
	mov	DWORD PTR 16[rsp], edx
	vmovdqa	XMMWORD PTR 112[rsp], xmm0
	mov	ebp, DWORD PTR 64[rsp]
	mov	edi, DWORD PTR 68[rsp]
	mov	esi, DWORD PTR 72[rsp]
	mov	ebx, DWORD PTR 76[rsp]
	mov	r11d, DWORD PTR 84[rsp]
	mov	r10d, DWORD PTR 88[rsp]
	mov	r9d, DWORD PTR 92[rsp]
	mov	r8d, DWORD PTR 96[rsp]
	mov	ecx, DWORD PTR 100[rsp]
	vmovd	DWORD PTR 12[rsp], xmm0
	mov	QWORD PTR 40[rsp], 2000000
	mov	QWORD PTR 216[rsp], r15
	mov	eax, DWORD PTR 108[rsp]
	mov	edx, DWORD PTR 104[rsp]
	mov	DWORD PTR 20[rsp], eax
	mov	eax, DWORD PTR 116[rsp]
	mov	DWORD PTR 36[rsp], eax
	mov	eax, DWORD PTR 120[rsp]
	mov	DWORD PTR 32[rsp], eax
	mov	eax, DWORD PTR 124[rsp]
	mov	DWORD PTR 28[rsp], eax
	mov	rax, QWORD PTR 208[rsp]
	.p2align 4
	.p2align 3
.L51:
	mov	r15d, DWORD PTR 24[rsp]
	sal	r14, 6
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	r13d, DWORD PTR [rax+r13]
	sal	r15, 6
	mov	r12d, DWORD PTR [rax+r12]
	mov	ebp, DWORD PTR [rax+rbp]
	mov	r15d, DWORD PTR [rax+r15]
	mov	edi, DWORD PTR [rax+rdi]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	DWORD PTR 24[rsp], r15d
	mov	r15d, DWORD PTR 16[rsp]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	edx, DWORD PTR [rax+rdx]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 16[rsp], r15d
	mov	r15d, DWORD PTR 20[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 20[rsp], r15d
	mov	r15d, DWORD PTR 12[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 12[rsp], r15d
	mov	r15d, DWORD PTR 36[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 36[rsp], r15d
	mov	r15d, DWORD PTR 32[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 32[rsp], r15d
	mov	r15d, DWORD PTR 28[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	dec	QWORD PTR 40[rsp]
	mov	DWORD PTR 28[rsp], r15d
	jne	.L51
	mov	eax, DWORD PTR 24[rsp]
	mov	DWORD PTR 52[rsp], r14d
	mov	DWORD PTR 56[rsp], r13d
	mov	DWORD PTR 60[rsp], r12d
	mov	DWORD PTR 64[rsp], ebp
	mov	DWORD PTR 68[rsp], edi
	mov	DWORD PTR 72[rsp], esi
	mov	DWORD PTR 76[rsp], ebx
	mov	DWORD PTR 84[rsp], r11d
	mov	DWORD PTR 88[rsp], r10d
	mov	DWORD PTR 92[rsp], r9d
	mov	DWORD PTR 96[rsp], r8d
	mov	DWORD PTR 100[rsp], ecx
	mov	DWORD PTR 48[rsp], eax
	mov	DWORD PTR 104[rsp], edx
	mov	eax, DWORD PTR 16[rsp]
	vmovdqu	ymm0, YMMWORD PTR 48[rsp]
	mov	r15, QWORD PTR 216[rsp]
	mov	DWORD PTR 80[rsp], eax
	mov	eax, DWORD PTR 20[rsp]
	mov	DWORD PTR 108[rsp], eax
	mov	eax, DWORD PTR 12[rsp]
	vextracti128	xmm2, ymm0, 0x1
	vpmovzxdq	ymm1, xmm0
	vpmovzxdq	ymm2, xmm2
	vmovdqu	YMMWORD PTR [r15], ymm0
	vpaddq	ymm1, ymm1, ymm2
	vmovdqu	ymm2, YMMWORD PTR 80[rsp]
	mov	DWORD PTR 112[rsp], eax
	mov	eax, DWORD PTR 36[rsp]
	mov	DWORD PTR 116[rsp], eax
	mov	eax, DWORD PTR 32[rsp]
	vpmovzxdq	ymm0, xmm2
	vmovdqu	YMMWORD PTR 32[r15], ymm2
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm2, 0x1
	mov	DWORD PTR 120[rsp], eax
	mov	eax, DWORD PTR 28[rsp]
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm1, ymm1, ymm0
	mov	DWORD PTR 124[rsp], eax
	vmovdqa	xmm2, XMMWORD PTR 112[rsp]
	vmovdqu	XMMWORD PTR 64[r15], xmm2
	vpsrldq	xmm0, xmm2, 8
	vpmovzxdq	xmm2, xmm2
	vpmovzxdq	xmm0, xmm0
	vpaddq	xmm0, xmm0, xmm2
	vpaddq	xmm0, xmm0, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 136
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
	.def	"_Z9chase_mlpILi20EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi20EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi20EEyPK4NodePjy.constprop.1":
.LFB14784:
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
	sub	rsp, 136
	.seh_stackalloc	136
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r15, rdx
	mov	QWORD PTR 208[rsp], rcx
	mov	rcx, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 24[rdx]
	vmovdqu	xmm0, XMMWORD PTR 64[r15]
	mov	QWORD PTR 56[rsp], r9
	mov	QWORD PTR 64[rsp], r8
	mov	r10, QWORD PTR 40[r15]
	mov	r9, QWORD PTR 48[r15]
	mov	QWORD PTR 72[rsp], rdx
	mov	r8, QWORD PTR 56[r15]
	mov	rdx, QWORD PTR 32[r15]
	mov	QWORD PTR 48[rsp], rcx
	mov	DWORD PTR 24[rsp], ecx
	mov	r14d, DWORD PTR 52[rsp]
	mov	QWORD PTR 88[rsp], r10
	mov	QWORD PTR 96[rsp], r9
	mov	r13d, DWORD PTR 56[rsp]
	mov	r12d, DWORD PTR 60[rsp]
	mov	QWORD PTR 80[rsp], rdx
	mov	QWORD PTR 104[rsp], r8
	mov	DWORD PTR 16[rsp], edx
	vmovdqa	XMMWORD PTR 112[rsp], xmm0
	mov	ebp, DWORD PTR 64[rsp]
	mov	edi, DWORD PTR 68[rsp]
	mov	esi, DWORD PTR 72[rsp]
	mov	ebx, DWORD PTR 76[rsp]
	mov	r11d, DWORD PTR 84[rsp]
	mov	r10d, DWORD PTR 88[rsp]
	mov	r9d, DWORD PTR 92[rsp]
	mov	r8d, DWORD PTR 96[rsp]
	mov	ecx, DWORD PTR 100[rsp]
	vmovd	DWORD PTR 12[rsp], xmm0
	mov	QWORD PTR 40[rsp], 50000
	mov	QWORD PTR 216[rsp], r15
	mov	eax, DWORD PTR 108[rsp]
	mov	edx, DWORD PTR 104[rsp]
	mov	DWORD PTR 20[rsp], eax
	mov	eax, DWORD PTR 116[rsp]
	mov	DWORD PTR 36[rsp], eax
	mov	eax, DWORD PTR 120[rsp]
	mov	DWORD PTR 32[rsp], eax
	mov	eax, DWORD PTR 124[rsp]
	mov	DWORD PTR 28[rsp], eax
	mov	rax, QWORD PTR 208[rsp]
	.p2align 4
	.p2align 3
.L54:
	mov	r15d, DWORD PTR 24[rsp]
	sal	r14, 6
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	r13d, DWORD PTR [rax+r13]
	sal	r15, 6
	mov	r12d, DWORD PTR [rax+r12]
	mov	ebp, DWORD PTR [rax+rbp]
	mov	r15d, DWORD PTR [rax+r15]
	mov	edi, DWORD PTR [rax+rdi]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	DWORD PTR 24[rsp], r15d
	mov	r15d, DWORD PTR 16[rsp]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	edx, DWORD PTR [rax+rdx]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 16[rsp], r15d
	mov	r15d, DWORD PTR 20[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 20[rsp], r15d
	mov	r15d, DWORD PTR 12[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 12[rsp], r15d
	mov	r15d, DWORD PTR 36[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 36[rsp], r15d
	mov	r15d, DWORD PTR 32[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	mov	DWORD PTR 32[rsp], r15d
	mov	r15d, DWORD PTR 28[rsp]
	sal	r15, 6
	mov	r15d, DWORD PTR [rax+r15]
	dec	QWORD PTR 40[rsp]
	mov	DWORD PTR 28[rsp], r15d
	jne	.L54
	mov	eax, DWORD PTR 24[rsp]
	mov	DWORD PTR 52[rsp], r14d
	mov	DWORD PTR 56[rsp], r13d
	mov	DWORD PTR 60[rsp], r12d
	mov	DWORD PTR 64[rsp], ebp
	mov	DWORD PTR 68[rsp], edi
	mov	DWORD PTR 72[rsp], esi
	mov	DWORD PTR 76[rsp], ebx
	mov	DWORD PTR 84[rsp], r11d
	mov	DWORD PTR 88[rsp], r10d
	mov	DWORD PTR 92[rsp], r9d
	mov	DWORD PTR 96[rsp], r8d
	mov	DWORD PTR 100[rsp], ecx
	mov	DWORD PTR 48[rsp], eax
	mov	DWORD PTR 104[rsp], edx
	mov	eax, DWORD PTR 16[rsp]
	vmovdqu	ymm0, YMMWORD PTR 48[rsp]
	mov	r15, QWORD PTR 216[rsp]
	mov	DWORD PTR 80[rsp], eax
	mov	eax, DWORD PTR 20[rsp]
	mov	DWORD PTR 108[rsp], eax
	mov	eax, DWORD PTR 12[rsp]
	vextracti128	xmm2, ymm0, 0x1
	vpmovzxdq	ymm1, xmm0
	vpmovzxdq	ymm2, xmm2
	vmovdqu	YMMWORD PTR [r15], ymm0
	vpaddq	ymm1, ymm1, ymm2
	vmovdqu	ymm2, YMMWORD PTR 80[rsp]
	mov	DWORD PTR 112[rsp], eax
	mov	eax, DWORD PTR 36[rsp]
	mov	DWORD PTR 116[rsp], eax
	mov	eax, DWORD PTR 32[rsp]
	vpmovzxdq	ymm0, xmm2
	vmovdqu	YMMWORD PTR 32[r15], ymm2
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm2, 0x1
	mov	DWORD PTR 120[rsp], eax
	mov	eax, DWORD PTR 28[rsp]
	vpmovzxdq	ymm1, xmm1
	vpaddq	ymm1, ymm1, ymm0
	mov	DWORD PTR 124[rsp], eax
	vmovdqa	xmm2, XMMWORD PTR 112[rsp]
	vmovdqu	XMMWORD PTR 64[r15], xmm2
	vpsrldq	xmm0, xmm2, 8
	vpmovzxdq	xmm2, xmm2
	vpmovzxdq	xmm0, xmm0
	vpaddq	xmm0, xmm0, xmm2
	vpaddq	xmm0, xmm0, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 136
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
	.def	"_Z9chase_mlpILi24EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi24EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi24EEyPK4NodePjy.constprop.0":
.LFB14785:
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
	sub	rsp, 168
	.seh_stackalloc	168
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r15, rdx
	mov	QWORD PTR 72[rsp], r9
	mov	QWORD PTR 80[rsp], r8
	mov	QWORD PTR 240[rsp], rcx
	mov	r10, QWORD PTR 40[r15]
	mov	rcx, QWORD PTR [rdx]
	mov	r9, QWORD PTR 48[r15]
	mov	r8, QWORD PTR 56[r15]
	mov	rdx, QWORD PTR 24[rdx]
	mov	r14, QWORD PTR 64[r15]
	mov	r12d, DWORD PTR 72[rsp]
	mov	ebp, DWORD PTR 76[rsp]
	mov	QWORD PTR 104[rsp], r10
	mov	r10, QWORD PTR 72[r15]
	mov	QWORD PTR 64[rsp], rcx
	mov	DWORD PTR 20[rsp], ecx
	mov	QWORD PTR 112[rsp], r9
	mov	QWORD PTR 120[rsp], r8
	mov	QWORD PTR 88[rsp], rdx
	mov	QWORD PTR 128[rsp], r14
	mov	rdx, QWORD PTR 32[r15]
	mov	r9, QWORD PTR 80[r15]
	mov	QWORD PTR 136[rsp], r10
	mov	r8, QWORD PTR 88[r15]
	mov	r13d, DWORD PTR 68[rsp]
	mov	edi, DWORD PTR 80[rsp]
	mov	esi, DWORD PTR 84[rsp]
	mov	ebx, DWORD PTR 88[rsp]
	mov	QWORD PTR 96[rsp], rdx
	mov	QWORD PTR 144[rsp], r9
	mov	QWORD PTR 152[rsp], r8
	mov	r11d, DWORD PTR 92[rsp]
	mov	DWORD PTR 12[rsp], edx
	mov	QWORD PTR 248[rsp], r15
	mov	QWORD PTR 56[rsp], 2000000
	mov	r15d, r14d
	mov	eax, DWORD PTR 120[rsp]
	mov	r10d, DWORD PTR 100[rsp]
	mov	r9d, DWORD PTR 104[rsp]
	mov	r8d, DWORD PTR 108[rsp]
	mov	ecx, DWORD PTR 112[rsp]
	mov	edx, DWORD PTR 116[rsp]
	mov	DWORD PTR 48[rsp], eax
	mov	eax, DWORD PTR 124[rsp]
	mov	DWORD PTR 16[rsp], eax
	mov	eax, DWORD PTR 132[rsp]
	mov	DWORD PTR 52[rsp], eax
	mov	eax, DWORD PTR 136[rsp]
	mov	DWORD PTR 44[rsp], eax
	mov	eax, DWORD PTR 140[rsp]
	mov	DWORD PTR 40[rsp], eax
	mov	eax, DWORD PTR 144[rsp]
	mov	DWORD PTR 36[rsp], eax
	mov	eax, DWORD PTR 148[rsp]
	mov	DWORD PTR 32[rsp], eax
	mov	eax, DWORD PTR 152[rsp]
	mov	DWORD PTR 28[rsp], eax
	mov	eax, DWORD PTR 156[rsp]
	mov	DWORD PTR 24[rsp], eax
	mov	rax, QWORD PTR 240[rsp]
	.p2align 4
	.p2align 3
.L57:
	mov	r14d, DWORD PTR 20[rsp]
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	mov	r13d, DWORD PTR [rax+r13]
	mov	r12d, DWORD PTR [rax+r12]
	sal	r14, 6
	mov	ebp, DWORD PTR [rax+rbp]
	mov	edi, DWORD PTR [rax+rdi]
	mov	r14d, DWORD PTR [rax+r14]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	DWORD PTR 20[rsp], r14d
	mov	r14d, DWORD PTR 12[rsp]
	mov	edx, DWORD PTR [rax+rdx]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 12[rsp], r14d
	mov	r14d, DWORD PTR 48[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 48[rsp], r14d
	mov	r14d, DWORD PTR 16[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 16[rsp], r14d
	mov	r14d, r15d
	sal	r14, 6
	mov	r15d, DWORD PTR [rax+r14]
	mov	r14d, DWORD PTR 52[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 52[rsp], r14d
	mov	r14d, DWORD PTR 44[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 44[rsp], r14d
	mov	r14d, DWORD PTR 40[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 40[rsp], r14d
	mov	r14d, DWORD PTR 36[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 36[rsp], r14d
	mov	r14d, DWORD PTR 32[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 32[rsp], r14d
	mov	r14d, DWORD PTR 28[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 28[rsp], r14d
	mov	r14d, DWORD PTR 24[rsp]
	sal	r14, 6
	dec	QWORD PTR 56[rsp]
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 24[rsp], r14d
	jne	.L57
	mov	eax, DWORD PTR 20[rsp]
	mov	r14d, r15d
	mov	DWORD PTR 68[rsp], r13d
	mov	DWORD PTR 72[rsp], r12d
	mov	DWORD PTR 76[rsp], ebp
	mov	DWORD PTR 80[rsp], edi
	mov	DWORD PTR 84[rsp], esi
	mov	DWORD PTR 88[rsp], ebx
	mov	DWORD PTR 92[rsp], r11d
	mov	DWORD PTR 100[rsp], r10d
	mov	DWORD PTR 104[rsp], r9d
	mov	DWORD PTR 108[rsp], r8d
	mov	DWORD PTR 112[rsp], ecx
	mov	DWORD PTR 64[rsp], eax
	mov	DWORD PTR 116[rsp], edx
	mov	DWORD PTR 128[rsp], r14d
	mov	eax, DWORD PTR 12[rsp]
	mov	r15, QWORD PTR 248[rsp]
	mov	DWORD PTR 96[rsp], eax
	mov	eax, DWORD PTR 48[rsp]
	mov	DWORD PTR 120[rsp], eax
	mov	eax, DWORD PTR 16[rsp]
	mov	DWORD PTR 124[rsp], eax
	mov	eax, DWORD PTR 52[rsp]
	mov	DWORD PTR 132[rsp], eax
	mov	eax, DWORD PTR 44[rsp]
	mov	DWORD PTR 136[rsp], eax
	mov	eax, DWORD PTR 40[rsp]
	mov	DWORD PTR 140[rsp], eax
	mov	eax, DWORD PTR 36[rsp]
	mov	DWORD PTR 144[rsp], eax
	mov	eax, DWORD PTR 32[rsp]
	mov	DWORD PTR 148[rsp], eax
	mov	eax, DWORD PTR 28[rsp]
	vmovdqu	ymm0, YMMWORD PTR 64[rsp]
	vmovdqu	ymm3, YMMWORD PTR 96[rsp]
	mov	DWORD PTR 152[rsp], eax
	mov	eax, DWORD PTR 24[rsp]
	vextracti128	xmm2, ymm0, 0x1
	vpmovzxdq	ymm1, xmm0
	vmovdqu	YMMWORD PTR [r15], ymm0
	mov	DWORD PTR 156[rsp], eax
	vpmovzxdq	ymm2, xmm2
	vpmovzxdq	ymm0, xmm3
	vmovdqu	YMMWORD PTR 32[r15], ymm3
	vpaddq	ymm1, ymm1, ymm2
	vextracti128	xmm2, ymm3, 0x1
	vpaddq	ymm0, ymm0, ymm1
	vpmovzxdq	ymm2, xmm2
	vpaddq	ymm2, ymm2, ymm0
	vmovdqu	ymm0, YMMWORD PTR 128[rsp]
	vmovdqu	YMMWORD PTR 64[r15], ymm0
	vpmovzxdq	ymm1, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vpaddq	ymm1, ymm1, ymm2
	vpmovzxdq	ymm0, xmm0
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm0, 0x1
	vpaddq	xmm0, xmm1, xmm0
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 168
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
	.def	"_Z9chase_mlpILi24EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi24EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi24EEyPK4NodePjy.constprop.1":
.LFB14786:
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
	sub	rsp, 168
	.seh_stackalloc	168
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r15, rdx
	mov	QWORD PTR 72[rsp], r9
	mov	QWORD PTR 80[rsp], r8
	mov	QWORD PTR 240[rsp], rcx
	mov	r10, QWORD PTR 40[r15]
	mov	rcx, QWORD PTR [rdx]
	mov	r9, QWORD PTR 48[r15]
	mov	r8, QWORD PTR 56[r15]
	mov	rdx, QWORD PTR 24[rdx]
	mov	r14, QWORD PTR 64[r15]
	mov	r12d, DWORD PTR 72[rsp]
	mov	ebp, DWORD PTR 76[rsp]
	mov	QWORD PTR 104[rsp], r10
	mov	r10, QWORD PTR 72[r15]
	mov	QWORD PTR 64[rsp], rcx
	mov	DWORD PTR 20[rsp], ecx
	mov	QWORD PTR 112[rsp], r9
	mov	QWORD PTR 120[rsp], r8
	mov	QWORD PTR 88[rsp], rdx
	mov	QWORD PTR 128[rsp], r14
	mov	rdx, QWORD PTR 32[r15]
	mov	r9, QWORD PTR 80[r15]
	mov	QWORD PTR 136[rsp], r10
	mov	r8, QWORD PTR 88[r15]
	mov	r13d, DWORD PTR 68[rsp]
	mov	edi, DWORD PTR 80[rsp]
	mov	esi, DWORD PTR 84[rsp]
	mov	ebx, DWORD PTR 88[rsp]
	mov	QWORD PTR 96[rsp], rdx
	mov	QWORD PTR 144[rsp], r9
	mov	QWORD PTR 152[rsp], r8
	mov	r11d, DWORD PTR 92[rsp]
	mov	DWORD PTR 12[rsp], edx
	mov	QWORD PTR 248[rsp], r15
	mov	QWORD PTR 56[rsp], 50000
	mov	r15d, r14d
	mov	eax, DWORD PTR 120[rsp]
	mov	r10d, DWORD PTR 100[rsp]
	mov	r9d, DWORD PTR 104[rsp]
	mov	r8d, DWORD PTR 108[rsp]
	mov	ecx, DWORD PTR 112[rsp]
	mov	edx, DWORD PTR 116[rsp]
	mov	DWORD PTR 48[rsp], eax
	mov	eax, DWORD PTR 124[rsp]
	mov	DWORD PTR 16[rsp], eax
	mov	eax, DWORD PTR 132[rsp]
	mov	DWORD PTR 52[rsp], eax
	mov	eax, DWORD PTR 136[rsp]
	mov	DWORD PTR 44[rsp], eax
	mov	eax, DWORD PTR 140[rsp]
	mov	DWORD PTR 40[rsp], eax
	mov	eax, DWORD PTR 144[rsp]
	mov	DWORD PTR 36[rsp], eax
	mov	eax, DWORD PTR 148[rsp]
	mov	DWORD PTR 32[rsp], eax
	mov	eax, DWORD PTR 152[rsp]
	mov	DWORD PTR 28[rsp], eax
	mov	eax, DWORD PTR 156[rsp]
	mov	DWORD PTR 24[rsp], eax
	mov	rax, QWORD PTR 240[rsp]
	.p2align 4
	.p2align 3
.L60:
	mov	r14d, DWORD PTR 20[rsp]
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	mov	r13d, DWORD PTR [rax+r13]
	mov	r12d, DWORD PTR [rax+r12]
	sal	r14, 6
	mov	ebp, DWORD PTR [rax+rbp]
	mov	edi, DWORD PTR [rax+rdi]
	mov	r14d, DWORD PTR [rax+r14]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	DWORD PTR 20[rsp], r14d
	mov	r14d, DWORD PTR 12[rsp]
	mov	edx, DWORD PTR [rax+rdx]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 12[rsp], r14d
	mov	r14d, DWORD PTR 48[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 48[rsp], r14d
	mov	r14d, DWORD PTR 16[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 16[rsp], r14d
	mov	r14d, r15d
	sal	r14, 6
	mov	r15d, DWORD PTR [rax+r14]
	mov	r14d, DWORD PTR 52[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 52[rsp], r14d
	mov	r14d, DWORD PTR 44[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 44[rsp], r14d
	mov	r14d, DWORD PTR 40[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 40[rsp], r14d
	mov	r14d, DWORD PTR 36[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 36[rsp], r14d
	mov	r14d, DWORD PTR 32[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 32[rsp], r14d
	mov	r14d, DWORD PTR 28[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 28[rsp], r14d
	mov	r14d, DWORD PTR 24[rsp]
	sal	r14, 6
	dec	QWORD PTR 56[rsp]
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 24[rsp], r14d
	jne	.L60
	mov	eax, DWORD PTR 20[rsp]
	mov	r14d, r15d
	mov	DWORD PTR 68[rsp], r13d
	mov	DWORD PTR 72[rsp], r12d
	mov	DWORD PTR 76[rsp], ebp
	mov	DWORD PTR 80[rsp], edi
	mov	DWORD PTR 84[rsp], esi
	mov	DWORD PTR 88[rsp], ebx
	mov	DWORD PTR 92[rsp], r11d
	mov	DWORD PTR 100[rsp], r10d
	mov	DWORD PTR 104[rsp], r9d
	mov	DWORD PTR 108[rsp], r8d
	mov	DWORD PTR 112[rsp], ecx
	mov	DWORD PTR 64[rsp], eax
	mov	DWORD PTR 116[rsp], edx
	mov	DWORD PTR 128[rsp], r14d
	mov	eax, DWORD PTR 12[rsp]
	mov	r15, QWORD PTR 248[rsp]
	mov	DWORD PTR 96[rsp], eax
	mov	eax, DWORD PTR 48[rsp]
	mov	DWORD PTR 120[rsp], eax
	mov	eax, DWORD PTR 16[rsp]
	mov	DWORD PTR 124[rsp], eax
	mov	eax, DWORD PTR 52[rsp]
	mov	DWORD PTR 132[rsp], eax
	mov	eax, DWORD PTR 44[rsp]
	mov	DWORD PTR 136[rsp], eax
	mov	eax, DWORD PTR 40[rsp]
	mov	DWORD PTR 140[rsp], eax
	mov	eax, DWORD PTR 36[rsp]
	mov	DWORD PTR 144[rsp], eax
	mov	eax, DWORD PTR 32[rsp]
	mov	DWORD PTR 148[rsp], eax
	mov	eax, DWORD PTR 28[rsp]
	vmovdqu	ymm0, YMMWORD PTR 64[rsp]
	vmovdqu	ymm3, YMMWORD PTR 96[rsp]
	mov	DWORD PTR 152[rsp], eax
	mov	eax, DWORD PTR 24[rsp]
	vextracti128	xmm2, ymm0, 0x1
	vpmovzxdq	ymm1, xmm0
	vmovdqu	YMMWORD PTR [r15], ymm0
	mov	DWORD PTR 156[rsp], eax
	vpmovzxdq	ymm2, xmm2
	vpmovzxdq	ymm0, xmm3
	vmovdqu	YMMWORD PTR 32[r15], ymm3
	vpaddq	ymm1, ymm1, ymm2
	vextracti128	xmm2, ymm3, 0x1
	vpaddq	ymm0, ymm0, ymm1
	vpmovzxdq	ymm2, xmm2
	vpaddq	ymm2, ymm2, ymm0
	vmovdqu	ymm0, YMMWORD PTR 128[rsp]
	vmovdqu	YMMWORD PTR 64[r15], ymm0
	vpmovzxdq	ymm1, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vpaddq	ymm1, ymm1, ymm2
	vpmovzxdq	ymm0, xmm0
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm0, 0x1
	vpaddq	xmm0, xmm1, xmm0
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 168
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
	.def	"_Z9chase_mlpILi32EEyPK4NodePjy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi32EEyPK4NodePjy.constprop.0"
"_Z9chase_mlpILi32EEyPK4NodePjy.constprop.0":
.LFB14787:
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
	sub	rsp, 232
	.seh_stackalloc	232
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r15, rdx
	mov	QWORD PTR 104[rsp], r9
	mov	QWORD PTR 112[rsp], r8
	mov	QWORD PTR 304[rsp], rcx
	mov	r10, QWORD PTR 40[r15]
	mov	r9, QWORD PTR 48[r15]
	mov	r8, QWORD PTR 56[r15]
	mov	rcx, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 24[rdx]
	mov	rbx, QWORD PTR 96[r15]
	mov	r14, QWORD PTR 64[r15]
	mov	QWORD PTR 136[rsp], r10
	mov	QWORD PTR 144[rsp], r9
	mov	r10, QWORD PTR 72[r15]
	mov	r9, QWORD PTR 80[r15]
	mov	QWORD PTR 152[rsp], r8
	mov	QWORD PTR 96[rsp], rcx
	mov	QWORD PTR 120[rsp], rdx
	mov	QWORD PTR 192[rsp], rbx
	mov	QWORD PTR 160[rsp], r14
	mov	r8, QWORD PTR 88[r15]
	mov	QWORD PTR 168[rsp], r10
	mov	QWORD PTR 176[rsp], r9
	mov	rdx, QWORD PTR 32[r15]
	mov	r10, QWORD PTR 104[r15]
	mov	r9, QWORD PTR 112[r15]
	mov	QWORD PTR 184[rsp], r8
	mov	r8, QWORD PTR 120[r15]
	mov	QWORD PTR 128[rsp], rdx
	mov	QWORD PTR 200[rsp], r10
	mov	QWORD PTR 208[rsp], r9
	mov	QWORD PTR 216[rsp], r8
	mov	eax, DWORD PTR 152[rsp]
	mov	DWORD PTR 20[rsp], ecx
	mov	DWORD PTR 12[rsp], edx
	mov	r13d, DWORD PTR 100[rsp]
	mov	r12d, DWORD PTR 104[rsp]
	mov	ebp, DWORD PTR 108[rsp]
	mov	edi, DWORD PTR 112[rsp]
	mov	DWORD PTR 72[rsp], eax
	mov	eax, DWORD PTR 156[rsp]
	mov	esi, DWORD PTR 116[rsp]
	mov	ebx, DWORD PTR 120[rsp]
	mov	r11d, DWORD PTR 124[rsp]
	mov	r10d, DWORD PTR 132[rsp]
	mov	r9d, DWORD PTR 136[rsp]
	mov	r8d, DWORD PTR 140[rsp]
	mov	DWORD PTR 16[rsp], eax
	mov	eax, DWORD PTR 164[rsp]
	mov	ecx, DWORD PTR 144[rsp]
	mov	edx, DWORD PTR 148[rsp]
	mov	DWORD PTR 84[rsp], eax
	mov	eax, DWORD PTR 168[rsp]
	mov	DWORD PTR 80[rsp], eax
	mov	eax, DWORD PTR 172[rsp]
	mov	DWORD PTR 76[rsp], eax
	mov	eax, DWORD PTR 176[rsp]
	mov	DWORD PTR 68[rsp], eax
	mov	eax, DWORD PTR 180[rsp]
	mov	DWORD PTR 64[rsp], eax
	mov	eax, DWORD PTR 184[rsp]
	mov	DWORD PTR 60[rsp], eax
	mov	eax, DWORD PTR 188[rsp]
	mov	DWORD PTR 56[rsp], eax
	mov	eax, DWORD PTR 96[r15]
	mov	QWORD PTR 312[rsp], r15
	mov	QWORD PTR 88[rsp], 2000000
	mov	r15d, r14d
	mov	DWORD PTR 52[rsp], eax
	mov	eax, DWORD PTR 196[rsp]
	mov	DWORD PTR 48[rsp], eax
	mov	eax, DWORD PTR 200[rsp]
	mov	DWORD PTR 44[rsp], eax
	mov	eax, DWORD PTR 204[rsp]
	mov	DWORD PTR 40[rsp], eax
	mov	eax, DWORD PTR 208[rsp]
	mov	DWORD PTR 36[rsp], eax
	mov	eax, DWORD PTR 212[rsp]
	mov	DWORD PTR 32[rsp], eax
	mov	eax, DWORD PTR 216[rsp]
	mov	DWORD PTR 28[rsp], eax
	mov	eax, DWORD PTR 220[rsp]
	mov	DWORD PTR 24[rsp], eax
	mov	rax, QWORD PTR 304[rsp]
	.p2align 4
	.p2align 3
.L63:
	mov	r14d, DWORD PTR 20[rsp]
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	mov	r13d, DWORD PTR [rax+r13]
	mov	r12d, DWORD PTR [rax+r12]
	sal	r14, 6
	mov	ebp, DWORD PTR [rax+rbp]
	mov	edi, DWORD PTR [rax+rdi]
	mov	r14d, DWORD PTR [rax+r14]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	DWORD PTR 20[rsp], r14d
	mov	r14d, DWORD PTR 12[rsp]
	mov	edx, DWORD PTR [rax+rdx]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 12[rsp], r14d
	mov	r14d, DWORD PTR 72[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 72[rsp], r14d
	mov	r14d, DWORD PTR 16[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 16[rsp], r14d
	mov	r14d, r15d
	sal	r14, 6
	mov	r15d, DWORD PTR [rax+r14]
	mov	r14d, DWORD PTR 84[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 84[rsp], r14d
	mov	r14d, DWORD PTR 80[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 80[rsp], r14d
	mov	r14d, DWORD PTR 76[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 76[rsp], r14d
	mov	r14d, DWORD PTR 68[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 68[rsp], r14d
	mov	r14d, DWORD PTR 64[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 64[rsp], r14d
	mov	r14d, DWORD PTR 60[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 60[rsp], r14d
	mov	r14d, DWORD PTR 56[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 56[rsp], r14d
	mov	r14d, DWORD PTR 52[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 52[rsp], r14d
	mov	r14d, DWORD PTR 48[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 48[rsp], r14d
	mov	r14d, DWORD PTR 44[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 44[rsp], r14d
	mov	r14d, DWORD PTR 40[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 40[rsp], r14d
	mov	r14d, DWORD PTR 36[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 36[rsp], r14d
	mov	r14d, DWORD PTR 32[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 32[rsp], r14d
	mov	r14d, DWORD PTR 28[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 28[rsp], r14d
	mov	r14d, DWORD PTR 24[rsp]
	sal	r14, 6
	dec	QWORD PTR 88[rsp]
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 24[rsp], r14d
	jne	.L63
	mov	eax, DWORD PTR 20[rsp]
	mov	r14d, r15d
	mov	DWORD PTR 100[rsp], r13d
	mov	DWORD PTR 104[rsp], r12d
	mov	DWORD PTR 108[rsp], ebp
	mov	DWORD PTR 112[rsp], edi
	mov	DWORD PTR 116[rsp], esi
	mov	DWORD PTR 120[rsp], ebx
	mov	DWORD PTR 124[rsp], r11d
	mov	DWORD PTR 132[rsp], r10d
	mov	DWORD PTR 136[rsp], r9d
	mov	DWORD PTR 140[rsp], r8d
	mov	DWORD PTR 144[rsp], ecx
	mov	DWORD PTR 96[rsp], eax
	mov	DWORD PTR 148[rsp], edx
	mov	DWORD PTR 160[rsp], r14d
	mov	eax, DWORD PTR 12[rsp]
	mov	r15, QWORD PTR 312[rsp]
	mov	DWORD PTR 128[rsp], eax
	mov	eax, DWORD PTR 72[rsp]
	mov	DWORD PTR 152[rsp], eax
	mov	eax, DWORD PTR 16[rsp]
	mov	DWORD PTR 156[rsp], eax
	mov	eax, DWORD PTR 84[rsp]
	mov	DWORD PTR 164[rsp], eax
	mov	eax, DWORD PTR 80[rsp]
	mov	DWORD PTR 168[rsp], eax
	mov	eax, DWORD PTR 76[rsp]
	mov	DWORD PTR 172[rsp], eax
	mov	eax, DWORD PTR 68[rsp]
	mov	DWORD PTR 176[rsp], eax
	mov	eax, DWORD PTR 64[rsp]
	mov	DWORD PTR 180[rsp], eax
	mov	eax, DWORD PTR 60[rsp]
	vmovdqu	ymm0, YMMWORD PTR 96[rsp]
	mov	DWORD PTR 184[rsp], eax
	mov	eax, DWORD PTR 56[rsp]
	mov	DWORD PTR 188[rsp], eax
	mov	eax, DWORD PTR 52[rsp]
	vextracti128	xmm2, ymm0, 0x1
	vpmovzxdq	ymm1, xmm0
	vpmovzxdq	ymm2, xmm2
	vmovdqu	ymm3, YMMWORD PTR 160[rsp]
	vmovdqu	YMMWORD PTR [r15], ymm0
	vpaddq	ymm1, ymm1, ymm2
	vmovdqu	ymm2, YMMWORD PTR 128[rsp]
	mov	DWORD PTR 192[rsp], eax
	mov	eax, DWORD PTR 48[rsp]
	mov	DWORD PTR 196[rsp], eax
	mov	eax, DWORD PTR 44[rsp]
	vmovdqu	YMMWORD PTR 64[r15], ymm3
	vpmovzxdq	ymm0, xmm2
	vmovdqu	YMMWORD PTR 32[r15], ymm2
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm2, 0x1
	vextracti128	xmm2, ymm3, 0x1
	mov	DWORD PTR 200[rsp], eax
	mov	eax, DWORD PTR 40[rsp]
	vpmovzxdq	ymm1, xmm1
	vpmovzxdq	ymm2, xmm2
	vpaddq	ymm1, ymm1, ymm0
	vpmovzxdq	ymm0, xmm3
	vpaddq	ymm0, ymm0, ymm1
	vpaddq	ymm2, ymm2, ymm0
	mov	DWORD PTR 204[rsp], eax
	mov	eax, DWORD PTR 36[rsp]
	mov	DWORD PTR 208[rsp], eax
	mov	eax, DWORD PTR 32[rsp]
	mov	DWORD PTR 212[rsp], eax
	mov	eax, DWORD PTR 28[rsp]
	mov	DWORD PTR 216[rsp], eax
	mov	eax, DWORD PTR 24[rsp]
	mov	DWORD PTR 220[rsp], eax
	vmovdqu	ymm0, YMMWORD PTR 192[rsp]
	vmovdqu	YMMWORD PTR 96[r15], ymm0
	vpmovzxdq	ymm1, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vpaddq	ymm1, ymm1, ymm2
	vpmovzxdq	ymm0, xmm0
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm0, 0x1
	vpaddq	xmm0, xmm1, xmm0
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 232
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
	.def	"_Z9chase_mlpILi32EEyPK4NodePjy.constprop.1";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9chase_mlpILi32EEyPK4NodePjy.constprop.1"
"_Z9chase_mlpILi32EEyPK4NodePjy.constprop.1":
.LFB14788:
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
	sub	rsp, 232
	.seh_stackalloc	232
	.seh_endprologue
	mov	r9, QWORD PTR 8[rdx]
	mov	r8, QWORD PTR 16[rdx]
	mov	r15, rdx
	mov	QWORD PTR 104[rsp], r9
	mov	QWORD PTR 112[rsp], r8
	mov	QWORD PTR 304[rsp], rcx
	mov	r10, QWORD PTR 40[r15]
	mov	r9, QWORD PTR 48[r15]
	mov	r8, QWORD PTR 56[r15]
	mov	rcx, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 24[rdx]
	mov	rbx, QWORD PTR 96[r15]
	mov	r14, QWORD PTR 64[r15]
	mov	QWORD PTR 136[rsp], r10
	mov	QWORD PTR 144[rsp], r9
	mov	r10, QWORD PTR 72[r15]
	mov	r9, QWORD PTR 80[r15]
	mov	QWORD PTR 152[rsp], r8
	mov	QWORD PTR 96[rsp], rcx
	mov	QWORD PTR 120[rsp], rdx
	mov	QWORD PTR 192[rsp], rbx
	mov	QWORD PTR 160[rsp], r14
	mov	r8, QWORD PTR 88[r15]
	mov	QWORD PTR 168[rsp], r10
	mov	QWORD PTR 176[rsp], r9
	mov	rdx, QWORD PTR 32[r15]
	mov	r10, QWORD PTR 104[r15]
	mov	r9, QWORD PTR 112[r15]
	mov	QWORD PTR 184[rsp], r8
	mov	r8, QWORD PTR 120[r15]
	mov	QWORD PTR 128[rsp], rdx
	mov	QWORD PTR 200[rsp], r10
	mov	QWORD PTR 208[rsp], r9
	mov	QWORD PTR 216[rsp], r8
	mov	eax, DWORD PTR 152[rsp]
	mov	DWORD PTR 20[rsp], ecx
	mov	DWORD PTR 12[rsp], edx
	mov	r13d, DWORD PTR 100[rsp]
	mov	r12d, DWORD PTR 104[rsp]
	mov	ebp, DWORD PTR 108[rsp]
	mov	edi, DWORD PTR 112[rsp]
	mov	DWORD PTR 72[rsp], eax
	mov	eax, DWORD PTR 156[rsp]
	mov	esi, DWORD PTR 116[rsp]
	mov	ebx, DWORD PTR 120[rsp]
	mov	r11d, DWORD PTR 124[rsp]
	mov	r10d, DWORD PTR 132[rsp]
	mov	r9d, DWORD PTR 136[rsp]
	mov	r8d, DWORD PTR 140[rsp]
	mov	DWORD PTR 16[rsp], eax
	mov	eax, DWORD PTR 164[rsp]
	mov	ecx, DWORD PTR 144[rsp]
	mov	edx, DWORD PTR 148[rsp]
	mov	DWORD PTR 84[rsp], eax
	mov	eax, DWORD PTR 168[rsp]
	mov	DWORD PTR 80[rsp], eax
	mov	eax, DWORD PTR 172[rsp]
	mov	DWORD PTR 76[rsp], eax
	mov	eax, DWORD PTR 176[rsp]
	mov	DWORD PTR 68[rsp], eax
	mov	eax, DWORD PTR 180[rsp]
	mov	DWORD PTR 64[rsp], eax
	mov	eax, DWORD PTR 184[rsp]
	mov	DWORD PTR 60[rsp], eax
	mov	eax, DWORD PTR 188[rsp]
	mov	DWORD PTR 56[rsp], eax
	mov	eax, DWORD PTR 96[r15]
	mov	QWORD PTR 312[rsp], r15
	mov	QWORD PTR 88[rsp], 50000
	mov	r15d, r14d
	mov	DWORD PTR 52[rsp], eax
	mov	eax, DWORD PTR 196[rsp]
	mov	DWORD PTR 48[rsp], eax
	mov	eax, DWORD PTR 200[rsp]
	mov	DWORD PTR 44[rsp], eax
	mov	eax, DWORD PTR 204[rsp]
	mov	DWORD PTR 40[rsp], eax
	mov	eax, DWORD PTR 208[rsp]
	mov	DWORD PTR 36[rsp], eax
	mov	eax, DWORD PTR 212[rsp]
	mov	DWORD PTR 32[rsp], eax
	mov	eax, DWORD PTR 216[rsp]
	mov	DWORD PTR 28[rsp], eax
	mov	eax, DWORD PTR 220[rsp]
	mov	DWORD PTR 24[rsp], eax
	mov	rax, QWORD PTR 304[rsp]
	.p2align 4
	.p2align 3
.L66:
	mov	r14d, DWORD PTR 20[rsp]
	sal	r13, 6
	sal	r12, 6
	sal	rbp, 6
	sal	rdi, 6
	sal	rsi, 6
	sal	rbx, 6
	sal	r11, 6
	sal	r10, 6
	sal	r9, 6
	sal	r8, 6
	sal	rcx, 6
	sal	rdx, 6
	mov	r13d, DWORD PTR [rax+r13]
	mov	r12d, DWORD PTR [rax+r12]
	sal	r14, 6
	mov	ebp, DWORD PTR [rax+rbp]
	mov	edi, DWORD PTR [rax+rdi]
	mov	r14d, DWORD PTR [rax+r14]
	mov	esi, DWORD PTR [rax+rsi]
	mov	ebx, DWORD PTR [rax+rbx]
	mov	r11d, DWORD PTR [rax+r11]
	mov	r10d, DWORD PTR [rax+r10]
	mov	r9d, DWORD PTR [rax+r9]
	mov	r8d, DWORD PTR [rax+r8]
	mov	ecx, DWORD PTR [rax+rcx]
	mov	DWORD PTR 20[rsp], r14d
	mov	r14d, DWORD PTR 12[rsp]
	mov	edx, DWORD PTR [rax+rdx]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 12[rsp], r14d
	mov	r14d, DWORD PTR 72[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 72[rsp], r14d
	mov	r14d, DWORD PTR 16[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 16[rsp], r14d
	mov	r14d, r15d
	sal	r14, 6
	mov	r15d, DWORD PTR [rax+r14]
	mov	r14d, DWORD PTR 84[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 84[rsp], r14d
	mov	r14d, DWORD PTR 80[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 80[rsp], r14d
	mov	r14d, DWORD PTR 76[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 76[rsp], r14d
	mov	r14d, DWORD PTR 68[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 68[rsp], r14d
	mov	r14d, DWORD PTR 64[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 64[rsp], r14d
	mov	r14d, DWORD PTR 60[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 60[rsp], r14d
	mov	r14d, DWORD PTR 56[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 56[rsp], r14d
	mov	r14d, DWORD PTR 52[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 52[rsp], r14d
	mov	r14d, DWORD PTR 48[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 48[rsp], r14d
	mov	r14d, DWORD PTR 44[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 44[rsp], r14d
	mov	r14d, DWORD PTR 40[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 40[rsp], r14d
	mov	r14d, DWORD PTR 36[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 36[rsp], r14d
	mov	r14d, DWORD PTR 32[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 32[rsp], r14d
	mov	r14d, DWORD PTR 28[rsp]
	sal	r14, 6
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 28[rsp], r14d
	mov	r14d, DWORD PTR 24[rsp]
	sal	r14, 6
	dec	QWORD PTR 88[rsp]
	mov	r14d, DWORD PTR [rax+r14]
	mov	DWORD PTR 24[rsp], r14d
	jne	.L66
	mov	eax, DWORD PTR 20[rsp]
	mov	r14d, r15d
	mov	DWORD PTR 100[rsp], r13d
	mov	DWORD PTR 104[rsp], r12d
	mov	DWORD PTR 108[rsp], ebp
	mov	DWORD PTR 112[rsp], edi
	mov	DWORD PTR 116[rsp], esi
	mov	DWORD PTR 120[rsp], ebx
	mov	DWORD PTR 124[rsp], r11d
	mov	DWORD PTR 132[rsp], r10d
	mov	DWORD PTR 136[rsp], r9d
	mov	DWORD PTR 140[rsp], r8d
	mov	DWORD PTR 144[rsp], ecx
	mov	DWORD PTR 96[rsp], eax
	mov	DWORD PTR 148[rsp], edx
	mov	DWORD PTR 160[rsp], r14d
	mov	eax, DWORD PTR 12[rsp]
	mov	r15, QWORD PTR 312[rsp]
	mov	DWORD PTR 128[rsp], eax
	mov	eax, DWORD PTR 72[rsp]
	mov	DWORD PTR 152[rsp], eax
	mov	eax, DWORD PTR 16[rsp]
	mov	DWORD PTR 156[rsp], eax
	mov	eax, DWORD PTR 84[rsp]
	mov	DWORD PTR 164[rsp], eax
	mov	eax, DWORD PTR 80[rsp]
	mov	DWORD PTR 168[rsp], eax
	mov	eax, DWORD PTR 76[rsp]
	mov	DWORD PTR 172[rsp], eax
	mov	eax, DWORD PTR 68[rsp]
	mov	DWORD PTR 176[rsp], eax
	mov	eax, DWORD PTR 64[rsp]
	mov	DWORD PTR 180[rsp], eax
	mov	eax, DWORD PTR 60[rsp]
	vmovdqu	ymm0, YMMWORD PTR 96[rsp]
	mov	DWORD PTR 184[rsp], eax
	mov	eax, DWORD PTR 56[rsp]
	mov	DWORD PTR 188[rsp], eax
	mov	eax, DWORD PTR 52[rsp]
	vextracti128	xmm2, ymm0, 0x1
	vpmovzxdq	ymm1, xmm0
	vpmovzxdq	ymm2, xmm2
	vmovdqu	ymm3, YMMWORD PTR 160[rsp]
	vmovdqu	YMMWORD PTR [r15], ymm0
	vpaddq	ymm1, ymm1, ymm2
	vmovdqu	ymm2, YMMWORD PTR 128[rsp]
	mov	DWORD PTR 192[rsp], eax
	mov	eax, DWORD PTR 48[rsp]
	mov	DWORD PTR 196[rsp], eax
	mov	eax, DWORD PTR 44[rsp]
	vmovdqu	YMMWORD PTR 64[r15], ymm3
	vpmovzxdq	ymm0, xmm2
	vmovdqu	YMMWORD PTR 32[r15], ymm2
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm2, 0x1
	vextracti128	xmm2, ymm3, 0x1
	mov	DWORD PTR 200[rsp], eax
	mov	eax, DWORD PTR 40[rsp]
	vpmovzxdq	ymm1, xmm1
	vpmovzxdq	ymm2, xmm2
	vpaddq	ymm1, ymm1, ymm0
	vpmovzxdq	ymm0, xmm3
	vpaddq	ymm0, ymm0, ymm1
	vpaddq	ymm2, ymm2, ymm0
	mov	DWORD PTR 204[rsp], eax
	mov	eax, DWORD PTR 36[rsp]
	mov	DWORD PTR 208[rsp], eax
	mov	eax, DWORD PTR 32[rsp]
	mov	DWORD PTR 212[rsp], eax
	mov	eax, DWORD PTR 28[rsp]
	mov	DWORD PTR 216[rsp], eax
	mov	eax, DWORD PTR 24[rsp]
	mov	DWORD PTR 220[rsp], eax
	vmovdqu	ymm0, YMMWORD PTR 192[rsp]
	vmovdqu	YMMWORD PTR 96[r15], ymm0
	vpmovzxdq	ymm1, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vpaddq	ymm1, ymm1, ymm2
	vpmovzxdq	ymm0, xmm0
	vpaddq	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm0, 0x1
	vpaddq	xmm0, xmm1, xmm0
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vzeroupper
	add	rsp, 232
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
	.section .rdata,"dr"
	.align 8
.LC0:
	.ascii "cannot create std::vector larger than max_size()\0"
	.text
	.align 2
	.p2align 4
	.def	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0":
.LFB14789:
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 48
	.seh_stackalloc	48
	.seh_endprologue
	mov	rax, rdx
	mov	rbx, rcx
	shr	rax, 61
	jne	.L75
	test	rdx, rdx
	je	.L76
	lea	r8, 0[0+rdx*4]
	mov	QWORD PTR 72[rsp], rdx
	mov	rcx, r8
	mov	QWORD PTR 32[rsp], r8
	call	"_Znwy"
	xor	edx, edx
	mov	r8, QWORD PTR 32[rsp]
	cmp	QWORD PTR 72[rsp], 1
	mov	QWORD PTR [rbx], rax
	mov	DWORD PTR [rax], edx
	lea	rcx, 4[rax]
	lea	r10, [rax+r8]
	mov	QWORD PTR 16[rbx], r10
	je	.L71
	sub	r8, 4
	xor	edx, edx
	mov	QWORD PTR 40[rsp], r10
	mov	QWORD PTR 32[rsp], rax
	call	"memset"
	mov	r10, QWORD PTR 40[rsp]
	lea	rcx, [r10+rax]
	sub	rcx, QWORD PTR 32[rsp]
	sub	rcx, 4
.L71:
	mov	QWORD PTR 8[rbx], rcx
	add	rsp, 48
	pop	rbx
	ret
.L76:
	xor	ecx, ecx
	mov	QWORD PTR [rbx], rcx
	mov	QWORD PTR 16[rbx], rcx
	xor	ecx, ecx
	jmp	.L71
.L75:
	lea	rcx, .LC0[rip]
	call	"_ZSt20__throw_length_errorPKc"
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC4:
	.ascii "basic_string: construction from null is not valid\0"
.LC5:
	.ascii "stoull\0"
.LC6:
	.ascii "alloc failed for %zu MB\12\0"
	.align 8
.LC11:
	.ascii "m,eff_ns,m_access_per_s,bw_gbs,mlp_speedup\12\0"
.LC14:
	.ascii "1,%.3f,%.2f,%.2f,1.00\12\0"
.LC18:
	.ascii "%d,%.3f,%.2f,%.2f,%.2f\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB13453:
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
	sub	rsp, 344
	.seh_stackalloc	344
	vmovaps	XMMWORD PTR 224[rsp], xmm6
	.seh_savexmm	xmm6, 224
	vmovaps	XMMWORD PTR 240[rsp], xmm7
	.seh_savexmm	xmm7, 240
	vmovaps	XMMWORD PTR 256[rsp], xmm8
	.seh_savexmm	xmm8, 256
	vmovaps	XMMWORD PTR 272[rsp], xmm9
	.seh_savexmm	xmm9, 272
	vmovaps	XMMWORD PTR 288[rsp], xmm10
	.seh_savexmm	xmm10, 288
	vmovaps	XMMWORD PTR 304[rsp], xmm11
	.seh_savexmm	xmm11, 304
	vmovaps	XMMWORD PTR 320[rsp], xmm12
	.seh_savexmm	xmm12, 320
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
	jle	.L78
	mov	rsi, QWORD PTR 8[rsi]
	lea	rbp, 208[rsp]
	mov	QWORD PTR 192[rsp], rbp
	test	rsi, rsi
	je	.L416
	mov	rcx, rsi
	call	"strlen"
	mov	rbx, rax
	cmp	rax, 15
	ja	.L417
	cmp	rax, 1
	je	.L418
	test	rax, rax
	jne	.L419
.L83:
	mov	rax, QWORD PTR 192[rsp]
	mov	BYTE PTR [rax+rbx], 0
	mov	QWORD PTR 200[rsp], rbx
	mov	rsi, QWORD PTR 192[rsp]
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
	lea	rdx, 160[rsp]
	call	"strtoull"
	cmp	rsi, QWORD PTR 160[rsp]
	mov	rdi, rax
	je	.L420
.LEHB2:
	call	rbx
.LEHE2:
	cmp	DWORD PTR [rax], 34
	je	.L421
	call	rbx
	cmp	DWORD PTR [rax], 0
	je	.L422
.L86:
	mov	rcx, QWORD PTR 192[rsp]
	cmp	rcx, rbp
	je	.L87
	mov	rax, QWORD PTR 208[rsp]
	lea	rdx, 1[rax]
	call	"_ZdlPvy"
.L87:
	mov	rsi, rdi
	mov	edx, 4096
	sal	rsi, 20
	mov	rcx, rsi
.LEHB3:
	call	[QWORD PTR __imp__aligned_malloc[rip]]
	mov	rbx, rax
	test	rax, rax
	je	.L227
	mov	rdi, rsi
	xor	eax, eax
	lea	rcx, 160[rsp]
	shr	rdi, 6
	mov	QWORD PTR 160[rsp], rax
	mov	QWORD PTR 168[rsp], rax
	mov	QWORD PTR 176[rsp], rax
	mov	rdx, rdi
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE3:
	mov	rcx, QWORD PTR 160[rsp]
	mov	rbp, QWORD PTR 176[rsp]
	test	rdi, rdi
	je	.L229
.L226:
	vmovdqa	ymm2, YMMWORD PTR .LC1[rip]
	vpbroadcastq	ymm4, QWORD PTR .LC37[rip]
	mov	rax, rcx
	lea	rdx, [rcx+rdi*4]
	vpbroadcastq	ymm3, QWORD PTR .LC38[rip]
	.p2align 6
	.p2align 4
	.p2align 3
.L95:
	vpaddq	ymm0, ymm2, ymm4
	add	rax, 32
	vperm2i128	ymm1, ymm2, ymm0, 32
	vperm2i128	ymm0, ymm2, ymm0, 49
	vpaddq	ymm2, ymm2, ymm3
	vpshufd	ymm1, ymm1, 216
	vpshufd	ymm0, ymm0, 216
	vpunpcklqdq	ymm0, ymm1, ymm0
	vmovdqu	YMMWORD PTR -32[rax], ymm0
	cmp	rdx, rax
	jne	.L95
	vzeroupper
.L94:
	mov	r8, QWORD PTR "_ZL9rng_state"[rip]
	lea	r10, -1[rdi]
	mov	r9, r10
	.p2align 6
	.p2align 4
	.p2align 3
.L96:
	mov	rdx, r8
	mov	r11d, DWORD PTR [rcx+r9*4]
	sal	rdx, 13
	xor	rdx, r8
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	xor	edx, edx
	mov	r8, rax
	sal	r8, 17
	xor	r8, rax
	mov	rax, r8
	div	r9
	lea	rax, [rcx+rdx*4]
	mov	edx, DWORD PTR [rax]
	mov	DWORD PTR [rcx+r9*4], edx
	dec	r9
	mov	DWORD PTR [rax], r11d
	jne	.L96
	mov	r9, rdi
	mov	QWORD PTR "_ZL9rng_state"[rip], r8
	lea	r8, [rcx+r10*4]
	neg	r9
	sal	r9, 2
	mov	DWORD PTR 8[r9+r8], edx
	mov	DWORD PTR [rax], r11d
	test	rdi, rdi
	je	.L97
	lea	rax, -60[rbx+rsi]
	cmp	rcx, rax
	jnb	.L254
	mov	r10, rcx
	sub	r10, r9
	cmp	rbx, r10
	jb	.L98
.L254:
	mov	rax, rbx
	mov	rdx, rcx
	lea	r12, [rbx+rsi]
	mov	QWORD PTR 56[rsp], rcx
	.p2align 4
	.p2align 3
.L100:
	mov	r9d, DWORD PTR 24[rdx]
	add	rax, 512
	add	rdx, 32
	mov	r10d, DWORD PTR -12[rdx]
	mov	r11d, DWORD PTR -16[rdx]
	mov	r13d, DWORD PTR -20[rdx]
	mov	r14d, DWORD PTR -24[rdx]
	mov	r15d, DWORD PTR -28[rdx]
	mov	r8d, DWORD PTR -4[rdx]
	mov	ecx, DWORD PTR -32[rdx]
	mov	DWORD PTR -128[rax], r9d
	mov	DWORD PTR -256[rax], r11d
	mov	DWORD PTR -192[rax], r10d
	mov	DWORD PTR -384[rax], r14d
	mov	DWORD PTR -320[rax], r13d
	mov	DWORD PTR -448[rax], r15d
	mov	DWORD PTR -64[rax], r8d
	mov	DWORD PTR -512[rax], ecx
	cmp	r12, rax
	jne	.L100
	mov	rcx, QWORD PTR 56[rsp]
.L97:
	cmp	rcx, rbp
	je	.L102
	mov	rdx, rbp
	xor	ebp, ebp
	sub	rdx, rcx
	call	"_ZdlPvy"
.L102:
	lea	rdx, 68[rsp]
	mov	rcx, rbx
	mov	QWORD PTR 72[rsp], 0
	vxorps	xmm7, xmm7, xmm7
	call	"_Z9chase_mlpILi1EEyPK4NodePjy.constprop.1"
	mov	r12d, 3
	vmovsd	xmm10, QWORD PTR .LC2[rip]
	vmovsd	xmm6, QWORD PTR .LC9[rip]
	xor	QWORD PTR 72[rsp], rax
	vmovapd	xmm11, xmm10
.L105:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	lea	rdx, 68[rsp]
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	call	"_Z9chase_mlpILi1EEyPK4NodePjy.constprop.0"
	xor	QWORD PTR 72[rsp], rax
	vdivsd	xmm8, xmm0, xmm6
	vzeroupper
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	dec	r12d
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm8
	vminsd	xmm9, xmm0, xmm11
	vmovapd	xmm11, xmm9
	jne	.L105
	vmovsd	xmm11, QWORD PTR .LC10[rip]
	vmulsd	xmm8, xmm9, xmm6
	lea	rcx, .LC11[rip]
	vdivsd	xmm8, xmm8, xmm11
.LEHB4:
	call	__mingw_printf
	vmovsd	xmm0, QWORD PTR .LC12[rip]
	vmovapd	xmm1, xmm8
	vmovq	rdx, xmm8
	lea	rcx, .LC14[rip]
	vdivsd	xmm11, xmm11, xmm9
	vdivsd	xmm0, xmm0, xmm9
	vmovsd	xmm9, QWORD PTR .LC13[rip]
	vdivsd	xmm5, xmm0, xmm6
	vmovq	r9, xmm5
	vdivsd	xmm5, xmm11, xmm9
	vmovq	xmm3, r9
	vmovq	r8, xmm5
	vmovapd	xmm2, xmm5
	call	__mingw_printf
	mov	edx, 2
	lea	rcx, 192[rsp]
	mov	QWORD PTR 208[rsp], 0
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE4:
	mov	r13, QWORD PTR 192[rsp]
	mov	rdx, rsi
	mov	r14, QWORD PTR 208[rsp]
	shr	rdx, 7
	mov	DWORD PTR 0[r13], 0
	je	.L106
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L107:
	mov	r12d, r12d
	inc	rax
	sal	r12, 6
	mov	r12d, DWORD PTR [rbx+r12]
	cmp	rax, rdx
	jne	.L107
.L106:
	mov	DWORD PTR 4[r13], r12d
	mov	rdx, r13
	mov	rcx, rbx
	mov	QWORD PTR 80[rsp], 0
	call	"_Z9chase_mlpILi2EEyPK4NodePjy.constprop.1"
	mov	r12d, 3
	vmovapd	xmm11, xmm10
	xor	QWORD PTR 80[rsp], rax
.L108:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r13
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	call	"_Z9chase_mlpILi2EEyPK4NodePjy.constprop.0"
	vdivsd	xmm12, xmm0, xmm6
	mov	r15, rax
	vzeroupper
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 80[rsp], r15
	vcvtsi2sd	xmm0, xmm7, rax
	dec	r12d
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm12
	vminsd	xmm11, xmm0, xmm11
	jne	.L108
	vmovsd	xmm0, QWORD PTR .LC15[rip]
	vmulsd	xmm2, xmm11, xmm6
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vdivsd	xmm5, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm11
	vmovq	r8, xmm5
	vdivsd	xmm5, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC16[rip]
	vdivsd	xmm0, xmm0, xmm11
	vmovq	r9, xmm5
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L366
	vmovq	xmm4, r8
	vdivsd	xmm1, xmm8, xmm4
.L109:
	vmovsd	QWORD PTR 40[rsp], xmm1
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 2
	lea	rcx, .LC18[rip]
.LEHB5:
	call	__mingw_printf
.LEHE5:
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
	mov	edx, 4
	lea	rcx, 192[rsp]
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
.LEHB6:
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE6:
	mov	r13, QWORD PTR 192[rsp]
	mov	rdx, rsi
	shr	rdx, 8
	mov	r14, QWORD PTR 208[rsp]
	mov	rcx, r13
	lea	r8, 16[r13]
	mov	DWORD PTR 0[r13], 0
	je	.L114
.L117:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L115:
	mov	r12d, r12d
	inc	rax
	sal	r12, 6
	mov	r12d, DWORD PTR [rbx+r12]
	cmp	rdx, rax
	jne	.L115
	add	rcx, 4
	cmp	r8, rcx
	je	.L116
	mov	DWORD PTR [rcx], r12d
	jmp	.L117
.L114:
	add	rcx, 4
	cmp	rcx, r8
	je	.L116
	xor	eax, eax
	mov	DWORD PTR [rcx], eax
	jmp	.L114
.L116:
	mov	rdx, r13
	mov	rcx, rbx
	mov	QWORD PTR 88[rsp], 0
	mov	r12d, 3
	call	"_Z9chase_mlpILi4EEyPK4NodePjy.constprop.1"
	vmovapd	xmm11, xmm10
	xor	QWORD PTR 88[rsp], rax
.L118:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r13
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm12, xmm0, xmm6
	call	"_Z9chase_mlpILi4EEyPK4NodePjy.constprop.0"
	vzeroupper
	mov	r15, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 88[rsp], r15
	vcvtsi2sd	xmm0, xmm7, rax
	dec	r12d
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm12
	vminsd	xmm11, xmm0, xmm11
	jne	.L118
	vmovsd	xmm0, QWORD PTR .LC19[rip]
	vmulsd	xmm2, xmm11, xmm6
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vdivsd	xmm5, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm11
	vmovq	r8, xmm5
	vdivsd	xmm5, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC20[rip]
	vdivsd	xmm0, xmm0, xmm11
	vmovq	r9, xmm5
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L368
	vmovq	xmm5, r8
	vdivsd	xmm1, xmm8, xmm5
.L119:
	vmovsd	QWORD PTR 40[rsp], xmm1
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 4
	lea	rcx, .LC18[rip]
.LEHB7:
	call	__mingw_printf
.LEHE7:
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
	mov	edx, 6
	lea	rcx, 192[rsp]
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
.LEHB8:
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE8:
	mov	r13, QWORD PTR 192[rsp]
	mov	r14, QWORD PTR 208[rsp]
	mov	rcx, r13
	lea	r8, 24[r13]
.L127:
	mov	DWORD PTR [rcx], 0
	cmp	rdi, 5
	jbe	.L123
	movabs	rax, -6148914691236517205
	mul	rdi
	shr	rdx, 2
	.p2align 4
	.p2align 3
.L126:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L124:
	mov	r12d, r12d
	inc	rax
	sal	r12, 6
	mov	r12d, DWORD PTR [rbx+r12]
	cmp	rax, rdx
	jb	.L124
	add	rcx, 4
	cmp	r8, rcx
	je	.L125
	mov	DWORD PTR [rcx], r12d
	jmp	.L126
.L123:
	add	rcx, 4
	cmp	rcx, r8
	jne	.L127
.L125:
	mov	rdx, r13
	mov	rcx, rbx
	mov	QWORD PTR 96[rsp], 0
	mov	r12d, 3
	call	"_Z9chase_mlpILi6EEyPK4NodePjy.constprop.1"
	vmovapd	xmm11, xmm10
	xor	QWORD PTR 96[rsp], rax
.L128:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r13
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm12, xmm0, xmm6
	call	"_Z9chase_mlpILi6EEyPK4NodePjy.constprop.0"
	vzeroupper
	mov	r15, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 96[rsp], r15
	vcvtsi2sd	xmm0, xmm7, rax
	dec	r12d
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm12
	vminsd	xmm11, xmm0, xmm11
	jne	.L128
	vmovsd	xmm0, QWORD PTR .LC21[rip]
	vmulsd	xmm2, xmm11, xmm6
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vdivsd	xmm4, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm11
	vmovq	r8, xmm4
	vdivsd	xmm5, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC22[rip]
	vdivsd	xmm0, xmm0, xmm11
	vmovq	r9, xmm5
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L370
	vdivsd	xmm1, xmm8, xmm4
.L129:
	vmovsd	QWORD PTR 40[rsp], xmm1
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 6
	lea	rcx, .LC18[rip]
.LEHB9:
	call	__mingw_printf
.LEHE9:
	test	r13, r13
	je	.L131
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
.L131:
	mov	edx, 8
	lea	rcx, 192[rsp]
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
.LEHB10:
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE10:
	mov	r13, QWORD PTR 192[rsp]
	mov	rdx, rsi
	shr	rdx, 9
	mov	r14, QWORD PTR 208[rsp]
	mov	rcx, r13
	lea	r8, 32[r13]
	mov	DWORD PTR 0[r13], 0
	je	.L338
	.p2align 4
	.p2align 3
.L138:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L136:
	mov	r12d, r12d
	inc	rax
	sal	r12, 6
	mov	r12d, DWORD PTR [rbx+r12]
	cmp	rdx, rax
	jne	.L136
	add	rcx, 4
	cmp	r8, rcx
	je	.L137
	mov	DWORD PTR [rcx], r12d
	jmp	.L138
.L137:
	mov	rdx, r13
	mov	rcx, rbx
	mov	QWORD PTR 104[rsp], 0
	mov	r12d, 3
	call	"_Z9chase_mlpILi8EEyPK4NodePjy.constprop.1"
	xor	QWORD PTR 104[rsp], rax
	vmovapd	xmm11, xmm10
.L141:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r13
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm12, xmm0, xmm6
	call	"_Z9chase_mlpILi8EEyPK4NodePjy.constprop.0"
	mov	r15, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 104[rsp], r15
	dec	r12d
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm12
	vminsd	xmm1, xmm0, xmm11
	vmovapd	xmm11, xmm1
	jne	.L141
	vmovsd	xmm0, QWORD PTR .LC23[rip]
	vmulsd	xmm2, xmm1, xmm6
	vdivsd	xmm4, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm1
	vmovq	r8, xmm4
	vdivsd	xmm5, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC24[rip]
	vdivsd	xmm0, xmm0, xmm1
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vmovq	r9, xmm5
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L372
	vdivsd	xmm1, xmm8, xmm4
.L142:
	vmovsd	QWORD PTR 40[rsp], xmm1
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 8
	lea	rcx, .LC18[rip]
.LEHB11:
	call	__mingw_printf
.LEHE11:
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
	mov	edx, 10
	lea	rcx, 192[rsp]
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
.LEHB12:
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE12:
	mov	r13, QWORD PTR 192[rsp]
	mov	r14, QWORD PTR 208[rsp]
	mov	rcx, r13
	lea	r8, 40[r13]
.L150:
	mov	DWORD PTR [rcx], 0
	cmp	rdi, 9
	ja	.L423
	add	rcx, 4
	cmp	r8, rcx
	jne	.L150
.L148:
	mov	rdx, r13
	mov	rcx, rbx
	mov	QWORD PTR 112[rsp], 0
	mov	r12d, 3
	call	"_Z9chase_mlpILi10EEyPK4NodePjy.constprop.1"
	xor	QWORD PTR 112[rsp], rax
	vmovapd	xmm11, xmm10
.L153:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r13
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm12, xmm0, xmm6
	call	"_Z9chase_mlpILi10EEyPK4NodePjy.constprop.0"
	mov	r15, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 112[rsp], r15
	dec	r12d
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm12
	vminsd	xmm1, xmm0, xmm11
	vmovapd	xmm11, xmm1
	jne	.L153
	vmovsd	xmm0, QWORD PTR .LC25[rip]
	vmulsd	xmm2, xmm1, xmm6
	vdivsd	xmm4, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm1
	vmovq	r8, xmm4
	vdivsd	xmm5, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC26[rip]
	vdivsd	xmm0, xmm0, xmm1
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vmovq	r9, xmm5
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L374
	vdivsd	xmm1, xmm8, xmm4
.L154:
	vmovsd	QWORD PTR 40[rsp], xmm1
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 10
	lea	rcx, .LC18[rip]
.LEHB13:
	call	__mingw_printf
.LEHE13:
	test	r13, r13
	je	.L156
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
.L156:
	mov	edx, 12
	lea	rcx, 192[rsp]
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
.LEHB14:
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE14:
	mov	r13, QWORD PTR 192[rsp]
	mov	r14, QWORD PTR 208[rsp]
	mov	rcx, r13
	lea	r8, 48[r13]
.L164:
	mov	DWORD PTR [rcx], 0
	cmp	rdi, 11
	ja	.L424
	add	rcx, 4
	cmp	r8, rcx
	jne	.L164
.L162:
	mov	rdx, r13
	mov	rcx, rbx
	mov	QWORD PTR 120[rsp], 0
	mov	r12d, 3
	call	"_Z9chase_mlpILi12EEyPK4NodePjy.constprop.1"
	xor	QWORD PTR 120[rsp], rax
	vmovapd	xmm11, xmm10
.L167:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r13
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm12, xmm0, xmm6
	call	"_Z9chase_mlpILi12EEyPK4NodePjy.constprop.0"
	mov	r15, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 120[rsp], r15
	dec	r12d
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm12
	vminsd	xmm1, xmm0, xmm11
	vmovapd	xmm11, xmm1
	jne	.L167
	vmovsd	xmm0, QWORD PTR .LC27[rip]
	vmulsd	xmm2, xmm1, xmm6
	vdivsd	xmm4, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm1
	vmovq	r8, xmm4
	vdivsd	xmm5, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC28[rip]
	vdivsd	xmm0, xmm0, xmm1
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vmovq	r9, xmm5
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L376
	vdivsd	xmm1, xmm8, xmm4
.L168:
	vmovsd	QWORD PTR 40[rsp], xmm1
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 12
	lea	rcx, .LC18[rip]
.LEHB15:
	call	__mingw_printf
.LEHE15:
	test	r13, r13
	je	.L170
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
.L170:
	mov	edx, 16
	lea	rcx, 192[rsp]
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
.LEHB16:
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE16:
	mov	r13, QWORD PTR 192[rsp]
	mov	rdx, rsi
	shr	rdx, 10
	mov	r14, QWORD PTR 208[rsp]
	mov	rcx, r13
	lea	r8, 64[r13]
	mov	DWORD PTR 0[r13], 0
	je	.L174
	.p2align 4
	.p2align 3
.L177:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L175:
	mov	r12d, r12d
	inc	rax
	sal	r12, 6
	mov	r12d, DWORD PTR [rbx+r12]
	cmp	rdx, rax
	jne	.L175
	add	rcx, 4
	cmp	rcx, r8
	je	.L176
	mov	DWORD PTR [rcx], r12d
	jmp	.L177
.L425:
	xor	r10d, r10d
	xor	r11d, r11d
	add	rcx, 12
	mov	DWORD PTR -8[rcx], r10d
	mov	DWORD PTR -4[rcx], r10d
	mov	DWORD PTR 8[rax], r11d
.L174:
	lea	rax, 4[rcx]
	cmp	r8, rax
	jne	.L425
.L176:
	mov	rdx, r13
	mov	rcx, rbx
	mov	QWORD PTR 128[rsp], 0
	mov	r12d, 3
	call	"_Z9chase_mlpILi16EEyPK4NodePjy.constprop.1"
	xor	QWORD PTR 128[rsp], rax
	vmovapd	xmm11, xmm10
.L180:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r13
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm12, xmm0, xmm6
	call	"_Z9chase_mlpILi16EEyPK4NodePjy.constprop.0"
	mov	r15, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 128[rsp], r15
	dec	r12d
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm12
	vminsd	xmm1, xmm0, xmm11
	vmovapd	xmm11, xmm1
	jne	.L180
	vmovsd	xmm0, QWORD PTR .LC29[rip]
	vmulsd	xmm2, xmm1, xmm6
	vdivsd	xmm4, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm1
	vmovq	r8, xmm4
	vdivsd	xmm5, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC30[rip]
	vdivsd	xmm0, xmm0, xmm1
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vmovq	r9, xmm5
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L378
	vdivsd	xmm1, xmm8, xmm4
.L181:
	vmovsd	QWORD PTR 40[rsp], xmm1
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 16
	lea	rcx, .LC18[rip]
.LEHB17:
	call	__mingw_printf
.LEHE17:
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
	mov	edx, 20
	lea	rcx, 192[rsp]
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
.LEHB18:
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE18:
	mov	r13, QWORD PTR 192[rsp]
	mov	r14, QWORD PTR 208[rsp]
	mov	rcx, r13
	lea	r8, 80[r13]
.L189:
	mov	DWORD PTR [rcx], 0
	cmp	rdi, 19
	ja	.L426
	add	rcx, 4
	cmp	r8, rcx
	jne	.L189
.L187:
	mov	rdx, r13
	mov	rcx, rbx
	mov	QWORD PTR 136[rsp], 0
	mov	r12d, 3
	call	"_Z9chase_mlpILi20EEyPK4NodePjy.constprop.1"
	xor	QWORD PTR 136[rsp], rax
	vmovapd	xmm11, xmm10
.L192:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r13
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm12, xmm0, xmm6
	call	"_Z9chase_mlpILi20EEyPK4NodePjy.constprop.0"
	mov	r15, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 136[rsp], r15
	dec	r12d
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm12
	vminsd	xmm1, xmm0, xmm11
	vmovapd	xmm11, xmm1
	jne	.L192
	vmovsd	xmm0, QWORD PTR .LC31[rip]
	vmulsd	xmm2, xmm1, xmm6
	vdivsd	xmm4, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm1
	vmovq	r8, xmm4
	vdivsd	xmm5, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC32[rip]
	vdivsd	xmm0, xmm0, xmm1
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vmovq	r9, xmm5
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L380
	vdivsd	xmm1, xmm8, xmm4
.L193:
	vmovsd	QWORD PTR 40[rsp], xmm1
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 20
	lea	rcx, .LC18[rip]
.LEHB19:
	call	__mingw_printf
.LEHE19:
	test	r13, r13
	je	.L195
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
.L195:
	mov	edx, 24
	lea	rcx, 192[rsp]
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
.LEHB20:
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE20:
	mov	r13, QWORD PTR 192[rsp]
	mov	r14, QWORD PTR 208[rsp]
	mov	rcx, r13
	lea	r8, 96[r13]
.L203:
	mov	DWORD PTR [rcx], 0
	cmp	rdi, 23
	ja	.L427
	add	rcx, 4
	cmp	rcx, r8
	jne	.L203
.L201:
	mov	rdx, r13
	mov	rcx, rbx
	mov	QWORD PTR 144[rsp], 0
	mov	edi, 3
	call	"_Z9chase_mlpILi24EEyPK4NodePjy.constprop.1"
	xor	QWORD PTR 144[rsp], rax
	vmovapd	xmm11, xmm10
.L206:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r13
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm12, xmm0, xmm6
	call	"_Z9chase_mlpILi24EEyPK4NodePjy.constprop.0"
	mov	r12, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 144[rsp], r12
	dec	edi
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm12
	vminsd	xmm1, xmm0, xmm11
	vmovapd	xmm11, xmm1
	jne	.L206
	vmovsd	xmm0, QWORD PTR .LC33[rip]
	vmulsd	xmm2, xmm1, xmm6
	vdivsd	xmm3, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm1
	vmovq	r8, xmm3
	vdivsd	xmm4, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC34[rip]
	vdivsd	xmm0, xmm0, xmm1
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vmovq	r9, xmm4
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L382
	vdivsd	xmm1, xmm8, xmm3
.L207:
	vmovsd	QWORD PTR 40[rsp], xmm1
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 24
	lea	rcx, .LC18[rip]
.LEHB21:
	call	__mingw_printf
.LEHE21:
	test	r13, r13
	je	.L209
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
.L209:
	mov	edx, 32
	lea	rcx, 192[rsp]
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
.LEHB22:
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
.LEHE22:
	mov	r12, QWORD PTR 192[rsp]
	shr	rsi, 11
	mov	r13, QWORD PTR 208[rsp]
	mov	rdx, r12
	lea	rcx, 128[r12]
	mov	DWORD PTR [r12], 0
	je	.L339
	.p2align 4
	.p2align 3
.L216:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L214:
	mov	edi, edi
	inc	rax
	sal	rdi, 6
	mov	edi, DWORD PTR [rbx+rdi]
	cmp	rsi, rax
	jne	.L214
	add	rdx, 4
	cmp	rcx, rdx
	je	.L215
	mov	DWORD PTR [rdx], edi
	jmp	.L216
.L339:
	lea	rdx, 4[r12]
	xor	r8d, r8d
	mov	DWORD PTR [rdx], r8d
	jmp	.L213
	.p2align 5
	.p2align 4
	.p2align 3
.L428:
	mov	DWORD PTR 4[rdx], 0
	add	rdx, 8
	mov	DWORD PTR [rdx], 0
.L213:
	lea	rax, 4[rdx]
	cmp	rax, rcx
	jne	.L428
.L215:
	mov	rdx, r12
	mov	rcx, rbx
	mov	QWORD PTR 152[rsp], 0
	mov	esi, 3
	call	"_Z9chase_mlpILi32EEyPK4NodePjy.constprop.1"
	xor	QWORD PTR 152[rsp], rax
.L219:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, r12
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm11, xmm0, xmm6
	call	"_Z9chase_mlpILi32EEyPK4NodePjy.constprop.0"
	mov	rdi, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	xor	QWORD PTR 152[rsp], rdi
	dec	esi
	vcvtsi2sd	xmm0, xmm7, rax
	vdivsd	xmm0, xmm0, xmm6
	vsubsd	xmm0, xmm0, xmm11
	vminsd	xmm1, xmm0, xmm10
	vmovapd	xmm10, xmm1
	jne	.L219
	vmovsd	xmm0, QWORD PTR .LC35[rip]
	vmulsd	xmm2, xmm1, xmm6
	vdivsd	xmm5, xmm2, xmm0
	vdivsd	xmm0, xmm0, xmm1
	vmovq	r8, xmm5
	vdivsd	xmm3, xmm0, xmm9
	vmovsd	xmm0, QWORD PTR .LC36[rip]
	vdivsd	xmm0, xmm0, xmm1
	vxorpd	xmm1, xmm1, xmm1
	vcomisd	xmm8, xmm1
	vmovq	r9, xmm3
	vdivsd	xmm0, xmm0, xmm6
	jbe	.L384
	vdivsd	xmm8, xmm8, xmm5
.L220:
	vmovsd	QWORD PTR 40[rsp], xmm8
	vmovsd	QWORD PTR 32[rsp], xmm0
	vmovq	xmm3, r9
	vmovq	xmm2, r8
	mov	edx, 32
	lea	rcx, .LC18[rip]
.LEHB23:
	call	__mingw_printf
.LEHE23:
	mov	rdx, r13
	mov	rcx, r12
	sub	rdx, r12
	call	"_ZdlPvy"
	mov	rcx, rbx
.LEHB24:
	call	[QWORD PTR __imp__aligned_free[rip]]
.LEHE24:
	test	rbp, rbp
	je	.L224
	xor	edx, edx
	mov	rcx, rbp
	call	"_ZdlPvy"
.L224:
	xor	eax, eax
.L77:
	vmovaps	xmm6, XMMWORD PTR 224[rsp]
	vmovaps	xmm7, XMMWORD PTR 240[rsp]
	vmovaps	xmm8, XMMWORD PTR 256[rsp]
	vmovaps	xmm9, XMMWORD PTR 272[rsp]
	vmovaps	xmm10, XMMWORD PTR 288[rsp]
	vmovaps	xmm11, XMMWORD PTR 304[rsp]
	vmovaps	xmm12, XMMWORD PTR 320[rsp]
	add	rsp, 344
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	ret
.L427:
	movabs	rax, -6148914691236517205
	mul	rdi
	shr	rdx, 4
	.p2align 4
	.p2align 3
.L202:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L200:
	mov	r12d, r12d
	inc	rax
	sal	r12, 6
	mov	r12d, DWORD PTR [rbx+r12]
	cmp	rax, rdx
	jb	.L200
	add	rcx, 4
	cmp	r8, rcx
	je	.L201
	mov	DWORD PTR [rcx], r12d
	jmp	.L202
.L426:
	movabs	rax, -3689348814741910323
	mul	rdi
	shr	rdx, 4
	.p2align 4
	.p2align 3
.L188:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L186:
	mov	r12d, r12d
	inc	rax
	sal	r12, 6
	mov	r12d, DWORD PTR [rbx+r12]
	cmp	rax, rdx
	jb	.L186
	add	rcx, 4
	cmp	r8, rcx
	je	.L187
	mov	DWORD PTR [rcx], r12d
	jmp	.L188
.L424:
	movabs	rax, -6148914691236517205
	mul	rdi
	shr	rdx, 3
	.p2align 4
	.p2align 3
.L163:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L161:
	mov	r12d, r12d
	inc	rax
	sal	r12, 6
	mov	r12d, DWORD PTR [rbx+r12]
	cmp	rax, rdx
	jb	.L161
	add	rcx, 4
	cmp	rcx, r8
	je	.L162
	mov	DWORD PTR [rcx], r12d
	jmp	.L163
.L423:
	movabs	rax, -3689348814741910323
	mul	rdi
	shr	rdx, 3
	.p2align 4
	.p2align 3
.L149:
	xor	eax, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L147:
	mov	r12d, r12d
	inc	rax
	sal	r12, 6
	mov	r12d, DWORD PTR [rbx+r12]
	cmp	rax, rdx
	jb	.L147
	add	rcx, 4
	cmp	r8, rcx
	je	.L148
	mov	DWORD PTR [rcx], r12d
	jmp	.L149
.L78:
	mov	edx, 4096
	mov	ecx, 268435456
.LEHB25:
	call	[QWORD PTR __imp__aligned_malloc[rip]]
	mov	rbx, rax
	test	rax, rax
	je	.L429
	xor	r9d, r9d
	lea	rcx, 160[rsp]
	mov	edx, 4194304
	mov	edi, 4194304
	mov	QWORD PTR 160[rsp], r9
	mov	QWORD PTR 168[rsp], r9
	mov	QWORD PTR 176[rsp], r9
	mov	esi, 268435456
	call	"_ZNSt6vectorIjSaIjEEC1EyRKS0_.isra.0"
	mov	rcx, QWORD PTR 160[rsp]
	mov	rbp, QWORD PTR 176[rsp]
	jmp	.L226
.L368:
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	jmp	.L119
.L366:
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	jmp	.L109
.L380:
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	jmp	.L193
.L374:
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	jmp	.L154
.L378:
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	jmp	.L181
.L376:
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	jmp	.L168
.L372:
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	jmp	.L142
.L370:
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	jmp	.L129
.L384:
	vmovsd	xmm8, QWORD PTR .LC3[rip]
	jmp	.L220
.L382:
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	jmp	.L207
.L417:
	lea	rcx, 1[rax]
	call	"_Znwy"
	mov	QWORD PTR 208[rsp], rbx
	mov	rcx, rax
	mov	QWORD PTR 192[rsp], rax
.L81:
	mov	r8, rbx
	mov	rdx, rsi
	call	"memcpy"
	jmp	.L83
.L338:
	lea	rcx, 4[r13]
	xor	eax, eax
	mov	DWORD PTR [rcx], eax
.L135:
	lea	rax, 4[rcx]
	cmp	r8, rax
	je	.L137
	xor	r12d, r12d
	add	rcx, 8
	xor	r15d, r15d
	mov	DWORD PTR -4[rcx], r12d
	mov	DWORD PTR [rcx], r15d
	jmp	.L135
.L429:
	mov	edi, 256
.L227:
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
	mov	r8, rdi
	lea	rdx, .LC6[rip]
	mov	rcx, rax
	call	__mingw_fprintf
.LEHE25:
	mov	eax, 1
	jmp	.L77
.L422:
	call	rbx
	mov	DWORD PTR [rax], r12d
	jmp	.L86
.L418:
	movzx	eax, BYTE PTR [rsi]
	mov	BYTE PTR 208[rsp], al
	jmp	.L83
.L98:
	mov	rax, rcx
	mov	rdx, rbx
.L101:
	mov	r8d, DWORD PTR [rax]
	add	rax, 4
	add	rdx, 64
	mov	DWORD PTR -64[rdx], r8d
	cmp	rax, r10
	jne	.L101
	jmp	.L97
.L229:
	xor	esi, esi
	jmp	.L94
.L419:
	mov	rcx, rbp
	jmp	.L81
.L420:
	lea	rcx, .LC5[rip]
.LEHB26:
	call	"_ZSt24__throw_invalid_argumentPKc"
.LEHE26:
.L243:
	vzeroupper
	mov	rsi, rax
	call	rbx
	cmp	DWORD PTR [rax], 0
	jne	.L91
	call	rbx
	mov	DWORD PTR [rax], r12d
.L91:
	lea	rcx, 192[rsp]
	call	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv"
	mov	rcx, rsi
.LEHB27:
	call	"_Unwind_Resume"
.L245:
.L413:
	mov	rbx, rax
.L409:
	mov	rdx, r14
	mov	rcx, r13
	sub	rdx, r13
	vzeroupper
	call	"_ZdlPvy"
.L113:
	test	rbp, rbp
	je	.L225
	xor	edx, edx
	mov	rcx, rbp
	call	"_ZdlPvy"
.L225:
	mov	rcx, rbx
	call	"_Unwind_Resume"
.L246:
.L411:
	mov	rbx, rax
	test	r13, r13
	jne	.L409
	vzeroupper
	jmp	.L113
.L248:
	jmp	.L411
.L249:
	jmp	.L411
.L250:
	jmp	.L413
.L251:
	jmp	.L411
.L252:
	jmp	.L411
.L244:
	jmp	.L413
.L247:
	jmp	.L413
.L241:
	mov	rbx, rax
	vzeroupper
	jmp	.L113
.L416:
	lea	rcx, .LC4[rip]
	call	"_ZSt19__throw_logic_errorPKc"
.LEHE27:
.L421:
	lea	rcx, .LC5[rip]
.LEHB28:
	call	"_ZSt20__throw_out_of_rangePKc"
.LEHE28:
.L242:
	mov	rsi, rax
	vzeroupper
	jmp	.L91
.L253:
	mov	rdx, r13
	mov	rcx, r12
	mov	rbx, rax
	sub	rdx, r12
	vzeroupper
	call	"_ZdlPvy"
	jmp	.L113
	.seh_handler	"__gxx_personality_seh0", @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA13453:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT13453-.LLSDATTD13453
.LLSDATTD13453:
	.byte	0x1
	.uleb128 .LLSDACSE13453-.LLSDACSB13453
.LLSDACSB13453:
	.uleb128 .LEHB0-.LFB13453
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB13453
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L242-.LFB13453
	.uleb128 0
	.uleb128 .LEHB2-.LFB13453
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L243-.LFB13453
	.uleb128 0
	.uleb128 .LEHB3-.LFB13453
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB13453
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB5-.LFB13453
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L244-.LFB13453
	.uleb128 0
	.uleb128 .LEHB6-.LFB13453
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB7-.LFB13453
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L245-.LFB13453
	.uleb128 0
	.uleb128 .LEHB8-.LFB13453
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB9-.LFB13453
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L246-.LFB13453
	.uleb128 0
	.uleb128 .LEHB10-.LFB13453
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB11-.LFB13453
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L247-.LFB13453
	.uleb128 0
	.uleb128 .LEHB12-.LFB13453
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB13-.LFB13453
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L248-.LFB13453
	.uleb128 0
	.uleb128 .LEHB14-.LFB13453
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB15-.LFB13453
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L249-.LFB13453
	.uleb128 0
	.uleb128 .LEHB16-.LFB13453
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB17-.LFB13453
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L250-.LFB13453
	.uleb128 0
	.uleb128 .LEHB18-.LFB13453
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB19-.LFB13453
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L251-.LFB13453
	.uleb128 0
	.uleb128 .LEHB20-.LFB13453
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB21-.LFB13453
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L252-.LFB13453
	.uleb128 0
	.uleb128 .LEHB22-.LFB13453
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB23-.LFB13453
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L253-.LFB13453
	.uleb128 0
	.uleb128 .LEHB24-.LFB13453
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L241-.LFB13453
	.uleb128 0
	.uleb128 .LEHB25-.LFB13453
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB26-.LFB13453
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L243-.LFB13453
	.uleb128 0
	.uleb128 .LEHB27-.LFB13453
	.uleb128 .LEHE27-.LEHB27
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB28-.LFB13453
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L243-.LFB13453
	.uleb128 0
.LLSDACSE13453:
	.align 4
	.long	0

.LLSDATT13453:
	.section	.text.startup,"x"
	.seh_endproc
	.data
	.align 8
"_ZL9rng_state":
	.quad	88172645463325252
	.section .rdata,"dr"
	.align 32
.LC1:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.align 8
.LC2:
	.long	966823146
	.long	1177108057
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC9:
	.long	0
	.long	1104006501
	.align 8
.LC10:
	.long	0
	.long	1094616192
	.align 8
.LC12:
	.long	0
	.long	1100907648
	.align 8
.LC13:
	.long	0
	.long	1093567616
	.align 8
.LC15:
	.long	0
	.long	1095664768
	.align 8
.LC16:
	.long	0
	.long	1101956224
	.align 8
.LC19:
	.long	0
	.long	1096713344
	.align 8
.LC20:
	.long	0
	.long	1103004800
	.align 8
.LC21:
	.long	0
	.long	1097261920
	.align 8
.LC22:
	.long	0
	.long	1103553376
	.align 8
.LC23:
	.long	0
	.long	1097761920
	.align 8
.LC24:
	.long	0
	.long	1104053376
	.align 8
.LC25:
	.long	0
	.long	1098060496
	.align 8
.LC26:
	.long	0
	.long	1104351952
	.align 8
.LC27:
	.long	0
	.long	1098310496
	.align 8
.LC28:
	.long	0
	.long	1104601952
	.align 8
.LC29:
	.long	0
	.long	1098810496
	.align 8
.LC30:
	.long	0
	.long	1105101952
	.align 8
.LC31:
	.long	0
	.long	1099109072
	.align 8
.LC32:
	.long	0
	.long	1105400528
	.align 8
.LC33:
	.long	0
	.long	1099359072
	.align 8
.LC34:
	.long	0
	.long	1105650528
	.align 8
.LC35:
	.long	0
	.long	1099859072
	.align 8
.LC36:
	.long	0
	.long	1106150528
	.align 8
.LC37:
	.quad	4
	.align 8
.LC38:
	.quad	8
	.def	"__gxx_personality_seh0";	.scl	2;	.type	32;	.endef
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"_Znwy";	.scl	2;	.type	32;	.endef
	.def	"memset";	.scl	2;	.type	32;	.endef
	.def	"_ZSt20__throw_length_errorPKc";	.scl	2;	.type	32;	.endef
	.def	"strlen";	.scl	2;	.type	32;	.endef
	.def	"strtoull";	.scl	2;	.type	32;	.endef
	.def	"_ZdlPvy";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
	.def	"memcpy";	.scl	2;	.type	32;	.endef
	.def	"_ZSt24__throw_invalid_argumentPKc";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv";	.scl	2;	.type	32;	.endef
	.def	"_Unwind_Resume";	.scl	2;	.type	32;	.endef
	.def	"_ZSt19__throw_logic_errorPKc";	.scl	2;	.type	32;	.endef
	.def	"_ZSt20__throw_out_of_rangePKc";	.scl	2;	.type	32;	.endef
