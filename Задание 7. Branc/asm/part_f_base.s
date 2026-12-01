	.file	"part_f_pgo.cpp"
	.intel_syntax noprefix
	.text
	.align 2
	.p2align 4
	.def	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0"
"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0":
.LFB15203:
	.seh_endprologue
	test	rcx, rcx
	je	.L1
	sub	rdx, rcx
	jmp	"_ZdlPvy"
.L1:
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.def	"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0"
"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0":
.LFB15205:
	.seh_endprologue
	test	rcx, rcx
	je	.L4
	sub	rdx, rcx
	jmp	"_ZdlPvy"
.L4:
	ret
	.seh_endproc
	.p2align 4
	.def	"_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0"
"_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0":
.LFB15207:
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
	sub	rsp, 48
	.seh_stackalloc	48
	.seh_endprologue
	mov	rax, rdx
	mov	rbx, rcx
	mov	rdi, r8
	mov	r10, rdx
	sub	rax, rcx
	cmp	rax, 128
	jle	.L6
	mov	rsi, rax
	sar	rax, 4
	sar	rsi, 3
	test	rdi, rdi
	je	.L98
.L8:
	lea	rax, [rbx+rax*8]
	sub	rdi, 1
	movsd	xmm1, QWORD PTR [rbx]
	lea	r9, 8[rbx]
	movsd	xmm0, QWORD PTR 8[rbx]
	movsd	xmm2, QWORD PTR [rax]
	movsd	xmm3, QWORD PTR -8[r10]
	comisd	xmm2, xmm0
	jbe	.L86
	comisd	xmm3, xmm2
	ja	.L90
	comisd	xmm3, xmm0
	ja	.L97
.L96:
	movsd	QWORD PTR [rbx], xmm0
	movsd	QWORD PTR 8[rbx], xmm1
.L43:
	comisd	xmm0, xmm1
	mov	rdx, r10
	lea	rax, 8[r9]
	jbe	.L91
	.p2align 5
	.p2align 4
	.p2align 3
.L53:
	mov	rcx, rax
	movsd	xmm1, QWORD PTR [rax]
	add	rax, 8
	comisd	xmm0, xmm1
	ja	.L53
	movsd	xmm2, QWORD PTR -8[rdx]
	lea	rax, -16[rdx]
	comisd	xmm2, xmm0
	jbe	.L92
	.p2align 5
	.p2align 4
	.p2align 3
.L56:
	mov	rdx, rax
	movsd	xmm2, QWORD PTR [rax]
	sub	rax, 8
	comisd	xmm2, xmm0
	ja	.L56
	cmp	rcx, rdx
	jnb	.L99
.L58:
	movsd	QWORD PTR [rcx], xmm2
	lea	r9, 8[rcx]
	movsd	QWORD PTR [rdx], xmm1
	movsd	xmm0, QWORD PTR [rbx]
	movsd	xmm1, QWORD PTR 8[rcx]
	lea	rax, 8[r9]
	comisd	xmm0, xmm1
	ja	.L53
.L91:
	movsd	xmm2, QWORD PTR -8[rdx]
	mov	rcx, r9
	lea	rax, -16[rdx]
	comisd	xmm2, xmm0
	ja	.L56
	.p2align 4
	.p2align 3
.L92:
	sub	rdx, 8
	cmp	rcx, rdx
	jb	.L58
	.p2align 4
	.p2align 3
.L99:
	mov	r8, rdi
	mov	rdx, r10
	mov	QWORD PTR 40[rsp], rcx
	call	"_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0"
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, rbx
	cmp	rax, 128
	jle	.L6
	mov	rsi, rax
	mov	r10, QWORD PTR 40[rsp]
	sar	rax, 4
	sar	rsi, 3
	test	rdi, rdi
	jne	.L8
.L98:
	lea	r9, -1[rsi]
	lea	r11, -8[rbx+rax*8]
	lea	r8, -1[rax]
	sar	r9
	movsd	xmm2, QWORD PTR [r11]
	mov	rcx, r11
	mov	rdi, r8
	cmp	r8, r9
	jge	.L9
.L102:
	mov	rbp, r8
	jmp	.L11
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L63:
	mov	rbp, rax
.L11:
	lea	rdx, 1[rbp]
	lea	r12, [rdx+rdx]
	sal	rdx, 4
	lea	rax, -1[r12]
	add	rdx, rbx
	lea	rcx, [rbx+rax*8]
	movsd	xmm1, QWORD PTR [rdx]
	movsd	xmm0, QWORD PTR [rcx]
	comisd	xmm0, xmm1
	maxsd	xmm0, xmm1
	cmovbe	rax, r12
	cmovbe	rcx, rdx
	movsd	QWORD PTR [rbx+rbp*8], xmm0
	cmp	rax, r9
	jl	.L63
	test	sil, 1
	jne	.L93
	cmp	rax, rdi
	je	.L14
.L93:
	lea	rdx, -1[rax]
.L13:
	sar	rdx
	cmp	r8, rax
	jl	.L19
	jmp	.L16
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L101:
	movsd	QWORD PTR [rax], xmm0
	lea	rax, -1[rdx]
	shr	rax, 63
	lea	rcx, -1[rax+rdx]
	mov	rax, rdx
	cmp	r8, rdx
	jge	.L100
	sar	rcx
	mov	rdx, rcx
.L19:
	lea	rbp, [rbx+rdx*8]
	lea	rax, [rbx+rax*8]
	movsd	xmm0, QWORD PTR 0[rbp]
	comisd	xmm2, xmm0
	ja	.L101
.L17:
	movsd	QWORD PTR [rax], xmm2
	test	r8, r8
	je	.L21
.L20:
	sub	r11, 8
	sub	r8, 1
	movsd	xmm2, QWORD PTR [r11]
	mov	rcx, r11
	cmp	r8, r9
	jl	.L102
.L9:
	test	sil, 1
	jne	.L16
	cmp	r8, rdi
	je	.L103
.L16:
	movsd	QWORD PTR [rcx], xmm2
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L86:
	comisd	xmm3, xmm0
	ja	.L96
	comisd	xmm3, xmm2
	jbe	.L90
.L97:
	movsd	QWORD PTR [rbx], xmm3
	movsd	QWORD PTR -8[r10], xmm1
	movsd	xmm1, QWORD PTR 8[rbx]
	movsd	xmm0, QWORD PTR [rbx]
	jmp	.L43
.L90:
	movsd	QWORD PTR [rbx], xmm2
	movsd	QWORD PTR [rax], xmm1
	movsd	xmm1, QWORD PTR 8[rbx]
	movsd	xmm0, QWORD PTR [rbx]
	jmp	.L43
.L107:
	movsd	QWORD PTR [rbx], xmm2
.L6:
	add	rsp, 48
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	ret
.L21:
	mov	rax, r10
	sub	rax, rbx
	cmp	rax, 8
	jle	.L6
	lea	r9, -8[r10]
	lea	r8, -8[rax]
.L38:
	movsd	xmm0, QWORD PTR [rbx]
	mov	rdi, r8
	movsd	xmm2, QWORD PTR [r9]
	sar	rdi, 3
	movsd	QWORD PTR [r9], xmm0
	cmp	r8, 16
	jle	.L24
	lea	rsi, -1[rdi]
	xor	r11d, r11d
	sar	rsi
	jmp	.L26
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L66:
	mov	r11, rax
