One file without a package, target type **Single Java File**.

{Start: Java | debugger}(Java)

| # | Do this | Expected |
|---|---|---|
| 1 | Click right of the line numbers on the lines marked `BREAKPOINT 1` and `BREAKPOINT 2` | a red dot on both lines |
| 2 | Press the button above | the file is compiled, the program stops before the first line of `main` |
| 3 | **Resume** | stops at `BREAKPOINT 1`. Local variables: `prices`, `discount` = `3`, `total` = `0`, `price` = `5` |
| 4 | **Watches** → **+**, enter `total * 2` | `0` |
| 5 | **Resume** twice | `total` is `5`, then `15`. The watch is `10`, then `30` |
| 6 | **Resume** | stops at `BREAKPOINT 2`, `n` is `1`. Call Stack: `factorial` 4 times, `main` |
| 7 | Click the next `factorial` line in Call Stack | `n` is `2` |
| 8 | **Resume** | the program ends. Console: `Ann: total 32, factorial 24, kinds 2` |

**Known problem:** sometimes the target hangs at `Debugger ready` with all buttons disabled. **Stop** it and start it again.
