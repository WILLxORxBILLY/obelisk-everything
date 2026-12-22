import sys, json, re
p = sys.argv[1]
s = open(p, encoding='utf-8', errors='replace').read()
print("len", len(s))
lines = s.split("\n")
print("nlines", len(lines))
for i, l in enumerate(lines):
    print(i, len(l), repr(l[:300]))
