	.file	"aos_soa.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.def	"_Z11sum_xyz_soaPK9PointsSoAy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z11sum_xyz_soaPK9PointsSoAy.constprop.0"
"_Z11sum_xyz_soaPK9PointsSoAy.constprop.0":
.LFB14610:
	.seh_endprologue
	mov	r8, QWORD PTR [rcx]
	vxorps	xmm1, xmm1, xmm1
	vmovaps	xmm2, xmm1
	vmovaps	xmm0, xmm1
	mov	rax, rcx
	mov	rcx, QWORD PTR 8[rcx]
	mov	rdx, QWORD PTR 16[rax]
	xor	eax, eax
	.p2align 4
	.p2align 3
.L2:
	lea	r9, [r8+rax]
	vaddss	xmm0, xmm0, DWORD PTR [r9]
	vaddss	xmm0, xmm0, DWORD PTR 4[r9]
	vaddss	xmm0, xmm0, DWORD PTR 8[r9]
	vaddss	xmm0, xmm0, DWORD PTR 12[r9]
	vaddss	xmm0, xmm0, DWORD PTR 16[r9]
	vaddss	xmm0, xmm0, DWORD PTR 20[r9]
	vaddss	xmm0, xmm0, DWORD PTR 24[r9]
	vaddss	xmm0, xmm0, DWORD PTR 28[r9]
	lea	r9, [rcx+rax]
	vaddss	xmm2, xmm2, DWORD PTR [r9]
	vaddss	xmm2, xmm2, DWORD PTR 4[r9]
	vaddss	xmm2, xmm2, DWORD PTR 8[r9]
	vaddss	xmm2, xmm2, DWORD PTR 12[r9]
	vaddss	xmm2, xmm2, DWORD PTR 16[r9]
	vaddss	xmm2, xmm2, DWORD PTR 20[r9]
	vaddss	xmm2, xmm2, DWORD PTR 24[r9]
	vaddss	xmm2, xmm2, DWORD PTR 28[r9]
	lea	r9, [rdx+rax]
	add	rax, 32
	vaddss	xmm1, xmm1, DWORD PTR [r9]
	vaddss	xmm1, xmm1, DWORD PTR 4[r9]
	vaddss	xmm1, xmm1, DWORD PTR 8[r9]
	vaddss	xmm1, xmm1, DWORD PTR 12[r9]
	vaddss	xmm1, xmm1, DWORD PTR 16[r9]
	vaddss	xmm1, xmm1, DWORD PTR 20[r9]
	vaddss	xmm1, xmm1, DWORD PTR 24[r9]
	vaddss	xmm1, xmm1, DWORD PTR 28[r9]
	cmp	rax, 40000000
	jne	.L2
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z11sum_xyz_aosPK8PointAoSy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z11sum_xyz_aosPK8PointAoSy.constprop.0"
"_Z11sum_xyz_aosPK8PointAoSy.constprop.0":
.LFB14611:
	.seh_endprologue
	vxorps	xmm1, xmm1, xmm1
	vmovaps	xmm2, xmm1
	vmovaps	xmm0, xmm1
	mov	rax, rcx
	lea	rdx, 120000000[rcx]
	.p2align 4
	.p2align 3
.L6:
	vaddss	xmm0, xmm0, DWORD PTR [rax]
	vaddss	xmm2, xmm2, DWORD PTR 4[rax]
	add	rax, 96
	vaddss	xmm1, xmm1, DWORD PTR -88[rax]
	vaddss	xmm0, xmm0, DWORD PTR -84[rax]
	vaddss	xmm2, xmm2, DWORD PTR -80[rax]
	vaddss	xmm1, xmm1, DWORD PTR -76[rax]
	vaddss	xmm0, xmm0, DWORD PTR -72[rax]
	vaddss	xmm2, xmm2, DWORD PTR -68[rax]
	vaddss	xmm1, xmm1, DWORD PTR -64[rax]
	vaddss	xmm0, xmm0, DWORD PTR -60[rax]
	vaddss	xmm2, xmm2, DWORD PTR -56[rax]
	vaddss	xmm1, xmm1, DWORD PTR -52[rax]
	vaddss	xmm0, xmm0, DWORD PTR -48[rax]
	vaddss	xmm2, xmm2, DWORD PTR -44[rax]
	vaddss	xmm1, xmm1, DWORD PTR -40[rax]
	vaddss	xmm0, xmm0, DWORD PTR -36[rax]
	vaddss	xmm2, xmm2, DWORD PTR -32[rax]
	vaddss	xmm1, xmm1, DWORD PTR -28[rax]
	vaddss	xmm0, xmm0, DWORD PTR -24[rax]
	vaddss	xmm2, xmm2, DWORD PTR -20[rax]
	vaddss	xmm1, xmm1, DWORD PTR -16[rax]
	vaddss	xmm0, xmm0, DWORD PTR -12[rax]
	vaddss	xmm2, xmm2, DWORD PTR -8[rax]
	vaddss	xmm1, xmm1, DWORD PTR -4[rax]
	cmp	rax, rdx
	jne	.L6
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9sum_x_aosPK8PointAoSy.constprop.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9sum_x_aosPK8PointAoSy.constprop.0"
"_Z9sum_x_aosPK8PointAoSy.constprop.0":
.LFB14612:
	.seh_endprologue
	vpxor	xmm2, xmm2, xmm2
	vmovaps	xmm3, xmm2
	lea	rax, 120000000[rcx]
	.p2align 4
	.p2align 3
