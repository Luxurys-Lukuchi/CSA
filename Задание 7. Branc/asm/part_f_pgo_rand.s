	.file	"part_f_pgo.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.def	"_Z10pgo_switchPKhPKiy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z10pgo_switchPKhPKiy.constprop.0"
"_Z10pgo_switchPKhPKiy.constprop.0":
.LFB15201:
	.seh_endprologue
	xor	r8d, r8d
	xor	eax, eax
	lea	r9, .L4[rip]
	mov	r10, rdx
	.p2align 4
	.p2align 3
.L12:
	mov	edx, DWORD PTR [r10+rax*4]
	cmp	BYTE PTR [rcx+rax], 6
	ja	.L2
	movzx	r11d, BYTE PTR [rcx+rax]
	movsxd	r11, DWORD PTR [r9+r11*4]
	add	r11, r9
	jmp	r11
	.section .rdata,"dr"
	.align 4
.L4:
	.long	.L10-.L4
	.long	.L9-.L4
	.long	.L8-.L4
	.long	.L7-.L4
	.long	.L6-.L4
	.long	.L5-.L4
	.long	.L3-.L4
	.text
	.p2align 4,,10
	.p2align 3
.L5:
	xor	edx, 51
	movsxd	rdx, edx
	add	r8, rdx
	.p2align 4
	.p2align 3
.L11:
	add	rax, 1
	cmp	rax, 1000000
	jne	.L12
	mov	rax, r8
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	lea	edx, 5[rdx+rdx]
	movsxd	rdx, edx
	add	r8, rdx
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L7:
	sub	edx, 7
	movsxd	rdx, edx
	add	r8, rdx
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L8:
	xor	edx, 85
	movsxd	rdx, edx
	add	r8, rdx
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L9:
	lea	edx, [rdx+rdx*2]
	movsxd	rdx, edx
	add	r8, rdx
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L10:
	add	edx, 1
	movsxd	rdx, edx
	add	r8, rdx
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L3:
	add	edx, 13
	movsxd	rdx, edx
	add	r8, rdx
	jmp	.L11
.L2:
	lea	edx, -3[rdx+rdx*4]
	movsxd	rdx, edx
	add	r8, rdx
	jmp	.L11
	.seh_endproc
	.p2align 4
	.def	"_Z7pgo_sumPKiyi.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z7pgo_sumPKiyi.constprop.0"
"_Z7pgo_sumPKiyi.constprop.0":
.LFB15202:
	.seh_endprologue
	xor	r8d, r8d
	lea	r9, 4000000[rcx]
	.p2align 5
	.p2align 4
	.p2align 3
.L16:
	movsxd	rax, DWORD PTR [rcx]
	cmp	eax, edx
	jge	.L17
	add	rcx, 4
	add	r8, rax
	cmp	rcx, r9
	jne	.L16
	mov	rax, r8
	ret
	.p2align 4,,10
	.p2align 3
.L17:
	add	rcx, 4
	cmp	rcx, r9
	jne	.L16
	mov	rax, r8
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.def	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0"
"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0":
.LFB15203:
	.seh_endprologue
	test	rcx, rcx
	je	.L20
	sub	rdx, rcx
	jmp	"_ZdlPvy"
.L20:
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
	je	.L22
	sub	rdx, rcx
	jmp	"_ZdlPvy"
.L22:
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
	jle	.L24
	mov	rsi, rax
	sar	rax, 4
	sar	rsi, 3
	test	rdi, rdi
	je	.L116
.L26:
	lea	rax, [rbx+rax*8]
	sub	rdi, 1
	movsd	xmm1, QWORD PTR [rbx]
	lea	r9, 8[rbx]
	movsd	xmm0, QWORD PTR 8[rbx]
	movsd	xmm2, QWORD PTR [rax]
	movsd	xmm3, QWORD PTR -8[r10]
	comisd	xmm2, xmm0
	jbe	.L104
	comisd	xmm3, xmm2
	ja	.L108
	comisd	xmm3, xmm0
	ja	.L115
.L114:
	movsd	QWORD PTR [rbx], xmm0
	movsd	QWORD PTR 8[rbx], xmm1
.L62:
	comisd	xmm0, xmm1
	mov	rdx, r10
	lea	rax, 8[r9]
	jbe	.L109
	.p2align 5
	.p2align 4
	.p2align 3
.L72:
	mov	rcx, rax
	movsd	xmm1, QWORD PTR [rax]
	add	rax, 8
	comisd	xmm0, xmm1
	ja	.L72
	movsd	xmm2, QWORD PTR -8[rdx]
	lea	rax, -16[rdx]
	comisd	xmm2, xmm0
	jbe	.L110
	.p2align 5
	.p2align 4
	.p2align 3
.L75:
	mov	rdx, rax
	movsd	xmm2, QWORD PTR [rax]
	sub	rax, 8
	comisd	xmm2, xmm0
	ja	.L75
	cmp	rcx, rdx
	jnb	.L117
.L77:
	movsd	QWORD PTR [rcx], xmm2
	lea	r9, 8[rcx]
	movsd	QWORD PTR [rdx], xmm1
	movsd	xmm0, QWORD PTR [rbx]
	movsd	xmm1, QWORD PTR 8[rcx]
	lea	rax, 8[r9]
	comisd	xmm0, xmm1
	ja	.L72
.L109:
	movsd	xmm2, QWORD PTR -8[rdx]
	mov	rcx, r9
	lea	rax, -16[rdx]
	comisd	xmm2, xmm0
	ja	.L75
	.p2align 4
	.p2align 3
.L110:
	sub	rdx, 8
	cmp	rcx, rdx
	jb	.L77
	.p2align 4
	.p2align 3
.L117:
	mov	r8, rdi
	mov	rdx, r10
	mov	QWORD PTR 40[rsp], rcx
	call	"_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0"
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, rbx
	cmp	rax, 128
	jle	.L24
	mov	rsi, rax
	mov	r10, QWORD PTR 40[rsp]
	sar	rax, 4
	sar	rsi, 3
	test	rdi, rdi
	jne	.L26
.L116:
	lea	r9, -1[rsi]
	lea	r11, -8[rbx+rax*8]
	lea	r8, -1[rax]
	sar	r9
	movsd	xmm2, QWORD PTR [r11]
	mov	rcx, r11
	mov	rdi, r8
	cmp	r8, r9
	jge	.L27
.L120:
	mov	rbp, r8
	jmp	.L29
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L82:
	mov	rbp, rax
.L29:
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
	jl	.L82
	test	sil, 1
	jne	.L111
	cmp	rax, rdi
	je	.L32
.L111:
	lea	rdx, -1[rax]
.L31:
	sar	rdx
	cmp	r8, rax
	jl	.L37
	jmp	.L34
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L119:
	movsd	QWORD PTR [rax], xmm0
	lea	rax, -1[rdx]
	shr	rax, 63
	lea	rcx, -1[rax+rdx]
	mov	rax, rdx
	cmp	r8, rdx
	jge	.L118
	sar	rcx
	mov	rdx, rcx
.L37:
	lea	rbp, [rbx+rdx*8]
	lea	rax, [rbx+rax*8]
	movsd	xmm0, QWORD PTR 0[rbp]
	comisd	xmm2, xmm0
	ja	.L119
.L35:
	movsd	QWORD PTR [rax], xmm2
	test	r8, r8
	je	.L39
.L38:
	sub	r11, 8
	sub	r8, 1
	movsd	xmm2, QWORD PTR [r11]
	mov	rcx, r11
	cmp	r8, r9
	jl	.L120
.L27:
	test	sil, 1
	jne	.L34
	cmp	r8, rdi
	je	.L121
.L34:
	movsd	QWORD PTR [rcx], xmm2
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L104:
	comisd	xmm3, xmm0
	ja	.L114
	comisd	xmm3, xmm2
	jbe	.L108