.L26:
	lea	rdx, 1[r11]
	lea	r10, [rdx+rdx]
	sal	rdx, 4
	lea	rax, -1[r10]
	add	rdx, rbx
	lea	rcx, [rbx+rax*8]
	movsd	xmm1, QWORD PTR [rdx]
	movsd	xmm0, QWORD PTR [rcx]
	comisd	xmm0, xmm1
	maxsd	xmm0, xmm1
	cmovbe	rax, r10
	cmovbe	rcx, rdx
	movsd	QWORD PTR [rbx+r11*8], xmm0
	cmp	rsi, rax
	jg	.L66
	and	edi, 1
	jne	.L95
	mov	rdx, r8
	sar	rdx, 4
	sub	rdx, 1
	cmp	rax, rdx
	je	.L32
.L95:
	lea	rdx, -1[rax]
	shr	rdx, 63
	lea	rdx, -1[rax+rdx]
	sar	rdx
	test	rax, rax
	jne	.L37
	jmp	.L104
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L106:
	movsd	QWORD PTR [rax], xmm0
	lea	rax, -1[rdx]
	shr	rax, 63
	lea	rcx, -1[rax+rdx]
	mov	rax, rdx
	test	rdx, rdx
	je	.L105
	sar	rcx
	mov	rdx, rcx
.L37:
	lea	r10, [rbx+rdx*8]
	lea	rax, [rbx+rax*8]
	movsd	xmm0, QWORD PTR [r10]
	comisd	xmm2, xmm0
	ja	.L106
.L33:
	movsd	QWORD PTR [rax], xmm2
	cmp	r8, 8
	jle	.L6
.L94:
	sub	r9, 8
	sub	r8, 8
	jmp	.L38
.L105:
	mov	rax, r10
	jmp	.L33
.L100:
	mov	rax, rbp
	jmp	.L17
.L24:
	and	edi, 1
	jne	.L107
	mov	rax, rbx
	cmp	r8, 16
	jne	.L33
	mov	rcx, rbx
	xor	eax, eax
.L32:
	lea	r10, 1[rax+rax]
	mov	rdx, rax
	movsd	xmm0, QWORD PTR [rbx+r10*8]
	mov	rax, r10
	movsd	QWORD PTR [rcx], xmm0
	jmp	.L37
.L103:
	mov	rax, r8
.L14:
	lea	rdx, [rax+rax]
	lea	rax, 1[rdx]
	lea	rbp, [rbx+rax*8]
	movsd	xmm0, QWORD PTR 0[rbp]
	movsd	QWORD PTR [rcx], xmm0
	mov	rcx, rbp
	jmp	.L13
.L104:
	movsd	QWORD PTR [rcx], xmm2
	jmp	.L94
	.seh_endproc
	.p2align 4
	.globl	"_Z7pgo_sumPKiyi"
	.def	"_Z7pgo_sumPKiyi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z7pgo_sumPKiyi"
"_Z7pgo_sumPKiyi":
.LFB13655:
	.seh_endprologue
	test	rdx, rdx
	je	.L112
	lea	r10, [rcx+rdx*4]
	xor	edx, edx
	.p2align 5
	.p2align 4
	.p2align 3
.L111:
	movsxd	rax, DWORD PTR [rcx]
	mov	r9, rax
	add	rax, rdx
	cmp	r9d, r8d
	cmovl	rdx, rax
	add	rcx, 4
	cmp	rcx, r10
	jne	.L111
	mov	rax, rdx
	ret
	.p2align 4,,10
	.p2align 3
.L112:
	xor	edx, edx
	mov	rax, rdx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z10pgo_switchPKhPKiy"
	.def	"_Z10pgo_switchPKhPKiy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z10pgo_switchPKhPKiy"
"_Z10pgo_switchPKhPKiy":
.LFB13656:
	push	rbx
	.seh_pushreg	rbx
	.seh_endprologue
	mov	r11, rdx
	test	r8, r8
	je	.L127
	xor	eax, eax
	xor	r9d, r9d
	lea	r10, .L118[rip]
	.p2align 4
	.p2align 3
.L126:
	mov	edx, DWORD PTR [r11+rax*4]
	cmp	BYTE PTR [rcx+rax], 6
	ja	.L116
	movzx	ebx, BYTE PTR [rcx+rax]
	movsxd	rbx, DWORD PTR [r10+rbx*4]
	add	rbx, r10
	jmp	rbx
	.section .rdata,"dr"
	.align 4
.L118:
	.long	.L124-.L118
	.long	.L123-.L118
	.long	.L122-.L118
	.long	.L121-.L118
	.long	.L120-.L118
	.long	.L119-.L118
	.long	.L117-.L118
	.text
	.p2align 4,,10
	.p2align 3
.L119:
	xor	edx, 51
	movsxd	rdx, edx
	add	r9, rdx
	.p2align 4
	.p2align 3
.L125:
	add	rax, 1
	cmp	r8, rax
	jne	.L126
	mov	rax, r9
	pop	rbx
	ret
	.p2align 4,,10
	.p2align 3
.L120:
	lea	edx, 5[rdx+rdx]
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L121:
	sub	edx, 7
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L122:
	xor	edx, 85
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L123:
	lea	edx, [rdx+rdx*2]
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L124:
	add	edx, 1
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L117:
	add	edx, 13
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L125
.L116:
	lea	edx, -3[rdx+rdx*4]
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L127:
	xor	r9d, r9d
	mov	rax, r9
	pop	rbx
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "vector::_M_default_append\0"
	.section	.text$_ZNSt6vectorIiSaIiEE17_M_default_appendEy,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	"_ZNSt6vectorIiSaIiEE17_M_default_appendEy"
	.def	"_ZNSt6vectorIiSaIiEE17_M_default_appendEy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_ZNSt6vectorIiSaIiEE17_M_default_appendEy"
"_ZNSt6vectorIiSaIiEE17_M_default_appendEy":
.LFB14405:
	push	r15
	.seh_pushreg	r15
	push	r14
	.seh_pushreg	r14
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 48
	.seh_stackalloc	48
	.seh_endprologue
	mov	rbx, rcx
	mov	r9, rdx
	test	rdx, rdx
	je	.L129
	mov	r10, QWORD PTR 16[rcx]
	mov	r8, QWORD PTR 8[rcx]
	mov	rax, r10
	sub	rax, r8
	sar	rax, 2
	cmp	rax, rdx
	jb	.L131
	mov	DWORD PTR [r8], 0
	lea	rcx, 4[r8]
	sub	r9, 1
	je	.L132
	lea	r9, [rcx+r9*4]
	xor	edx, edx
	mov	rax, r9
	mov	QWORD PTR 32[rsp], r9
	sub	rax, r8
	lea	r8, -4[rax]
	call	"memset"
	mov	rcx, QWORD PTR 32[rsp]
.L132:
	mov	QWORD PTR 8[rbx], rcx
.L129:
	add	rsp, 48
	pop	rbx
	pop	rsi
	pop	rdi
	pop	r14
	pop	r15
	ret
	.p2align 4,,10
	.p2align 3
.L131:
	mov	rax, QWORD PTR [rcx]
	sub	r8, rax
	mov	r14, rax
	movabs	rax, 2305843009213693951
	mov	rsi, r8
	sar	r8, 2
	sub	rax, r8
	mov	rdi, r8
	cmp	rax, rdx
	jb	.L152
	cmp	rdx, r8
	mov	rax, r8
	mov	QWORD PTR 104[rsp], rdx
	cmovnb	rax, rdx
	mov	QWORD PTR 32[rsp], r10
	movabs	rdx, 2305843009213693951
	add	rax, r8
	cmp	rax, rdx
	cmova	rax, rdx
	lea	rcx, 0[0+rax*4]
	lea	r15, 0[0+rax*4]
	call	"_Znwy"
	mov	r9, QWORD PTR 104[rsp]
	mov	r10, QWORD PTR 32[rsp]
	mov	DWORD PTR [rax+rsi], 0
	mov	r11, rax
	mov	rdx, r9
	sub	rdx, 1
	je	.L134
	lea	r8, 0[0+rdx*4]
	lea	rcx, 4[rax+rsi]
	xor	edx, edx
	mov	QWORD PTR 40[rsp], rax
	call	"memset"
	mov	r11, QWORD PTR 40[rsp]
	mov	r9, QWORD PTR 104[rsp]
	mov	r10, QWORD PTR 32[rsp]