.L9:
	vmovq	xmm1, QWORD PTR 32[rcx]
	vmovq	xmm0, QWORD PTR 8[rcx]
	vmovq	xmm2, xmm2
	vmovq	xmm3, xmm3
	vmovhps	xmm1, xmm1, QWORD PTR 24[rcx]
	vmovhps	xmm0, xmm0, QWORD PTR [rcx]
	vpermilps	xmm1, xmm1, 153
	vpermilps	xmm0, xmm0, 153
	vmovq	xmm1, xmm1
	vmovq	xmm0, xmm0
	add	rcx, 48
	vaddps	xmm1, xmm1, xmm2
	vaddps	xmm0, xmm0, xmm3
	vmovaps	xmm2, xmm1
	vmovaps	xmm3, xmm0
	cmp	rcx, rax
	jne	.L9
	vmovq	xmm0, xmm0
	vmovq	xmm1, xmm1
	vhaddps	xmm1, xmm1, xmm1
	vhaddps	xmm0, xmm0, xmm0
	vaddss	xmm0, xmm0, xmm1
	ret
	.seh_endproc
	.p2align 4
	.def	"_Z9sum_x_soaPK9PointsSoAy.constprop.0.isra.0";	.scl	3;	.type	32;	.endef
	.seh_proc	"_Z9sum_x_soaPK9PointsSoAy.constprop.0.isra.0"
"_Z9sum_x_soaPK9PointsSoAy.constprop.0.isra.0":
.LFB14614:
	.seh_endprologue
	vxorps	xmm2, xmm2, xmm2
	vmovaps	xmm1, xmm2
	vmovaps	xmm3, xmm2
	vmovaps	xmm0, xmm2
	mov	rax, rcx
	lea	rdx, 40000000[rcx]
	.p2align 4
	.p2align 3
.L12:
	vaddss	xmm0, xmm0, DWORD PTR [rax]
	vaddss	xmm1, xmm1, DWORD PTR 8[rax]
	sub	rax, -128
	vaddss	xmm3, xmm3, DWORD PTR -124[rax]
	vaddss	xmm2, xmm2, DWORD PTR -116[rax]
	vaddss	xmm0, xmm0, DWORD PTR -112[rax]
	vaddss	xmm1, xmm1, DWORD PTR -104[rax]
	vaddss	xmm3, xmm3, DWORD PTR -108[rax]
	vaddss	xmm2, xmm2, DWORD PTR -100[rax]
	vaddss	xmm0, xmm0, DWORD PTR -96[rax]
	vaddss	xmm1, xmm1, DWORD PTR -88[rax]
	vaddss	xmm3, xmm3, DWORD PTR -92[rax]
	vaddss	xmm2, xmm2, DWORD PTR -84[rax]
	vaddss	xmm0, xmm0, DWORD PTR -80[rax]
	vaddss	xmm1, xmm1, DWORD PTR -72[rax]
	vaddss	xmm3, xmm3, DWORD PTR -76[rax]
	vaddss	xmm2, xmm2, DWORD PTR -68[rax]
	vaddss	xmm0, xmm0, DWORD PTR -64[rax]
	vaddss	xmm1, xmm1, DWORD PTR -56[rax]
	vaddss	xmm3, xmm3, DWORD PTR -60[rax]
	vaddss	xmm2, xmm2, DWORD PTR -52[rax]
	vaddss	xmm0, xmm0, DWORD PTR -48[rax]
	vaddss	xmm1, xmm1, DWORD PTR -40[rax]
	vaddss	xmm3, xmm3, DWORD PTR -44[rax]
	vaddss	xmm2, xmm2, DWORD PTR -36[rax]
	vaddss	xmm0, xmm0, DWORD PTR -32[rax]
	vaddss	xmm1, xmm1, DWORD PTR -24[rax]
	vaddss	xmm3, xmm3, DWORD PTR -28[rax]
	vaddss	xmm2, xmm2, DWORD PTR -20[rax]
	vaddss	xmm0, xmm0, DWORD PTR -16[rax]
	vaddss	xmm1, xmm1, DWORD PTR -8[rax]
	vaddss	xmm3, xmm3, DWORD PTR -12[rax]
	vaddss	xmm2, xmm2, DWORD PTR -4[rax]
	cmp	rax, rdx
	jne	.L12
	vaddss	xmm0, xmm0, xmm3
	vaddss	xmm1, xmm1, xmm2
	vaddss	xmm0, xmm0, xmm1
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z9sum_x_aosPK8PointAoSy"
	.def	"_Z9sum_x_aosPK8PointAoSy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z9sum_x_aosPK8PointAoSy"
"_Z9sum_x_aosPK8PointAoSy":
.LFB13450:
	.seh_endprologue
	mov	r9, rcx
	mov	r10, rdx
	cmp	rdx, 3
	jbe	.L18
	lea	r8, -4[rdx]
	vpxor	xmm2, xmm2, xmm2
	mov	rax, r9
	xor	edx, edx
	mov	rcx, r8
	vmovaps	xmm3, xmm2
	shr	rcx, 2
	inc	rcx
	.p2align 4
	.p2align 3
