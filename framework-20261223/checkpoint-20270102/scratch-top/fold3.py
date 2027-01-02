import re
p='FRAMEWORK.md'; s=open(p).read()
A='3-studies/otherness/axiom-return-1220/Result.md'
add={
2: f"""**The sign from two replies** (`{A}`, Dec 20 by folder). From one two-answer question, with swap S, comparison D and reversal N: "SD = NDS                 SDSD = N". "**The second operation in the signed product is D.**" On net counts this gives "X² = Z² = I,   XZ = −ZX,   (XZ)² = −I." "No extra sign register is needed." Plain words: the anticommuting pair is built from reply-swapping and reply-comparing; it is not assumed.

""",
8: f"""**The cone from pooled replies** (`{A}` §3 on). Pool pair counts $A=\\sum a_i^2$, $B=\\sum a_ib_i$, $D=\\sum b_i^2$. Then "t=A+D,   x=2B,   z=A−D" and "t²−x²−z²=4(AD−B²)." "A zero record is the apex." "Real closure gives exactly t≥√(x²+z²). The real completion is extra." The same algebra gives back the three regions: "A nonzero boundary form gives a square-zero action. Strict interior gives negative square and exterior positive square." Plain words: the cone is the shape of pooled comparison counts; it is not postulated. Limit: "The derivation does not make every operational permission a consequence of existence."

""",
11: """**The quarter turn appears as a reply cycle** (`3-studies/memory-and-records/context-1220/Cycle.md`, Dec 19 to 20). On three sites with the existing crossing, consecutive agreement replies obey "(a,b) ↦ (b,¬a)", giving "(0,0) → (0,1) → (1,1) → (1,0) → (0,0)." This is the quarter turn of dimension 9, found before the overnight work. Limit: "We recovered the action of a composite. We did not recover permission to execute its factors separately." And: "knowing every future answer to one question can still leave an agent unable to act."

**A copy forces wiring** (`3-studies/otherness/wiring-01a290db/Report.md`). "Formation alone allows every connected graph on three named sites. Recurrent use with two copies continuously present forces two specific contacts." The proof is a counting rule: "A deterministic map is injective on its periodic states."

""",
}
for n,txt in add.items():
    m=re.search(r'^## %d\. '%n, s, re.M); i=m.end()
    j=s.find('**6. Open.**', i); s=s[:j]+txt+s[j:]
open(p,'w').write(s)
