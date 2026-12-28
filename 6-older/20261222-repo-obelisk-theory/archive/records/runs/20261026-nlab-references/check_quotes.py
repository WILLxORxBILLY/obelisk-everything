# tracker #35: quote and heading check against nLab Source views, 2026-10-26. Run: python3 -I check_quotes.py <dir with src_<n>.txt from https://ncatlab.org/nlab/source/<page>>
import html, re, sys, json, os
d = sys.argv[1]
H = {86:["In terms of closure operators","Examples"],87:["Definition","Alexandroff topological spaces"],88:["Definition"],
89:["Idea","Definition","Examples"],90:["Definition","Related notions"],91:["Idea","General definition in components"],
92:["Idea","Definition"],93:["Idea","In physics","In geometry and algebra"],94:["Definition","Properties"],95:["Definition","Idea"],
96:["Idea","Definitions"],97:["Idea","Ordered unlabeled points","Unordered labeled points"],98:["Idea","Constructions"],
99:["Idea","Definitions","Operations"],100:["Definition","In set theory","In topology"],101:["Idea","Remark","References"]}
Q = {86:["isotone, extensive, and idempotent","Moore collection","Cl(A \\cup B) = Cl(A) \\cup Cl(B)","binary unions"],
87:["downwards-closed","Every Alexandroff space is obtained by equipping its"],
88:["A [[convex set]] is the same as a set that is a star domain about each of its points","with $y \\in X$"],
89:["X \\star 1 = C X","X \\star 1 = CX","general position"],
90:["The **convex hull** of a subset is the smallest convex subset containing it"],
91:["Johnstone","C2.1.2","separated presheaf"],92:["uniqueness part"],
93:["Lawvere","1986","all of these values are equal","Q_0 = Q_1 + Q_2","[X,R]_{\\mathbf{H}}"],
94:["finitely many","convex spaces","finitely-[[support|supported]] probability measures"],
95:["Unit Property","Action Property","algebra square","usually objects equipped with extra [[structure]], not just [[properties]]"],
96:["forgets only properties","Baez","Bartels","Dolan","Shulman","1998","2006","forgets nothing","forget nothing"],
97:["Fadell","fat diagonal","regards points with vanishing label as absent"],
98:["coincident points merging to a single point","surjective","Lurie","2014"],
99:["multiplicity","f\\colon B \\to U","no analogue for ordinary sets","no analogue for sets"],
100:["is not equal to $0$","Supp(f) = Cl("],
101:["Lesniewski","co-Heyting","Lawvere","Champollion","Krifka","Forrest","Mormann","Noll","Scott","Stell","Worboys","Definition"]}
for n in sorted(H):
    t = open(os.path.join(d,f"src_{n}.txt"),encoding="utf-8",errors="replace").read()
    t = html.unescape(t)
    heads = [h.strip() for h in re.findall(r"^#+\s*(.+?)\s*$", t, re.M)]
    norm = lambda s: re.sub(r"\s+"," ",s)
    tt = norm(t)
    missH = [h for h in H[n] if not any(x.lower().startswith(h.lower()) or h.lower() in x.lower() for x in heads)]
    res = {q: (norm(q) in tt) for q in Q[n]}
    print(n, "missing headings:", missH, "| quotes:", res)
    if missH: print("   headings present:", heads[:40])
