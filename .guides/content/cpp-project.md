Several files and a `Makefile`, target type **C/C++**: "Before launch" runs `make`, "Launch" is the compiled program. The same type works for any language that compiles to a native program with debug information.

{Start: C++ project | debugger}(C++ project)

| # | Do this | Expected |
|---|---|---|
| 1 | Set breakpoints on `BREAKPOINT 1` in `cart.cpp` and `BREAKPOINT 2` in `main.cpp` | a red dot on both lines |
| 2 | Press the button above | stops at the start of `main` |
| 3 | **Resume** | stops in `cart.cpp`, `price` is `5`. Call Stack: `Cart::add`, `main` |
| 4 | **Watches** → **+**, enter `total_` | `0`, a private field of the object |
| 5 | **Step out** | back in `main.cpp` |
| 6 | **Resume** three times | `price` is `10`, then `20`, then the program stops at `BREAKPOINT 2` in `main.cpp`, `total` is `32` |
| 7 | **Resume** | the program ends. Console: `Ann: total 32` |
