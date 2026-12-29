The program asks a question, you answer in the Console of the debugger panel. It works for C, C++, Node.js and Deno. Python and Java programs do not get input in the debugger.

{Start: Input: C++ | debugger}(Input: C++)
{Start: Input: Node.js | debugger}(Input: Node.js)

| # | Do this | Expected |
|---|---|---|
| 1 | Set a breakpoint on `BREAKPOINT 1` in the file you check | a red dot |
| 2 | Start the target, then **Resume** | Console: `Name and age:` |
| 3 | Click in the Console, type `Ann 20`, press Enter | stops at `BREAKPOINT 1`, `next` is `21` |
| 4 | **Resume** | Console: `Ann will be 21` |
