if ($ARGV =~ /atlas/) {
  s/<p class="verdict" id="say2"><\/p><figure id="c"><\/figure>/<p class="verdict" id="say2"><\/p><div class="legend"><span><i style="background:var(--mute)"><\/i>links only<\/span><span><i style="background:var(--s1)"><\/i>1 start thing in 1,000 is a branch<\/span><span><i style="background:var(--s2)"><\/i>1 in 100<\/span><\/div><figure id="c"><\/figure>/ or die 1;
  s/\nfigure\{margin:0\}|(\.verdict\{[^}]*\})/$1\n.legend{display:flex;flex-wrap:wrap;gap:6px 18px;font-size:14px;margin:6px 0}.legend i{display:inline-block;width:14px;height:3px;margin-right:6px;vertical-align:4px}/ or die 2;
  s/Rr=w<500\?96:190/Rr=16/ or die 3;
  s/ends\.push\(\[w<500.*?\]\)\}\n ends\.sort.*?\n f\.innerHTML/}\n f.innerHTML/s or die 4;
  s/const ends=\[\];for\(const\[o,c,t\]of G\)/for(const[o,c,t]of G)/ or die 5;
} else {
  s/\[\[0, '#b4b4b4', 'links only', 4\], \[1000, B, '1 in 1,000 a branch', 16\], \[100, O, '1 in 100 a branch', -4\]\]/[[0, '#b4b4b4', 'links only', 0], [1000, B, '1 in 1,000 a branch', 82], [100, O, '1 in 100 a branch', 230]]/ or die 6;
  s/for \(const \[o, c, t, dy\] of/for (const [o, c, t, dx] of/ or die 7;
  s/ \+ T\(\(X\(r\.at\(-1\)\.L\) \+ 9\)\.toFixed\(1\), \(Y\(r\.at\(-1\)\.p\) \+ dy\)\.toFixed\(1\), t\) \}/ + line(340 + dx, 108, 354 + dx, 108, c, 3) + T(360 + dx, 112, t, { size: 12 }) }/ or die 8;
}
