#!/bin/bash
# do two pasts meet, in 1 to 6 directions, both kinds of start; four at a time
cd /tmp/claude-0/s/918595366302/scratchpad/joint/w89 || exit 1
run() { timeout 100 node meet.mjs "$1" "$2" "$3" > "m_$1_$2.log" 2>&1; }
(run ways 1 8; run ways 2 10; run sets 2 7) &
(run ways 3 12; run sets 3 7) &
(run ways 4 12; run sets 4 7) &
(run ways 5 12; run ways 6 10; run sets 5 6) &
wait
cat m_ways_*.log m_sets_*.log
