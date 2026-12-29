These targets have `{{filepath}}` instead of a file name: they start the file that is open and active. Click a tab first, then choose the target in the **Debug** menu (the bug icon in the top bar).

| Active tab | Target in the Debug menu |
|---|---|
| `main.py` | Current file: Python 3 |
| `Shop.java` | Current file: Java |
| `main.c` | Current file: C |
| `main.cpp` | Current file: C++ |
| `main.js` | Current file: Node.js |

Expected: the debugger stops at the start of the program, **Resume** ends it with `Ann: total 32, factorial 24` in the Console (the programs use the same values when they get no arguments).
