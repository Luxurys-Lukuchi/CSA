	.file	"ilp.c"
	.text
	.p2align 4
	.def	sum_k1;	.scl	3;	.type	32;	.endef
	.seh_proc	sum_k1
sum_k1:
	.seh_endprologue
	testq	%rdx, %rdx
	je	.L4
	leaq	(%rcx,%rdx,4), %rax
	andl	$1, %edx
	vxorps	%xmm0, %xmm0, %xmm0
	je	.L3
	vaddss	(%rcx), %xmm0, %xmm0
	addq	$4, %rcx
	cmpq	%rax, %rcx
	je	.L1
	.p2align 5
	.p2align 4
	.p2align 3
.L3:
	vaddss	(%rcx), %xmm0, %xmm0
	addq	$8, %rcx
	vaddss	-4(%rcx), %xmm0, %xmm0
	cmpq	%rax, %rcx
	jne	.L3
.L1:
	ret
	.p2align 4
	.p2align 3
.L4:
	vxorps	%xmm0, %xmm0, %xmm0
	ret
	.seh_endproc
	.p2align 4
	.def	sum_k2;	.scl	3;	.type	32;	.endef
	.seh_proc	sum_k2
sum_k2:
	.seh_endprologue
	cmpq	$1, %rdx
	jbe	.L16
	leaq	-2(%rdx), %r9
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rcx, %rax
	movq	%r9, %r8
	vmovaps	%xmm0, %xmm1
	shrq	%r8
	leaq	8(%rcx,%r8,8), %r8
	.p2align 5
	.p2align 4
	.p2align 3
.L14:
	vaddss	(%rax), %xmm1, %xmm1
	vaddss	4(%rax), %xmm0, %xmm0
	addq	$8, %rax
	cmpq	%r8, %rax
	jne	.L14
	andq	$-2, %r9
	addq	$2, %r9
.L13:
	cmpq	%rdx, %r9
	jnb	.L15
	vaddss	(%rcx,%r9,4), %xmm1, %xmm1
.L15:
	vaddss	%xmm1, %xmm0, %xmm0
	ret
	.p2align 4
	.p2align 3
.L16:
	vxorps	%xmm0, %xmm0, %xmm0
	xorl	%r9d, %r9d
	vmovaps	%xmm0, %xmm1
	jmp	.L13
	.seh_endproc
	.p2align 4
	.def	sum_k4;	.scl	3;	.type	32;	.endef
	.seh_proc	sum_k4
sum_k4:
	.seh_endprologue
	movq	%rcx, %r9
	cmpq	$3, %rdx
	jbe	.L23
	leaq	-4(%rdx), %r8
	movq	%rcx, %rax
	vxorps	%xmm2, %xmm2, %xmm2
	movq	%r8, %rcx
	vmovaps	%xmm2, %xmm1
	vmovaps	%xmm2, %xmm3
	vmovaps	%xmm2, %xmm0
	shrq	$2, %rcx
	salq	$4, %rcx
	leaq	16(%r9,%rcx), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L20:
	vaddss	(%rax), %xmm0, %xmm0
	vaddss	4(%rax), %xmm3, %xmm3
	addq	$16, %rax
	vaddss	-8(%rax), %xmm1, %xmm1
	vaddss	-4(%rax), %xmm2, %xmm2
	cmpq	%rax, %rcx
	jne	.L20
	andq	$-4, %r8
	leaq	4(%r8), %rax
.L19:
	cmpq	%rdx, %rax
	jnb	.L21
	leaq	(%r9,%rax,4), %rax
	leaq	(%r9,%rdx,4), %rdx
.L22:
	vaddss	(%rax), %xmm0, %xmm0
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	.L22
.L21:
	vaddss	%xmm3, %xmm0, %xmm0
	vaddss	%xmm2, %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	ret
	.p2align 4
	.p2align 3
.L23:
	vxorps	%xmm2, %xmm2, %xmm2
	xorl	%eax, %eax
	vmovaps	%xmm2, %xmm1
	vmovaps	%xmm2, %xmm3
	vmovaps	%xmm2, %xmm0
	jmp	.L19
	.seh_endproc
	.p2align 4
	.def	sum_k8;	.scl	3;	.type	32;	.endef
	.seh_proc	sum_k8
