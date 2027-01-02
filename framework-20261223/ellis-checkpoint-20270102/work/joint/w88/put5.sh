#!/bin/bash
# states the weakest point that is left in the report of run 88; only the report and its sums change
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/time" || exit 1
grep -q "weakest point that is left" README.md || perl -0pi -e 's/(\*\*What is put in:\*\* a finite start, and that the number on a link is a reading of what its ends mean\.)/$1 **This second one is the weakest point that is left.** The number on a link is a count of readers, and there are more readers at each depth. So it must be taken as a share: of all readers of one depth, how many tell the two ends apart? That this share settles as the depth grows is not proved here./ or die 1' README.md || exit 1
find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > ../w88/sums_time; cp ../w88/sums_time SHA256SUMS
cp README.md SHA256SUMS "$W/closure/time/"
(cd "$W/closure/time" && sha256sum -c SHA256SUMS --quiet && echo "sums ok")
printf '%s\n' "[skip ci] Run 88: the weakest point that is left, stated in the report (Ellis session)" "" "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>" "Claude-Session: https://claude.ai/code/session_01K7geJhodMWuim35A1YUhaU" > ../w88/msg5.txt
sed 's#-F ../w88/msg.txt#-F ../w88/msg5.txt#' ../w88/push.sh > ../w88/push5.sh
bash ../w88/push5.sh