.L134:
	mov	r8, rsi
	test	rsi, rsi
	je	.L135
	mov	rcx, r11
	mov	rdx, r14
	mov	QWORD PTR 104[rsp], r9
	mov	QWORD PTR 32[rsp], r10
	call	"memcpy"
	mov	r9, QWORD PTR 104[rsp]
	mov	r10, QWORD PTR 32[rsp]
	mov	r11, rax
.L135:
	test	r14, r14
	je	.L136
	mov	rdx, r10
	mov	rcx, r14
	mov	QWORD PTR 32[rsp], r11
	sub	rdx, r14
	mov	QWORD PTR 104[rsp], r9
	call	"_ZdlPvy"
	mov	r11, QWORD PTR 32[rsp]
	mov	r9, QWORD PTR 104[rsp]
.L136:
	add	r9, rdi
	mov	QWORD PTR [rbx], r11
	lea	rax, [r11+r9*4]
	add	r11, r15
	mov	QWORD PTR 8[rbx], rax
	mov	QWORD PTR 16[rbx], r11
	add	rsp, 48
	pop	rbx
	pop	rsi
	pop	rdi
	pop	r14
	pop	r15
	ret
.L152:
	lea	rcx, .LC0[rip]
	call	"_ZSt20__throw_length_errorPKc"
	nop
	.seh_endproc
	.section .rdata,"dr"
.LC1:
	.ascii "skewed\0"
	.text
	.p2align 4
	.def	"_ZL13make_workloadPKcyRSt6vectorIiSaIiEERS1_IhSaIhEERi.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZL13make_workloadPKcyRSt6vectorIiSaIiEERS1_IhSaIhEERi.constprop.0"
"_ZL13make_workloadPKcyRSt6vectorIiSaIiEERS1_IhSaIhEERi.constprop.0":
.LFB15218:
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
	mov	rbp, rcx
	mov	rcx, QWORD PTR 8[rdx]
	mov	rsi, rdx
	mov	rdx, QWORD PTR [rdx]
	mov	rdi, r8
	mov	r12, r9
	mov	rax, rcx
	sub	rax, rdx
	cmp	rax, 3999996
	jle	.L184
	cmp	rax, 4000000
	jle	.L155
	add	rdx, 4000000
	cmp	rcx, rdx
	je	.L155
	mov	QWORD PTR 8[rsi], rdx
.L155:
	mov	rax, QWORD PTR 8[rdi]
	mov	rbx, QWORD PTR [rdi]
	mov	r13, rax
	sub	r13, rbx
	cmp	r13, 999999
	jle	.L185
	cmp	r13, 1000000
	jne	.L186
.L159:
	mov	rcx, rbp
	lea	rdx, .LC1[rip]
	movabs	r13, -7046029254386353131
	call	"strcmp"
	mov	r9d, 42
	movabs	r8, -4658895280553007687
	movabs	r10, -7723592293110705685
	cmp	eax, 1
	mov	ebp, eax
	sbb	eax, eax
	xor	ecx, ecx
	and	eax, 48
	add	eax, 50
	mov	DWORD PTR [r12], eax
	movabs	r12, 4354685564936845354
	jmp	.L169
	.p2align 4,,10
	.p2align 3
.L187:
	mov	rbx, QWORD PTR [rdi]
.L169:
	lea	rax, [r9+r13]
	add	r9, r12
	add	rbx, rcx
	mov	rdx, rax
	mov	r14, r9
	shr	rdx, 30
	shr	r14, 30
	xor	rdx, rax
	xor	r14, r9
	imul	rdx, r8
	imul	r14, r8
	mov	rax, rdx
	shr	rax, 27
	xor	rax, rdx
	imul	rax, r10
	mov	rdx, rax
	shr	rdx, 31
	xor	rdx, rax
	mov	eax, edx
	imul	rax, rax, 1374389535
	shr	rax, 37
	imul	r11d, eax, 100
	mov	eax, edx
	mov	rdx, QWORD PTR [rsi]
	sub	eax, r11d
	lea	r11, [rdx+rcx*4]
	mov	rdx, r14
	shr	rdx, 27
	xor	rdx, r14
	imul	rdx, r10
	mov	r14, rdx
	shr	r14, 31
	xor	r14, rdx
	mov	r15d, r14d
	and	r15d, 7
	test	ebp, ebp
	jne	.L167
	mov	edx, r14d
	imul	rdx, rdx, 1374389535
	shr	rdx, 37
	imul	r15d, edx, 100
	mov	edx, r14d
	sub	edx, r15d
	xor	r15d, r15d
	cmp	edx, 94
	jbe	.L167
	mov	r14d, edx
	mov	r15d, edx
	imul	r14, r14, 613566757
	shr	r14, 32
	sub	r15d, r14d
	shr	r15d
	add	r15d, r14d
	shr	r15d, 2
	lea	r14d, 0[0+r15*8]
	sub	r14d, r15d
	sub	edx, r14d
	lea	r15d, 1[rdx]
.L167:
	add	rcx, 1
	mov	DWORD PTR [r11], eax
	mov	BYTE PTR [rbx], r15b
	cmp	rcx, 1000000
	jne	.L187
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
	.p2align 4,,10
	.p2align 3
.L186:
	lea	rdx, 1000000[rbx]
	cmp	rax, rdx
	je	.L159
	mov	QWORD PTR 8[rdi], rdx
	jmp	.L159
	.p2align 4,,10
	.p2align 3
.L185:
	mov	r15, QWORD PTR 16[rdi]
	mov	edx, 1000000
	sub	rdx, r13
	mov	rcx, r15
	sub	rcx, rax
	cmp	rcx, rdx
	jb	.L157
	mov	BYTE PTR [rax], 0
	lea	rcx, 1[rax]
	cmp	r13, 999999
	jne	.L188
	mov	QWORD PTR 8[rdi], rcx
	mov	rbx, QWORD PTR [rdi]
	jmp	.L159
	.p2align 4,,10
	.p2align 3
.L184:
	sar	rax, 2
	mov	edx, 1000000
	mov	rcx, rsi
	sub	rdx, rax
	call	"_ZNSt6vectorIiSaIiEE17_M_default_appendEy"
	jmp	.L155
	.p2align 4,,10
	.p2align 3
.L188:
	mov	r8d, 999999
	lea	rbx, [rax+rdx]
	xor	edx, edx
	sub	r8, r13
	call	"memset"
	mov	rcx, rbx
	mov	rbx, QWORD PTR [rdi]
	mov	QWORD PTR 8[rdi], rcx
	jmp	.L159
	.p2align 4,,10
	.p2align 3
.L157:
	cmp	r13, rdx
	cmovnb	rdx, r13
	lea	r14, [rdx+r13]
	mov	rcx, r14
	call	"_Znwy"
	mov	BYTE PTR [rax+r13], 0
	mov	r9, rax
	cmp	r13, 999999
	jne	.L189
.L160:
	mov	rcx, r9
	mov	r8, r13
	mov	rdx, rbx
	call	"memcpy"
	mov	r9, rax
