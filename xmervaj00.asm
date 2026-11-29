############################################################
## Project: RISC-V cipher algorithm
## Copyright (C) 2026 Jaroslav Mervart
##
## This file is licensed under the GNU General Public License
## version 3 or later. See the LICENSE file for details.
##############################################################

# -- Decision tree --
#
#           --- a
#	 --- e -|
#    |      --- i
# o -|
#    --- u --- y
#

msg:
  .asciiz "azazelabzula"

result:
  .zero 128

li t0, msg # read pointer #DEBUG"Read pointer: ${t0}"
li t1, result # write pointer #DEBUG"Write pointer: ${t1}"

# Load ASCII values
li   t3, 97           # a
li   t4, 101          # e
li   t5, 105          # i
li   t6, 111          # o
li   a0, 117          # u
li   a1, 121          # y
li 	 a2, 122          # key starts at z #DEBUG"Initial key: ${a2}"

loop:
    lbu  t2, 0(t0)        #DEBUG"Current character: ${t2}"
    addi t0, t0, 1        # advance read pointer while waiting
    beqz t2, done         # exit if null terminator

# Tree
o_branch:
    blt  t2, t6, e_branch # if char < o, go left to e
    bgt  t2, t6, u_branch # if char > o, go right to u
    j    is_vowel

e_branch:
    blt  t2, t4, a_branch # if char < e, go left to a
    bgt  t2, t4, i_branch # if char > e, go right to i
    j    is_vowel

a_branch: 
    beq  t2, t3, is_vowel # check if not a
    j    not_vowel

i_branch: 
    beq  t2, t5, is_vowel # check if not i
    j    not_vowel

u_branch:
    bgt  t2, a0, y_branch # if char > u, go right to y
    blt  t2, a0, not_vowel# if o < char < u, its a consonant
    j    is_vowel

y_branch:
    beq  t2, a1, is_vowel  # check if not y
    j    not_vowel

# Action Handlers
is_vowel:
	# key to offset 
	addi a3, a2, -96      #DEBUG"Shift offset: ${a3}"
    # char = char + offset 
	add  t2, t2, a3       #DEBUG"Character after shift: ${t2}"
    li   a3, 122          # load z into a3
    ble  t2, a3, no_wrap # if char + key <= z, keep char + key
	# wrap around
    addi t2, t2, -26      #DEBUG"Character wrapped: ${t2}"
no_wrap:
    j    store_char

not_vowel: # store as a next key
	mv a2, t2 #DEBUG"New key: ${a2}"

store_char: # write to result, advance write pointer
    sb   t2, 0(t1) #DEBUG"Stored character: ${t2}"
    addi t1, t1, 1

next_char:
    j    loop

done: # null terminate result
    sb   zero, 0(t1)