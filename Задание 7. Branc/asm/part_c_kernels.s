	.file	"part_c_kernels.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z16init_lower_tablev"
	.def	"_Z16init_lower_tablev";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z16init_lower_tablev"
"_Z16init_lower_tablev":
.LFB17:
	.seh_endprologue
	lea	r8, "_ZL11lower_table"[rip+256]
	mov	ecx, -97
	lea	rax, -256[r8]
	sub	ecx, eax
	.p2align 5
	.p2align 4
	.p2align 3
.L2:
	lea	edx, [rcx+rax]
	cmp	edx, 25
	setbe	BYTE PTR [rax]
	add	rax, 1
	cmp	rax, r8
	jne	.L2
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z11islower_cmph"
	.def	"_Z11islower_cmph";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z11islower_cmph"
"_Z11islower_cmph":
.LFB18:
	.seh_endprologue
	xor	eax, eax
	sub	ecx, 97
	cmp	cl, 25
	setbe	al
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z11islower_tblh"
	.def	"_Z11islower_tblh";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z11islower_tblh"
"_Z11islower_tblh":
.LFB19:
	.seh_endprologue
	lea	rax, "_ZL11lower_table"[rip]
	movzx	ecx, cl
	movzx	eax, BYTE PTR [rax+rcx]
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z15count_lower_cmpPKhy"
	.def	"_Z15count_lower_cmpPKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z15count_lower_cmpPKhy"
"_Z15count_lower_cmpPKhy":
.LFB20:
	.seh_endprologue
	test	rdx, rdx
	je	.L10
	add	rdx, rcx
	xor	r8d, r8d
	.p2align 5
	.p2align 4
	.p2align 3
.L9:
	movzx	eax, BYTE PTR [rcx]
	sub	eax, 97
	cmp	al, 25
	setbe	al
	add	rcx, 1
	movzx	eax, al
	add	r8, rax
	cmp	rdx, rcx
	jne	.L9
	mov	rax, r8
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	xor	r8d, r8d
	mov	rax, r8
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z15count_lower_tblPKhy"
	.def	"_Z15count_lower_tblPKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z15count_lower_tblPKhy"
"_Z15count_lower_tblPKhy":
.LFB21:
	.seh_endprologue
	test	rdx, rdx
	je	.L15
	add	rdx, rcx
	xor	eax, eax
	lea	r9, "_ZL11lower_table"[rip]
	.p2align 5
	.p2align 4
	.p2align 3
.L14:
	movzx	r8d, BYTE PTR [rcx]
	add	rcx, 1
	movzx	r8d, BYTE PTR [r9+r8]
	add	rax, r8
	cmp	rdx, rcx
	jne	.L14
	ret
	.p2align 4,,10
	.p2align 3
.L15:
	xor	eax, eax
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z22process_orders_branchyPK5Ordery"
	.def	"_Z22process_orders_branchyPK5Ordery";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z22process_orders_branchyPK5Ordery"
"_Z22process_orders_branchyPK5Ordery":
.LFB24:
	.seh_endprologue
	test	rdx, rdx
	je	.L22
	sal	rdx, 4
	xor	eax, eax
	add	rdx, rcx
	jmp	.L21
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L24:
	add	r8, r9
	add	rcx, 16
	add	rax, r8
	cmp	rdx, rcx
	je	.L17
.L21:
	movsxd	r8, DWORD PTR 8[rcx]
	movsxd	r9, DWORD PTR 4[rcx]
	mov	r10d, DWORD PTR [rcx]
	imul	r9, r8
	movsxd	r8, DWORD PTR 12[rcx]
	test	r10d, r10d
	je	.L24
	add	r8d, r8d
	sub	rax, r9
	add	rcx, 16
	movsxd	r8, r8d
	lea	rax, -7[rax+r8]
	cmp	rdx, rcx
	jne	.L21
.L17:
	ret
	.p2align 4,,10
	.p2align 3
.L22:
	xor	eax, eax
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z16partition_ordersPK5OrderyPS_RyS2_S3_"
	.def	"_Z16partition_ordersPK5OrderyPS_RyS2_S3_";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z16partition_ordersPK5OrderyPS_RyS2_S3_"
"_Z16partition_ordersPK5OrderyPS_RyS2_S3_":
.LFB25:
	push	rbx
	.seh_pushreg	rbx
	.seh_endprologue
	mov	r10, QWORD PTR 56[rsp]
	mov	rbx, QWORD PTR 48[rsp]
	mov	QWORD PTR [r9], 0
	mov	QWORD PTR [r10], 0
	test	rdx, rdx
	je	.L25
	sal	rdx, 4
	add	rdx, rcx
	jmp	.L29
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L34:
	mov	rax, QWORD PTR [r9]
	movdqu	xmm0, XMMWORD PTR [rcx]
	add	rcx, 16
	lea	r11, 1[rax]
	sal	rax, 4
	mov	QWORD PTR [r9], r11
	movups	XMMWORD PTR [r8+rax], xmm0
	cmp	rcx, rdx
	je	.L25
.L29:
	mov	eax, DWORD PTR [rcx]
	test	eax, eax
	je	.L34
	mov	rax, QWORD PTR [r10]
	movdqu	xmm0, XMMWORD PTR [rcx]
	add	rcx, 16
	lea	r11, 1[rax]
	sal	rax, 4
	mov	QWORD PTR [r10], r11
	movups	XMMWORD PTR [rbx+rax], xmm0
	cmp	rcx, rdx
	jne	.L29
.L25:
	pop	rbx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z25process_orders_split_workPK5OrderyS1_y"
	.def	"_Z25process_orders_split_workPK5OrderyS1_y";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z25process_orders_split_workPK5OrderyS1_y"