.L16:
	vmovq	xmm1, QWORD PTR 32[rax]
	vmovq	xmm0, QWORD PTR 8[rax]
	vmovq	xmm2, xmm2
	vmovq	xmm3, xmm3
	vmovhps	xmm1, xmm1, QWORD PTR 24[rax]
	vmovhps	xmm0, xmm0, QWORD PTR [rax]
	vpermilps	xmm1, xmm1, 153
	vpermilps	xmm0, xmm0, 153
	vmovq	xmm1, xmm1
	vmovq	xmm0, xmm0
	inc	rdx
	add	rax, 48
	vaddps	xmm1, xmm1, xmm2
	vaddps	xmm0, xmm0, xmm3
	vmovaps	xmm2, xmm1
	vmovaps	xmm3, xmm0
	cmp	rdx, rcx
	jb	.L16
	vmovq	xmm0, xmm0
	vmovq	xmm1, xmm1
	and	r8, -4
	vhaddps	xmm0, xmm0, xmm0
	vhaddps	xmm1, xmm1, xmm1
	lea	rax, 4[r8]
	vaddss	xmm0, xmm0, xmm1
.L15:
	cmp	rax, r10
	jnb	.L14
	lea	rdx, [rax+rax*2]
	vaddss	xmm0, xmm0, DWORD PTR [r9+rdx*4]
	lea	rcx, 0[0+rdx*4]
	lea	rdx, 1[rax]
	cmp	rdx, r10
	jnb	.L14
	add	rax, 2
	vaddss	xmm0, xmm0, DWORD PTR 12[r9+rcx]
	cmp	rax, r10
	jnb	.L14
	vaddss	xmm0, xmm0, DWORD PTR 24[r9+rcx]
.L14:
	ret
	.p2align 4
	.p2align 3
.L18:
	vxorps	xmm0, xmm0, xmm0
	xor	eax, eax
	jmp	.L15
	.seh_endproc
	.p2align 4
	.globl	"_Z9sum_x_soaPK9PointsSoAy"
	.def	"_Z9sum_x_soaPK9PointsSoAy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z9sum_x_soaPK9PointsSoAy"
"_Z9sum_x_soaPK9PointsSoAy":
.LFB13451:
	.seh_endprologue
	mov	r11, QWORD PTR [rcx]
	mov	r10, rdx
	cmp	rdx, 3
	jbe	.L27
	lea	rcx, -4[rdx]
	mov	r9, rcx
	shr	r9, 2
	inc	r9
	cmp	rcx, 27
	jbe	.L28
	mov	rdx, r9
	vxorps	xmm1, xmm1, xmm1
	mov	rax, r11
	shr	rdx, 3
	vmovaps	xmm3, xmm1
	vmovaps	xmm0, xmm1
	vmovaps	xmm2, xmm1
	mov	r8, rdx
	sal	r8, 7
	add	r8, r11
	.p2align 4
	.p2align 3
.L23:
	vaddss	xmm2, xmm2, DWORD PTR [rax]
	vaddss	xmm3, xmm3, DWORD PTR 8[rax]
	sub	rax, -128
	vaddss	xmm0, xmm0, DWORD PTR -124[rax]
	vaddss	xmm1, xmm1, DWORD PTR -116[rax]
	vaddss	xmm2, xmm2, DWORD PTR -112[rax]
	vaddss	xmm3, xmm3, DWORD PTR -104[rax]
	vaddss	xmm0, xmm0, DWORD PTR -108[rax]
	vaddss	xmm1, xmm1, DWORD PTR -100[rax]
	vaddss	xmm2, xmm2, DWORD PTR -96[rax]
	vaddss	xmm3, xmm3, DWORD PTR -88[rax]
	vaddss	xmm0, xmm0, DWORD PTR -92[rax]
	vaddss	xmm1, xmm1, DWORD PTR -84[rax]
	vaddss	xmm2, xmm2, DWORD PTR -80[rax]
	vaddss	xmm3, xmm3, DWORD PTR -72[rax]
	vaddss	xmm0, xmm0, DWORD PTR -76[rax]
	vaddss	xmm1, xmm1, DWORD PTR -68[rax]
	vaddss	xmm2, xmm2, DWORD PTR -64[rax]
	vaddss	xmm3, xmm3, DWORD PTR -56[rax]
	vaddss	xmm0, xmm0, DWORD PTR -60[rax]
	vaddss	xmm1, xmm1, DWORD PTR -52[rax]
	vaddss	xmm2, xmm2, DWORD PTR -48[rax]
	vaddss	xmm3, xmm3, DWORD PTR -40[rax]
	vaddss	xmm0, xmm0, DWORD PTR -44[rax]
	vaddss	xmm1, xmm1, DWORD PTR -36[rax]
	vaddss	xmm2, xmm2, DWORD PTR -32[rax]
	vaddss	xmm3, xmm3, DWORD PTR -24[rax]
	vaddss	xmm0, xmm0, DWORD PTR -28[rax]
	vaddss	xmm1, xmm1, DWORD PTR -20[rax]
	vaddss	xmm2, xmm2, DWORD PTR -16[rax]
	vaddss	xmm3, xmm3, DWORD PTR -8[rax]
	vaddss	xmm0, xmm0, DWORD PTR -12[rax]
	vaddss	xmm1, xmm1, DWORD PTR -4[rax]
	cmp	rax, r8
	jne	.L23
	sal	rdx, 3
	cmp	rdx, r9
	je	.L24