.L161:
	test	rbx, rbx
	je	.L162
	mov	rdx, r15
	mov	rcx, rbx
	mov	QWORD PTR 40[rsp], r9
	sub	rdx, rbx
	call	"_ZdlPvy"
	mov	r9, QWORD PTR 40[rsp]
.L162:
	lea	rax, 1000000[r9]
	add	r14, r9
	mov	QWORD PTR [rdi], r9
	mov	rbx, r9
	mov	QWORD PTR 8[rdi], rax
	mov	QWORD PTR 16[rdi], r14
	jmp	.L159
.L189:
	mov	r8d, 999999
	xor	edx, edx
	lea	rcx, 1[rax+r13]
	mov	QWORD PTR 40[rsp], rax
	sub	r8, r13
	call	"memset"
	test	r13, r13
	mov	r9, QWORD PTR 40[rsp]
	je	.L161
	jmp	.L160
	.seh_endproc
	.section .rdata,"dr"
.LC2:
	.ascii "base\0"
.LC3:
	.ascii "train\0"
.LC4:
	.ascii "uprof\0"
	.align 8
.LC5:
	.ascii "basic_string: construction from null is not valid\0"
.LC6:
	.ascii "stoi\0"
.LC8:
	.ascii "sum\0"
	.align 8
.LC9:
	.ascii "%s,%s,sec=%.4f,ns=%.4f,sum=%lld\12\0"
.LC12:
	.ascii "vector::_M_realloc_append\0"
.LC13:
	.ascii "%s,%s,sum,%.4f\12\0"
.LC14:
	.ascii "%s,%s,switch,%.4f\12\0"
.LC15:
	.ascii "random\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB13659:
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
	sub	rsp, 280
	.seh_stackalloc	280
	movaps	XMMWORD PTR 176[rsp], xmm6
	.seh_savexmm	xmm6, 176
	movaps	XMMWORD PTR 192[rsp], xmm7
	.seh_savexmm	xmm7, 192
	movaps	XMMWORD PTR 208[rsp], xmm8
	.seh_savexmm	xmm8, 208
	movaps	XMMWORD PTR 224[rsp], xmm9
	.seh_savexmm	xmm9, 224
	movaps	XMMWORD PTR 240[rsp], xmm10
	.seh_savexmm	xmm10, 240
	movaps	XMMWORD PTR 256[rsp], xmm11
	.seh_savexmm	xmm11, 256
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
	cmp	ebx, 2
	jle	.L191
	mov	rdi, QWORD PTR 8[rsi]
	lea	rdx, .LC3[rip]
	mov	rcx, rdi
	call	"strcmp"
	test	eax, eax
	je	.L395
	cmp	ebx, 4
	jg	.L396
.L195:
	mov	QWORD PTR 56[rsp], rdi
.L212:
	lea	rax, 112[rsp]
	lea	r12, .LC1[rip]
	mov	QWORD PTR 64[rsp], 0
	movsd	xmm7, QWORD PTR .LC7[rip]
	movsd	xmm8, QWORD PTR .LC11[rip]
	mov	QWORD PTR 80[rsp], rax
.L294:
	mov	rdx, QWORD PTR 80[rsp]
	pxor	xmm0, xmm0
	lea	r9, 108[rsp]
	lea	r8, 144[rsp]
	mov	rcx, r12
	mov	DWORD PTR 108[rsp], 50
	mov	QWORD PTR 128[rsp], 0
	mov	QWORD PTR 160[rsp], 0
	movaps	XMMWORD PTR 112[rsp], xmm0
	movaps	XMMWORD PTR 144[rsp], xmm0
.LEHB1:
	call	"_ZL13make_workloadPKcyRSt6vectorIiSaIiEERS1_IhSaIhEERi.constprop.0"
	mov	r8d, DWORD PTR 108[rsp]
	mov	rcx, QWORD PTR 112[rsp]
	mov	edx, 1000000
	call	"_Z7pgo_sumPKiyi"
	mov	r8d, DWORD PTR 108[rsp]
	mov	rcx, QWORD PTR 112[rsp]
	mov	edx, 1000000
	call	"_Z7pgo_sumPKiyi"
	mov	ecx, 72
	call	"_Znwy"
.LEHE1:
	mov	rbx, rax
	lea	rbp, 72[rax]
	mov	r14, rax
	mov	esi, 9
	.p2align 4
	.p2align 3
.L219:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm9, xmm9
	xor	edi, edi
	mov	r11d, 8
	cvtsi2sd	xmm9, rax
	divsd	xmm9, xmm7
	.p2align 4
	.p2align 3
.L213:
	mov	r8d, DWORD PTR 108[rsp]
	mov	rcx, QWORD PTR 112[rsp]
	mov	edx, 1000000
	call	"_Z7pgo_sumPKiyi"
	add	rdi, rax
	sub	r11d, 1
	jne	.L213
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm6, xmm6
	cvtsi2sd	xmm6, rax
	divsd	xmm6, xmm7
	subsd	xmm6, xmm9
	mulsd	xmm6, xmm7
	divsd	xmm6, xmm8
	cmp	rbp, rbx
	je	.L214
	movsd	QWORD PTR [rbx], xmm6
	add	rbx, 8
.L215:
	sub	esi, 1
	jne	.L219
	sub	rbx, r14
	je	.L393
	mov	rcx, rbx
.LEHB2:
	call	"_Znwy"
.LEHE2:
	mov	r8, rbx
	mov	rdx, r14
	mov	rcx, rax
	mov	rdi, rax
	lea	r13, [rax+rbx]
	lea	rsi, 8[rdi]
	call	"memcpy"
	mov	r10, rbx
	mov	rdx, r13
	mov	rcx, rdi
	sar	r10, 3
	bsr	r8, r10
	mov	QWORD PTR 72[rsp], r10
	add	r8, r8
	call	"_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0"
	cmp	rbx, 128
	mov	r10, QWORD PTR 72[rsp]
	jle	.L221
	lea	rax, 128[rdi]
	mov	edx, 8
	jmp	.L233
	.p2align 4,,10
	.p2align 3
.L397:
	mov	ecx, 8
	sub	rcx, rdx
	add	rcx, rsi
	cmp	rdx, 8
	je	.L224
	cmp	edx, 32
	ja	.L226
	mov	r8d, edx
	movdqu	xmm2, XMMWORD PTR [rdi]
	movdqu	xmm0, XMMWORD PTR -16[rdi+r8]
	movups	XMMWORD PTR [rcx], xmm2
	movups	XMMWORD PTR -16[rcx+r8], xmm0
.L228:
	add	rsi, 8
	movsd	QWORD PTR [rdi], xmm1
	add	rdx, 8
	cmp	rax, rsi
	je	.L237
.L233:
	movsd	xmm1, QWORD PTR [rsi]
	movsd	xmm0, QWORD PTR [rdi]
	comisd	xmm0, xmm1
	ja	.L397
	movsd	xmm0, QWORD PTR -8[rsi]
	lea	rcx, -8[rsi]
	comisd	xmm0, xmm1
	jbe	.L383
	.p2align 5
	.p2align 4
	.p2align 3
.L232:
	movsd	QWORD PTR 8[rcx], xmm0
	mov	r8, rcx
	movsd	xmm0, QWORD PTR -8[rcx]
	sub	rcx, 8
	comisd	xmm0, xmm1
	ja	.L232
.L230:
	add	rsi, 8
	movsd	QWORD PTR [r8], xmm1
	add	rdx, 8
	cmp	rax, rsi
	jne	.L233
	.p2align 4
	.p2align 3
.L237:
	movsd	xmm1, QWORD PTR [rax]
	movsd	xmm0, QWORD PTR -8[rax]
	mov	rcx, rax
	lea	rdx, -8[rax]
	comisd	xmm0, xmm1
	jbe	.L234
	.p2align 5
	.p2align 4
	.p2align 3
