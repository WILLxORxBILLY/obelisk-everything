# tracker #213, commit B: check that the twelve old-to-new replacements listed in TC-043,
# "Corrections after review (tracker #213)", turn the six old lines of theory/CURRENT-POSITION.md
# (at cc34abe7) into the six corrected lines exactly, and that no other line differs.
# Usage: git show cc34abe7:theory/CURRENT-POSITION.md > OLD; python3 -I old_new_pairs.py OLD theory/CURRENT-POSITION.md
# "lengths" counts the pieces of a split on newlines, one more than the number of lines (325).
import sys
old = open(sys.argv[1], encoding='utf-8').read().split('\n')
new = open(sys.argv[2], encoding='utf-8').read().split('\n')
pairs = [
 (279, '"Hidden information" names one number: the shared information of a pattern\'s unfolding, the part of the link between a place\'s distance from the centre line and its depth below A that a surface adding what arrives by the two arms, at an even split, cannot see (record C-081).',
       '"Hidden information" names one number (record C-081): put half of each place\'s amount where its arm down lands and half where its arm across lands; the number is how much knowing where one half lands tells about where the other half lands, when it is not known which half is which, times the total amount. A surface adding what arrives by the two arms, at an even split, sees only how much lands on each part of it, so it cannot see this number.'),
 (281, 'sharp casting,', "each place's sending landing wholly where its two arms reach,"),
 (281, 'the places that fed each band. The reply', "the places that fed each band (item 3 uses only the bands and the places' weights). The reply"),
 (281, 'no drive;', 'nothing fed in from outside;'),
 (283, "If every place's answer is in the records' class with slope at most one,", "If every place answers by the same rule, one of the records' class that never answers more strongly than it hears,"),
 (285, "(amounts on rings, surface places as half cells; an agent's encoding, not chosen)", "(amounts on rings, places on the surface counted as half places; an agent's encoding, not chosen)"),
 (285, "the medium rests at the count of places of items 1 and 2, and that resting pattern carries hidden information", "the count of places of items 1 and 2 is a resting pattern of the medium, and it carries hidden information"),
 (285, "So item 6 does not hold round the axis.", "So the conclusion of item 6 does not carry over round the axis: once the rings are counted, this medium's rates down and across differ, so it does not meet item 6's condition."),
 (285, "checked in floats only.", "checked by computer arithmetic, not proved."),
 (290, "(W-091), and it gives the pairing no meaning.", "(W-091); no meaning is given here to the pairing."),
 (290, "With surface places as half cells, the unfolded motion at the folded product of every positive profile is tangent to products exactly when the two kinds of link carry the same rates link by link.", "With places on the surface counted as half places, a spreading started at any pattern with no hidden information and something at every place heads, at first, only along such patterns, exactly when its rates down and across are the same, link by link."),
 (291, "With surface places as half cells and one profile of non-negative rates on both kinds of link,", "With places on the surface counted as half places and the same non-negative spreading rates down as across, link by link,"),
]
ok = True
lines = {}
for ln, o, n in pairs:
    a = old[ln-1]; b = new[ln-1]
    good = (o in a) and (n in b) and (o not in b)
    print(ln, 'OK' if good else 'FAIL', a.count(o), b.count(n))
    ok &= good
    lines.setdefault(ln, (a, b))
# apply all replacements to old lines; compare to new lines
for ln, (a, b) in lines.items():
    x = a
    for l2, o, n in pairs:
        if l2 == ln: x = x.replace(o, n)
    print(ln, 'reconstructs' if x == b else 'MISMATCH')
    ok &= (x == b)
same = [i+1 for i in range(len(old)) if old[i] != new[i]]
print('changed lines', same, 'lengths', len(old), len(new))
print('ALL OK' if ok else 'NOT OK')