sum_k8:
	subq	$40, %rsp
	.seh_stackalloc	40
	vmovaps	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovaps	%xmm7, 16(%rsp)
	.seh_savexmm	%xmm7, 16
	.seh_endprologue
	movq	%rcx, %r8
	movq	%rdx, %r9
	cmpq	$7, %rdx
	jbe	.L31
	movq	%rcx, %rax
	leaq	-8(%rdx), %rcx
	vxorps	%xmm7, %xmm7, %xmm7
	movq	%rcx, %rdx
	vmovaps	%xmm7, %xmm3
	vmovaps	%xmm7, %xmm6
	vmovaps	%xmm7, %xmm1
	shrq	$3, %rdx
	vmovaps	%xmm7, %xmm5
	vmovaps	%xmm7, %xmm2
	vmovaps	%xmm7, %xmm4
	salq	$5, %rdx
	vmovaps	%xmm7, %xmm0
	leaq	32(%r8,%rdx), %rdx
	.p2align 6
	.p2align 4
	.p2align 3
.L28:
	vaddss	(%rax), %xmm0, %xmm0
	vaddss	4(%rax), %xmm4, %xmm4
	addq	$32, %rax
	vaddss	-24(%rax), %xmm2, %xmm2
	vaddss	-20(%rax), %xmm5, %xmm5
	vaddss	-16(%rax), %xmm1, %xmm1
	vaddss	-12(%rax), %xmm6, %xmm6
	vaddss	-8(%rax), %xmm3, %xmm3
	vaddss	-4(%rax), %xmm7, %xmm7
	cmpq	%rax, %rdx
	jne	.L28
	andq	$-8, %rcx
	leaq	8(%rcx), %rax
.L27:
	cmpq	%r9, %rax
	jnb	.L29
	leaq	(%r8,%r9,4), %rdx
	leaq	(%r8,%rax,4), %rax
	movq	%rdx, %rcx
	subq	%rax, %rcx
	andl	$4, %ecx
	je	.L30
	vaddss	(%rax), %xmm0, %xmm0
	addq	$4, %rax
	cmpq	%rax, %rdx
	je	.L29
	.p2align 5
	.p2align 4
	.p2align 3
.L30:
	vaddss	(%rax), %xmm0, %xmm0
	addq	$8, %rax
	vaddss	-4(%rax), %xmm0, %xmm0
	cmpq	%rax, %rdx
	jne	.L30
.L29:
	vaddss	%xmm7, %xmm3, %xmm3
	vmovaps	16(%rsp), %xmm7
	vaddss	%xmm4, %xmm0, %xmm0
	vaddss	%xmm5, %xmm2, %xmm2
	vaddss	%xmm6, %xmm1, %xmm1
	vmovaps	(%rsp), %xmm6
	vaddss	%xmm2, %xmm0, %xmm0
	vaddss	%xmm3, %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	addq	$40, %rsp
	ret
	.p2align 4
	.p2align 3
.L31:
	vxorps	%xmm7, %xmm7, %xmm7
	xorl	%eax, %eax
	vmovaps	%xmm7, %xmm3
	vmovaps	%xmm7, %xmm6
	vmovaps	%xmm7, %xmm1
	vmovaps	%xmm7, %xmm5
	vmovaps	%xmm7, %xmm2
	vmovaps	%xmm7, %xmm4
	vmovaps	%xmm7, %xmm0
	jmp	.L27
	.seh_endproc
	.p2align 4
	.def	poly_horner;	.scl	3;	.type	32;	.endef
	.seh_proc	poly_horner
poly_horner:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movq	%rcx, %rbx
	movq	%rdx, %rsi
	testq	%r8, %r8
	je	.L54
	xorl	%r10d, %r10d
	leaq	60(%r9), %r11
	leaq	-4(%r9), %rcx
	.p2align 4
	.p2align 3
.L42:
	movq	%r11, %rdx
	vmovss	64(%r9), %xmm0
	vmovss	(%rbx,%r10,4), %xmm1
	movq	%r11, %rax
	subq	%rcx, %rdx
	andl	$4, %edx
	je	.L41
	leaq	-4(%r11), %rax
	vfmadd213ss	(%r11), %xmm1, %xmm0
	cmpq	%rax, %rcx
	je	.L53
	.p2align 5
	.p2align 4
	.p2align 3