.L22:
	sub	r9, rdx
	sal	rdx, 4
	vunpcklps	xmm3, xmm3, xmm1
	vunpcklps	xmm2, xmm2, xmm0
	add	rdx, r11
	vmovlhps	xmm2, xmm2, xmm3
	vaddps	xmm1, xmm2, XMMWORD PTR [rdx]
	cmp	r9, 1
	je	.L25
	vaddps	xmm1, xmm1, XMMWORD PTR 16[rdx]
	cmp	r9, 2
	je	.L25
	vaddps	xmm1, xmm1, XMMWORD PTR 32[rdx]
	cmp	r9, 3
	je	.L25
	vaddps	xmm1, xmm1, XMMWORD PTR 48[rdx]
	cmp	r9, 4
	je	.L25
	vaddps	xmm1, xmm1, XMMWORD PTR 64[rdx]
	cmp	r9, 5
	je	.L25
	vaddps	xmm1, xmm1, XMMWORD PTR 80[rdx]
	cmp	r9, 6
	je	.L25
	vaddps	xmm1, xmm1, XMMWORD PTR 96[rdx]
.L25:
	vmovaps	xmm2, xmm1
	vshufps	xmm0, xmm1, xmm1, 85
	vunpckhps	xmm3, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
.L24:
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm1, xmm1, xmm3
	and	rcx, -4
	add	rcx, 4
	vaddss	xmm0, xmm0, xmm1
.L21:
	cmp	rcx, r10
	jnb	.L20
	lea	rdx, 1[rcx]
	vaddss	xmm0, xmm0, DWORD PTR [r11+rcx*4]
	lea	rax, 0[0+rcx*4]
	cmp	rdx, r10
	jnb	.L20
	add	rcx, 2
	vaddss	xmm0, xmm0, DWORD PTR 4[r11+rax]
	cmp	rcx, r10
	jnb	.L20
	vaddss	xmm0, xmm0, DWORD PTR 8[r11+rax]
.L20:
	ret
	.p2align 4
	.p2align 3
.L27:
	vxorps	xmm0, xmm0, xmm0
	xor	ecx, ecx
	jmp	.L21
.L28:
	vxorps	xmm1, xmm1, xmm1
	xor	edx, edx
	vmovaps	xmm3, xmm1
	vmovaps	xmm0, xmm1
	vmovaps	xmm2, xmm1
	jmp	.L22
	.seh_endproc
	.p2align 4
	.globl	"_Z11sum_xyz_aosPK8PointAoSy"
	.def	"_Z11sum_xyz_aosPK8PointAoSy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z11sum_xyz_aosPK8PointAoSy"
"_Z11sum_xyz_aosPK8PointAoSy":
.LFB13452:
	.seh_endprologue
	mov	r8, rcx
	mov	r9, rdx
	test	rdx, rdx
	je	.L53
	lea	rax, -1[rdx]
	cmp	rax, 6
	jbe	.L54
	mov	rcx, rdx
	vxorps	xmm1, xmm1, xmm1
	mov	rax, r8
	shr	rcx, 3
	vmovaps	xmm0, xmm1
	vmovaps	xmm2, xmm1
	lea	rdx, [rcx+rcx*2]
	sal	rdx, 5
	add	rdx, r8
	.p2align 4
	.p2align 3
.L51:
	vaddss	xmm2, xmm2, DWORD PTR [rax]
	vaddss	xmm0, xmm0, DWORD PTR 4[rax]
	add	rax, 96
	vaddss	xmm1, xmm1, DWORD PTR -88[rax]
	vaddss	xmm2, xmm2, DWORD PTR -84[rax]
	vaddss	xmm0, xmm0, DWORD PTR -80[rax]
	vaddss	xmm1, xmm1, DWORD PTR -76[rax]
	vaddss	xmm2, xmm2, DWORD PTR -72[rax]
	vaddss	xmm0, xmm0, DWORD PTR -68[rax]
	vaddss	xmm1, xmm1, DWORD PTR -64[rax]
	vaddss	xmm2, xmm2, DWORD PTR -60[rax]
	vaddss	xmm0, xmm0, DWORD PTR -56[rax]
	vaddss	xmm1, xmm1, DWORD PTR -52[rax]
	vaddss	xmm2, xmm2, DWORD PTR -48[rax]
	vaddss	xmm0, xmm0, DWORD PTR -44[rax]
	vaddss	xmm1, xmm1, DWORD PTR -40[rax]
	vaddss	xmm2, xmm2, DWORD PTR -36[rax]
	vaddss	xmm0, xmm0, DWORD PTR -32[rax]
	vaddss	xmm1, xmm1, DWORD PTR -28[rax]
	vaddss	xmm2, xmm2, DWORD PTR -24[rax]
	vaddss	xmm0, xmm0, DWORD PTR -20[rax]
	vaddss	xmm1, xmm1, DWORD PTR -16[rax]
	vaddss	xmm2, xmm2, DWORD PTR -12[rax]
	vaddss	xmm0, xmm0, DWORD PTR -8[rax]
	vaddss	xmm1, xmm1, DWORD PTR -4[rax]
	cmp	rax, rdx
	jne	.L51
	sal	rcx, 3
	cmp	r9, rcx
	je	.L52
