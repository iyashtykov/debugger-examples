Every page starts one debugger target from the **Debug** menu (the bug icon in the top bar) and lists what you should see. All languages run the same small program, so the numbers are the same everywhere: **total 32, factorial 24**.

The table in the terminal shows which targets can start on this box. `-` means that the tool is not installed, see the page **Other versions**.

{Show installed versions | terminal}(bash setup/versions.sh)

## The debugger panel

| Button | What it does |
|---|---|
| **Resume** | runs to the next breakpoint or to the end |
| **Step over** | runs the current line |
| **Step into** | goes into the function on the current line |
| **Step out** | leaves the current function |
| **Stop debugging** (red ×) | ends the program and closes the tab |

To add or remove a breakpoint, click right of the line number. Breakpoints are kept in the project, not in the repository, so a new copy has none.

**Stop** one target before you start the next one. Two Java targets cannot run together: both use port 5105.
