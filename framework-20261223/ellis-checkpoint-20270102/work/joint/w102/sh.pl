s/(export function partner\(w, rule, dist, groups\) \{ const N = w\.N, i = Math\.floor\(w\.rnd\(\) \* N\);)/$1 if (rule === 'sharers') { const l = []; for (let j = 0; j < N; j++) if (j !== i && groups[j] === groups[i]) l.push(j); if (l.length) return [i, l[Math.floor(w.rnd() * l.length)]]; const j = Math.floor(w.rnd() * (N - 1)); return [i, j >= i ? j + 1 : j] }/ or die 1;
s/let g = rule === 'joined' \? w\.groups\(\) : null;/const look = rule === 'joined' || rule === 'sharers'; let g = look ? w.groups() : null;/ or die 2;
s/if \(rule === 'joined' && t % 4 === 3\)/if (look \&\& t % 4 === 3)/ or die 3;
s/of \['blind', 'net', 'joined'\]/of name === 'ring' ? ['blind', 'sharers', 'net', 'joined'] : ['blind', 'net', 'joined']/ or die 4;
s/(\/\/ r: readings for each)/\/\/ sharers: one that hangs together with others meets one of these, and one that stands alone meets anyone. No net at all.\n$1/ or die 5;
