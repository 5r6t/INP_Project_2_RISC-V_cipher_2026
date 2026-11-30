############################################################
## Project: RISC-V cipher algorithm
## Copyright (C) 2026 Jaroslav Mervart
##
## This file is licensed under the GNU General Public License
## version 3 or later. See the LICENSE file for details.
##############################################################

# Skeleton, don't touch
msg:
  .asciiz "azazelabzula"

result:
  .zero 128

# Code
li t0, msg # read pointer #DEBUG"Read pointer: ${t0}"
li t1, result # write pointer #DEBUG"Write pointer: ${t1}"

# By calculating vowel - 97, we get positions for bitmask: 
# a => 0, e => 4, i => 8, o => 14, u => 20, y => 24
# (0000 y/0001 u/0001 0000 o/0100 i/0001 e/0001 a/0001)_{bin}
# (0 1 1 0 4 1 1 1)_{hex}
li t3, 0x01104111 # 32-bit mask

li t4, 97 # constant 'a'
li t5, 122 # key starts at 'z'
li t6, 122 # constant 'z'

loop:
    lbu  t2, 0(t0)        #DEBUG"Current character: ${t2}"
    addi t0, t0, 1        # advance read pointer while waiting
    beqz t2, done         # exit if null terminator

	sub a0, t2, t4 # position in the alphabet: a0 = char - 97
	srl a0, t3, a0 # shift bitmask by position to the left
	andi a0, a0, 1 # apply mask
	bnez a0, is_vowel

not_vowel: # store as a next key
	mv t5, t2 #DEBUG"New key: ${t5}"
	j store_char

is_vowel:
	addi a1, t5, -96
	add  t2, t2, a1 #DEBUG"Character after shift: ${t2}"

	slt a1, t6, t2 #DEBUG"a1 = 1 if 122 < char, else 0. Result: ${a1}"
	neg a1, a1 # either 0s of Fs
	andi a1, a1, 26 #DEBUG"Subtracting ${a1} from shifted character"
	sub t2, t2, a1

store_char: 		# write to result, advance write pointer
    sb   t2, 0(t1) 	#DEBUG"Stored character: ${t2}"
    addi t1, t1, 1 	# advance write pointer

next_char:
    j    loop

done: # null terminate result
    sb   zero, 0(t1)