.L115:
	movsd	QWORD PTR [rbx], xmm3
	movsd	QWORD PTR -8[r10], xmm1
	movsd	xmm1, QWORD PTR 8[rbx]
	movsd	xmm0, QWORD PTR [rbx]
	jmp	.L62
.L108:
	movsd	QWORD PTR [rbx], xmm2
	movsd	QWORD PTR [rax], xmm1
	movsd	xmm1, QWORD PTR 8[rbx]
	movsd	xmm0, QWORD PTR [rbx]
	jmp	.L62
.L127:
	movsd	QWORD PTR [rbx], xmm2
.L24:
	add	rsp, 48
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	ret
.L39:
	mov	rax, r10
	sub	rax, rbx
	cmp	rax, 8
	jle	.L24
	lea	r9, -8[r10]
	lea	r8, -8[rax]
.L57:
	movsd	xmm0, QWORD PTR [rbx]
	mov	rdi, r8
	movsd	xmm2, QWORD PTR [r9]
	sar	rdi, 3
	movsd	QWORD PTR [r9], xmm0
	cmp	r8, 16
	jle	.L42
	lea	rsi, -1[rdi]
	xor	r10d, r10d
	sar	rsi
	jmp	.L43
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L123:
	movsd	QWORD PTR [rbx+r10*8], xmm1
	cmp	rsi, rcx
	jle	.L122
	mov	rax, rcx
.L45:
	mov	r10, rax
.L43:
	lea	rdx, 1[r10]
	lea	rcx, [rdx+rdx]
	sal	rdx, 4
	lea	rax, -1[rcx]
	add	rdx, rbx
	lea	r11, [rbx+rax*8]
	movsd	xmm1, QWORD PTR [rdx]
	movsd	xmm0, QWORD PTR [r11]
	comisd	xmm0, xmm1
	jbe	.L123
	movsd	QWORD PTR [rbx+r10*8], xmm0
	cmp	rsi, rax
	jg	.L45
.L46:
	and	edi, 1
	jne	.L113
	mov	rdx, r8
	sar	rdx, 4
	sub	rdx, 1
	cmp	rdx, rax
	je	.L51
.L113:
	lea	rdx, -1[rax]
	shr	rdx, 63
	lea	rdx, -1[rax+rdx]
	sar	rdx
	test	rax, rax
	jne	.L56
	jmp	.L124
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L126:
	movsd	QWORD PTR [rax], xmm0
	lea	rax, -1[rdx]
	shr	rax, 63
	lea	rcx, -1[rax+rdx]
	mov	rax, rdx
	test	rdx, rdx
	je	.L125
	sar	rcx
	mov	rdx, rcx
.L56:
	lea	r10, [rbx+rdx*8]
	lea	rax, [rbx+rax*8]
	movsd	xmm0, QWORD PTR [r10]
	comisd	xmm2, xmm0
	ja	.L126
.L52:
	movsd	QWORD PTR [rax], xmm2
	cmp	r8, 8
	jle	.L24
.L112:
	sub	r9, 8
	sub	r8, 8
	jmp	.L57
.L125:
	mov	rax, r10
	jmp	.L52
.L122:
	mov	r11, rdx
	mov	rax, rcx
	jmp	.L46
.L118:
	mov	rax, rbp
	jmp	.L35
.L42:
	and	edi, 1
	jne	.L127
	mov	rax, rbx
	cmp	r8, 16
	jne	.L52
	mov	r11, rbx
	xor	eax, eax
.L51:
	lea	rcx, 1[rax+rax]
	mov	rdx, rax
	movsd	xmm0, QWORD PTR [rbx+rcx*8]
	mov	rax, rcx
	movsd	QWORD PTR [r11], xmm0
	jmp	.L56
.L121:
	mov	rax, r8
.L32:
	lea	rdx, [rax+rax]
	lea	rax, 1[rdx]
	lea	rbp, [rbx+rax*8]
	movsd	xmm0, QWORD PTR 0[rbp]
	movsd	QWORD PTR [rcx], xmm0
	mov	rcx, rbp
	jmp	.L31
.L124:
	movsd	QWORD PTR [r11], xmm2
	jmp	.L112
	.seh_endproc
	.p2align 4
	.globl	"_Z7pgo_sumPKiyi"
	.def	"_Z7pgo_sumPKiyi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z7pgo_sumPKiyi"
"_Z7pgo_sumPKiyi":
.LFB13655:
	.seh_endprologue
	test	rdx, rdx
	je	.L133
	lea	r9, [rcx+rdx*4]
	xor	edx, edx
	.p2align 5
	.p2align 4
	.p2align 3
.L130:
	movsxd	rax, DWORD PTR [rcx]
	cmp	eax, r8d
	jge	.L131
	add	rcx, 4
	add	rdx, rax
	cmp	rcx, r9
	jne	.L130
	mov	rax, rdx
	ret
	.p2align 4,,10
	.p2align 3
.L131:
	add	rcx, 4
	cmp	rcx, r9
	jne	.L130
	mov	rax, rdx
	ret
	.p2align 4,,10
	.p2align 3
.L133:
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
	je	.L147
	xor	eax, eax
	xor	r9d, r9d
	lea	r10, .L138[rip]
	.p2align 4
	.p2align 3
.L146:
	mov	edx, DWORD PTR [r11+rax*4]
	cmp	BYTE PTR [rcx+rax], 6
	ja	.L136
	movzx	ebx, BYTE PTR [rcx+rax]
	movsxd	rbx, DWORD PTR [r10+rbx*4]
	add	rbx, r10
	jmp	rbx
	.section .rdata,"dr"
	.align 4
.L138:
	.long	.L144-.L138
	.long	.L143-.L138
	.long	.L142-.L138
	.long	.L141-.L138
	.long	.L140-.L138
	.long	.L139-.L138
	.long	.L137-.L138
	.text
	.p2align 4,,10
	.p2align 3
.L139:
	xor	edx, 51
	movsxd	rdx, edx
	add	r9, rdx
	.p2align 4
	.p2align 3
.L145:
	add	rax, 1
	cmp	r8, rax
	jne	.L146
	mov	rax, r9
	pop	rbx
	ret
	.p2align 4,,10
	.p2align 3
.L140:
	lea	edx, 5[rdx+rdx]
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L145
	.p2align 4,,10
	.p2align 3
.L141:
	sub	edx, 7
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L145
	.p2align 4,,10
	.p2align 3
.L142:
	xor	edx, 85
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L145
	.p2align 4,,10
	.p2align 3
.L143:
	lea	edx, [rdx+rdx*2]
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L145
	.p2align 4,,10
	.p2align 3
.L144:
	add	edx, 1
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L145
	.p2align 4,,10
	.p2align 3
.L137:
	add	edx, 13
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L145
.L136:
	lea	edx, -3[rdx+rdx*4]
	movsxd	rdx, edx
	add	r9, rdx
	jmp	.L145
	.p2align 4,,10
	.p2align 3
.L147:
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
	mov	r10, rcx
	mov	r9, rdx
	test	rdx, rdx
	je	.L149
	mov	r11, QWORD PTR 16[rcx]
	mov	r8, QWORD PTR 8[rcx]
	mov	rax, r11
	sub	rax, r8
	sar	rax, 2
	cmp	rax, rdx
	jb	.L151
	mov	DWORD PTR [r8], 0
	lea	rcx, 4[r8]
	sub	r9, 1
	je	.L152
	lea	r9, [rcx+r9*4]
	xor	edx, edx
	mov	QWORD PTR 96[rsp], r10
	mov	rax, r9
	mov	QWORD PTR 40[rsp], r9
	sub	rax, r8
	lea	r8, -4[rax]
	call	"memset"
	mov	r9, QWORD PTR 40[rsp]
	mov	r10, QWORD PTR 96[rsp]
	mov	QWORD PTR 8[r10], r9
