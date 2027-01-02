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

WS = ' \t\n\r\f'   # the compiler's whitespace (Rust is_ascii_whitespace)

def tokens(text):
    """the program read the way the compiler's lexer reads it: comments (#, // and /* */) and whitespace skipped, strings and
    identifiers as tokens; each token is (kind, start, end)"""
    out, i, n = [], 0, len(text)
    while i < n:
        c = text[i]
        if c in WS: i += 1
        elif c == '#' or text.startswith('//', i):
            k = text.find('\n', i); i = n if k < 0 else k
        elif text.startswith('/*', i):
            k = text.find('*/', i + 2)
            if k < 0: raise SystemExit('realify: a comment that never ends')
            i = k + 2
        elif c == '"':
            k = text.find('"', i + 1)
            if k < 0: raise SystemExit('realify: a string that never ends')
            out.append(('str', i, k + 1)); i = k + 1
        elif c.isalpha() or c == '_':
            k = i
            while k < n and (text[k].isalnum() or text[k] == '_'): k += 1
            out.append(('id', i, k)); i = k
        elif c.isprintable() and c.isascii(): out.append(('sym', i, i + 1)); i += 1
        else: raise SystemExit(f'realify: a character the compiler does not read: {c!r}')
    return out

def realify(text, orient=1):
    """carries every word("literal") call, found by tokens as the compiler finds it; refuses `dual`, backslashes, carriage
    returns, control characters, and any word call that is not exactly word( one literal ) in the forms it models (it also
    refuses some forms the compiler reads, such as word("iX",) or "iiX"); other characters the compiler does not read make
    the compiler refuse the program"""
    if '\\' in text: raise SystemExit('realify: a backslash in the program (an escape could hide dual or a phase)')
    if '\r' in text: raise SystemExit('realify: a carriage return (the compiler reads it as a space, so it does not end a comment)')
    T = tokens(text); val = lambda t: text[t[1]:t[2]]
    if any(t[0] == 'str' and val(t) == '"dual"' for t in T): raise SystemExit('realify: the program uses dual, which the map does not keep')
    edits = []
    for k, t in enumerate(T):
        if t[0] == 'id' and val(t) == 'word' and k + 1 < len(T) and val(T[k + 1]) == '(':
            ok = k + 3 < len(T) and T[k + 2][0] == 'str' and val(T[k + 3]) == ')' and re.fullmatch(r'"(-i|-|i)?[IXZJY]+"', val(T[k + 2]))
            if not ok: raise SystemExit('realify: a word form the map does not rewrite (only word("literal") is carried)')
            edits.append((T[k + 2][1], T[k + 2][2], '"' + real_word(val(T[k + 2])[1:-1], orient) + '"'))
    for a, b, rep in reversed(edits): text = text[:a] + rep + text[b:]
    return text

if __name__ == '__main__':
    sys.stdout.write(realify(open(sys.argv[1], newline='').read(), int(sys.argv[2]) if len(sys.argv) > 2 else 1))
