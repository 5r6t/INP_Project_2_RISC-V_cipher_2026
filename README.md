# INP_Project_2_RISC-V_sim_2026

Project's goal is to try programming in RISC-V with the help of [`RISC-V Simulator`](https://sc-nas.fit.vutbr.cz:11443)

## Assignment

Ciphered letters are: `a, e, i, o, u, y`; other letters remain unchanged.

Each ciphered letter is shifted (in the alphabet) by a number corresponding to last non-ciphered letter's alphabetical position.

Shifting is circular; e.g.;

- Letter `d` is before `a`; therefore `a` must be shifted by 4;
- Letter `z` is before `e`; therefore `e` must be shifted by 26;
- Two ciphered letters behind each other use the same key.

If the word start with a ciphered letter, use `z` as a key. Assume input is lowercase, ASCII only.

**Example:**

```txt
message: marcelazachariasova

message: m  a  r  c  e  l  a  z  a  c  h  a  r  i  a  s  o  v  a
key:        m        c     l     z        h     r  r     s     v
shift:     +13      +3    +12   +26      +8    +18 +18  +19  +22   
-----------------------------------------------------------------
result:  m  n  r  c  h  l  m  z  a  c  h  i  r  a  s  s  h  v  w

formatted: mnrchlmzachirasshvw
```

### Testing

Cipher your name and lastname, no diacritics and whitespaces. Also test on `azazelabzula`.

### Measurements

Using provided RISC-V simulator, measure number of CPU cycles, total amount of executed instructions, IPC. Use `azazelabzula` as input for testing. Use provided [configuration file](cpuConfig.json).

[See original](assignment.pdf)

## Compare against another student

After submitting the first part of the project, you will receive a solution from another student (with instructions). Create a test string with:
`name1name2lastname1lastname2`

Run the simulation with both implementations and compare data.

## Submission

Till **30.11.2026**, submit:

- `<login>.asm` -- program implementation
- `<login>_sifra.txt`
  - resulting ciphre for your name (1p)
  - resulting ciphre for `azazelabzula` (1p)

Till **7.12.2026**, submit:

- `<login>.asm` -- program implementation
- `<login2>.asm` -- 2nd student's implementation (or modified version of it, if the program's performance is the same).
- `<login>_analyza.pdf`
  - Total number of CPU cycles, total amount of executed instructions, IPC of both implementations. (1p)
  - Your and 2nd student's simulator screenshot, where you mark at least one difference in simulation behavior, which can be related to different performance. In case of equal performance, find a solution, which can improve or worsen the performance. (5p)
  - Concise explanation of differences between implementations, max. 400 characters. (2p)

The explanation must provide a concrete difference between solutions, which can affect the measured performance.

When searching for differences, focus on `Fetch/Decode`, `ALU Issue Window`, `Load/Store Buffer`, `Memory`, `Register File` or other parts of the simulator, if their behavior is related to performance differences.

## Additional

Program skeleton:

```asm
msg:
  .asciiz "azazelabzula"

result:
  .zero 128
```

[Project configuration](cpuConfig.json)

[RISC-V Simulator Repository](https://github.com/Sekky61/riscv-sim)

## Evaluation
Final result: 10/10 points

## License
Any files not created by Jaroslav Mervart are governed by their own licenses and must be used accordingly.

This project is licensed under the GNU General Public License v3.0 or later.

See the [LICENSE](LICENSE) file for details.

Copyright (C) 2026 Jaroslav Mervart