.L41:
	vfmadd213ss	(%rax), %xmm1, %xmm0
	subq	$8, %rax
	vfmadd213ss	4(%rax), %xmm1, %xmm0
	cmpq	%rax, %rcx
	jne	.L41
.L53:
	vmovss	%xmm0, (%rsi,%r10,4)
	incq	%r10
	cmpq	%r10, %r8
	jne	.L42
.L54:
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.p2align 4
	.def	poly_estrin;	.scl	3;	.type	32;	.endef
	.seh_proc	poly_estrin
poly_estrin:
	subq	$120, %rsp
	.seh_stackalloc	120
	vmovaps	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovaps	%xmm7, 16(%rsp)
	.seh_savexmm	%xmm7, 16
	vmovaps	%xmm8, 32(%rsp)
	.seh_savexmm	%xmm8, 32
	vmovaps	%xmm9, 48(%rsp)
	.seh_savexmm	%xmm9, 48
	vmovaps	%xmm10, 64(%rsp)
	.seh_savexmm	%xmm10, 64
	vmovaps	%xmm11, 80(%rsp)
	.seh_savexmm	%xmm11, 80
	vmovaps	%xmm12, 96(%rsp)
	.seh_savexmm	%xmm12, 96
	.seh_endprologue
	testq	%r8, %r8
	je	.L62
	xorl	%eax, %eax
	.p2align 4
	.p2align 3
.L57:
	vmovss	(%rcx,%rax,4), %xmm0
	vmovss	4(%r9), %xmm11
	vmovss	12(%r9), %xmm7
	vmovss	20(%r9), %xmm10
	vmovss	28(%r9), %xmm4
	vmovss	36(%r9), %xmm9
	vmovss	44(%r9), %xmm6
	vmovss	52(%r9), %xmm8
	vmovss	56(%r9), %xmm12
	vfmadd213ss	(%r9), %xmm0, %xmm11
	vfmadd213ss	8(%r9), %xmm0, %xmm7
	vfmadd213ss	16(%r9), %xmm0, %xmm10
	vfmadd213ss	24(%r9), %xmm0, %xmm4
	vfmadd213ss	32(%r9), %xmm0, %xmm9
	vfmadd213ss	40(%r9), %xmm0, %xmm6
	vfmadd213ss	48(%r9), %xmm0, %xmm8
	vmulss	%xmm0, %xmm0, %xmm1
	vfmadd132ss	60(%r9), %xmm12, %xmm0
	vmulss	%xmm1, %xmm1, %xmm2
	vmulss	%xmm2, %xmm2, %xmm3
	vfmadd132ss	%xmm1, %xmm11, %xmm7
	vfmadd132ss	%xmm1, %xmm10, %xmm4
	vmulss	%xmm3, %xmm3, %xmm5
	vfmadd132ss	%xmm1, %xmm9, %xmm6
	vfmadd132ss	%xmm0, %xmm8, %xmm1
	vfmadd132ss	%xmm2, %xmm7, %xmm4
	vfmadd132ss	%xmm1, %xmm6, %xmm2
	vfmadd132ss	%xmm2, %xmm4, %xmm3
	vfmadd231ss	64(%r9), %xmm5, %xmm3
	vmovss	%xmm3, (%rdx,%rax,4)
	incq	%rax
	cmpq	%rax, %r8
	jne	.L57
.L62:
	vmovaps	(%rsp), %xmm6
	vmovaps	16(%rsp), %xmm7
	vmovaps	32(%rsp), %xmm8
	vmovaps	48(%rsp), %xmm9
	vmovaps	64(%rsp), %xmm10
	vmovaps	80(%rsp), %xmm11
	vmovaps	96(%rsp), %xmm12
	addq	$120, %rsp
	ret
	.seh_endproc
	.p2align 4
	.def	poly_horner4;	.scl	3;	.type	32;	.endef
	.seh_proc	poly_horner4
poly_horner4:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	vmovaps	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovaps	%xmm7, 16(%rsp)
	.seh_savexmm	%xmm7, 16
	vmovaps	%xmm8, 32(%rsp)
	.seh_savexmm	%xmm8, 32
	.seh_endprologue
	movq	%rcx, %r11
	movq	%rdx, %rbx
	cmpq	$3, %r8
	jbe	.L70
	leaq	-4(%r8), %rdi
	movq	%rdx, %rsi
	leaq	-4(%r9), %rdx
	movq	%rdi, %rax
	shrq	$2, %rax
	salq	$4, %rax
	leaq	16(%rcx,%rax), %rbp
	.p2align 4
	.p2align 3