.L149:
	add	rsp, 48
	pop	rbx
	pop	rsi
	pop	rdi
	pop	r14
	pop	r15
	ret
	.p2align 4,,10
	.p2align 3
.L151:
	mov	rax, QWORD PTR [rcx]
	sub	r8, rax
	mov	rdi, rax
	movabs	rax, 2305843009213693951
	mov	rbx, r8
	sar	r8, 2
	sub	rax, r8
	mov	rsi, r8
	cmp	rax, rdx
	jb	.L169
	cmp	rdx, r8
	mov	rax, r8
	mov	QWORD PTR 104[rsp], rdx
	cmovnb	rax, rdx
	mov	QWORD PTR 96[rsp], rcx
	movabs	rdx, 2305843009213693951
	mov	QWORD PTR 40[rsp], r11
	add	rax, r8
	cmp	rax, rdx
	cmova	rax, rdx
	lea	rcx, 0[0+rax*4]
	lea	r15, 0[0+rax*4]
	call	"_Znwy"
	mov	r9, QWORD PTR 104[rsp]
	mov	r11, QWORD PTR 40[rsp]
	mov	DWORD PTR [rax+rbx], 0
	mov	r10, QWORD PTR 96[rsp]
	mov	r14, rax
	mov	rdx, r9
	sub	rdx, 1
	je	.L154
	lea	r8, 0[0+rdx*4]
	lea	rcx, 4[rax+rbx]
	xor	edx, edx
	call	"memset"
	mov	r9, QWORD PTR 104[rsp]
	mov	r10, QWORD PTR 96[rsp]
	mov	r11, QWORD PTR 40[rsp]
.L154:
	mov	r8, rbx
	test	rbx, rbx
	je	.L155
	mov	rdx, rdi
	mov	rcx, r14
	mov	QWORD PTR 104[rsp], r9
	mov	QWORD PTR 96[rsp], r10
	mov	QWORD PTR 40[rsp], r11
	call	"memcpy"
	mov	r9, QWORD PTR 104[rsp]
	mov	r10, QWORD PTR 96[rsp]
	mov	r11, QWORD PTR 40[rsp]
.L155:
	test	rdi, rdi
	je	.L156
	mov	rdx, r11
	mov	rcx, rdi
	mov	QWORD PTR 104[rsp], r9
	sub	rdx, rdi
	mov	QWORD PTR 96[rsp], r10
	call	"_ZdlPvy"
	mov	r9, QWORD PTR 104[rsp]
	mov	r10, QWORD PTR 96[rsp]
.L156:
	add	r9, rsi
	mov	QWORD PTR [r10], r14
	lea	rax, [r14+r9*4]
	mov	QWORD PTR 8[r10], rax
	lea	rax, [r14+r15]
	mov	QWORD PTR 16[r10], rax
	add	rsp, 48
	pop	rbx
	pop	rsi
	pop	rdi
	pop	r14
	pop	r15
	ret
	.p2align 4,,10
	.p2align 3
.L152:
	mov	QWORD PTR 8[r10], rcx
	add	rsp, 48
	pop	rbx
	pop	rsi
	pop	rdi
	pop	r14
	pop	r15
	ret
.L169:
	lea	rcx, .LC0[rip]
	call	"_ZSt20__throw_length_errorPKc"
	nop
	.seh_endproc
	.section	.text$_ZNSt6vectorIhSaIhEE17_M_default_appendEy,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	"_ZNSt6vectorIhSaIhEE17_M_default_appendEy"
	.def	"_ZNSt6vectorIhSaIhEE17_M_default_appendEy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_ZNSt6vectorIhSaIhEE17_M_default_appendEy"
"_ZNSt6vectorIhSaIhEE17_M_default_appendEy":
.LFB14414:
	push	r14
	.seh_pushreg	r14
	push	rdi
	.seh_pushreg	rdi
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 72
	.seh_stackalloc	72
	.seh_endprologue
	mov	rsi, rcx
	mov	rbx, rdx
	test	rdx, rdx
	je	.L170
	mov	r11, QWORD PTR 16[rcx]
	mov	r9, QWORD PTR 8[rcx]
	mov	rax, r11
	sub	rax, r9
	cmp	rax, rdx
	jb	.L172
	mov	BYTE PTR [r9], 0
	lea	rcx, 1[r9]
	cmp	rdx, 1
	jne	.L173
	mov	QWORD PTR 8[rsi], rcx
.L170:
	add	rsp, 72
	pop	rbx
	pop	rsi
	pop	rdi
	pop	r14
	ret
	.p2align 4,,10
	.p2align 3
.L172:
	mov	rax, QWORD PTR [rcx]
	sub	r9, rax
	mov	rdi, rax
	movabs	rax, 9223372036854775807
	sub	rax, r9
	cmp	rax, rdx
	jb	.L188
	cmp	rdx, r9
	mov	r10, r9
	mov	QWORD PTR 48[rsp], r11
	movabs	rax, 9223372036854775807
	cmovnb	r10, rdx
	mov	QWORD PTR 40[rsp], r9
	lea	rdx, [r10+r9]
	cmp	rdx, rax
	cmovbe	rax, rdx
	mov	rcx, rax
	mov	r14, rax
	call	"_Znwy"
	mov	r9, QWORD PTR 40[rsp]
	cmp	rbx, 1
	mov	r11, QWORD PTR 48[rsp]
	mov	r10, rax
	mov	BYTE PTR [rax+r9], 0
	jne	.L175
	test	r9, r9
	jne	.L176
.L177:
	test	rdi, rdi
	je	.L178
	mov	rdx, r11
	mov	rcx, rdi
	mov	QWORD PTR 48[rsp], r10
	sub	rdx, rdi
	mov	QWORD PTR 40[rsp], r9
	call	"_ZdlPvy"
	mov	r10, QWORD PTR 48[rsp]
	mov	r9, QWORD PTR 40[rsp]
.L178:
	add	rbx, r9
	lea	rax, [r10+r14]
	mov	QWORD PTR [rsi], r10
	add	rbx, r10
	mov	QWORD PTR 16[rsi], rax
	mov	QWORD PTR 8[rsi], rbx
	add	rsp, 72
	pop	rbx
	pop	rsi
	pop	rdi
	pop	r14
	ret
	.p2align 4,,10
	.p2align 3
.L175:
	lea	rcx, 1[rax+r9]
	xor	edx, edx
	lea	r8, -1[rbx]
	mov	QWORD PTR 48[rsp], r9
	mov	QWORD PTR 40[rsp], r11
	mov	QWORD PTR 56[rsp], rax
	call	"memset"
	mov	r9, QWORD PTR 48[rsp]
	mov	r11, QWORD PTR 40[rsp]
	mov	r10, QWORD PTR 56[rsp]
	test	r9, r9
	je	.L177
.L176:
	mov	r8, r9
	mov	rcx, r10
	mov	rdx, rdi
	mov	QWORD PTR 48[rsp], r11
	mov	QWORD PTR 40[rsp], r9
	call	"memcpy"
	mov	r11, QWORD PTR 48[rsp]
	mov	r9, QWORD PTR 40[rsp]
	mov	r10, rax
	jmp	.L177
	.p2align 4,,10
	.p2align 3
.L173:
	lea	r8, -1[rdx]
	xor	edx, edx
	mov	QWORD PTR 40[rsp], r9
	call	"memset"
	mov	r9, QWORD PTR 40[rsp]
	add	r9, rbx
	mov	QWORD PTR 8[rsi], r9
	add	rsp, 72
	pop	rbx
	pop	rsi
	pop	rdi
	pop	r14
	ret
