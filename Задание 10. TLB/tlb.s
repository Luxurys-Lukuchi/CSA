	.file	"tlb.cpp"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"r"
.LC1:
	.string	"AnonHugePages:"
.LC2:
	.string	"%ld"
	.text
	.p2align 4
	.type	_ZL13read_kb_fieldPKcS0_.constprop.0, @function
_ZL13read_kb_fieldPKcS0_.constprop.0:
.LFB2392:
	.cfi_startproc
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 296
	.cfi_def_cfa_offset 336
	mov	rsi, QWORD PTR fs:40
	mov	QWORD PTR 280[rsp], rsi
	lea	rsi, .LC0[rip]
	call	fopen@PLT
	test	rax, rax
	je	.L9
	mov	QWORD PTR 8[rsp], -1
	mov	rbp, rax
	lea	rbx, 16[rsp]
	movabs	r12, 7306937874382810689
	movabs	r13, 4211821571210241383
	.p2align 4
	.p2align 3
.L3:
	mov	rdx, rbp
	mov	esi, 256
	mov	rdi, rbx
	call	fgets@PLT
	test	rax, rax
	je	.L6
	cmp	QWORD PTR [rbx], r12
	jne	.L3
	cmp	QWORD PTR 6[rbx], r13
	jne	.L3
	lea	rdx, 8[rsp]
	lea	rdi, 30[rsp]
	xor	eax, eax
	lea	rsi, .LC2[rip]
	call	__isoc23_sscanf@PLT
.L6:
	mov	rdi, rbp
	call	fclose@PLT
	mov	rax, QWORD PTR 8[rsp]