.L236:
	movsd	QWORD PTR 8[rdx], xmm0
	mov	rcx, rdx
	movsd	xmm0, QWORD PTR -8[rdx]
	sub	rdx, 8
	comisd	xmm0, xmm1
	ja	.L236
.L234:
	add	rax, 8
	movsd	QWORD PTR [rcx], xmm1
	cmp	r13, rax
	jne	.L237
.L238:
	shr	r10
	mov	rdx, rbx
	mov	rcx, rdi
	movsd	xmm10, QWORD PTR [rdi+r10*8]
	call	"_ZdlPvy"
	mov	rdx, rbp
	mov	rcx, r14
	sub	rdx, r14
	call	"_ZdlPvy"
	mov	rdx, QWORD PTR 112[rsp]
	mov	rcx, QWORD PTR 144[rsp]
	mov	r8d, 1000000
	call	"_Z10pgo_switchPKhPKiy"
	mov	rdx, QWORD PTR 112[rsp]
	mov	rcx, QWORD PTR 144[rsp]
	call	"_Z10pgo_switchPKhPKiy"
	mov	ecx, 72
.LEHB3:
	call	"_Znwy"
.LEHE3:
	mov	rdi, rax
	lea	r14, 72[rax]
	mov	r15, rax
	mov	ebp, 9
	.p2align 4
	.p2align 3
.L259:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm9, xmm9
	mov	ebx, 8
	xor	esi, esi
	cvtsi2sd	xmm9, rax
	divsd	xmm9, xmm7
	.p2align 4
	.p2align 3
.L253:
	mov	rdx, QWORD PTR 112[rsp]
	mov	rcx, QWORD PTR 144[rsp]
	mov	r8d, 1000000
	call	"_Z10pgo_switchPKhPKiy"
	add	rsi, rax
	sub	ebx, 1
	jne	.L253
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm6, xmm6
	cvtsi2sd	xmm6, rax
	divsd	xmm6, xmm7
	subsd	xmm6, xmm9
	mulsd	xmm6, xmm7
	divsd	xmm6, xmm8
	cmp	rdi, r14
	je	.L254
	movsd	QWORD PTR [rdi], xmm6
	add	rdi, 8
.L255:
	sub	ebp, 1
	jne	.L259
	sub	rdi, r15
	je	.L393
	mov	rcx, rdi
.LEHB4:
	call	"_Znwy"
.LEHE4:
	mov	r8, rdi
	mov	rdx, r15
	mov	rcx, rax
	mov	rbx, rax
	lea	rsi, [rax+rdi]
	call	"memcpy"
	mov	r9, rdi
	mov	rdx, rsi
	mov	rcx, rbx
	sar	r9, 3
	bsr	r8, r9
	mov	QWORD PTR 72[rsp], r9
	add	r8, r8
	call	"_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0"
	cmp	rdi, 128
	mov	r9, QWORD PTR 72[rsp]
	jle	.L261
	lea	rax, 128[rbx]
	lea	rdx, 8[rbx]
	mov	ecx, 8
	mov	ebp, 8
	jmp	.L273
	.p2align 4,,10
	.p2align 3
.L398:
	mov	r8, rbp
	sub	r8, rcx
	add	r8, rdx
	cmp	rcx, 8
	je	.L264
	cmp	ecx, 32
	ja	.L266
	mov	r10d, ecx
	movdqu	xmm2, XMMWORD PTR [rbx]
	movdqu	xmm0, XMMWORD PTR -16[rbx+r10]
	movups	XMMWORD PTR [r8], xmm2
	movups	XMMWORD PTR -16[r8+r10], xmm0
.L268:
	add	rdx, 8
	movsd	QWORD PTR [rbx], xmm1
	add	rcx, 8
	cmp	rax, rdx
	je	.L277
.L273:
	movsd	xmm1, QWORD PTR [rdx]
	movsd	xmm0, QWORD PTR [rbx]
	mov	r10, rdx
	comisd	xmm0, xmm1
	ja	.L398
	movsd	xmm0, QWORD PTR -8[rdx]
	lea	r8, -8[rdx]
	comisd	xmm0, xmm1
	jbe	.L270
	.p2align 5
	.p2align 4
	.p2align 3
.L272:
	movsd	QWORD PTR 8[r8], xmm0
	mov	r10, r8
	movsd	xmm0, QWORD PTR -8[r8]
	sub	r8, 8
	comisd	xmm0, xmm1
	ja	.L272
.L270:
	add	rdx, 8
	movsd	QWORD PTR [r10], xmm1
	add	rcx, 8
	cmp	rax, rdx
	jne	.L273
	.p2align 4
	.p2align 3
.L277:
	movsd	xmm1, QWORD PTR [rax]
	movsd	xmm0, QWORD PTR -8[rax]
	lea	rdx, -8[rax]
	comisd	xmm0, xmm1
	jbe	.L387
	.p2align 5
	.p2align 4
	.p2align 3
.L276:
	movsd	QWORD PTR 8[rdx], xmm0
	mov	rcx, rdx
	movsd	xmm0, QWORD PTR -8[rdx]
	sub	rdx, 8
	comisd	xmm0, xmm1
	ja	.L276
.L274:
	add	rax, 8
	movsd	QWORD PTR [rcx], xmm1
	cmp	rax, rsi
	jne	.L277
.L278:
	shr	r9
	mov	rdx, rdi
	mov	rcx, rbx
	movsd	xmm6, QWORD PTR [rbx+r9*8]
	call	"_ZdlPvy"
	mov	rdx, r14
	mov	rcx, r15
	sub	rdx, r15
	call	"_ZdlPvy"
	mov	rdx, QWORD PTR 56[rsp]
	movapd	xmm3, xmm10
	mov	r8, r12
	movq	r9, xmm10
	lea	rcx, .LC13[rip]
.LEHB5:
	call	__mingw_printf
	mov	rdx, QWORD PTR 56[rsp]
	movapd	xmm3, xmm6
	movq	r9, xmm6
	mov	r8, r12
	lea	rcx, .LC14[rip]
	call	__mingw_printf
.LEHE5:
	mov	rcx, QWORD PTR 144[rsp]
	test	rcx, rcx
	je	.L292
	mov	rdx, QWORD PTR 160[rsp]
	sub	rdx, rcx
	call	"_ZdlPvy"
.L292:
	mov	rcx, QWORD PTR 112[rsp]
	test	rcx, rcx
	je	.L293
	mov	rdx, QWORD PTR 128[rsp]
	sub	rdx, rcx
	call	"_ZdlPvy"
.L293:
	lea	r12, .LC15[rip]
	cmp	QWORD PTR 64[rsp], 8
	je	.L380
	mov	QWORD PTR 64[rsp], 8
	jmp	.L294
	.p2align 4,,10
	.p2align 3
.L254:
	movabs	rsi, 1152921504606846975
	mov	rdi, r14
	sub	rdi, r15
	mov	rax, rdi
	sar	rax, 3
	cmp	rax, rsi
	je	.L399
	test	rax, rax
	mov	ebx, 1
	cmovne	rbx, rax
	add	rbx, rax
	movabs	rax, 1152921504606846975
	cmp	rbx, rax
	cmova	rbx, rax
	sal	rbx, 3
	mov	rcx, rbx
.LEHB6:
	call	"_Znwy"
.LEHE6:
	mov	rsi, rax
	movsd	QWORD PTR [rax+rdi], xmm6
	test	rdi, rdi
	je	.L257
	mov	r8, rdi
	mov	rdx, r15
	mov	rcx, rax
	call	"memcpy"