.L188:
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
.LFB15222:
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
	sub	rsp, 32
	.seh_stackalloc	32
	.seh_endprologue
	mov	r12, rcx
	mov	rcx, QWORD PTR 8[rdx]
	mov	rsi, rdx
	mov	rdx, QWORD PTR [rdx]
	mov	rdi, r8
	mov	rbp, r9
	mov	rax, rcx
	sub	rax, rdx
	cmp	rax, 3999996
	jle	.L209
	cmp	rax, 4000000
	jle	.L191
	add	rdx, 4000000
	cmp	rcx, rdx
	je	.L191
	mov	QWORD PTR 8[rsi], rdx
.L191:
	mov	rdx, QWORD PTR 8[rdi]
	mov	rbx, QWORD PTR [rdi]
	mov	rax, rdx
	sub	rax, rbx
	cmp	rax, 999999
	jle	.L210
	cmp	rax, 1000000
	jne	.L211
.L193:
	lea	rdx, .LC1[rip]
	mov	rcx, r12
	call	"strcmp"
	test	eax, eax
	je	.L196
	mov	DWORD PTR 0[rbp], 50
	mov	r8d, 42
	xor	r9d, r9d
	movabs	r12, -7046029254386353131
	movabs	r11, -4658895280553007687
	movabs	r10, -7723592293110705685
	movabs	rbp, 4354685564936845354
	jmp	.L197
	.p2align 4,,10
	.p2align 3
.L212:
	mov	rbx, QWORD PTR [rdi]
.L197:
	lea	rdx, [r8+r12]
	add	r8, rbp
	mov	rax, rdx
	shr	rax, 30
	xor	rax, rdx
	imul	rax, r11
	mov	r13, rax
	shr	r13, 27
	xor	r13, rax
	mov	rax, r8
	shr	rax, 30
	imul	r13, r10
	xor	rax, r8
	imul	rax, r11
	mov	rcx, r13
	shr	rcx, 31
	mov	rdx, rax
	xor	rcx, r13
	shr	rdx, 27
	xor	rdx, rax
	mov	eax, ecx
	imul	rax, rax, 1374389535
	imul	rdx, r10
	shr	rax, 37
	imul	eax, eax, 100
	sub	ecx, eax
	mov	rax, QWORD PTR [rsi]
	mov	DWORD PTR [rax+r9*4], ecx
	mov	rax, rdx
	shr	rax, 31
	xor	rax, rdx
	and	eax, 7
	mov	BYTE PTR [rbx+r9], al
	add	r9, 1
	cmp	r9, 1000000
	jne	.L212
	add	rsp, 32
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	ret
	.p2align 4,,10
	.p2align 3
.L196:
	mov	DWORD PTR 0[rbp], 98
	mov	r8d, 42
	xor	ecx, ecx
	movabs	r12, -7046029254386353131
	movabs	r10, -4658895280553007687
	movabs	r9, -7723592293110705685
	movabs	rbp, 4354685564936845354
	jmp	.L198
	.p2align 4,,10
	.p2align 3
.L213:
	mov	rbx, QWORD PTR [rdi]
.L198:
	lea	rax, [r8+r12]
	add	r8, rbp
	add	rbx, rcx
	mov	rdx, rax
	mov	r13, r8
	shr	rdx, 30
	shr	r13, 30
	xor	rdx, rax
	xor	r13, r8
	imul	rdx, r10
	imul	r13, r10
	mov	rax, rdx
	shr	rax, 27
	xor	rax, rdx
	imul	rax, r9
	mov	rdx, rax
	shr	rdx, 31
	xor	rax, rdx
	mov	edx, eax
	imul	rdx, rdx, 1374389535
	shr	rdx, 37
	imul	r11d, edx, 100
	mov	edx, eax
	mov	rax, QWORD PTR [rsi]
	sub	edx, r11d
	lea	r11, [rax+rcx*4]
	mov	rax, r13
	shr	rax, 27
	xor	rax, r13
	imul	rax, r9
	mov	r13, rax
	shr	r13, 31
	xor	r13, rax
	mov	eax, r13d
	imul	rax, rax, 1374389535
	shr	rax, 37
	imul	r14d, eax, 100
	mov	eax, r13d
	xor	r13d, r13d
	sub	eax, r14d
	cmp	eax, 94
	jbe	.L200
	mov	r14d, eax
	mov	r13d, eax
	imul	r14, r14, 613566757
	shr	r14, 32
	sub	r13d, r14d
	shr	r13d
	add	r13d, r14d
	shr	r13d, 2
	lea	r14d, 0[0+r13*8]
	sub	r14d, r13d
	sub	eax, r14d
	lea	r13d, 1[rax]
.L200:
	add	rcx, 1
	mov	DWORD PTR [r11], edx
	mov	BYTE PTR [rbx], r13b
	cmp	rcx, 1000000
	jne	.L213
	add	rsp, 32
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	ret
	.p2align 4,,10
	.p2align 3
.L211:
	lea	rax, 1000000[rbx]
	cmp	rdx, rax
	je	.L193
	mov	QWORD PTR 8[rdi], rax
	jmp	.L193
	.p2align 4,,10
	.p2align 3
.L210:
	mov	edx, 1000000
	mov	rcx, rdi
	sub	rdx, rax
	call	"_ZNSt6vectorIhSaIhEE17_M_default_appendEy"
	mov	rbx, QWORD PTR [rdi]
	jmp	.L193
	.p2align 4,,10
	.p2align 3
.L209:
	sar	rax, 2
	mov	edx, 1000000
	mov	rcx, rsi
	sub	rdx, rax
	call	"_ZNSt6vectorIiSaIiEE17_M_default_appendEy"
	jmp	.L191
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
	sub	rsp, 248
	.seh_stackalloc	248
	movaps	XMMWORD PTR 160[rsp], xmm6
	.seh_savexmm	xmm6, 160
	movaps	XMMWORD PTR 176[rsp], xmm7
	.seh_savexmm	xmm7, 176
	movaps	XMMWORD PTR 192[rsp], xmm8
	.seh_savexmm	xmm8, 192
	movaps	XMMWORD PTR 208[rsp], xmm9
	.seh_savexmm	xmm9, 208
	movaps	XMMWORD PTR 224[rsp], xmm10
	.seh_savexmm	xmm10, 224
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
	jle	.L215
	mov	rdi, QWORD PTR 8[rsi]
	lea	rdx, .LC3[rip]
	mov	rcx, rdi
	call	"strcmp"
	test	eax, eax
	je	.L423
	cmp	ebx, 4
	jg	.L424
.L219:
	mov	QWORD PTR 48[rsp], rdi
.L236:
	lea	rax, 96[rsp]
	movsd	xmm6, QWORD PTR .LC7[rip]
	mov	QWORD PTR 56[rsp], 0
	lea	rdi, .LC1[rip]
	mov	QWORD PTR 64[rsp], rax
	movsd	xmm7, QWORD PTR .LC11[rip]
.L324:
	mov	rdx, QWORD PTR 64[rsp]
	pxor	xmm0, xmm0
	lea	r9, 92[rsp]
	lea	r8, 128[rsp]
	mov	rcx, rdi
	mov	DWORD PTR 92[rsp], 50
	mov	QWORD PTR 112[rsp], 0
	mov	QWORD PTR 144[rsp], 0
	movaps	XMMWORD PTR 96[rsp], xmm0
	movaps	XMMWORD PTR 128[rsp], xmm0
.LEHB1:
	call	"_ZL13make_workloadPKcyRSt6vectorIiSaIiEERS1_IhSaIhEERi.constprop.0"
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	ecx, 72
	call	"_Znwy"
.LEHE1:
	mov	rbx, rax
	lea	r12, 72[rax]
	mov	r13, rax
	mov	r14d, 9
	.p2align 4
	.p2align 3