"_Z25process_orders_split_workPK5OrderyS1_y":
.LFB26:
	.seh_endprologue
	test	rdx, rdx
	je	.L40
	sal	rdx, 4
	xor	eax, eax
	add	rdx, rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L37:
	movsxd	r11, DWORD PTR 8[rcx]
	movsxd	r10, DWORD PTR 4[rcx]
	add	rcx, 16
	imul	r10, r11
	movsxd	r11, DWORD PTR -4[rcx]
	add	r10, r11
	add	rax, r10
	cmp	rdx, rcx
	jne	.L37
.L36:
	test	r9, r9
	je	.L35
	sal	r9, 4
	add	r9, r8
	.p2align 6
	.p2align 4
	.p2align 3
.L39:
	movsxd	rdx, DWORD PTR 8[r8]
	movsxd	rcx, DWORD PTR 4[r8]
	add	r8, 16
	imul	rcx, rdx
	mov	edx, DWORD PTR -4[r8]
	add	edx, edx
	movsxd	rdx, edx
	sub	rax, rcx
	lea	rax, -7[rax+rdx]
	cmp	r9, r8
	jne	.L39
.L35:
	ret
	.p2align 4,,10
	.p2align 3
.L40:
	xor	eax, eax
	jmp	.L36
	.seh_endproc
	.p2align 4
	.globl	"_Z12flags_inc_ifPKiPKhy"
	.def	"_Z12flags_inc_ifPKiPKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z12flags_inc_ifPKiPKhy"
"_Z12flags_inc_ifPKiPKhy":
.LFB27:
	.seh_endprologue
	test	r8, r8
	je	.L50
	xor	eax, eax
	xor	r10d, r10d
	.p2align 5
	.p2align 4
	.p2align 3
.L49:
	mov	r9d, DWORD PTR [rcx+rax*4]
	cmp	BYTE PTR [rdx+rax], 0
	je	.L48
	add	r9d, 1
.L48:
	movsxd	r9, r9d
	add	rax, 1
	add	r10, r9
	cmp	r8, rax
	jne	.L49
	mov	rax, r10
	ret
	.p2align 4,,10
	.p2align 3
.L50:
	xor	r10d, r10d
	mov	rax, r10
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z15flags_inc_arithPKiPKhy"
	.def	"_Z15flags_inc_arithPKiPKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z15flags_inc_arithPKiPKhy"
"_Z15flags_inc_arithPKiPKhy":
.LFB28:
	.seh_endprologue
	test	r8, r8
	je	.L55
	xor	r9d, r9d
	xor	r10d, r10d
	.p2align 5
	.p2align 4
	.p2align 3
.L54:
	movzx	eax, BYTE PTR [rdx+r9]
	add	eax, DWORD PTR [rcx+r9*4]
	add	r9, 1
	cdqe
	add	r10, rax
	cmp	r8, r9
	jne	.L54
	mov	rax, r10
	ret
	.p2align 4,,10
	.p2align 3
.L55:
	xor	r10d, r10d
	mov	rax, r10
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z14flags_clear_ifPKiPKhy"
	.def	"_Z14flags_clear_ifPKiPKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z14flags_clear_ifPKiPKhy"
"_Z14flags_clear_ifPKiPKhy":
.LFB29:
	.seh_endprologue
	test	r8, r8
	je	.L61
	xor	eax, eax
	xor	r9d, r9d
	.p2align 5
	.p2align 4
	.p2align 3
.L60:
	cmp	BYTE PTR [rdx+rax], 0
	jne	.L59
	movsxd	r10, DWORD PTR [rcx+rax*4]
	add	r9, r10
.L59:
	add	rax, 1
	cmp	r8, rax
	jne	.L60
	mov	rax, r9
	ret
	.p2align 4,,10
	.p2align 3
.L61:
	xor	r9d, r9d
	mov	rax, r9
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z15flags_clear_mulPKiPKhy"
	.def	"_Z15flags_clear_mulPKiPKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z15flags_clear_mulPKiPKhy"
"_Z15flags_clear_mulPKiPKhy":
.LFB30:
	.seh_endprologue
	test	r8, r8
	je	.L66
	xor	r9d, r9d
	xor	r10d, r10d
	xor	r11d, r11d
	.p2align 5
	.p2align 4
	.p2align 3
.L65:
	movsxd	rax, DWORD PTR [rcx+r9*4]
	cmp	BYTE PTR [rdx+r9], 0
	cmovne	rax, r11
	add	r9, 1
	add	r10, rax
	cmp	r8, r9
	jne	.L65
	mov	rax, r10
	ret
	.p2align 4,,10
	.p2align 3
.L66:
	xor	r10d, r10d
	mov	rax, r10
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z16flags_clear_cmovPKiPKhy"
	.def	"_Z16flags_clear_cmovPKiPKhy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z16flags_clear_cmovPKiPKhy"
"_Z16flags_clear_cmovPKiPKhy":
.LFB31:
	.seh_endprologue
	test	r8, r8
	je	.L72
	xor	eax, eax
	xor	r9d, r9d
	.p2align 5
	.p2align 4
	.p2align 3
.L71:
	cmp	BYTE PTR [rdx+rax], 0
	jne	.L70
	movsxd	r10, DWORD PTR [rcx+rax*4]
	add	r9, r10
.L70:
	add	rax, 1
	cmp	r8, rax
	jne	.L71
	mov	rax, r9
	ret
	.p2align 4,,10
	.p2align 3
.L72:
	xor	r9d, r9d
	mov	rax, r9
	ret
	.seh_endproc
.lcomm "_ZL11lower_table",256,32
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