.L257:
	lea	rdi, 8[rsi+rdi]
	test	r15, r15
	je	.L258
	mov	rdx, r14
	mov	rcx, r15
	sub	rdx, r15
	call	"_ZdlPvy"
.L258:
	lea	r14, [rsi+rbx]
	mov	r15, rsi
	jmp	.L255
	.p2align 4,,10
	.p2align 3
.L214:
	movabs	rdi, 1152921504606846975
	mov	rbx, rbp
	sub	rbx, r14
	mov	rax, rbx
	sar	rax, 3
	cmp	rax, rdi
	je	.L400
	test	rax, rax
	mov	edi, 1
	cmovne	rdi, rax
	add	rdi, rax
	movabs	rax, 1152921504606846975
	cmp	rdi, rax
	cmova	rdi, rax
	sal	rdi, 3
	mov	rcx, rdi
.LEHB7:
	call	"_Znwy"
.LEHE7:
	mov	r15, rax
	movsd	QWORD PTR [rax+rbx], xmm6
	test	rbx, rbx
	je	.L217
	mov	r8, rbx
	mov	rdx, r14
	mov	rcx, rax
	call	"memcpy"
.L217:
	lea	rbx, 8[r15+rbx]
	test	r14, r14
	je	.L218
	mov	rdx, rbp
	mov	rcx, r14
	sub	rdx, r14
	call	"_ZdlPvy"
.L218:
	lea	rbp, [r15+rdi]
	mov	r14, r15
	jmp	.L215
	.p2align 4,,10
	.p2align 3
.L393:
	movsd	xmm0, QWORD PTR ds:0
	ud2
.L266:
	cmp	ecx, 64
	jbe	.L267
	mov	r10d, ecx
	movdqu	xmm9, XMMWORD PTR 16[rbx]
	movdqu	xmm6, XMMWORD PTR 32[rbx]
	lea	r11, [rbx+r10]
	movdqu	xmm5, XMMWORD PTR 48[rbx]
	movdqu	xmm11, XMMWORD PTR [rbx]
	movdqu	xmm4, XMMWORD PTR -16[r11]
	movdqu	xmm3, XMMWORD PTR -32[r11]
	movdqu	xmm2, XMMWORD PTR -48[r11]
	movdqu	xmm0, XMMWORD PTR -64[r11]
	movups	XMMWORD PTR [r8], xmm11
	movups	XMMWORD PTR 16[r8], xmm9
	movups	XMMWORD PTR 32[r8], xmm6
	movups	XMMWORD PTR 48[r8], xmm5
	movups	XMMWORD PTR -16[r8+r10], xmm4
	movups	XMMWORD PTR -32[r8+r10], xmm3
	movups	XMMWORD PTR -48[r8+r10], xmm2
	movups	XMMWORD PTR -64[r8+r10], xmm0
	jmp	.L268
.L226:
	cmp	edx, 64
	jbe	.L227
	mov	r8d, edx
	movdqu	xmm10, XMMWORD PTR [rdi]
	movdqu	xmm9, XMMWORD PTR 16[rdi]
	lea	r9, [rdi+r8]
	movdqu	xmm6, XMMWORD PTR 32[rdi]
	movdqu	xmm5, XMMWORD PTR 48[rdi]
	movdqu	xmm4, XMMWORD PTR -16[r9]
	movdqu	xmm3, XMMWORD PTR -32[r9]
	movdqu	xmm2, XMMWORD PTR -48[r9]
	movdqu	xmm0, XMMWORD PTR -64[r9]
	movups	XMMWORD PTR [rcx], xmm10
	movups	XMMWORD PTR 16[rcx], xmm9
	movups	XMMWORD PTR 32[rcx], xmm6
	movups	XMMWORD PTR 48[rcx], xmm5
	movups	XMMWORD PTR -16[rcx+r8], xmm4
	movups	XMMWORD PTR -32[rcx+r8], xmm3
	movups	XMMWORD PTR -48[rcx+r8], xmm2
	movups	XMMWORD PTR -64[rcx+r8], xmm0
	jmp	.L228
.L395:
	xor	r9d, r9d
	xor	r8d, r8d
	mov	rcx, QWORD PTR 16[rsi]
	lea	rdx, 112[rsp]
	mov	QWORD PTR 120[rsp], r8
	mov	QWORD PTR 152[rsp], r8
	lea	r8, 144[rsp]
	mov	QWORD PTR 112[rsp], r9
	mov	QWORD PTR 128[rsp], r9
	mov	QWORD PTR 144[rsp], r9
	mov	QWORD PTR 160[rsp], r9
	lea	r9, 108[rsp]
	mov	DWORD PTR 108[rsp], 50
.LEHB8:
	call	"_ZL13make_workloadPKcyRSt6vectorIiSaIiEERS1_IhSaIhEERi.constprop.0"
.LEHE8:
	mov	rdi, QWORD PTR 112[rsp]
	mov	esi, 40
	xor	r14d, r14d
	mov	rbp, QWORD PTR 144[rsp]
	mov	r13, QWORD PTR 160[rsp]
	mov	r12, QWORD PTR 128[rsp]
	.p2align 4
	.p2align 3
.L193:
	mov	r8d, DWORD PTR 108[rsp]
	mov	rcx, rdi
	mov	edx, 1000000
	call	"_Z7pgo_sumPKiyi"
	mov	r8d, 1000000
	mov	rdx, rdi
	mov	rcx, rbp
	mov	rbx, rax
	call	"_Z10pgo_switchPKhPKiy"
	add	rbx, rax
	add	r14, rbx
	sub	esi, 1
	jne	.L193
	mov	rdx, r13
	call	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0"
	mov	rdx, r12
	mov	rcx, rdi
	call	"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0"
	nop
.L380:
	movaps	xmm6, XMMWORD PTR 176[rsp]
	xor	eax, eax
	movaps	xmm7, XMMWORD PTR 192[rsp]
	movaps	xmm8, XMMWORD PTR 208[rsp]
	movaps	xmm9, XMMWORD PTR 224[rsp]
	movaps	xmm10, XMMWORD PTR 240[rsp]
	movaps	xmm11, XMMWORD PTR 256[rsp]
	add	rsp, 280
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	ret
.L261:
	cmp	rdi, 8
	je	.L278
	lea	r10, 8[rbx]
	mov	ebp, 8
	mov	QWORD PTR 72[rsp], rdi
	mov	rdi, rbx
	mov	QWORD PTR 88[rsp], r9
	mov	rbx, rbp
	mov	rbp, r10
	jmp	.L287
	.p2align 4,,10
	.p2align 3
.L402:
	mov	ecx, 8
	sub	rcx, rbx
	add	rcx, rbp
	cmp	rbx, 8
	jle	.L281
	mov	r8, rbx
	mov	rdx, rdi
	call	"memmove"
.L282:
	add	rbp, 8
	movsd	QWORD PTR [rdi], xmm6
	add	rbx, 8
	cmp	rbp, rsi
	je	.L401
.L287:
	movsd	xmm6, QWORD PTR 0[rbp]
	movsd	xmm0, QWORD PTR [rdi]
	comisd	xmm0, xmm6
	ja	.L402
	movsd	xmm0, QWORD PTR -8[rbp]
	lea	rax, -8[rbp]
	comisd	xmm0, xmm6
	jbe	.L389
	.p2align 5
	.p2align 4
	.p2align 3
.L286:
	movsd	QWORD PTR 8[rax], xmm0
	mov	rcx, rax
	movsd	xmm0, QWORD PTR -8[rax]
	sub	rax, 8
	comisd	xmm0, xmm6
	ja	.L286
