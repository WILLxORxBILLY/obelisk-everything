#!/bin/bash
cd <scratch>/grid
timeout 6600 xargs -P 4 -I{} sh -c 'python3 half2.py <repo>/framework-20261223/checks/BothPayCircuits.json u4_{}.json 6000000 {} unc > u4_{}.log 2>&1' < q4.txt
echo done $(date -u +%H:%M)
