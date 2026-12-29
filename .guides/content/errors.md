Programs that fail on purpose. No breakpoints are needed: start a target and press **Resume**.

{Python exception | debugger}(Error: Python exception)
{Java exception | debugger}(Error: Java exception)
{C segmentation fault | debugger}(Error: C segmentation fault)

| Target | Expected after **Resume** |
|---|---|
| Python exception | `ZeroDivisionError: division by zero` in the Console, the program is paused in `average`, `count` is `0`. Call Stack: `average`, `<module>` |
| Java exception | `Program raised an unhandled exception.`, paused in `average`, `count` is `0`. Call Stack: `average`, `main` |
| C segmentation fault | `Program received signal SIGSEGV. Segmentation fault`, paused in `length`, `text` is `0x0`. Call Stack: `length`, `main` |

These two do not start at all:

{Does not compile | debugger}(Error: does not compile)
{No such file | debugger}(Error: no such file)

| Target | Expected |
|---|---|
| Does not compile | `Got an error before initializing the debugger.` and the compiler message in the Console |
| No such file | `Could not find the executable to debug.` |