.L284:
	add	rbp, 8
	movsd	QWORD PTR [rcx], xmm6
	add	rbx, 8
	cmp	rbp, rsi
	jne	.L287
.L401:
	mov	rbx, rdi
	mov	r9, QWORD PTR 88[rsp]
	mov	rdi, QWORD PTR 72[rsp]
	jmp	.L278
.L221:
	cmp	rbx, 8
	je	.L238
	mov	QWORD PTR 72[rsp], rbx
	mov	r15d, 8
	mov	rbx, rdi
	mov	rdi, r13
	mov	r13, r10
	jmp	.L247
	.p2align 4,,10
	.p2align 3
.L404:
	mov	ecx, 8
	sub	rcx, r15
	add	rcx, rsi
	cmp	r15, 8
	jle	.L241
	mov	r8, r15
	mov	rdx, rbx
	call	"memmove"
.L242:
	add	rsi, 8
	movsd	QWORD PTR [rbx], xmm6
	add	r15, 8
	cmp	rsi, rdi
	je	.L403
.L247:
	movsd	xmm6, QWORD PTR [rsi]
	movsd	xmm0, QWORD PTR [rbx]
	comisd	xmm0, xmm6
	ja	.L404
	movsd	xmm0, QWORD PTR -8[rsi]
	lea	rax, -8[rsi]
	comisd	xmm0, xmm6
	jbe	.L385
	.p2align 5
	.p2align 4
	.p2align 3
.L246:
	movsd	QWORD PTR 8[rax], xmm0
	mov	rdx, rax
	movsd	xmm0, QWORD PTR -8[rax]
	sub	rax, 8
	comisd	xmm0, xmm6
	ja	.L246
.L244:
	add	rsi, 8
	movsd	QWORD PTR [rdx], xmm6
	add	r15, 8
	cmp	rsi, rdi
	jne	.L247
.L403:
	mov	rdi, rbx
	mov	r10, r13
	mov	rbx, QWORD PTR 72[rsp]
	jmp	.L238
.L387:
	mov	rcx, rax
	jmp	.L274
.L267:
	mov	r10d, ecx
	movdqu	xmm4, XMMWORD PTR [rbx]
	movdqu	xmm3, XMMWORD PTR 16[rbx]
	movdqu	xmm2, XMMWORD PTR -16[rbx+r10]
	movdqu	xmm0, XMMWORD PTR -32[rbx+r10]
	movups	XMMWORD PTR [r8], xmm4
	movups	XMMWORD PTR 16[r8], xmm3
	movups	XMMWORD PTR -16[r8+r10], xmm2
	movups	XMMWORD PTR -32[r8+r10], xmm0
	jmp	.L268
.L227:
	mov	r8d, edx
	movdqu	xmm4, XMMWORD PTR [rdi]
	movdqu	xmm3, XMMWORD PTR 16[rdi]
	movdqu	xmm2, XMMWORD PTR -16[rdi+r8]
	movdqu	xmm0, XMMWORD PTR -32[rdi+r8]
	movups	XMMWORD PTR [rcx], xmm4
	movups	XMMWORD PTR 16[rcx], xmm3
	movups	XMMWORD PTR -16[rcx+r8], xmm2
	movups	XMMWORD PTR -32[rcx+r8], xmm0
	jmp	.L228
.L191:
	lea	rax, .LC2[rip]
	mov	QWORD PTR 56[rsp], rax
	jne	.L212
	mov	rdi, QWORD PTR 8[rsi]
	jmp	.L195
.L281:
	jne	.L282
	movsd	QWORD PTR [rcx], xmm0
	jmp	.L282
.L241:
	jne	.L242
	movsd	QWORD PTR [rcx], xmm0
	jmp	.L242
.L396:
	lea	rdx, .LC4[rip]
	mov	rcx, rdi
	call	"strcmp"
	mov	r14d, eax
	test	eax, eax
	jne	.L195
	mov	rax, QWORD PTR 24[rsi]
	mov	rdi, QWORD PTR 32[rsi]
	mov	r13, QWORD PTR 16[rsi]
	lea	rsi, 160[rsp]
	mov	QWORD PTR 56[rsp], rax
	mov	QWORD PTR 144[rsp], rsi
	test	rdi, rdi
	je	.L405
	mov	rcx, rdi
	call	"strlen"
	mov	rbx, rax
	cmp	rax, 15
	ja	.L406
	cmp	rax, 1
	jne	.L199
	movzx	eax, BYTE PTR [rdi]
	mov	BYTE PTR 160[rsp], al
.L200:
	mov	rax, QWORD PTR 144[rsp]
	mov	BYTE PTR [rax+rbx], 0
	mov	rsi, QWORD PTR 144[rsp]
	mov	QWORD PTR 152[rsp], rbx
	mov	rbx, QWORD PTR __imp__errno[rip]
.LEHB9:
	call	rbx
	mov	edi, DWORD PTR [rax]
	call	rbx
.LEHE9:
	xor	ecx, ecx
	mov	r8d, 10
	mov	DWORD PTR [rax], ecx
	lea	rax, 112[rsp]
	mov	rcx, rsi
	mov	rdx, rax
	mov	QWORD PTR 80[rsp], rax
	call	"strtol"
	mov	r15d, eax
	cmp	rsi, QWORD PTR 112[rsp]
	je	.L407
.LEHB10:
	call	rbx
.LEHE10:
	cmp	DWORD PTR [rax], 34
	je	.L408
	call	rbx
	cmp	DWORD PTR [rax], 0
	je	.L409
.L203:
	lea	rcx, 144[rsp]
	call	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv"
	xor	edx, edx
	mov	rcx, QWORD PTR 56[rsp]
	xor	eax, eax
	mov	QWORD PTR 112[rsp], rdx
	lea	r9, 108[rsp]
	lea	r8, 144[rsp]
	mov	QWORD PTR 128[rsp], rdx
	mov	QWORD PTR 144[rsp], rdx
	mov	QWORD PTR 160[rsp], rdx
	mov	rdx, QWORD PTR 80[rsp]
	mov	QWORD PTR 120[rsp], rax
	mov	QWORD PTR 152[rsp], rax
	mov	DWORD PTR 108[rsp], 50
.LEHB11:
	call	"_ZL13make_workloadPKcyRSt6vectorIiSaIiEERS1_IhSaIhEERi.constprop.0"
.LEHE11:
	mov	rsi, QWORD PTR 112[rsp]
	pxor	xmm7, xmm7
	xor	ebx, ebx
	mov	rbp, QWORD PTR 144[rsp]
	mov	r12, QWORD PTR 160[rsp]
	mov	rdi, QWORD PTR 128[rsp]
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	movsd	xmm6, QWORD PTR .LC7[rip]
	cvtsi2sd	xmm7, rax
	divsd	xmm7, xmm6
	jmp	.L208
.L411:
	mov	r8d, DWORD PTR 108[rsp]
	mov	edx, 1000000
	mov	rcx, rsi
	call	"_Z7pgo_sumPKiyi"
.L210:
	add	rbx, rax
	add	r14d, 1
.L208:
	cmp	r14d, r15d
	jge	.L410
	lea	rdx, .LC8[rip]
	mov	rcx, r13
	call	"strcmp"
	test	eax, eax
	je	.L411
	mov	r8d, 1000000
	mov	rdx, rsi
	mov	rcx, rbp
	call	"_Z10pgo_switchPKhPKiy"
	jmp	.L210
.L389:
	mov	rcx, rbp
	jmp	.L284
.L385:
	mov	rdx, rsi
	jmp	.L244
.L383:
	mov	r8, rsi
	jmp	.L230
.L224:
	movsd	QWORD PTR [rcx], xmm0
	jmp	.L228
