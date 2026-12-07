# Analysis
For testing string `jaroslavondrejmervartkvapil`:
> [!info] xmervaj00
>
> CPU cycles: 491
>
> Instruction count: 370
>
> IPC: 0.75
>
> Branch accuracy: 79.00%

>[!info]  xkvapio00
>
> CPU cycles: 622
>
> Instruction count: 486
>
> IPC: 0.78
>
> Branch accuracy: 72.25%

![Two simulations side by side, during processing of a second character](sim_screenshot.png)
>Note: xmervaj00's code is on the right side.

The screenshot shows how the simulation for xmervaj00 mispredicted a branch, had to flush the Reorder Buffer and pipeline, and start fetching the correct branch from scratch. While my code's main loop contains only two conditional branches, xkvapio00's code has up to seven consecutive conditional branches that also stall on FX dependencies, leading to more frequent delays and discarded instructions.
