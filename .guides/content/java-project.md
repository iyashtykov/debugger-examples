Several classes in a package, target type **Java**: the target has its own command that compiles and starts the program.

{Start: Java project | debugger}(Java project)

| # | Do this | Expected |
|---|---|---|
| 1 | Set breakpoints on `BREAKPOINT 1` in `Cart.java` and `BREAKPOINT 2` in `App.java` | a red dot on both lines |
| 2 | Press the button above | stops before the first line of `main` |
| 3 | **Resume** | stops in `Cart.java`, `price` is `5`. Call Stack: `add`, `main` |
| 4 | **Watches** → **+**, enter `total` | `0`, a private field of the object |
| 5 | **Step out** | back in `App.java`, `main` |
| 6 | **Resume** three times | `price` is `10`, then `20`, then the program stops at `BREAKPOINT 2` in `App.java` |
| 7 | Open `cart` in Local variables | `owner` is `Ann`, `total` is `35` |
| 8 | **Resume** | the program ends. Console: `Ann: total 32` |

**Known problem:** sometimes the target hangs at `Debugger ready` with all buttons disabled. **Stop** it and start it again.