.L50:
	lea	rax, [rcx+rcx*2]
	sal	rax, 2
	lea	rdx, [r8+rax]
	vaddss	xmm2, xmm2, DWORD PTR [rdx]
	vaddss	xmm0, xmm0, DWORD PTR 4[rdx]
	vaddss	xmm1, xmm1, DWORD PTR 8[rdx]
	lea	rdx, 1[rcx]
	cmp	rdx, r9
	jnb	.L52
	lea	rdx, 12[r8+rax]
	vaddss	xmm2, xmm2, DWORD PTR [rdx]
	vaddss	xmm0, xmm0, DWORD PTR 4[rdx]
	vaddss	xmm1, xmm1, DWORD PTR 8[rdx]
	lea	rdx, 2[rcx]
	cmp	rdx, r9
	jnb	.L52
	lea	rdx, 24[r8+rax]
	vaddss	xmm2, xmm2, DWORD PTR [rdx]
	vaddss	xmm0, xmm0, DWORD PTR 4[rdx]
	vaddss	xmm1, xmm1, DWORD PTR 8[rdx]
	lea	rdx, 3[rcx]
	cmp	rdx, r9
	jnb	.L52
	lea	rdx, 36[r8+rax]
	vaddss	xmm2, xmm2, DWORD PTR [rdx]
	vaddss	xmm0, xmm0, DWORD PTR 4[rdx]
	vaddss	xmm1, xmm1, DWORD PTR 8[rdx]
	lea	rdx, 4[rcx]
	cmp	rdx, r9
	jnb	.L52
	lea	rdx, 48[r8+rax]
	vaddss	xmm2, xmm2, DWORD PTR [rdx]
	vaddss	xmm0, xmm0, DWORD PTR 4[rdx]
	vaddss	xmm1, xmm1, DWORD PTR 8[rdx]
	lea	rdx, 5[rcx]
	cmp	rdx, r9
	jnb	.L52
	lea	rdx, 60[r8+rax]
	add	rcx, 6
	vaddss	xmm2, xmm2, DWORD PTR [rdx]
	vaddss	xmm0, xmm0, DWORD PTR 4[rdx]
	vaddss	xmm1, xmm1, DWORD PTR 8[rdx]
	cmp	rcx, r9
	jnb	.L52
	lea	rax, 72[r8+rax]
	vaddss	xmm2, xmm2, DWORD PTR [rax]
	vaddss	xmm0, xmm0, DWORD PTR 4[rax]
	vaddss	xmm1, xmm1, DWORD PTR 8[rax]
.L52:
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	ret
	.p2align 4
	.p2align 3
.L53:
	vxorps	xmm0, xmm0, xmm0
	ret
.L54:
	vxorps	xmm1, xmm1, xmm1
	xor	ecx, ecx
	vmovaps	xmm0, xmm1
	vmovaps	xmm2, xmm1
	jmp	.L50
	.seh_endproc
	.p2align 4
	.globl	"_Z11sum_xyz_soaPK9PointsSoAy"
	.def	"_Z11sum_xyz_soaPK9PointsSoAy";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z11sum_xyz_soaPK9PointsSoAy"
"_Z11sum_xyz_soaPK9PointsSoAy":
.LFB13453:
	push	rsi
	.seh_pushreg	rsi
	push	rbx
	.seh_pushreg	rbx
	.seh_endprologue
	mov	r11, rdx
	test	rdx, rdx
	je	.L62
	lea	rax, -1[rdx]
	mov	r10, QWORD PTR [rcx]
	mov	r9, QWORD PTR 8[rcx]
	mov	r8, QWORD PTR 16[rcx]
	cmp	rax, 6
	jbe	.L63
	mov	rcx, rdx
	vxorps	xmm2, xmm2, xmm2
	xor	edx, edx
	shr	rcx, 3
	vmovaps	xmm0, xmm2
	vmovaps	xmm1, xmm2
	mov	rbx, rcx
	sal	rbx, 5
	.p2align 4
	.p2align 3
.L59:
	lea	rax, [r10+rdx]
	vaddss	xmm1, xmm1, DWORD PTR [rax]
	vaddss	xmm1, xmm1, DWORD PTR 4[rax]
	vaddss	xmm1, xmm1, DWORD PTR 8[rax]
	vaddss	xmm1, xmm1, DWORD PTR 12[rax]
	vaddss	xmm1, xmm1, DWORD PTR 16[rax]
	vaddss	xmm1, xmm1, DWORD PTR 20[rax]
	vaddss	xmm1, xmm1, DWORD PTR 24[rax]
	vaddss	xmm1, xmm1, DWORD PTR 28[rax]
	lea	rax, [r9+rdx]
	vaddss	xmm0, xmm0, DWORD PTR [rax]
	vaddss	xmm0, xmm0, DWORD PTR 4[rax]
	vaddss	xmm0, xmm0, DWORD PTR 8[rax]
	vaddss	xmm0, xmm0, DWORD PTR 12[rax]
	vaddss	xmm0, xmm0, DWORD PTR 16[rax]
	vaddss	xmm0, xmm0, DWORD PTR 20[rax]
	vaddss	xmm0, xmm0, DWORD PTR 24[rax]
	vaddss	xmm0, xmm0, DWORD PTR 28[rax]
	lea	rax, [r8+rdx]
	add	rdx, 32
	vaddss	xmm2, xmm2, DWORD PTR [rax]
	vaddss	xmm2, xmm2, DWORD PTR 4[rax]
	vaddss	xmm2, xmm2, DWORD PTR 8[rax]
	vaddss	xmm2, xmm2, DWORD PTR 12[rax]
	vaddss	xmm2, xmm2, DWORD PTR 16[rax]
	vaddss	xmm2, xmm2, DWORD PTR 20[rax]
	vaddss	xmm2, xmm2, DWORD PTR 24[rax]
	vaddss	xmm2, xmm2, DWORD PTR 28[rax]
	cmp	rdx, rbx
	jne	.L59
	sal	rcx, 3
	cmp	r11, rcx
	je	.L60