.L66:
	vmovss	64(%r9), %xmm1
	vmovss	(%rcx), %xmm8
	leaq	60(%r9), %rax
	vmovss	4(%rcx), %xmm7
	vmovss	8(%rcx), %xmm6
	vmovss	12(%rcx), %xmm5
	vmovaps	%xmm1, %xmm2
	vmovaps	%xmm1, %xmm3
	vmovaps	%xmm1, %xmm4
	.p2align 6
	.p2align 4
	.p2align 3
.L65:
	vmovss	(%rax), %xmm0
	subq	$4, %rax
	vfmadd132ss	%xmm8, %xmm0, %xmm1
	vfmadd132ss	%xmm7, %xmm0, %xmm4
	vfmadd132ss	%xmm6, %xmm0, %xmm3
	vfmadd132ss	%xmm5, %xmm0, %xmm2
	cmpq	%rax, %rdx
	jne	.L65
	addq	$16, %rcx
	vmovss	%xmm1, (%rsi)
	vmovss	%xmm4, 4(%rsi)
	vmovss	%xmm3, 8(%rsi)
	vmovss	%xmm2, 12(%rsi)
	addq	$16, %rsi
	cmpq	%rcx, %rbp
	jne	.L66
	andq	$-4, %rdi
	leaq	4(%rdi), %rcx
.L64:
	cmpq	%r8, %rcx
	jnb	.L81
	leaq	-4(%r9), %rdx
.L69:
	leaq	60(%r9), %rsi
	vmovss	64(%r9), %xmm0
	vmovss	(%r11,%rcx,4), %xmm1
	leaq	60(%r9), %rax
	subq	%rdx, %rsi
	andl	$4, %esi
	je	.L68
	leaq	56(%r9), %rax
	vfmadd213ss	60(%r9), %xmm1, %xmm0
	cmpq	%rax, %rdx
	je	.L80
	.p2align 5
	.p2align 4
	.p2align 3
.L68:
	vfmadd213ss	(%rax), %xmm1, %xmm0
	subq	$8, %rax
	vfmadd213ss	4(%rax), %xmm1, %xmm0
	cmpq	%rax, %rdx
	jne	.L68
.L80:
	vmovss	%xmm0, (%rbx,%rcx,4)
	incq	%rcx
	cmpq	%rcx, %r8
	jne	.L69
.L81:
	vmovaps	(%rsp), %xmm6
	vmovaps	16(%rsp), %xmm7
	vmovaps	32(%rsp), %xmm8
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
.L70:
	xorl	%ecx, %ecx
	jmp	.L64
	.seh_endproc
	.p2align 4
	.def	median5;	.scl	3;	.type	32;	.endef
	.seh_proc	median5
median5:
	.seh_endprologue
	xorl	%r9d, %r9d
	movq	%rcx, %rdx
	cmpq	$4, %r9
	je	.L83
.L90:
	movl	$3, %eax
	subl	%r9d, %eax
	addq	%r9, %rax
	leaq	8(%rcx,%rax,8), %r8
	movq	%rdx, %rax
.L86:
	vmovsd	8(%rax), %xmm1
	vmovsd	(%rdx), %xmm0
	vcomisd	%xmm1, %xmm0
	jbe	.L84
	vmovsd	%xmm1, (%rdx)
	vmovsd	%xmm0, 8(%rax)
.L84:
	addq	$8, %rax
	cmpq	%r8, %rax
	jne	.L86
	incq	%r9
	addq	$8, %rdx
	cmpq	$4, %r9
	jne	.L90
.L83:
	vmovsd	16(%rcx), %xmm0
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC4:
	.ascii "sum  %-4s %8.3f ns/el\12\0"
	.text
	.p2align 4
	.def	bench_sum;	.scl	3;	.type	32;	.endef
	.seh_proc	bench_sum
