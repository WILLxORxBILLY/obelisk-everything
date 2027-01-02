#!/bin/bash
# one sentence corrected in the report of run 88; only the report and its sums change
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/time" || exit 1
perl -0pi -e 's/By run 85 a large start fills after about as many rounds as its size has binary digits, and a few more\./In the rows counted above it is full after about as many layers as the number of starts has binary digits. For other starts I have not counted it./ or die 1' README.md || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w88/sums_time; cp ../w88/sums_time SHA256SUMS
cp README.md SHA256SUMS "$W/closure/time/"
(cd "$W/closure/time" && sha256sum -c SHA256SUMS --quiet && echo "sums ok")
printf '%s\n' "[skip ci] Run 88: one sentence on when the register is full now says only what was counted (Ellis session)" "" "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>" "Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU" > ../w88/msg3.txt
sed 's#-F ../w88/msg.txt#-F ../w88/msg3.txt#' ../w88/push.sh > ../w88/push3.sh
bash ../w88/push3.sh
