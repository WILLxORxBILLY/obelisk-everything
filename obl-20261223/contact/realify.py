#!/usr/bin/env python3
"""Agent-written, 2027-01-02. Every signed program in real words, on the shared i-wire (DERIVATION step 39;
contact/SPAREPAIR.md). Own code.

Every signed word of .obl is i^p X^x Z^z, written with the letters I, X, Z, J (= X Z) and Y (= i X Z) and a leading phase.
This maps it to a real word on one more wire: the power of i (the leading phase, plus one for each Y) goes to the spare
wire as J (i -> J, orientation +1) or as -J (i -> -J, orientation -1); Y becomes J. The spare wire's J squares to -1 and
commutes with every word on the other wires, so the map keeps products, inverses and every comparison. For i -> J the sign
bit of i^t goes to the sign bit of its image exactly; for i -> -J the sign bit of odd powers flips, as intended. The image
uses only the phases +1 and -1, and its spare wire only I and J. It covers programs built from products, inverses and signs;
it refuses `dual` and any word form other than one quoted literal. See also the shared-i work (START items 27 to 29).

Run: python3 -I realify.py <program.obl> [1|-1] > <real program>"""
import re, sys

def real_word(lit, orient=1):
    m = re.match(r'^(-i|-|i)?([IXZJY]+)$', lit)
    if not m: raise SystemExit(f'realify: not a word literal: {lit}')
    t = ({'': 0, 'i': 1, '-': 2, '-i': 3}[m.group(1) or ''] + m.group(2).count('Y')) % 4
    if orient < 0 and t % 2: t = (t + 2) % 4
    return ('-' if t >= 2 else '') + m.group(2).replace('Y', 'J') + ('J' if t % 2 else 'I')

def realify(text, orient=1):
    """refuses programs it cannot carry: `dual` (it swaps X and Z on the spare wire too), and any word( form other than one
    quoted literal"""
    if '\\' in text: raise SystemExit('realify: a backslash in the program (an escape could hide dual or a phase)')
    if re.search(r'"\s*dual\s*"', text): raise SystemExit('realify: the program uses dual, which the map does not keep')
    LITERAL = r'\bword\s*\(\s*"((?:-i|-|i)?[IXZJY]+)"\s*\)'
    calls = len(re.findall(r'\bword\s*\(', text))
    if len(re.findall(LITERAL, text)) != calls: raise SystemExit('realify: a word form the map does not rewrite (only word("literal") is carried)')
    out = re.sub(LITERAL, lambda m: f'word("{real_word(m.group(1), orient)}")', text)
    if any('i' in lit or 'Y' in lit for lit in re.findall(r'\bword\("([^"]*)"\)', out)) or len(re.findall(r'\bword\("[IXZJ-]+"\)', out)) != calls:
        raise SystemExit('realify: the output still has a phase i or a Y')
    return out

if __name__ == '__main__':
    sys.stdout.write(realify(open(sys.argv[1]).read(), int(sys.argv[2]) if len(sys.argv) > 2 else 1))