bench_sum:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$152, %rsp
	.seh_stackalloc	152
	vmovaps	%xmm6, 96(%rsp)
	.seh_savexmm	%xmm6, 96
	vmovaps	%xmm7, 112(%rsp)
	.seh_savexmm	%xmm7, 112
	vmovaps	%xmm8, 128(%rsp)
	.seh_savexmm	%xmm8, 128
	.seh_endprologue
	vxorps	%xmm7, %xmm7, %xmm7
	movq	%rdx, %rbx
	movq	%rcx, %rdi
	movl	$1000000, %edx
	leaq	a(%rip), %rcx
	call	*%rbx
	vmovsd	.LC1(%rip), %xmm8
	leaq	48(%rsp), %rbp
	leaq	88(%rsp), %rsi
	vmovss	%xmm0, sink(%rip)
.L92:
	leaq	32(%rsp), %rdx
	movl	$1, %ecx
	addq	$8, %rbp
	call	clock_gettime64
	vcvtsi2sdl	40(%rsp), %xmm7, %xmm0
	vmovapd	%xmm0, %xmm6
	vcvtsi2sdq	32(%rsp), %xmm7, %xmm1
	movl	$1000000, %edx
	vfmadd132sd	%xmm8, %xmm1, %xmm6
	leaq	a(%rip), %rcx
	call	*%rbx
	leaq	32(%rsp), %rdx
	movl	$1, %ecx
	vmovss	%xmm0, sink(%rip)
	call	clock_gettime64
	vcvtsi2sdl	40(%rsp), %xmm7, %xmm0
	vcvtsi2sdq	32(%rsp), %xmm7, %xmm1
	vfmadd132sd	%xmm8, %xmm1, %xmm0
	vsubsd	%xmm6, %xmm0, %xmm0
	vmovsd	%xmm0, -8(%rbp)
	cmpq	%rsi, %rbp
	jne	.L92
	leaq	48(%rsp), %rcx
	call	median5
	vmulsd	.LC2(%rip), %xmm0, %xmm0
	movq	%rdi, %rdx
	leaq	.LC4(%rip), %rcx
	vmovaps	96(%rsp), %xmm6
	vmovaps	112(%rsp), %xmm7
	vmovaps	128(%rsp), %xmm8
	vdivsd	.LC3(%rip), %xmm0, %xmm3
	vmovq	%xmm3, %r8
	vmovapd	%xmm3, %xmm2
	addq	$152, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	jmp	printf
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC5:
	.ascii "poly %-7s %8.3f ns/el, checksum=%g\12\0"
	.text
	.p2align 4
	.def	bench_poly;	.scl	3;	.type	32;	.endef
	.seh_proc	bench_poly
bench_poly:
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$144, %rsp
	.seh_stackalloc	144
	vmovaps	%xmm6, 96(%rsp)
	.seh_savexmm	%xmm6, 96
	vmovaps	%xmm7, 112(%rsp)
	.seh_savexmm	%xmm7, 112
	vmovaps	%xmm8, 128(%rsp)
	.seh_savexmm	%xmm8, 128
	.seh_endprologue
	leaq	y(%rip), %r13
	vxorps	%xmm7, %xmm7, %xmm7
	leaq	c(%rip), %r9
	movl	$1000000, %r8d
	leaq	4000000(%r13), %rbx
	movq	%r13, %rdi
	movq	%rdx, %rsi
	movq	%rcx, %rbp
	movq	%r13, %rdx
	leaq	x(%rip), %rcx
	call	*%rsi
	vmovsd	.LC1(%rip), %xmm8
	leaq	48(%rsp), %r14
	leaq	88(%rsp), %r12
.L96:
	leaq	32(%rsp), %rdx
	movl	$1, %ecx
	call	clock_gettime64
	vcvtsi2sdl	40(%rsp), %xmm7, %xmm0
	vmovapd	%xmm0, %xmm6
	vcvtsi2sdq	32(%rsp), %xmm7, %xmm1
	movq	%r13, %rdx
	vfmadd132sd	%xmm8, %xmm1, %xmm6
	leaq	c(%rip), %r9
	movl	$1000000, %r8d
	leaq	x(%rip), %rcx
	call	*%rsi
	leaq	32(%rsp), %rdx
	movl	$1, %ecx
	call	clock_gettime64
	vcvtsi2sdl	40(%rsp), %xmm7, %xmm0
	vcvtsi2sdq	32(%rsp), %xmm7, %xmm1
	movq	%rdi, %r13
	vfmadd132sd	%xmm8, %xmm1, %xmm0
	leaq	y(%rip), %rax
	vxorps	%xmm3, %xmm3, %xmm3
	vsubsd	%xmm6, %xmm0, %xmm0
	vmovsd	%xmm0, (%r14)
	.p2align 5
	.p2align 4
	.p2align 3
