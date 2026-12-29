Run a command in the terminal, wait for the table of versions, then repeat the page of the language. A running debugger keeps the old version: stop it first.

| Command | Installs |
|---|---|
| `bash setup/install.sh gdb` | gdb, gcc, g++, make |
| `bash setup/install.sh java` | the default JDK of this Ubuntu |
| `bash setup/install.sh java 21` | another JDK: 8, 11, 17, 21, 25 |
| `bash setup/install.sh python 3.12` | another Python 3 |
| `bash setup/install.sh python2` | Python 2.7 |
| `bash setup/install.sh node 22` | another Node.js |
| `bash setup/install.sh deno` | Deno |
| `bash setup/install.sh reset` | back to the versions of the stack |

Not every version exists for every Ubuntu, the README has a table of what was checked.
