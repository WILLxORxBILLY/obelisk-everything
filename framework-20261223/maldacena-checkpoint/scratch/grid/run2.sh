#!/bin/bash
cd <scratch>/grid
timeout 3300 xargs -P 4 -I{} sh -c 'python3 half.py <repo>/framework-20261223/checks/BothPayCircuits.json h2_{}.json 6000000 {} > h2_{}.log 2>&1' < q2.txt
echo done $(date -u +%H:%M)
