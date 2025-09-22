# lab5hrm.asm
# Copyright 2014, Skand Hurkat
#
# This program is offered in the hope that it will be useful, but
# WITHOUT ANY WARRANTY, without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#

# This file simply accepts BPI from IOB, which can be used to test
# modifications implemented in Lab 5 without reading in
# samples from IOC as in lab4hrm.asm. Your modifications can then be copied over
# to lab4hrm.asm and compiled if you wish to test on an FPGA board.

sub	r0, r0, r0

# this is needed give us a chance to set the IOB input in the real FPGA
# skipped by the simulator unless the --usehalt flag is set
halt

# read input BPI from IOB, ensure that BPI is capped to 29
lb	r2, -6(r0)
addi	r4, r2, -30
bltz	r4, 1
addi	r2, r0, 29

# Multiply BPI by two in order to access lookup tables in DRAM
sll	r2, r2

# Display the converted BPI -> BPM on IOF-IOG
lb	r3, 0(r2)
sb	r3, -2(r0)
lb	r3, 1(r2)
sb	r3, -1(r0)


# Insert your modifications below this line
# ----------------------------------------------------------------------


# putting IOB value in r7 and shifting it right to turn it back into its BPI value
addi r7, r2, 0
srl r7, r7

# clearing r5 and turning on one LED by setting it to 32 and shifting left twice
sub r5, r5, r5
addi r5, r0, 32
sll r5, r5
sll r5, r5

# branching statements depending on the value of BPI and its value in the look 
# up table and then shifting right to turn on one light if it does not meet the 
# condition
addi r6, r7, -8
bltz r6, 19
sra r5, r5
addi r6, r7, -9
bltz r6, 16
sra r5, r5
addi r6, r7, -11 
bltz r6, 13
sra r5, r5
addi r6, r7, -12
bltz r6, 10
sra r5, r5
addi r6, r7, -13
bltz r6, 7
sra r5, r5
addi r6, r7, -14
bltz r6, 4
sra r5, r5
addi r6, r7, -15
bltz r6, 1
sra r5, r5

# stores the value in the memory location at IOD
sb r5, -4(r0)




# Insert your modifications above this line
# ----------------------------------------------------------------------

# At this point, the program will eventually loop back to PC 0