.L58:
	mov	rbx, r11
	sub	rbx, rcx
	lea	rax, -1[rbx]
	cmp	rax, 2
	jbe	.L61
	lea	rax, 0[0+rcx*4]
	lea	rdx, [r8+rax]
	lea	rsi, [r9+rax]
	add	rax, r10
	vaddss	xmm1, xmm1, DWORD PTR [rax]
	vaddss	xmm0, xmm0, DWORD PTR [rsi]
	vaddss	xmm2, xmm2, DWORD PTR [rdx]
	vaddss	xmm1, xmm1, DWORD PTR 4[rax]
	vaddss	xmm0, xmm0, DWORD PTR 4[rsi]
	vaddss	xmm2, xmm2, DWORD PTR 4[rdx]
	vaddss	xmm1, xmm1, DWORD PTR 8[rax]
	vaddss	xmm0, xmm0, DWORD PTR 8[rsi]
	vaddss	xmm2, xmm2, DWORD PTR 8[rdx]
	vaddss	xmm1, xmm1, DWORD PTR 12[rax]
	mov	rax, rbx
	vaddss	xmm0, xmm0, DWORD PTR 12[rsi]
	and	rax, -4
	and	ebx, 3
	vaddss	xmm2, xmm2, DWORD PTR 12[rdx]
	je	.L60
	add	rcx, rax
.L61:
	lea	rdx, 1[rcx]
	vaddss	xmm1, xmm1, DWORD PTR [r10+rcx*4]
	vaddss	xmm0, xmm0, DWORD PTR [r9+rcx*4]
	lea	rax, 0[0+rcx*4]
	vaddss	xmm2, xmm2, DWORD PTR [r8+rcx*4]
	cmp	rdx, r11
	jnb	.L60
	add	rcx, 2
	vaddss	xmm1, xmm1, DWORD PTR 4[r10+rax]
	vaddss	xmm0, xmm0, DWORD PTR 4[r9+rax]
	vaddss	xmm2, xmm2, DWORD PTR 4[r8+rax]
	cmp	rcx, r11
	jnb	.L60
	vaddss	xmm1, xmm1, DWORD PTR 8[r10+rax]
	vaddss	xmm0, xmm0, DWORD PTR 8[r9+rax]
	vaddss	xmm2, xmm2, DWORD PTR 8[r8+rax]
.L60:
	vaddss	xmm0, xmm0, xmm1
	vaddss	xmm0, xmm0, xmm2
	pop	rbx
	pop	rsi
	ret
	.p2align 4
	.p2align 3
.L62:
	vxorps	xmm0, xmm0, xmm0
	pop	rbx
	pop	rsi
	ret
.L63:
	vxorps	xmm2, xmm2, xmm2
	xor	ecx, ecx
	vmovaps	xmm0, xmm2
	vmovaps	xmm1, xmm2
	jmp	.L58
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC5:
	.ascii "case,layout,time_ms,bytes_read_mb,bytes_per_op,bw_gbs,checksum\12\0"
	.align 8
.LC8:
	.ascii "sum_x,AoS,%.3f,%.1f,12,%.2f,%.1f\12\0"
	.align 8
.LC10:
	.ascii "sum_x,SoA,%.3f,%.1f,4,%.2f,%.1f\12\0"
	.align 8
.LC11:
	.ascii "sum_xyz,AoS,%.3f,%.1f,4,%.2f,%.1f\12\0"
	.align 8