.L237:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	pxor	xmm8, xmm8
	cvtsi2sd	xmm8, rax
	divsd	xmm8, xmm6
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	r11, rax
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	add	r11, rax
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	add	r11, rax
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	r10, rax
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	add	r10, r11
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	add	r10, rax
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	rsi, rax
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	add	rsi, r10
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, QWORD PTR 96[rsp]
	add	rsi, rax
	call	"_Z7pgo_sumPKiyi.constprop.0"
	add	rsi, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	divsd	xmm0, xmm6
	subsd	xmm0, xmm8
	mulsd	xmm0, xmm6
	divsd	xmm0, xmm7
	movapd	xmm8, xmm0
	cmp	r12, rbx
	je	.L238
	movsd	QWORD PTR [rbx], xmm0
	add	rbx, 8
	sub	r14d, 1
	jne	.L237
.L240:
	sub	rbx, r13
	je	.L420
	mov	rcx, rbx
.LEHB2:
	call	"_Znwy"
.LEHE2:
	mov	r8, rbx
	mov	rdx, r13
	mov	rcx, rax
	mov	rsi, rax
	lea	r14, [rax+rbx]
	call	"memcpy"
	mov	rax, rbx
	mov	rdx, r14
	mov	rcx, rsi
	sar	rax, 3
	bsr	r8, rax
	mov	QWORD PTR 72[rsp], rax
	add	r8, r8
	call	"_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0"
	cmp	rbx, 128
	jle	.L245
	lea	rax, 128[rsi]
	lea	rdx, 8[rsi]
	mov	ecx, 8
	jmp	.L257
	.p2align 4,,10
	.p2align 3
.L425:
	mov	r8d, 8
	sub	r8, rcx
	add	r8, rdx
	cmp	rcx, 8
	je	.L248
	cmp	ecx, 32
	ja	.L250
	mov	r9d, ecx
	movdqu	xmm2, XMMWORD PTR [rsi]
	movdqu	xmm0, XMMWORD PTR -16[rsi+r9]
	movups	XMMWORD PTR [r8], xmm2
	movups	XMMWORD PTR -16[r8+r9], xmm0
.L252:
	add	rdx, 8
	movsd	QWORD PTR [rsi], xmm1
	add	rcx, 8
	cmp	rdx, rax
	je	.L261
.L257:
	movsd	xmm1, QWORD PTR [rdx]
	movsd	xmm0, QWORD PTR [rsi]
	mov	r9, rdx
	comisd	xmm0, xmm1
	ja	.L425
	movsd	xmm0, QWORD PTR -8[rdx]
	lea	r8, -8[rdx]
	comisd	xmm0, xmm1
	jbe	.L254
	.p2align 5
	.p2align 4
	.p2align 3
.L256:
	movsd	QWORD PTR 8[r8], xmm0
	mov	r9, r8
	movsd	xmm0, QWORD PTR -8[r8]
	sub	r8, 8
	comisd	xmm0, xmm1
	ja	.L256
.L254:
	add	rdx, 8
	movsd	QWORD PTR [r9], xmm1
	add	rcx, 8
	cmp	rdx, rax
	jne	.L257
	.p2align 4
	.p2align 3
.L261:
	movsd	xmm1, QWORD PTR [rax]
	movsd	xmm0, QWORD PTR -8[rax]
	lea	rdx, -8[rax]
	comisd	xmm0, xmm1
	jbe	.L405
	.p2align 5
	.p2align 4
	.p2align 3
.L260:
	movsd	QWORD PTR 8[rdx], xmm0
	mov	rcx, rdx
	movsd	xmm0, QWORD PTR -8[rdx]
	sub	rdx, 8
	comisd	xmm0, xmm1
	ja	.L260
.L258:
	add	rax, 8
	movsd	QWORD PTR [rcx], xmm1
	cmp	rax, r14
	jne	.L261
.L409:
	mov	r14, QWORD PTR 72[rsp]
	mov	rdx, rbx
	mov	rcx, rsi
	shr	r14
	movsd	xmm9, QWORD PTR [rsi+r14*8]
	call	"_ZdlPvy"
