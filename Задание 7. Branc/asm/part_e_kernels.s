	.file	"part_e_kernels.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z2f0i"
	.def	"_Z2f0i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z2f0i"
"_Z2f0i":
.LFB17:
	.seh_endprologue
	lea	eax, 1[rcx]
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z2f1i"
	.def	"_Z2f1i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z2f1i"
"_Z2f1i":
.LFB18:
	.seh_endprologue
	lea	eax, [rcx+rcx*2]
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z2f2i"
	.def	"_Z2f2i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z2f2i"
"_Z2f2i":
.LFB19:
	.seh_endprologue
	mov	eax, ecx
	xor	eax, 85
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z2f3i"
	.def	"_Z2f3i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z2f3i"
"_Z2f3i":
.LFB20:
	.seh_endprologue
	lea	eax, -7[rcx]
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z2f4i"
	.def	"_Z2f4i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z2f4i"
"_Z2f4i":
.LFB21:
	.seh_endprologue
	lea	eax, 5[rcx+rcx]
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z2f5i"
	.def	"_Z2f5i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z2f5i"
"_Z2f5i":
.LFB22:
	.seh_endprologue
	mov	eax, ecx
	xor	eax, 51
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z2f6i"
	.def	"_Z2f6i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z2f6i"
"_Z2f6i":
.LFB23:
	.seh_endprologue
	lea	eax, 13[rcx]
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z2f7i"
	.def	"_Z2f7i";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z2f7i"
"_Z2f7i":
.LFB24:
	.seh_endprologue
	lea	eax, -3[rcx+rcx*4]
	ret
	.seh_endproc
	.section	.text$_ZNK3OpA5applyEi,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	"_ZNK3OpA5applyEi"
	.def	"_ZNK3OpA5applyEi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_ZNK3OpA5applyEi"
"_ZNK3OpA5applyEi":
.LFB30:
	.seh_endprologue
	mov	eax, edx
	xor	eax, 85
	ret
	.seh_endproc
	.section	.text$_ZNK3OpB5applyEi,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	"_ZNK3OpB5applyEi"
	.def	"_ZNK3OpB5applyEi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_ZNK3OpB5applyEi"
"_ZNK3OpB5applyEi":
.LFB31:
	.seh_endprologue
	lea	eax, 1[rdx+rdx*2]
	ret
	.seh_endproc
	.section	.text$_ZNK7OpFinal5applyEi,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	"_ZNK7OpFinal5applyEi"
	.def	"_ZNK7OpFinal5applyEi";	.scl	2;	.type	32;	.endef
	.seh_proc	"_ZNK7OpFinal5applyEi"
"_ZNK7OpFinal5applyEi":
.LFB32:
	.seh_endprologue
	mov	eax, edx
	xor	eax, 85
	ret
	.seh_endproc
	.text
	.p2align 4
	.globl	"_Z9run_tablePKhy"
	.def	"_Z9run_tablePKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z9run_tablePKhy"
"_Z9run_tablePKhy":
.LFB25:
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
	mov	rbp, rcx
	mov	rdi, rdx
	test	rdx, rdx
	je	.L16
	xor	ebx, ebx
	xor	esi, esi
	lea	r12, "_ZL8fn_table"[rip]
	.p2align 4
	.p2align 3
.L15:
	movzx	eax, BYTE PTR 0[rbp+rbx]
	mov	ecx, ebx
	add	rbx, 1
	call	[QWORD PTR [r12+rax*8]]
	cdqe
	add	rsi, rax
	cmp	rdi, rbx
	jne	.L15
	mov	rax, rsi
	add	rsp, 32
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	xor	esi, esi
	mov	rax, rsi
	add	rsp, 32
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z10run_switchPKhy"
	.def	"_Z10run_switchPKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z10run_switchPKhy"
"_Z10run_switchPKhy":
.LFB26:
	sub	rsp, 40
	.seh_stackalloc	40
	.seh_endprologue
	mov	r8, rcx
	mov	r11, rdx
	test	rdx, rdx
	je	.L31
	xor	edx, edx
	xor	r9d, r9d
	lea	r10, .L22[rip]
	.p2align 4
	.p2align 3