.LC12:
	.ascii "sum_xyz,SoA,%.3f,%.1f,4,%.2f,%.1f\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB13455:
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
	sub	rsp, 256
	.seh_stackalloc	256
	vmovaps	XMMWORD PTR 96[rsp], xmm6
	.seh_savexmm	xmm6, 96
	vmovaps	XMMWORD PTR 112[rsp], xmm7
	.seh_savexmm	xmm7, 112
	vmovaps	XMMWORD PTR 128[rsp], xmm8
	.seh_savexmm	xmm8, 128
	vmovaps	XMMWORD PTR 144[rsp], xmm9
	.seh_savexmm	xmm9, 144
	vmovaps	XMMWORD PTR 160[rsp], xmm10
	.seh_savexmm	xmm10, 160
	vmovaps	XMMWORD PTR 176[rsp], xmm11
	.seh_savexmm	xmm11, 176
	vmovaps	XMMWORD PTR 192[rsp], xmm12
	.seh_savexmm	xmm12, 192
	vmovaps	XMMWORD PTR 208[rsp], xmm13
	.seh_savexmm	xmm13, 208
	vmovaps	XMMWORD PTR 224[rsp], xmm14
	.seh_savexmm	xmm14, 224
	vmovaps	XMMWORD PTR 240[rsp], xmm15
	.seh_savexmm	xmm15, 240
	.seh_endprologue
	call	"__main"
	call	[QWORD PTR __imp_GetCurrentThread[rip]]
	mov	edx, 1
	mov	rcx, rax
	call	[QWORD PTR __imp_SetThreadAffinityMask[rip]]
	mov	rdi, QWORD PTR __imp__aligned_malloc[rip]
	mov	edx, 64
	mov	ecx, 120000000
	call	rdi
	mov	edx, 64
	mov	ecx, 40000000
	mov	rbx, rax
	call	rdi
	mov	edx, 64
	mov	ecx, 40000000
	mov	rsi, rax
	call	rdi
	mov	edx, 64
	mov	ecx, 40000000
	mov	rbp, rax
	call	rdi
	test	rbx, rbx
	mov	rdi, rax
	sete	al
	test	rsi, rsi
	sete	dl
	or	al, dl
	jne	.L76
	test	rdi, rdi
	sete	al
	test	rbp, rbp
	sete	dl
	or	al, dl
	jne	.L76
	vmovss	xmm3, DWORD PTR .LC3[rip]
	vmovaps	xmm2, XMMWORD PTR .LC15[rip]
	vxorps	xmm6, xmm6, xmm6
	xor	r9d, r9d
	xor	r8d, r8d
	xor	ecx, ecx
	movabs	r12, 5895351198814392785
	movabs	r11, 8083404706456994529
	movabs	r10, 3555998857582564167
	.p2align 4
	.p2align 3
.L67:
	mov	rax, rcx
	mul	r12
	mov	rax, rcx
	sub	rax, rdx
	shr	rax
	add	rdx, rax
	mov	rax, rcx
	shr	rdx, 6
	imul	rdx, rdx, 97
	sub	rax, rdx
	vcvtsi2ss	xmm0, xmm6, rax
	mov	rax, r8
	mul	r11
	mov	rax, r8
	sub	rax, rdx
	shr	rax
	add	rdx, rax
	mov	rax, r8
	shr	rdx, 6
	imul	rdx, rdx, 89
	sub	rax, rdx
	vcvtsi2ss	xmm1, xmm6, rax
	mov	rax, r9
	vunpcklps	xmm0, xmm0, xmm1
	mul	r10
	mov	rax, r9
	vmovq	xmm0, xmm0
	add	r9, 7
	vmulps	xmm0, xmm0, xmm2
	shr	rdx, 4
	imul	rdx, rdx, 83
	vmovlps	QWORD PTR [rbx+r8*4], xmm0
	vmovshdup	xmm4, xmm0
	sub	rax, rdx
	vcvtsi2ss	xmm1, xmm6, rax
	vmulss	xmm1, xmm1, xmm3
	vmovss	DWORD PTR 8[rbx+r8*4], xmm1
	vmovss	DWORD PTR [rsi+rcx*4], xmm0
	vmovss	DWORD PTR 0[rbp+rcx*4], xmm4
	add	r8, 3
	vmovss	DWORD PTR [rdi+rcx*4], xmm1
	inc	rcx
	cmp	rcx, 10000000
	jne	.L67
	vmovsd	xmm11, QWORD PTR .LC1[rip]
	vmovsd	xmm7, QWORD PTR .LC4[rip]
	mov	r12d, 7
	.p2align 4
	.p2align 3
.L68:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm8, xmm0, xmm7
	call	"_Z9sum_x_aosPK8PointAoSy.constprop.0"
	vmovaps	xmm9, xmm0
	vzeroupper
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm0, xmm0, xmm7
	vsubsd	xmm0, xmm0, xmm8
	dec	r12d
	vminsd	xmm11, xmm0, xmm11
	jne	.L68
	vmovsd	xmm10, QWORD PTR .LC1[rip]
	mov	r12d, 7
	.p2align 4
	.p2align 3
.L69:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rcx, rsi
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm12, xmm0, xmm7
	call	"_Z9sum_x_soaPK9PointsSoAy.constprop.0.isra.0"
	vmovaps	xmm8, xmm0
	vzeroupper
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm0, xmm0, xmm7
	vsubsd	xmm0, xmm0, xmm12
	dec	r12d
	vminsd	xmm10, xmm0, xmm10
	jne	.L69
	vmovsd	xmm15, QWORD PTR .LC1[rip]
	mov	r12d, 7
	.p2align 4
	.p2align 3
.L72:
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	mov	rcx, rbx
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm13, xmm0, xmm7
	call	"_Z11sum_xyz_aosPK8PointAoSy.constprop.0"
	vmovaps	xmm12, xmm0
	vzeroupper
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm0, xmm0, xmm7
	vsubsd	xmm0, xmm0, xmm13
	vminsd	xmm14, xmm0, xmm15
	dec	r12d
	vmovapd	xmm15, xmm14
	jne	.L72
	vmovsd	xmm1, QWORD PTR .LC1[rip]
	mov	r12d, 7
	.p2align 4
	.p2align 3
