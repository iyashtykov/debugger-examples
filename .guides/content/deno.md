TypeScript. Needs Deno in `~/.deno/bin` (page **Other versions**) and `node` for the version check.

{Start: Deno | debugger}(Deno)

| # | Do this | Expected |
|---|---|---|
| 1 | Click right of the line numbers on the lines marked `BREAKPOINT 1` and `BREAKPOINT 2` | a red dot on both lines |
| 2 | Press the button above | stops on the first line of code |
| 3 | **Resume** | stops at `BREAKPOINT 1`. Local variables: `items`, `discount` = `3`, `total` = `0`, `item` |
| 4 | **Watches** → **+**, enter `total * 2` | `0` |
| 5 | **Resume** twice | `total` is `5`, then `15`. The watch is `10`, then `30` |
| 6 | **Resume** | stops at `BREAKPOINT 2`, `n` is `1`. Call Stack: `factorial` 4 times |
| 7 | Click the next `factorial` line in Call Stack | `n` is `2` |
| 8 | **Resume** | the program ends. Console: `Ann: total 32, factorial 24` |

**Known problem:** a start can hang at `Initializing` or `Debugger ready` with the buttons disabled. **Stop** the target and start it again.