.L95:
	vaddss	(%rax), %xmm3, %xmm3
	addq	$8, %rax
	vaddss	-4(%rax), %xmm3, %xmm3
	cmpq	%rax, %rbx
	jne	.L95
	addq	$8, %r14
	cmpq	%r12, %r14
	jne	.L96
	leaq	48(%rsp), %rcx
	vmovss	%xmm3, sink(%rip)
	vcvtss2sd	%xmm3, %xmm3, %xmm3
	call	median5
	movq	%rbp, %rdx
	leaq	.LC5(%rip), %rcx
	vmulsd	.LC2(%rip), %xmm0, %xmm0
	vmovaps	96(%rsp), %xmm6
	vmovaps	112(%rsp), %xmm7
	vmovaps	128(%rsp), %xmm8
	vmovq	%xmm3, %r9
	vdivsd	.LC3(%rip), %xmm0, %xmm4
	vmovq	%xmm4, %r8
	vmovapd	%xmm4, %xmm2
	addq	$144, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	jmp	printf
	.seh_endproc
	.section .rdata,"dr"
.LC9:
	.ascii "k1\0"
.LC10:
	.ascii "k2\0"
.LC11:
	.ascii "k4\0"
.LC12:
	.ascii "k8\0"
.LC13:
	.ascii "horner\0"
.LC14:
	.ascii "estrin\0"
.LC15:
	.ascii "horner4\0"
.LC17:
	.ascii "maxdiff horner/estrin = %g\12\0"
.LC18:
	.ascii "maxdiff horner/horner4 = %g\12\0"
.LC19:
	.ascii "sum diff k1/k8 = %g\12\0"
.LC20:
	.ascii "sink = %g\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$64, %rsp
	.seh_stackalloc	64
	vmovaps	%xmm6, 32(%rsp)
	.seh_savexmm	%xmm6, 32
	vmovaps	%xmm7, 48(%rsp)
	.seh_savexmm	%xmm7, 48
	.seh_endprologue
	vxorps	%xmm6, %xmm6, %xmm6
	leaq	x(%rip), %rbx
	call	__main
	vmovss	.LC6(%rip), %xmm3
	xorl	%ecx, %ecx
	movabsq	$2361183241434822607, %r8
	vmovss	.LC7(%rip), %xmm2
	vmovss	.LC8(%rip), %xmm1
	.p2align 4
	.p2align 3
.L101:
	movq	%rcx, %rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$4, %rdx
	imulq	$1000, %rdx, %rdx
	subq	%rdx, %rax
	vcvtsi2ssq	%rax, %xmm6, %xmm0
	vdivss	%xmm3, %xmm0, %xmm0
	leaq	a(%rip), %rax
	vmovss	%xmm0, (%rax,%rcx,4)
	vcvtsi2ssq	%rcx, %xmm6, %xmm0
	vaddss	%xmm0, %xmm0, %xmm0
	vdivss	%xmm2, %xmm0, %xmm0
	vsubss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%rbx,%rcx,4)
	incq	%rcx
	cmpq	$1000000, %rcx
	jne	.L101
	movl	$1, %eax
	leaq	-4+c(%rip), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L102:
	vcvtsi2ssl	%eax, %xmm6, %xmm0
	vdivss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, (%rdx,%rax,4)
	incq	%rax
	cmpq	$18, %rax
	jne	.L102
	leaq	sum_k1(%rip), %rdx
	leaq	.LC9(%rip), %rcx
	leaq	y(%rip), %rsi
	call	bench_sum
	leaq	sum_k2(%rip), %rdx
	leaq	.LC10(%rip), %rcx
	call	bench_sum
	leaq	sum_k4(%rip), %rdx
	leaq	.LC11(%rip), %rcx
	call	bench_sum
	leaq	sum_k8(%rip), %rdx
	leaq	.LC12(%rip), %rcx
	call	bench_sum
	leaq	poly_horner(%rip), %rdx
	leaq	.LC13(%rip), %rcx
	call	bench_poly
	leaq	poly_estrin(%rip), %rdx
	leaq	.LC14(%rip), %rcx
	call	bench_poly
	leaq	poly_horner4(%rip), %rdx
	leaq	.LC15(%rip), %rcx
	call	bench_poly
	vmovss	64+c(%rip), %xmm2
	xorl	%ecx, %ecx
	leaq	-4+c(%rip), %rdx
	.p2align 4
	.p2align 3
