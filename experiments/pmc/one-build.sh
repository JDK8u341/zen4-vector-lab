#!/bin/sh
# Plain Linux perf, requires no privileges where per-user hardware events are available.
set -eu
gcc -O3 -std=gnu11 -Wall -Wextra -c loops.S -o single-loops.o
for n in regular empty primed two ; do
  defs=""
  case "$n" in
    empty) defs=-DEMPTY_CONTROL;;
    primed) defs=-DPRIMED_CONTROL;;
    two) defs=-DTWO_CONTROL;;
  esac
  gcc -std=gnu11 -Wall -Wextra -O3 $defs one.c single-loops.o -o "one-$n"
  objdump -dw -Mintel "one-$n" | grep -B4 -A7 rdpmc > "$n-window.txt"
done
gcc -std=gnu11 -O2 checkread.c single-loops.o -o checkread
./checkread > checkread-final.txt
cat checkread-final.txt