.L75:
	vmovsd	QWORD PTR 56[rsp], xmm1
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	lea	rcx, 64[rsp]
	mov	QWORD PTR 64[rsp], rsi
	vcvtsi2sd	xmm0, xmm6, rax
	mov	QWORD PTR 72[rsp], rbp
	vdivsd	xmm15, xmm0, xmm7
	mov	QWORD PTR 80[rsp], rdi
	call	"_Z11sum_xyz_soaPK9PointsSoAy.constprop.0"
	vmovaps	xmm13, xmm0
	vzeroupper
	call	"_ZNSt6chrono3_V212steady_clock3nowEv"
	vcvtsi2sd	xmm0, xmm6, rax
	vdivsd	xmm0, xmm0, xmm7
	vsubsd	xmm0, xmm0, xmm15
	vmovsd	xmm1, QWORD PTR 56[rsp]
	dec	r12d
	vminsd	xmm15, xmm0, xmm1
	vmovapd	xmm1, xmm15
	jne	.L75
	lea	rcx, .LC5[rip]
	call	__mingw_printf
	vmovsd	xmm6, QWORD PTR .LC6[rip]
	lea	rcx, .LC8[rip]
	vmovsd	xmm7, QWORD PTR .LC7[rip]
	mov	r12, QWORD PTR .LC13[rip]
	vcvtss2sd	xmm9, xmm9, xmm9
	vmovsd	QWORD PTR 32[rsp], xmm9
	vmovq	xmm2, r12
	mov	r8, r12
	vdivsd	xmm5, xmm6, xmm11
	vmulsd	xmm1, xmm11, xmm7
	vmovq	rdx, xmm1
	vmovq	r9, xmm5
	vmovapd	xmm3, xmm5
	call	__mingw_printf
	vmovsd	xmm0, QWORD PTR .LC9[rip]
	movabs	r8, 0x4044000000000000
	lea	rcx, .LC10[rip]
	vmovsd	xmm2, QWORD PTR .LC14[rip]
	vmulsd	xmm1, xmm10, xmm7
	vcvtss2sd	xmm8, xmm8, xmm8
	vmovq	rdx, xmm1
	vmovsd	QWORD PTR 32[rsp], xmm8
	vdivsd	xmm5, xmm0, xmm10
	vmovq	r9, xmm5
	vmovapd	xmm3, xmm5
	call	__mingw_printf
	vmovq	xmm2, r12
	mov	r8, r12
	lea	rcx, .LC11[rip]
	vdivsd	xmm5, xmm6, xmm14
	vmulsd	xmm1, xmm14, xmm7
	vcvtss2sd	xmm12, xmm12, xmm12
	vmovq	rdx, xmm1
	vmovsd	QWORD PTR 32[rsp], xmm12
	vmovq	r9, xmm5
	vmovapd	xmm3, xmm5
	call	__mingw_printf
	vmovq	xmm2, r12
	mov	r8, r12
	lea	rcx, .LC12[rip]
	vdivsd	xmm5, xmm6, xmm15
	vmulsd	xmm1, xmm15, xmm7
	vcvtss2sd	xmm13, xmm13, xmm13
	vmovq	rdx, xmm1
	vmovsd	QWORD PTR 32[rsp], xmm13
	vmovq	r9, xmm5
	vmovapd	xmm3, xmm5
	call	__mingw_printf
	mov	rcx, rbx
	mov	rbx, QWORD PTR __imp__aligned_free[rip]
	call	rbx
	mov	rcx, rsi
	call	rbx
	mov	rcx, rbp
	call	rbx
	mov	rcx, rdi
	call	rbx
	xor	eax, eax
	jmp	.L65
.L76:
	mov	eax, 1
.L65:
	vmovaps	xmm6, XMMWORD PTR 96[rsp]
	vmovaps	xmm7, XMMWORD PTR 112[rsp]
	vmovaps	xmm8, XMMWORD PTR 128[rsp]
	vmovaps	xmm9, XMMWORD PTR 144[rsp]
	vmovaps	xmm10, XMMWORD PTR 160[rsp]
	vmovaps	xmm11, XMMWORD PTR 176[rsp]
	vmovaps	xmm12, XMMWORD PTR 192[rsp]
	vmovaps	xmm13, XMMWORD PTR 208[rsp]
	vmovaps	xmm14, XMMWORD PTR 224[rsp]
	vmovaps	xmm15, XMMWORD PTR 240[rsp]
	add	rsp, 256
	pop	rbx
	pop	rsi
	pop	rdi
	pop	rbp
	pop	r12
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC1:
	.long	966823146
	.long	1177108057
	.set	.LC3,.LC15
	.align 8
.LC4:
	.long	0
	.long	1104006501
	.align 8
.LC6:
	.long	-343597384
	.long	1069463633
	.align 8
.LC7:
	.long	0
	.long	1083129856
	.align 8
.LC9:
	.long	1202590843
	.long	1067743969
	.align 8
.LC13:
	.long	0
	.long	1079902208
	.align 8
.LC14:
	.long	0
	.long	1078198272
	.align 16
.LC15:
	.long	1008981770
	.long	1008981770
	.long	0
	.long	0
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev7, Built by MSYS2 project) 16.2.0"
	.def	"_ZNSt6chrono3_V212steady_clock3nowEv";	.scl	2;	.type	32;	.endef
