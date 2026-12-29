#!/bin/bash
# Installs what the debugger targets need. Other versions of Java, Python and Node.js
# are linked in /usr/local/bin, the system ones stay in place ("reset" removes the links).
set -euo pipefail

usage() {
  cat <<'TXT'
bash setup/install.sh gdb             gdb, gcc, g++, make
bash setup/install.sh java [VERSION]  default JDK of this Ubuntu, or 8, 11, 17, 21, 25...
bash setup/install.sh python VERSION  Python 3 from pyenv or the deadsnakes PPA: 3.11, 3.12...
bash setup/install.sh python2         Python 2.7 (Ubuntu 18.04-24.04)
bash setup/install.sh node VERSION    Node.js from nodejs.org: 16, 20, 22, 24...
bash setup/install.sh deno            Deno
bash setup/install.sh reset           back to the versions of the stack
TXT
}

LINKS=/usr/local/bin
NODE_DIR=/opt/debugger-examples/node
SAVED=/opt/debugger-examples/stack # files of the stack that a link has replaced
export DEBIAN_FRONTEND=noninteractive

apt_install() {
  sudo apt-get update -qq || true
  sudo -E apt-get install -y -qq "$@" >/dev/null
}

unlink_tool() {
  if [ -e "$SAVED/$1.linked" ]; then
    sudo rm -f "$LINKS/$1" "$SAVED/$1.linked"
    if [ -e "$SAVED/$1" ] || [ -L "$SAVED/$1" ]; then sudo mv "$SAVED/$1" "$LINKS/$1"; fi
  fi
}

link() { # target, tool name
  unlink_tool "$2"
  sudo mkdir -p "$SAVED"
  if [ -e "$LINKS/$2" ] || [ -L "$LINKS/$2" ]; then sudo mv "$LINKS/$2" "$SAVED/$2"; fi
  sudo ln -s "$1" "$LINKS/$2"
  sudo touch "$SAVED/$2.linked"
}

# pyenv comes before /usr/local/bin in PATH: switch it to "system", keep its versions as links
PYENV_VERSION_FILE=$HOME/.pyenv/version
leave_pyenv() {
  if [ -f "$PYENV_VERSION_FILE" ] && [ ! -f "$PYENV_VERSION_FILE.stack" ]; then
    bin=$(pyenv prefix | cut -d : -f 1)/bin
    for tool in python python3; do
      if [ -x "$bin/$tool" ]; then link "$bin/$tool" "$tool"; fi
    done
    cp "$PYENV_VERSION_FILE" "$PYENV_VERSION_FILE.stack"
    echo system > "$PYENV_VERSION_FILE"
  fi
}

case "${1:-}" in
  gdb)
    apt_install gdb gcc g++ make
    ;;
  java)
    if [ -z "${2:-}" ]; then
      apt_install default-jdk-headless
    else
      apt_install "openjdk-$2-jdk-headless"
      home=$(ls -d /usr/lib/jvm/java-"$2"-openjdk-* | head -n 1)
      for tool in java javac jdb; do link "$home/bin/$tool" "$tool"; done
    fi
    ;;
  python)
    [ -n "${2:-}" ] || { usage; exit 1; }
    target=/usr/bin/python$2
    if prefix=$(PYENV_VERSION=$2 pyenv prefix 2>/dev/null); then
      target=$prefix/bin/python3
    elif [ ! -x "$target" ]; then
      apt_install software-properties-common
      sudo add-apt-repository -y ppa:deadsnakes/ppa >/dev/null
      apt_install "python$2"
    fi
    leave_pyenv
    link "$target" python3
    ;;
  python2)
    apt_install python2 || apt_install python
    leave_pyenv
    link /usr/bin/python2 python
    ;;
  node)
    [ -n "${2:-}" ] || { usage; exit 1; }
    base="https://nodejs.org/dist/latest-v$2.x"
    arch=$(dpkg --print-architecture | sed 's/amd64/x64/')
    file=$(curl -fsSL "$base/SHASUMS256.txt" | grep -o "node-v[0-9.]*-linux-$arch.tar.gz" | head -n 1)
    sudo mkdir -p "$NODE_DIR"
    curl -fsSL "$base/$file" | sudo tar -xz -C "$NODE_DIR"
    link "$NODE_DIR/${file%.tar.gz}/bin/node" node
    ;;
  deno)
    command -v unzip >/dev/null || apt_install unzip
    curl -fsSL https://deno.land/install.sh | sh -s -- -y >/dev/null
    ;;
  reset)
    for tool in java javac jdb python python3 node; do
      unlink_tool "$tool"
    done
    if [ -f "$PYENV_VERSION_FILE.stack" ]; then mv "$PYENV_VERSION_FILE.stack" "$PYENV_VERSION_FILE"; fi
    ;;
  *)
    usage
    exit 1
    ;;
esac

hash -r
echo
bash "$(dirname "$0")/versions.sh"