.L104:
	leaq	60+c(%rip), %rax
	vmovss	(%rbx,%rcx,4), %xmm1
	vmovaps	%xmm2, %xmm0
	movq	%rax, %r8
	subq	%rdx, %r8
	andl	$4, %r8d
	je	.L103
	subq	$4, %rax
	vmovaps	%xmm1, %xmm0
	vfmadd213ss	60+c(%rip), %xmm2, %xmm0
	cmpq	%rax, %rdx
	je	.L121
	.p2align 5
	.p2align 4
	.p2align 3
.L103:
	vfmadd213ss	(%rax), %xmm1, %xmm0
	subq	$8, %rax
	vfmadd213ss	4(%rax), %xmm1, %xmm0
	cmpq	%rax, %rdx
	jne	.L103
.L121:
	vmovss	%xmm0, (%rsi,%rcx,4)
	incq	%rcx
	cmpq	$1000000, %rcx
	jne	.L104
	leaq	y2(%rip), %rdi
	leaq	c(%rip), %r9
	movl	$1000000, %r8d
	movq	%rbx, %rcx
	movq	%rdi, %rdx
	call	poly_estrin
	vxorps	%xmm1, %xmm1, %xmm1
	xorl	%eax, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L105:
	vmovss	(%rsi,%rax,4), %xmm0
	vsubss	(%rdi,%rax,4), %xmm0, %xmm0
	incq	%rax
	vandps	.LC16(%rip), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm1
	cmpq	$1000000, %rax
	jne	.L105
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	leaq	.LC17(%rip), %rcx
	vmovq	%xmm1, %rdx
	call	printf
	leaq	c(%rip), %r9
	movl	$1000000, %r8d
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	call	poly_horner4
	vxorps	%xmm1, %xmm1, %xmm1
	xorl	%eax, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L106:
	vmovss	(%rsi,%rax,4), %xmm0
	vsubss	(%rdi,%rax,4), %xmm0, %xmm0
	incq	%rax
	vandps	.LC16(%rip), %xmm0, %xmm0
	vmaxss	%xmm1, %xmm0, %xmm1
	cmpq	$1000000, %rax
	jne	.L106
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	leaq	.LC18(%rip), %rcx
	vmovq	%xmm1, %rdx
	vzeroupper
	call	printf
	leaq	a(%rip), %rax
	vxorps	%xmm7, %xmm7, %xmm7
	leaq	4000000(%rax), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L107:
	vaddss	(%rax), %xmm7, %xmm7
	addq	$8, %rax
	vaddss	-4(%rax), %xmm7, %xmm7
	cmpq	%rax, %rdx
	jne	.L107
	movl	$1000000, %edx
	leaq	a(%rip), %rcx
	call	sum_k8
	leaq	.LC19(%rip), %rcx
	vsubss	%xmm0, %xmm7, %xmm1
	vandps	.LC16(%rip), %xmm1, %xmm1
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	vmovq	%xmm1, %rdx
	call	printf
	leaq	.LC20(%rip), %rcx
	vcvtss2sd	sink(%rip), %xmm6, %xmm6
	vmovq	%xmm6, %rdx
	vmovapd	%xmm6, %xmm1
	call	printf
	nop
	vmovaps	32(%rsp), %xmm6
	xorl	%eax, %eax
	vmovaps	48(%rsp), %xmm7
	addq	$64, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.seh_endproc
.lcomm sink,4,4
.lcomm c,68,32
.lcomm y2,4000000,32
.lcomm y,4000000,32
.lcomm x,4000000,32
.lcomm a,4000000,32
	.section .rdata,"dr"
	.align 8
.LC1:
	.long	-400107883
	.long	1041313291
	.align 8
.LC2:
	.long	0
	.long	1104006501
	.align 8
.LC3:
	.long	0
	.long	1093567616
	.align 4
.LC6:
	.long	1148846080
	.align 4
.LC7:
	.long	1232348160
	.align 4
.LC8:
	.long	1065353216
	.align 16
.LC16:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	clock_gettime64;	.scl	2;	.type	32;	.endef
	.def	printf;	.scl	2;	.type	32;	.endef
