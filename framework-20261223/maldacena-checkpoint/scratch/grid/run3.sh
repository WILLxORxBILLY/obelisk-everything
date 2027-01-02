#!/bin/bash
cd <scratch>/grid
timeout 1800 xargs -P 4 -I{} sh -c 'python3 cut.py c3_{}.json 100000 30 {} > c3_{}.log 2>&1' < q3.txt
echo done $(date -u +%H:%M)
