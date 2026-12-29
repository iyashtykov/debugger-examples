# Debugger examples

A Codio assignment to check quickly that the Codio debugger works: every type of debugger target, on different versions of Ubuntu,
Python, Java and Node.js. All languages run the same small program, so the numbers are the same everywhere: **total 32, factorial 24**.

| Debug menu | Target type | Needs |
|---|---|---|
| Python 3 / Python 2 | Python 3 / Python | `python3` / `python` |
| Java | Single Java File | JDK 8 or newer |
| Java project | Java, several classes in a package | JDK 8 or newer |
| C / C++ | Single C File / Single C++ File | `gdb`, `gcc`, `g++`, `make` |
| C++ project | C/C++ with a `Makefile` | `gdb`, `g++`, `make` |
| Node.js | Node.js | `node` |
| Deno | Deno, TypeScript | Deno in `~/.deno/bin` and `node` |
| Input: ... | the program reads an answer from the Console | as C++ / Node.js |
| Current file: ... | `{{filepath}}`: starts the file that is open | as the language |
| Error: ... | exception, segmentation fault, compiler error, missing file | as the language |

## Setup

1. Course → **Edit Assignments → Add Assignment → Import**.
2. **Stack**: the Ubuntu, Python or Java version you want to check.
3. **Source**: Git, **Url**: this repository. Enter a name and press **Create**.
4. Open the assignment. The first page of the guide shows which targets can start on this box.
5. If a tool is missing, install it: `bash setup/install.sh gdb`. The page **Other versions** has all commands.

To check one more version, run `bash setup/install.sh java 17` (or `python 3.12`, `node 22`) and start the target again.
`bash setup/install.sh reset` goes back to the versions of the stack.

## Quick check

Open a page of the guide, press **Start** and follow the table: breakpoints, local variables, watches, call stack, output.
One language takes about two minutes. Breakpoints are kept in the project, not in the repository: set them in every new copy.

## Checked versions

2026-12-29: breakpoints, watches, call stack, stepping and output.

| Ubuntu | Python | Java | Node.js | Deno | C, C++ |
|---|---|---|---|---|---|
| 18.04 (Super Stack) | 3.6, 2.7 | 8 | 10 | - | gdb 8.1 |
| 22.04 (Python 3.11 stack) | 3.11, 3.12 \*, 2.7 | 17 | - | - | gdb 12.1 |
| 22.04 (Java 21 stack) | 3.10, 3.12 \* | 21, 11 | 22 | - | gdb 12.1 |
| 26.04 | 3.14 \* | 25 | 24, 20 | 2.9 | gdb 17.1 |

\* works without Local variables, see below. The table shows what was checked: some versions were installed with
`setup/install.sh`, a stack may have another one (Super Stack has Java 11).

Checked without breakpoints: Python 3.12 and 2.7 on 22.04, Java 11, Node.js 20.

## Known problems

- **Python 3.12 and newer:** Local variables show `ModuleNotFoundError: No module named 'codio_debug'`. Stepping and output work.
- **Java and Deno:** a target sometimes hangs at the start with all buttons disabled. **Stop** it and start it again.
- **Super Stack:** the Console shows `libtinfo.so.5: no version information available`. It does not affect the debugger.
- **Python and Java** programs do not get input in the debugger.

## Files

- `.codio`: the debugger targets, the same as in **Debug → Configure**.
- `python/`, `java/`, `java-project/`, `c/`, `cpp/`, `cpp-project/`, `node/`, `deno/`, `input/`, `errors/`: the programs.
- `setup/`: `versions.sh` shows what the box has, `install.sh` installs other versions.