.L30:
	mov	ecx, edx
	cmp	BYTE PTR [r8+rdx], 6
	ja	.L20
	movzx	eax, BYTE PTR [r8+rdx]
	movsxd	rax, DWORD PTR [r10+rax*4]
	add	rax, r10
	jmp	rax
	.section .rdata,"dr"
	.align 4
.L22:
	.long	.L28-.L22
	.long	.L27-.L22
	.long	.L26-.L22
	.long	.L25-.L22
	.long	.L24-.L22
	.long	.L23-.L22
	.long	.L21-.L22
	.text
	.p2align 4,,10
	.p2align 3
.L23:
	call	"_Z2f5i"
	cdqe
	add	r9, rax
	.p2align 4
	.p2align 3
.L29:
	add	rdx, 1
	cmp	r11, rdx
	jne	.L30
	mov	rax, r9
	add	rsp, 40
	ret
	.p2align 4,,10
	.p2align 3
.L24:
	call	"_Z2f4i"
	cdqe
	add	r9, rax
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L25:
	call	"_Z2f3i"
	cdqe
	add	r9, rax
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L26:
	call	"_Z2f2i"
	cdqe
	add	r9, rax
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L27:
	call	"_Z2f1i"
	cdqe
	add	r9, rax
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L28:
	call	"_Z2f0i"
	cdqe
	add	r9, rax
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L21:
	call	"_Z2f6i"
	cdqe
	add	r9, rax
	jmp	.L29
.L20:
	call	"_Z2f7i"
	cdqe
	add	r9, rax
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L31:
	xor	r9d, r9d
	mov	rax, r9
	add	rsp, 40
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z19run_direct_noinliney"
	.def	"_Z19run_direct_noinliney";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z19run_direct_noinliney"
"_Z19run_direct_noinliney":
.LFB27:
	sub	rsp, 40
	.seh_stackalloc	40
	.seh_endprologue
	mov	r9, rcx
	test	rcx, rcx
	je	.L36
	xor	edx, edx
	xor	r8d, r8d
	.p2align 4
	.p2align 3
.L35:
	mov	ecx, edx
	add	rdx, 1
	call	"_Z2f2i"
	cdqe
	add	r8, rax
	cmp	r9, rdx
	jne	.L35
	mov	rax, r8
	add	rsp, 40
	ret
	.p2align 4,,10
	.p2align 3
.L36:
	xor	r8d, r8d
	mov	rax, r8
	add	rsp, 40
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z17run_direct_inliney"
	.def	"_Z17run_direct_inliney";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z17run_direct_inliney"
"_Z17run_direct_inliney":
.LFB29:
	.seh_endprologue
	test	rcx, rcx
	je	.L41
	xor	eax, eax
	xor	r8d, r8d
	.p2align 5
	.p2align 4
	.p2align 3
.L40:
	mov	edx, eax
	add	rax, 1
	xor	edx, 85
	movsxd	rdx, edx
	add	r8, rdx
	cmp	rcx, rax
	jne	.L40
	mov	rax, r8
	ret
	.p2align 4,,10
	.p2align 3
.L41:
	xor	r8d, r8d
	mov	rax, r8
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z16run_virtual_polyPKPK4Basey"
	.def	"_Z16run_virtual_polyPKPK4Basey";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z16run_virtual_polyPKPK4Basey"
"_Z16run_virtual_polyPKPK4Basey":
.LFB35:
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
	mov	rbp, rdx
	test	rdx, rdx
	je	.L50
	xor	ebx, ebx
	xor	esi, esi
	lea	r13, "_ZNK3OpA5applyEi"[rip]
	lea	r14, "_ZNK3OpB5applyEi"[rip]
	lea	rdi, "_ZNK7OpFinal5applyEi"[rip]
	jmp	.L49
	.p2align 4,,10
	.p2align 3
.L48:
	call	rax
	mov	edx, eax
.L47:
	movsxd	rdx, edx
	add	rbx, 1
	add	rsi, rdx
	cmp	rbp, rbx
	je	.L43
.L49:
	mov	rcx, QWORD PTR [r12+rbx*8]
	mov	edx, ebx
	mov	rax, QWORD PTR [rcx]
	mov	rax, QWORD PTR [rax]
	cmp	rax, r13
	je	.L45
	cmp	rax, r14
	je	.L52
	cmp	rax, rdi
	jne	.L48
