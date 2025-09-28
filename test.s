	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1"
	.file	"test.ll"
	.globl	main                            # -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:                                # %entry
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sd	ra, 8(sp)                       # 8-byte Folded Spill
	.cfi_offset ra, -8
	li	a0, 10
	sw	a0, 4(sp)
	li	a0, 10
	call	sum
	mv	a1, a0
	sw	a0, 0(sp)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	li	a0, 0
	ld	ra, 8(sp)                       # 8-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.globl	sum                             # -- Begin function sum
	.p2align	2
	.type	sum,@function
sum:                                    # @sum
	.cfi_startproc
# %bb.0:                                # %entry
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	zero, 12(sp)
	li	a1, 1
	sw	a1, 8(sp)
	sext.w	a0, a0
	lw	a1, 8(sp)
	blt	a0, a1, .LBB1_2
.LBB1_1:                                # %body
                                        # =>This Inner Loop Header: Depth=1
	lw	a2, 12(sp)
	add	a2, a2, a1
	sw	a2, 12(sp)
	addi	a1, a1, 1
	sw	a1, 8(sp)
	lw	a1, 8(sp)
	bge	a0, a1, .LBB1_1
.LBB1_2:                                # %end
	lw	a0, 12(sp)
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	sum, .Lfunc_end1-sum
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"Sum is: %d\n"
	.size	.L.str, 12

	.section	".note.GNU-stack","",@progbits