.L264:
	movsd	QWORD PTR [r8], xmm0
	jmp	.L268
.L410:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	divsd	xmm0, xmm6
	subsd	xmm0, xmm7
	movq	r9, xmm0
	mulsd	xmm6, xmm0
	pxor	xmm0, xmm0
	mov	rdx, r13
	mov	QWORD PTR 40[rsp], rbx
	cvtsi2sd	xmm0, r15d
	mulsd	xmm0, QWORD PTR .LC10[rip]
	mov	r8, QWORD PTR 56[rsp]
	movq	xmm3, r9
	lea	rcx, .LC9[rip]
	divsd	xmm6, xmm0
	movsd	QWORD PTR 32[rsp], xmm6
.LEHB12:
	call	__mingw_printf
.LEHE12:
	mov	rdx, r12
	mov	rcx, rbp
	call	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0"
	mov	rdx, rdi
	mov	rcx, rsi
	call	"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0"
	jmp	.L380
.L409:
	call	rbx
	mov	DWORD PTR [rax], edi
	jmp	.L203
.L199:
	test	rax, rax
	je	.L200
	mov	rcx, rsi
.L198:
	mov	r8, rbx
	mov	rdx, rdi
	call	"memcpy"
	jmp	.L200
.L406:
	lea	rcx, 1[rax]
.LEHB13:
	call	"_Znwy"
	mov	QWORD PTR 160[rsp], rbx
	mov	QWORD PTR 144[rsp], rax
	mov	rcx, rax
	jmp	.L198
.L405:
	lea	rcx, .LC5[rip]
	call	"_ZSt19__throw_logic_errorPKc"
.L311:
	mov	rsi, QWORD PTR 112[rsp]
	mov	rbp, QWORD PTR 144[rsp]
	mov	rbx, rax
	mov	r12, QWORD PTR 160[rsp]
	mov	rdi, QWORD PTR 128[rsp]
.L297:
	mov	rdx, r12
	mov	rcx, rbp
.L394:
	call	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0"
	mov	rcx, rsi
	mov	rdx, rdi
	call	"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0"
	mov	rcx, rbx
	call	"_Unwind_Resume"
.L305:
	mov	rsi, rax
.L207:
	lea	rcx, 144[rsp]
	call	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv"
	mov	rcx, rsi
	call	"_Unwind_Resume"
.LEHE13:
.L308:
	mov	rsi, rax
	call	rbx
	cmp	DWORD PTR [rax], 0
	jne	.L207
	call	rbx
	mov	DWORD PTR [rax], edi
	jmp	.L207
.L407:
	lea	rcx, .LC6[rip]
.LEHB14:
	call	"_ZSt24__throw_invalid_argumentPKc"
.L408:
	lea	rcx, .LC6[rip]
	call	"_ZSt20__throw_out_of_rangePKc"
.LEHE14:
.L306:
	mov	rbx, rax
	jmp	.L297
.L307:
	mov	rbx, rax
.L252:
	mov	rdx, QWORD PTR 160[rsp]
	mov	rcx, QWORD PTR 144[rsp]
	call	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0"
	mov	rcx, QWORD PTR 112[rsp]
	mov	rdx, QWORD PTR 128[rsp]
	call	"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0"
	mov	rcx, rbx
.LEHB15:
	call	"_Unwind_Resume"
.LEHE15:
.L309:
.L391:
	mov	rbx, rax
	test	r14, r14
	je	.L252
	mov	rdx, rbp
	mov	rcx, r14
	sub	rdx, r14
	call	"_ZdlPvy"
	jmp	.L252
.L313:
.L392:
	mov	rbx, rax
	test	r15, r15
	je	.L252
	mov	rdx, r14
	mov	rcx, r15
	sub	rdx, r15
	call	"_ZdlPvy"
	jmp	.L252
.L400:
	lea	rcx, .LC12[rip]
.LEHB16:
	call	"_ZSt20__throw_length_errorPKc"
.LEHE16:
.L399:
	lea	rcx, .LC12[rip]
.LEHB17:
	call	"_ZSt20__throw_length_errorPKc"
.LEHE17:
.L310:
	jmp	.L392
.L304:
	mov	rsi, QWORD PTR 112[rsp]
	mov	rdi, QWORD PTR 128[rsp]
	mov	rbx, rax
	mov	rdx, QWORD PTR 160[rsp]
	mov	rcx, QWORD PTR 144[rsp]
	jmp	.L394
.L312:
	jmp	.L391
	.seh_handler	"__gxx_personality_seh0", @unwind, @except
	.seh_handlerdata
.LLSDA13659:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13659-.LLSDACSB13659
.LLSDACSB13659:
	.uleb128 .LEHB0-.LFB13659
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB13659
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L307-.LFB13659
	.uleb128 0
	.uleb128 .LEHB2-.LFB13659
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L309-.LFB13659
	.uleb128 0
	.uleb128 .LEHB3-.LFB13659
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L307-.LFB13659
	.uleb128 0
	.uleb128 .LEHB4-.LFB13659
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L310-.LFB13659
	.uleb128 0
	.uleb128 .LEHB5-.LFB13659
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L307-.LFB13659
	.uleb128 0
	.uleb128 .LEHB6-.LFB13659
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L313-.LFB13659
	.uleb128 0
	.uleb128 .LEHB7-.LFB13659
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L312-.LFB13659
	.uleb128 0
	.uleb128 .LEHB8-.LFB13659
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L304-.LFB13659
	.uleb128 0
	.uleb128 .LEHB9-.LFB13659
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L305-.LFB13659
	.uleb128 0
	.uleb128 .LEHB10-.LFB13659
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L308-.LFB13659
	.uleb128 0
	.uleb128 .LEHB11-.LFB13659
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L311-.LFB13659
	.uleb128 0
	.uleb128 .LEHB12-.LFB13659
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L306-.LFB13659
	.uleb128 0
	.uleb128 .LEHB13-.LFB13659
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB14-.LFB13659
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L308-.LFB13659
	.uleb128 0
	.uleb128 .LEHB15-.LFB13659
	.uleb128 .LEHE15-.LEHB15
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB16-.LFB13659
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L312-.LFB13659
	.uleb128 0
	.uleb128 .LEHB17-.LFB13659
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L313-.LFB13659
	.uleb128 0
.LLSDACSE13659:
	.section	.text.startup,"x"
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC7:
	.long	0
	.long	1104006501
	.align 8
.LC10:
	.long	0
	.long	1093567616
	.align 8
.LC11:
	.long	0
	.long	1096713344
	.def	"__gxx_personality_seh0";	.scl	2;	.type	32;	.endef
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"_ZdlPvy";	.scl	2;	.type	32;	.endef
	.def	"memset";	.scl	2;	.type	32;	.endef
	.def	"_Znwy";	.scl	2;	.type	32;	.endef
	.def	"memcpy";	.scl	2;	.type	32;	.endef
	.def	"_ZSt20__throw_length_errorPKc";	.scl	2;	.type	32;	.endef
	.def	"strcmp";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
	.def	"memmove";	.scl	2;	.type	32;	.endef
	.def	"strlen";	.scl	2;	.type	32;	.endef
	.def	"strtol";	.scl	2;	.type	32;	.endef
	.def	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv";	.scl	2;	.type	32;	.endef
	.def	"_ZSt19__throw_logic_errorPKc";	.scl	2;	.type	32;	.endef
	.def	"_Unwind_Resume";	.scl	2;	.type	32;	.endef
	.def	"_ZSt24__throw_invalid_argumentPKc";	.scl	2;	.type	32;	.endef
	.def	"_ZSt20__throw_out_of_rangePKc";	.scl	2;	.type	32;	.endef
