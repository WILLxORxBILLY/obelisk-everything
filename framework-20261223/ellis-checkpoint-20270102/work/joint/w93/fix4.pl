# what a round must be stands in the middle of its line
if ($ARGV =~ /atlas/) {
  s/s\+=`<text class="w" x="\$\{x\}" y="\$\{y\}" text-anchor="middle">must be \$\{need\[i\]\?'−':'\+'\}<\/text>`/s+=`<rect x="\${x-15}" y="\${y-11}" width="30" height="22" rx="4" fill="\${css('--bg')}"\/><text class="w" x="\${x}" y="\${y+5}" text-anchor="middle" style="font-weight:600">= \${need[i]?'−':'+'}<\/text>`/ or die 1;
  s/Click a thing\. A full line/Click a thing. On each line stands what its four answers must multiply to. A full line/ or die 2;
} else {
  s/\/\/ what a round must be: written beyond.*?\nconst LABEL = .*?\n/\/\/ what a round must be stands in the middle of its chord\nconst LABEL = LINES.map(([a, b]) => round([(a[0] + b[0]) \/ 2, (a[1] + b[1]) \/ 2]));\n/s or die 3;
  s/If y x is minus x y, four rounds say plus and the broken one says minus\./If y x is minus x y, the broken round says minus./ or die 4;
}
