if ($ARGV =~ /atlas/) {
  s/bar=\(v,c,u\)=>v>0\?`<path/bar=(v,c,u)=>v>0\&\&y(0)-y(v)<3?`<rect x="\${u.toFixed(1)}" y="\${y(v).toFixed(2)}" width="\${b.toFixed(1)}" height="\${(y(0)-y(v)).toFixed(2)}" fill="\${css(c)}"\/>`:v>0?`<path/ or die 1;
  s/Whoever has all of them in the past can read its sign\./Whoever has all of them in the past can tell its sign: that is a reader./ or die 2;
} else {
  s/bar = \(u, c, at\) => u > 0 \? `<path/bar = (u, c, at) => u > 0 \&\& y(0) - y(u) < 3 ? `<rect x="\${at}" y="\${y(u).toFixed(2)}" width="20" height="\${(y(0) - y(u)).toFixed(2)}" fill="\${c}"\/>` : u > 0 ? `<path/ or die 3;
}
