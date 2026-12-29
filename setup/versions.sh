#!/bin/bash
# Shows what this box has and which debugger targets can start on it.
. /etc/os-release
echo "$PRETTY_NAME"
echo

row() { printf '%-14s %-34s %s\n' "$1" "$2" "$3"; }
have() { command -v "$1" >/dev/null 2>&1; }
first() { "$@" 2>&1 | head -n 1 | cut -c 1-33; }

row "NEEDS" "FOUND" "TARGETS"
if have python3; then v=$(first python3 --version); else v="-"; fi
row "python3" "$v" "Python 3"
if have python; then v=$(first python --version); else v="-"; fi
row "python" "$v" "Python 2"
if have javac && have jdb; then v=$(first javac -version); else v="-"; fi
row "javac, jdb" "$v" "Java, Java project"
if have gdb; then v=$(first gdb --version); else v="-"; fi
row "gdb" "$v" "C, C++, C++ project"
if have g++ && have make; then v=$(first g++ --version); else v="-"; fi
row "gcc, g++, make" "$v" "C, C++, C++ project"
if have node; then v=$(first node --version); else v="-"; fi
row "node" "$v" "Node.js, Deno"
if [ -x ~/.deno/bin/deno ]; then v=$(first ~/.deno/bin/deno --version); else v="-"; fi
row "deno" "$v" "Deno"

echo
echo "'-' = not installed: bash setup/install.sh"