.L1:
	mov	rdx, QWORD PTR 280[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L12
	add	rsp, 296
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
.L9:
	.cfi_restore_state
	mov	rax, -1
	jmp	.L1
.L12:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2392:
	.size	_ZL13read_kb_fieldPKcS0_.constprop.0, .-_ZL13read_kb_fieldPKcS0_.constprop.0
	.p2align 4
	.globl	_Z5chasePK4Nodejm
	.type	_Z5chasePK4Nodejm, @function
_Z5chasePK4Nodejm:
.LFB1817:
	.cfi_startproc
	endbr64
	mov	eax, esi
	mov	rcx, rdx
	test	rdx, rdx
	je	.L14
	xor	edx, edx
	.p2align 4
	.p2align 4
	.p2align 3
.L15:
	sal	rax, 6
	add	rdx, 1
	mov	eax, DWORD PTR [rdi+rax]
	cmp	rcx, rdx
	jne	.L15
.L14:
	ret
	.cfi_endproc
.LFE1817:
	.size	_Z5chasePK4Nodejm, .-_Z5chasePK4Nodejm
	.section	.rodata.str1.1
.LC3:
	.string	"4k"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC5:
	.string	"basic_string: construction from null is not valid"
	.section	.rodata.str1.1
.LC6:
	.string	"stoull"
.LC7:
	.string	"2m"
.LC8:
	.string	"mmap"
.LC9:
	.string	"madvise"
.LC10:
	.string	"/proc/self/smaps_rollup"
.LC11:
	.string	"/proc/meminfo"
.LC14:
	.string	"%zu,%s,%.3f,%.2f,%ld,%ld\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB15:
	.section	.text.startup,"ax",@progbits
.LHOTB15:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1818:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA1818
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	ecx, 15
	mov	r15d, edi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rsi
	mov	esi, 128
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 248
	.cfi_def_cfa_offset 304
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 232[rsp], rax
	xor	eax, eax
	lea	rdi, 104[rsp]
	lea	rdx, 96[rsp]
	mov	QWORD PTR 96[rsp], 1
	rep stosq
	xor	edi, edi
	call	sched_setaffinity@PLT
	cmp	r15d, 1
	jg	.L77
	mov	r13d, 1024
.L34:
	mov	rbx, r13
	xor	r9d, r9d
	mov	r8d, -1
	xor	edi, edi
	sal	rbx, 20
	mov	ecx, 34
	mov	edx, 3
	lea	rax, 2097152[rbx]
	mov	rsi, rax
	mov	QWORD PTR 16[rsp], rax
	call	mmap@PLT
	mov	r12, rax
	cmp	rax, -1
	je	.L78
	lea	rax, .LC3[rip]
	lea	r8, 2097151[r12]
	mov	rbp, rbx
	mov	edx, 15
	mov	QWORD PTR 24[rsp], rax
	and	r8, -2097152
	shr	rbp, 6
	mov	r15, r8
.L40:
	mov	rsi, rbx
	mov	rdi, r15
	call	madvise@PLT
	test	eax, eax
	jne	.L73
.L41:
	movabs	rcx, 88172645463325252
	xor	eax, eax
	xor	rcx, rbx
	mov	QWORD PTR _ZL9rng_state[rip], rcx
	test	rbp, rbp
	je	.L44
	.p2align 5
	.p2align 4
	.p2align 3
.L42:
	mov	rdx, rax
	sal	rdx, 6
	mov	DWORD PTR [r15+rdx], eax
	add	rax, 1
	cmp	rax, rbp
	jne	.L42
.L44:
	mov	r10, rbp
	lea	r11, -1[rbp]
	sal	r10, 6
	mov	rsi, r11
	lea	rdi, [r15+r10]
	.p2align 4
	.p2align 3
.L43:
	mov	rdx, rcx
	mov	r9d, DWORD PTR -64[rdi]
	sub	rdi, 64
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
	div	rsi
	sal	rdx, 6
	mov	eax, DWORD PTR [r15+rdx]
	mov	DWORD PTR [rdi], eax
	mov	DWORD PTR [r15+rdx], r9d
	sub	rsi, 1
	jne	.L43
	mov	QWORD PTR _ZL9rng_state[rip], rcx
	mov	rcx, r15
	sal	r11, 6
	lea	rdi, .LC10[rip]
	sub	rcx, r10
	mov	r14d, 3
	mov	DWORD PTR 128[rcx+r11], eax
	mov	DWORD PTR [r15+rdx], r9d
.LEHB0:
	call	_ZL13read_kb_fieldPKcS0_.constprop.0
	lea	rdi, .LC11[rip]
	mov	QWORD PTR 32[rsp], rax
	call	_ZL13read_kb_fieldPKcS0_.constprop.0
	xor	esi, esi
	mov	edx, 200000
	mov	rdi, r15
	mov	QWORD PTR 40[rsp], rax
	mov	DWORD PTR 56[rsp], 0
	call	_Z5chasePK4Nodejm
	movsd	xmm1, QWORD PTR .LC4[rip]
	mov	ebx, eax
	mov	eax, DWORD PTR 56[rsp]
	xor	eax, ebx
	cmp	r13, 256
	sbb	rbp, rbp
	mov	DWORD PTR 56[rsp], eax
	and	ebp, 2000000
	add	rbp, 4000000
.L48:
	movsd	QWORD PTR 8[rsp], xmm1
	call	_ZNSt6chrono3_V212steady_clock3nowEv@PLT
	mov	esi, ebx
	mov	rdx, rbp
	mov	rdi, r15
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	divsd	xmm0, QWORD PTR .LC12[rip]
	movsd	QWORD PTR [rsp], xmm0
	call	_Z5chasePK4Nodejm
	mov	ebx, eax
	call	_ZNSt6chrono3_V212steady_clock3nowEv@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	mov	eax, DWORD PTR 56[rsp]
	divsd	xmm0, QWORD PTR .LC12[rip]
	subsd	xmm0, QWORD PTR [rsp]
	minsd	xmm0, QWORD PTR 8[rsp]
	xor	eax, ebx
	mov	DWORD PTR 56[rsp], eax
	movapd	xmm1, xmm0
	sub	r14d, 1
	jne	.L48
	mulsd	xmm0, QWORD PTR .LC12[rip]
	pxor	xmm1, xmm1
	mov	r9, QWORD PTR 40[rsp]
	mov	rdx, r13
	cvtsi2sd	xmm1, rbp
	mov	r8, QWORD PTR 32[rsp]
	mov	rcx, QWORD PTR 24[rsp]
	lea	rsi, .LC14[rip]
	mov	edi, 2
	mov	eax, 2
	divsd	xmm0, xmm1
	movsd	xmm1, QWORD PTR .LC13[rip]
	mulsd	xmm1, xmm0
	call	__printf_chk@PLT
	mov	rsi, QWORD PTR 16[rsp]
	mov	rdi, r12
	call	munmap@PLT
	xor	eax, eax
.L20:
	mov	rdx, QWORD PTR 232[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L79
	add	rsp, 248
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L77:
	.cfi_restore_state
	mov	rbp, QWORD PTR 8[r12]
	lea	rax, 64[rsp]
	lea	r14, 80[rsp]
	mov	QWORD PTR [rsp], rax
	mov	QWORD PTR 64[rsp], r14
	test	rbp, rbp
	je	.L70
	mov	rdi, rbp
	call	strlen@PLT
	mov	QWORD PTR 56[rsp], rax
	mov	rbx, rax
	cmp	rax, 15
	ja	.L80
	cmp	rax, 1
	jne	.L26
	movzx	eax, BYTE PTR 0[rbp]
	lea	r13, 56[rsp]
	mov	BYTE PTR 80[rsp], al
.L27:
	mov	rax, QWORD PTR 56[rsp]
	mov	rdx, QWORD PTR 64[rsp]
	mov	QWORD PTR 72[rsp], rax
	mov	BYTE PTR [rdx+rax], 0
	mov	r14, QWORD PTR 64[rsp]
	call	__errno_location@PLT
	mov	rsi, r13
	mov	edx, 10
	mov	rdi, r14
	mov	ebp, DWORD PTR [rax]
	mov	rbx, rax
	xor	eax, eax
	mov	DWORD PTR [rbx], eax
	call	__isoc23_strtoull@PLT
	mov	r13, rax
	cmp	r14, QWORD PTR 56[rsp]
	je	.L71
	mov	eax, DWORD PTR [rbx]
	cmp	eax, 34
	je	.L72
	test	eax, eax
	jne	.L32
	mov	DWORD PTR [rbx], ebp
.L32:
	mov	rbx, r13
	mov	rdi, QWORD PTR [rsp]
	sal	rbx, 20
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	mov	rbp, rbx
	shr	rbp, 6
	cmp	r15d, 2
	je	.L34
	mov	rax, QWORD PTR 16[r12]
	lea	r15, 2097152[rbx]
	lea	rsi, .LC7[rip]
	mov	QWORD PTR 16[rsp], r15
	mov	rdi, rax
	mov	QWORD PTR 24[rsp], rax
	call	strcmp@PLT
	xor	r9d, r9d
	mov	r8d, -1
	xor	edi, edi
	mov	ecx, 34
	mov	edx, 3
	mov	rsi, r15
	mov	r14d, eax
	call	mmap@PLT
	mov	r12, rax
	cmp	rax, -1
	je	.L49
	lea	r8, 2097151[rax]
	and	r8, -2097152
	cmp	r14d, 1
	sbb	edx, edx
	mov	r15, r8
	add	edx, 15
	jmp	.L40
.L26:
	lea	r13, 56[rsp]
	test	rax, rax
	je	.L27
	mov	rdi, r14
	jmp	.L25
.L80:
	mov	rdi, QWORD PTR [rsp]
	lea	r13, 56[rsp]
	xor	edx, edx
	mov	rsi, r13
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
.LEHE0:
	mov	QWORD PTR 64[rsp], rax
	mov	rdi, rax
	mov	rax, QWORD PTR 56[rsp]
	mov	QWORD PTR 80[rsp], rax
.L25:
	mov	rdx, rbx
	mov	rsi, rbp
	call	memcpy@PLT
	jmp	.L27
.L79:
	call	__stack_chk_fail@PLT
.L78:
	jmp	.L49
	.section	.gcc_except_table,"a",@progbits
.LLSDA1818:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1818-.LLSDACSB1818
.LLSDACSB1818:
	.uleb128 .LEHB0-.LFB1818
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
.LLSDACSE1818:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC1818
	.type	main.cold, @function
main.cold:
.LFSB1818:
.L72:
	.cfi_def_cfa_offset 304
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	mov	rax, QWORD PTR 232[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L81
	lea	rdi, .LC6[rip]
.LEHB1:
	call	_ZSt20__throw_out_of_rangePKc@PLT
.L71:
	mov	rax, QWORD PTR 232[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L82
	lea	rdi, .LC6[rip]
	call	_ZSt24__throw_invalid_argumentPKc@PLT
.LEHE1:
.L81:
	call	__stack_chk_fail@PLT
.L82:
	call	__stack_chk_fail@PLT
.L55:
	endbr64
	mov	r12, rax
	cmp	DWORD PTR [rbx], 0
	jne	.L36
	mov	DWORD PTR [rbx], ebp
.L36:
	mov	rdi, QWORD PTR [rsp]
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	mov	rax, QWORD PTR 232[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L83
	mov	rdi, r12
.LEHB2:
	call	_Unwind_Resume@PLT
.L49:
	lea	rdi, .LC8[rip]
	call	perror@PLT
	mov	eax, 1
	jmp	.L20
.L70:
	mov	rax, QWORD PTR 232[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L84
	lea	rdi, .LC5[rip]
	call	_ZSt19__throw_logic_errorPKc@PLT
.L73:
	lea	rdi, .LC9[rip]
	call	perror@PLT
.LEHE2:
	jmp	.L41
.L83:
	call	__stack_chk_fail@PLT
.L84:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1818:
	.section	.gcc_except_table
.LLSDAC1818:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC1818-.LLSDACSBC1818
.LLSDACSBC1818:
	.uleb128 .LEHB1-.LCOLDB15
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L55-.LCOLDB15
	.uleb128 0
	.uleb128 .LEHB2-.LCOLDB15
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSEC1818:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE15:
	.section	.text.startup
.LHOTE15:
	.data
	.align 8
	.type	_ZL9rng_state, @object
	.size	_ZL9rng_state, 8
_ZL9rng_state:
	.quad	88172645463325252
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	966823146
	.long	1177108057
	.align 8
.LC12:
	.long	0
	.long	1104006501
	.align 8
.LC13:
	.long	2061584302
	.long	1074769428
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
	.globl	__gxx_personality_v0
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