.L45:
	xor	edx, 85
	add	rbx, 1
	movsxd	rdx, edx
	add	rsi, rdx
	cmp	rbp, rbx
	jne	.L49
.L43:
	mov	rax, rsi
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
.L52:
	lea	edx, 1[rbx+rbx*2]
	jmp	.L47
	.p2align 4,,10
	.p2align 3
.L50:
	xor	esi, esi
	jmp	.L43
	.seh_endproc
	.p2align 4
	.globl	"_Z16run_final_directPK7OpFinaly"
	.def	"_Z16run_final_directPK7OpFinaly";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z16run_final_directPK7OpFinaly"
"_Z16run_final_directPK7OpFinaly":
.LFB36:
	.seh_endprologue
	test	rdx, rdx
	je	.L56
	xor	eax, eax
	xor	r8d, r8d
	.p2align 5
	.p2align 4
	.p2align 3
.L55:
	mov	ecx, eax
	add	rax, 1
	xor	ecx, 85
	movsxd	rcx, ecx
	add	r8, rcx
	cmp	rdx, rax
	jne	.L55
	mov	rax, r8
	ret
	.p2align 4,,10
	.p2align 3
.L56:
	xor	r8d, r8d
	mov	rax, r8
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z8run_crtpRK5CrtpAy"
	.def	"_Z8run_crtpRK5CrtpAy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z8run_crtpRK5CrtpAy"
"_Z8run_crtpRK5CrtpAy":
.LFB37:
	.seh_endprologue
	test	rdx, rdx
	je	.L61
	xor	eax, eax
	xor	r8d, r8d
	.p2align 5
	.p2align 4
	.p2align 3
.L60:
	mov	ecx, eax
	add	rax, 1
	xor	ecx, 85
	movsxd	rcx, ecx
	add	r8, rcx
	cmp	rdx, rax
	jne	.L60
	mov	rax, r8
	ret
	.p2align 4,,10
	.p2align 3
.L61:
	xor	r8d, r8d
	mov	rax, r8
	ret
	.seh_endproc
	.section	.text.unlikely,"x"
	.globl	"_Z17handle_rare_errori"
	.def	"_Z17handle_rare_errori";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z17handle_rare_errori"
"_Z17handle_rare_errori":
.LFB38:
	.seh_endprologue
	imul	ecx, ecx, 17
	add	ecx, 3
	movsxd	rcx, ecx
	add	QWORD PTR "_ZL8err_sink"[rip], rcx
	ret
	.seh_endproc
	.text
	.p2align 4
	.globl	"_Z21hot_process_with_coldPKiy"
	.def	"_Z21hot_process_with_coldPKiy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z21hot_process_with_coldPKiy"
"_Z21hot_process_with_coldPKiy":
.LFB39:
	sub	rsp, 40
	.seh_stackalloc	40
	.seh_endprologue
	mov	r9, rcx
	test	rdx, rdx
	je	.L69
	xor	eax, eax
	xor	r8d, r8d
	.p2align 5
	.p2align 4
	.p2align 3
.L68:
	mov	ecx, DWORD PTR [r9+rax*4]
	test	ecx, ecx
	js	.L71
	lea	ecx, 1[rcx+rcx*2]
	add	r8, rcx
.L67:
	add	rax, 1
	cmp	rdx, rax
	jne	.L68
	mov	rax, r8
	add	rsp, 40
	ret
	.p2align 4,,10
	.p2align 3
.L69:
	xor	r8d, r8d
	mov	rax, r8
	add	rsp, 40
	ret
.L71:
	call	"_Z17handle_rare_errori"
	jmp	.L67
	.seh_endproc
.lcomm "_ZL8err_sink",8,8
	.section .rdata,"dr"
	.align 32
"_ZL8fn_table":
	.quad	"_Z2f0i"
	.quad	"_Z2f1i"
	.quad	"_Z2f2i"
	.quad	"_Z2f3i"
	.quad	"_Z2f4i"
	.quad	"_Z2f5i"
	.quad	"_Z2f6i"
	.quad	"_Z2f7i"
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