.L274:
	mov	rdx, r12
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
	mov	rdx, QWORD PTR 96[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	mov	rdx, QWORD PTR 96[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	mov	ecx, 72
.LEHB3:
	call	"_Znwy"
.LEHE3:
	mov	rbx, rax
	lea	r12, 72[rax]
	mov	r13, rax
	mov	r14d, 9
	.p2align 4
	.p2align 3
.L280:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rdx, QWORD PTR 96[rsp]
	pxor	xmm8, xmm8
	mov	rcx, QWORD PTR 128[rsp]
	cvtsi2sd	xmm8, rax
	divsd	xmm8, xmm6
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	mov	r15, rax
	mov	rdx, QWORD PTR 96[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	mov	rdx, QWORD PTR 96[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	add	r15, rax
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	mov	rdx, QWORD PTR 96[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	add	r15, rax
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	mov	rdx, QWORD PTR 96[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	add	r15, rax
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	mov	rdx, QWORD PTR 96[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	add	r15, rax
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	mov	rdx, QWORD PTR 96[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	add	r15, rax
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	mov	rdx, QWORD PTR 96[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	add	r15, rax
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	add	r15, rax
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	divsd	xmm0, xmm6
	subsd	xmm0, xmm8
	mulsd	xmm0, xmm6
	divsd	xmm0, xmm7
	movapd	xmm8, xmm0
	cmp	rbx, r12
	je	.L281
	movsd	QWORD PTR [rbx], xmm0
	add	rbx, 8
	sub	r14d, 1
	jne	.L280
.L283:
	sub	rbx, r13
	je	.L420
	mov	rcx, rbx
.LEHB4:
	call	"_Znwy"
.LEHE4:
	mov	r8, rbx
	mov	rdx, r13
	mov	rcx, rax
	mov	rsi, rax
	lea	rbp, [rax+rbx]
	call	"memcpy"
	mov	rax, rbx
	mov	rdx, rbp
	mov	rcx, rsi
	sar	rax, 3
	bsr	r8, rax
	mov	QWORD PTR 72[rsp], rax
	add	r8, r8
	call	"_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0"
	cmp	rbx, 128
	jle	.L288
	lea	rax, 128[rsi]
	lea	rdx, 8[rsi]
	mov	ecx, 8
	movq	r14, xmm9
	jmp	.L300
	.p2align 4,,10
	.p2align 3
.L427:
	mov	r8d, 8
	sub	r8, rcx
	add	r8, rdx
	cmp	rcx, 8
	je	.L291
	cmp	ecx, 32
	ja	.L293
	mov	r9d, ecx
	movdqu	xmm2, XMMWORD PTR [rsi]
	movdqu	xmm0, XMMWORD PTR -16[rsi+r9]
	movups	XMMWORD PTR [r8], xmm2
	movups	XMMWORD PTR -16[r8+r9], xmm0
.L295:
	add	rdx, 8
	movsd	QWORD PTR [rsi], xmm1
	add	rcx, 8
	cmp	rdx, rax
	je	.L426
.L300:
	movsd	xmm1, QWORD PTR [rdx]
	movsd	xmm0, QWORD PTR [rsi]
	mov	r9, rdx
	comisd	xmm0, xmm1
	ja	.L427
	movsd	xmm0, QWORD PTR -8[rdx]
	lea	r8, -8[rdx]
	comisd	xmm0, xmm1
	jbe	.L297
	.p2align 5
	.p2align 4
	.p2align 3
.L299:
	movsd	QWORD PTR 8[r8], xmm0
	mov	r9, r8
	movsd	xmm0, QWORD PTR -8[r8]
	sub	r8, 8
	comisd	xmm0, xmm1
	ja	.L299
.L297:
	add	rdx, 8
	movsd	QWORD PTR [r9], xmm1
	add	rcx, 8
	cmp	rdx, rax
	jne	.L300
.L426:
	movq	xmm9, r14
	.p2align 4
	.p2align 3
.L304:
	movsd	xmm1, QWORD PTR [rax]
	movsd	xmm0, QWORD PTR -8[rax]
	lea	rdx, -8[rax]
	comisd	xmm0, xmm1
	jbe	.L411
	.p2align 5
	.p2align 4
	.p2align 3
.L303:
	movsd	QWORD PTR 8[rdx], xmm0
	mov	rcx, rdx
	movsd	xmm0, QWORD PTR -8[rdx]
	sub	rdx, 8
	comisd	xmm0, xmm1
	ja	.L303
.L301:
	add	rax, 8
	movsd	QWORD PTR [rcx], xmm1
	cmp	rax, rbp
	jne	.L304
.L415:
	mov	r14, QWORD PTR 72[rsp]
	mov	rdx, rbx
	mov	rcx, rsi
	shr	r14
	movsd	xmm8, QWORD PTR [rsi+r14*8]
	call	"_ZdlPvy"
.L317:
	mov	rdx, r12
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
	mov	rdx, QWORD PTR 48[rsp]
	movapd	xmm3, xmm9
	mov	r8, rdi
	movq	r9, xmm9
	lea	rcx, .LC13[rip]
.LEHB5:
	call	__mingw_printf
	mov	rdx, QWORD PTR 48[rsp]
	movapd	xmm3, xmm8
	movq	r9, xmm8
	mov	r8, rdi
	lea	rcx, .LC14[rip]
	call	__mingw_printf
.LEHE5:
	mov	rcx, QWORD PTR 128[rsp]
	test	rcx, rcx
	je	.L322
	mov	rdx, QWORD PTR 144[rsp]
	sub	rdx, rcx
	call	"_ZdlPvy"
.L322:
	mov	rcx, QWORD PTR 96[rsp]
	test	rcx, rcx
	je	.L323
	mov	rdx, QWORD PTR 112[rsp]
	sub	rdx, rcx
	call	"_ZdlPvy"
.L323:
	lea	rdi, .LC15[rip]
	cmp	QWORD PTR 56[rsp], 8
	je	.L402
	mov	QWORD PTR 56[rsp], 8
	jmp	.L324
	.p2align 4,,10
	.p2align 3
.L238:
	movabs	rsi, 1152921504606846975
	mov	rbx, r12
	sub	rbx, r13
	mov	rax, rbx
	sar	rax, 3
	cmp	rax, rsi
	je	.L428
	test	rax, rax
	mov	esi, 1
	cmovne	rsi, rax
	add	rsi, rax
	movabs	rax, 1152921504606846975
	cmp	rsi, rax
	cmova	rsi, rax
	sal	rsi, 3
	mov	rcx, rsi
.LEHB6:
	call	"_Znwy"
.LEHE6:
	mov	r15, rax
	movsd	QWORD PTR [rax+rbx], xmm8
	test	rbx, rbx
	je	.L242
	mov	r8, rbx
	mov	rdx, r13
	mov	rcx, rax
	call	"memcpy"
.L242:
	lea	rbx, 8[r15+rbx]
	test	r13, r13
	je	.L243
	mov	rdx, r12
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
.L243:
	lea	r12, [r15+rsi]
	mov	r13, r15
	sub	r14d, 1
	jne	.L237
	jmp	.L240
	.p2align 4,,10
	.p2align 3
.L281:
	movabs	rsi, 1152921504606846975
	mov	rbx, r12
	sub	rbx, r13
	mov	rax, rbx
	sar	rax, 3
	cmp	rax, rsi
	je	.L429
	test	rax, rax
	mov	esi, 1
	cmovne	rsi, rax
	add	rsi, rax
	movabs	rax, 1152921504606846975
	cmp	rsi, rax
	cmova	rsi, rax
	sal	rsi, 3
	mov	rcx, rsi
.LEHB7:
	call	"_Znwy"
.LEHE7:
	mov	r15, rax
	movsd	QWORD PTR [rax+rbx], xmm8
	test	rbx, rbx
	je	.L285
	mov	r8, rbx
	mov	rdx, r13
	mov	rcx, rax
	call	"memcpy"
.L285:
	lea	rbx, 8[r15+rbx]
	test	r13, r13
	je	.L286
	mov	rdx, r12
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
.L286:
	lea	r12, [r15+rsi]
	mov	r13, r15
	sub	r14d, 1
	jne	.L280
	jmp	.L283
	.p2align 4,,10
	.p2align 3
.L420:
	movsd	xmm0, QWORD PTR ds:0
	ud2
	.p2align 4,,10
	.p2align 3
.L250:
	cmp	ecx, 64
	jbe	.L251
	mov	r9d, ecx
	movdqu	xmm9, XMMWORD PTR 16[rsi]
	movdqu	xmm8, XMMWORD PTR 32[rsi]
	lea	r10, [rsi+r9]
	movdqu	xmm5, XMMWORD PTR 48[rsi]
	movdqu	xmm10, XMMWORD PTR [rsi]
	movdqu	xmm4, XMMWORD PTR -16[r10]
	movdqu	xmm3, XMMWORD PTR -32[r10]
	movdqu	xmm2, XMMWORD PTR -48[r10]
	movdqu	xmm0, XMMWORD PTR -64[r10]
	movups	XMMWORD PTR [r8], xmm10
	movups	XMMWORD PTR 16[r8], xmm9
	movups	XMMWORD PTR 32[r8], xmm8
	movups	XMMWORD PTR 48[r8], xmm5
	movups	XMMWORD PTR -16[r8+r9], xmm4
	movups	XMMWORD PTR -32[r8+r9], xmm3
	movups	XMMWORD PTR -48[r8+r9], xmm2
	movups	XMMWORD PTR -64[r8+r9], xmm0
	jmp	.L252
	.p2align 4,,10
	.p2align 3
.L293:
	cmp	ecx, 64
	jbe	.L294
	mov	r9d, ecx
	movdqu	xmm9, XMMWORD PTR 16[rsi]
	movdqu	xmm8, XMMWORD PTR 32[rsi]
	lea	r10, [rsi+r9]
	movdqu	xmm5, XMMWORD PTR 48[rsi]
	movdqu	xmm10, XMMWORD PTR [rsi]
	movdqu	xmm4, XMMWORD PTR -16[r10]
	movdqu	xmm3, XMMWORD PTR -32[r10]
	movdqu	xmm2, XMMWORD PTR -48[r10]
	movdqu	xmm0, XMMWORD PTR -64[r10]
	movups	XMMWORD PTR [r8], xmm10
	movups	XMMWORD PTR 16[r8], xmm9
	movups	XMMWORD PTR 32[r8], xmm8
	movups	XMMWORD PTR 48[r8], xmm5
	movups	XMMWORD PTR -16[r8+r9], xmm4
	movups	XMMWORD PTR -32[r8+r9], xmm3
	movups	XMMWORD PTR -48[r8+r9], xmm2
	movups	XMMWORD PTR -64[r8+r9], xmm0
	jmp	.L295
.L245:
	cmp	rbx, 8
	je	.L263
	lea	r15, 8[rsi]
	mov	ebp, 8
	jmp	.L272
	.p2align 4,,10
	.p2align 3
.L430:
	mov	ecx, 8
	sub	rcx, rbp
	add	rcx, r15
	cmp	rbp, 8
	jle	.L266
	mov	r8, rbp
	mov	rdx, rsi
	call	"memmove"
.L267:
	movsd	QWORD PTR [rsi], xmm8
.L268:
	add	r15, 8
	add	rbp, 8
	cmp	r15, r14
	je	.L409
.L272:
	movsd	xmm8, QWORD PTR [r15]
	movsd	xmm0, QWORD PTR [rsi]
	comisd	xmm0, xmm8
	ja	.L430
	movsd	xmm0, QWORD PTR -8[r15]
	lea	rax, -8[r15]
	comisd	xmm0, xmm8
	jbe	.L408
	.p2align 5
	.p2align 4
	.p2align 3
.L271:
	movsd	QWORD PTR 8[rax], xmm0
	mov	rdx, rax
	movsd	xmm0, QWORD PTR -8[rax]
	sub	rax, 8
	comisd	xmm0, xmm8
	ja	.L271
.L269:
	movsd	QWORD PTR [rdx], xmm8
	jmp	.L268
.L288:
	cmp	rbx, 8
	je	.L306
	lea	r14, 8[rsi]
	mov	r15d, 8
	jmp	.L315
	.p2align 4,,10
	.p2align 3
.L431:
	mov	ecx, 8
	sub	rcx, r15
	add	rcx, r14
	cmp	r15, 8
	jle	.L309
	mov	r8, r15
	mov	rdx, rsi
	call	"memmove"
.L310:
	movsd	QWORD PTR [rsi], xmm8
.L311:
	add	r14, 8
	add	r15, 8
	cmp	r14, rbp
	je	.L415
.L315:
	movsd	xmm8, QWORD PTR [r14]
	movsd	xmm0, QWORD PTR [rsi]
	comisd	xmm0, xmm8
	ja	.L431
	movsd	xmm0, QWORD PTR -8[r14]
	lea	rax, -8[r14]
	comisd	xmm0, xmm8
	jbe	.L414
	.p2align 5
	.p2align 4
	.p2align 3
.L314:
	movsd	QWORD PTR 8[rax], xmm0
	mov	rdx, rax
	movsd	xmm0, QWORD PTR -8[rax]
	sub	rax, 8
	comisd	xmm0, xmm8
	ja	.L314
.L312:
	movsd	QWORD PTR [rdx], xmm8
	jmp	.L311
.L423:
	xor	r9d, r9d
	xor	r8d, r8d
	mov	rcx, QWORD PTR 16[rsi]
	lea	rdx, 96[rsp]
	mov	QWORD PTR 104[rsp], r8
	mov	QWORD PTR 136[rsp], r8
	lea	r8, 128[rsp]
	mov	QWORD PTR 96[rsp], r9
	mov	QWORD PTR 112[rsp], r9
	mov	QWORD PTR 128[rsp], r9
	mov	QWORD PTR 144[rsp], r9
	lea	r9, 92[rsp]
	mov	DWORD PTR 92[rsp], 50
.LEHB8:
	call	"_ZL13make_workloadPKcyRSt6vectorIiSaIiEERS1_IhSaIhEERi.constprop.0"
.LEHE8:
	mov	rdi, QWORD PTR 96[rsp]
	mov	rbp, QWORD PTR 128[rsp]
	mov	esi, 40
	xor	r14d, r14d
	mov	r13, QWORD PTR 144[rsp]
	mov	r12, QWORD PTR 112[rsp]
	.p2align 4
	.p2align 3
.L217:
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, rdi
	call	"_Z7pgo_sumPKiyi.constprop.0"
	mov	rdx, rdi
	mov	rcx, rbp
	mov	rbx, rax
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	add	rbx, rax
	add	r14, rbx
	sub	esi, 1
	jne	.L217
	mov	rdx, r13
	call	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0"
	mov	rdx, r12
	mov	rcx, rdi
	call	"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0"
	nop
.L402:
	movaps	xmm6, XMMWORD PTR 160[rsp]
	xor	eax, eax
	movaps	xmm7, XMMWORD PTR 176[rsp]
	movaps	xmm8, XMMWORD PTR 192[rsp]
	movaps	xmm9, XMMWORD PTR 208[rsp]
	movaps	xmm10, XMMWORD PTR 224[rsp]
	add	rsp, 248
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	ret
.L405:
	mov	rcx, rax
	jmp	.L258
.L294:
	mov	r9d, ecx
	movdqu	xmm4, XMMWORD PTR [rsi]
	movdqu	xmm3, XMMWORD PTR 16[rsi]
	movdqu	xmm2, XMMWORD PTR -16[rsi+r9]
	movdqu	xmm0, XMMWORD PTR -32[rsi+r9]
	movups	XMMWORD PTR [r8], xmm4
	movups	XMMWORD PTR 16[r8], xmm3
	movups	XMMWORD PTR -16[r8+r9], xmm2
	movups	XMMWORD PTR -32[r8+r9], xmm0
	jmp	.L295
.L251:
	mov	r9d, ecx
	movdqu	xmm4, XMMWORD PTR [rsi]
	movdqu	xmm3, XMMWORD PTR 16[rsi]
	movdqu	xmm2, XMMWORD PTR -16[rsi+r9]
	movdqu	xmm0, XMMWORD PTR -32[rsi+r9]
	movups	XMMWORD PTR [r8], xmm4
	movups	XMMWORD PTR 16[r8], xmm3
	movups	XMMWORD PTR -16[r8+r9], xmm2
	movups	XMMWORD PTR -32[r8+r9], xmm0
	jmp	.L252
.L215:
	lea	rax, .LC2[rip]
	mov	QWORD PTR 48[rsp], rax
	jne	.L236
	mov	rdi, QWORD PTR 8[rsi]
	jmp	.L219
.L411:
	mov	rcx, rax
	jmp	.L301
.L266:
	jne	.L267
	movsd	QWORD PTR [rcx], xmm0
	jmp	.L267
.L309:
	jne	.L310
	movsd	QWORD PTR [rcx], xmm0
	jmp	.L310
.L424:
	lea	rdx, .LC4[rip]
	mov	rcx, rdi
	call	"strcmp"
	mov	ebx, eax
	test	eax, eax
	jne	.L219
	mov	rax, QWORD PTR 24[rsi]
	mov	rbp, QWORD PTR 32[rsi]
	lea	rdi, 144[rsp]
	mov	QWORD PTR 128[rsp], rdi
	mov	r13, QWORD PTR 16[rsi]
	mov	QWORD PTR 48[rsp], rax
	test	rbp, rbp
	je	.L432
	mov	rcx, rbp
	call	"strlen"
	mov	rsi, rax
	cmp	rax, 15
	ja	.L433
	cmp	rax, 1
	jne	.L223
	movzx	eax, BYTE PTR 0[rbp]
	mov	BYTE PTR 144[rsp], al
.L224:
	mov	rax, QWORD PTR 128[rsp]
	mov	BYTE PTR [rax+rsi], 0
	mov	rbp, QWORD PTR 128[rsp]
	mov	QWORD PTR 136[rsp], rsi
	mov	rsi, QWORD PTR __imp__errno[rip]
.LEHB9:
	call	rsi
	mov	edi, DWORD PTR [rax]
	call	rsi
.LEHE9:
	xor	ecx, ecx
	mov	r8d, 10
	mov	DWORD PTR [rax], ecx
	lea	rax, 96[rsp]
	mov	rcx, rbp
	mov	rdx, rax
	mov	QWORD PTR 64[rsp], rax
	call	"strtol"
	mov	r15d, eax
	cmp	rbp, QWORD PTR 96[rsp]
	je	.L434
.LEHB10:
	call	rsi
.LEHE10:
	cmp	DWORD PTR [rax], 34
	je	.L435
	call	rsi
	cmp	DWORD PTR [rax], 0
	je	.L436
.L227:
	lea	rcx, 128[rsp]
	call	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv"
	xor	edx, edx
	mov	rcx, QWORD PTR 48[rsp]
	xor	eax, eax
	mov	QWORD PTR 96[rsp], rdx
	lea	r9, 92[rsp]
	lea	r8, 128[rsp]
	mov	QWORD PTR 112[rsp], rdx
	mov	QWORD PTR 128[rsp], rdx
	mov	QWORD PTR 144[rsp], rdx
	mov	rdx, QWORD PTR 64[rsp]
	mov	QWORD PTR 104[rsp], rax
	mov	QWORD PTR 136[rsp], rax
	mov	DWORD PTR 92[rsp], 50
.LEHB11:
	call	"_ZL13make_workloadPKcyRSt6vectorIiSaIiEERS1_IhSaIhEERi.constprop.0"
.LEHE11:
	mov	rsi, QWORD PTR 96[rsp]
	mov	rbp, QWORD PTR 128[rsp]
	pxor	xmm7, xmm7
	xor	r14d, r14d
	mov	r12, QWORD PTR 144[rsp]
	mov	rdi, QWORD PTR 112[rsp]
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	movsd	xmm6, QWORD PTR .LC7[rip]
	cvtsi2sd	xmm7, rax
	divsd	xmm7, xmm6
	jmp	.L232
.L438:
	mov	edx, DWORD PTR 92[rsp]
	mov	rcx, rsi
	call	"_Z7pgo_sumPKiyi.constprop.0"
.L234:
	add	r14, rax
	add	ebx, 1
.L232:
	cmp	ebx, r15d
	jge	.L437
	lea	rdx, .LC8[rip]
	mov	rcx, r13
	call	"strcmp"
	test	eax, eax
	je	.L438
	mov	rdx, rsi
	mov	rcx, rbp
	call	"_Z10pgo_switchPKhPKiy.constprop.0"
	jmp	.L234
.L414:
	mov	rdx, r14
	jmp	.L312
.L408:
	mov	rdx, r15
	jmp	.L269
.L248:
	movsd	QWORD PTR [r8], xmm0
	jmp	.L252
.L291:
	movsd	QWORD PTR [r8], xmm0
	jmp	.L295
.L306:
	mov	edx, 8
	mov	rcx, rsi
	movsd	xmm8, QWORD PTR [rsi]
	call	"_ZdlPvy"
	jmp	.L317
.L263:
	mov	edx, 8
	mov	rcx, rsi
	movsd	xmm9, QWORD PTR [rsi]
	call	"_ZdlPvy"
	jmp	.L274
.L437:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	divsd	xmm0, xmm6
	subsd	xmm0, xmm7
	movq	r9, xmm0
	mulsd	xmm6, xmm0
	pxor	xmm0, xmm0
	mov	rdx, r13
	mov	QWORD PTR 40[rsp], r14
	cvtsi2sd	xmm0, r15d
	mulsd	xmm0, QWORD PTR .LC10[rip]
	mov	r8, QWORD PTR 48[rsp]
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
	jmp	.L402
.L436:
	call	rsi
	mov	DWORD PTR [rax], edi
	jmp	.L227
.L223:
	test	rax, rax
	je	.L224
	mov	rcx, rdi
.L222:
	mov	r8, rsi
	mov	rdx, rbp
	call	"memcpy"
	jmp	.L224
.L433:
	lea	rcx, 1[rax]
.LEHB13:
	call	"_Znwy"
	mov	QWORD PTR 144[rsp], rsi
	mov	QWORD PTR 128[rsp], rax
	mov	rcx, rax
	jmp	.L222
.L432:
	lea	rcx, .LC5[rip]
	call	"_ZSt19__throw_logic_errorPKc"
.L343:
	mov	rsi, QWORD PTR 96[rsp]
	mov	rbp, QWORD PTR 128[rsp]
	mov	rbx, rax
	mov	r12, QWORD PTR 144[rsp]
	mov	rdi, QWORD PTR 112[rsp]
.L327:
	mov	rdx, r12
	mov	rcx, rbp
.L421:
	call	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0"
	mov	rcx, rsi
	mov	rdx, rdi
	call	"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0"
	mov	rcx, rbx
	call	"_Unwind_Resume"
.L337:
	mov	rbx, rax
.L231:
	lea	rcx, 128[rsp]
	call	"_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv"
	mov	rcx, rbx
	call	"_Unwind_Resume"
.LEHE13:
.L340:
	mov	rbx, rax
	call	rsi
	cmp	DWORD PTR [rax], 0
	jne	.L231
	call	rsi
	mov	DWORD PTR [rax], edi
	jmp	.L231
.L434:
	lea	rcx, .LC6[rip]
.LEHB14:
	call	"_ZSt24__throw_invalid_argumentPKc"
.L435:
	lea	rcx, .LC6[rip]
	call	"_ZSt20__throw_out_of_rangePKc"
.LEHE14:
.L338:
	mov	rbx, rax
	jmp	.L327
.L428:
	lea	rcx, .LC12[rip]
.LEHB15:
	call	"_ZSt20__throw_length_errorPKc"
.LEHE15:
.L344:
.L418:
	mov	rbx, rax
	test	r13, r13
	je	.L279
	mov	rdx, r12
	mov	rcx, r13
	sub	rdx, r13
	call	"_ZdlPvy"
.L279:
	mov	rdx, QWORD PTR 144[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	call	"_ZNSt12_Vector_baseIhSaIhEED2Ev.isra.0"
	mov	rcx, QWORD PTR 96[rsp]
	mov	rdx, QWORD PTR 112[rsp]
	call	"_ZNSt12_Vector_baseIiSaIiEED2Ev.isra.0"
	mov	rcx, rbx
.LEHB16:
	call	"_Unwind_Resume"
.LEHE16:
.L429:
	lea	rcx, .LC12[rip]
.LEHB17:
	call	"_ZSt20__throw_length_errorPKc"
.LEHE17:
.L345:
	jmp	.L418
.L339:
	mov	rbx, rax
	jmp	.L279
.L341:
	jmp	.L418
.L342:
	jmp	.L418
.L336:
	mov	rsi, QWORD PTR 96[rsp]
	mov	rdi, QWORD PTR 112[rsp]
	mov	rbx, rax
	mov	rdx, QWORD PTR 144[rsp]
	mov	rcx, QWORD PTR 128[rsp]
	jmp	.L421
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
	.uleb128 .L339-.LFB13659
	.uleb128 0
	.uleb128 .LEHB2-.LFB13659
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L341-.LFB13659
	.uleb128 0
	.uleb128 .LEHB3-.LFB13659
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L339-.LFB13659
	.uleb128 0
	.uleb128 .LEHB4-.LFB13659
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L342-.LFB13659
	.uleb128 0
	.uleb128 .LEHB5-.LFB13659
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L339-.LFB13659
	.uleb128 0
	.uleb128 .LEHB6-.LFB13659
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L344-.LFB13659
	.uleb128 0
	.uleb128 .LEHB7-.LFB13659
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L345-.LFB13659
	.uleb128 0
	.uleb128 .LEHB8-.LFB13659
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L336-.LFB13659
	.uleb128 0
	.uleb128 .LEHB9-.LFB13659
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L337-.LFB13659
	.uleb128 0
	.uleb128 .LEHB10-.LFB13659
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L340-.LFB13659
	.uleb128 0
	.uleb128 .LEHB11-.LFB13659
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L343-.LFB13659
	.uleb128 0
	.uleb128 .LEHB12-.LFB13659
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L338-.LFB13659
	.uleb128 0
	.uleb128 .LEHB13-.LFB13659
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB14-.LFB13659
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L340-.LFB13659
	.uleb128 0
	.uleb128 .LEHB15-.LFB13659
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L344-.LFB13659
	.uleb128 0
	.uleb128 .LEHB16-.LFB13659
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB13659
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L345-.LFB13659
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
