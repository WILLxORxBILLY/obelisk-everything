undef $/; $_ = <STDIN>;
s/thirty-second to eighty-fifth runs/thirty-second to eighty-sixth runs/ or die 1;
s/\*\*The question to force now is: how finely can a bend have a place\?\*\* The lowest layers hold both twins and have no bend, and the things above them are longer\./A bend can have a place as fine as one link (86, `closure\/grain\/README.md`). The lowest layers of a deep past hold both twins and have no bend, and the things above them are long as a rule. But a thing means its two ends, and long ways with near ends are not rare. So there is no grain, and my lead was wrong. **The question to force now is: at even places, why do the counts come from lengths?**/ or die 2;
s/(\| \| \| 85 \| `closure\/place\/README\.md` \|\n)/$1| | | 86 | `closure\/grain\/README.md` |\n/ or die 3;
print;
