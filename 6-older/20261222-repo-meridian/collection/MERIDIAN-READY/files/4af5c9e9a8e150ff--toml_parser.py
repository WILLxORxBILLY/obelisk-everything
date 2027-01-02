#!/usr/bin/env python3
"""Standalone TOML 1.0 to tagged JSON; Python 3.11 standard library only."""
import sys, json, re, datetime

class Error(ValueError): pass
class Table(dict):
    def __init__(self, state='implicit'):
        super().__init__()
        self.state = state
class AOT(list): pass

def tag(t, v): return {'type': t, 'value': v}

class Parser:
    def __init__(self, s):
        self.s, self.i = s, 0
        self.root = self.cur = Table('explicit')
        if re.search(r'\r(?!\n)', s): self.bad('bare CR')
        if any(0xd800 <= ord(c) <= 0xdfff for c in s): self.bad('surrogate')
    def bad(self, why): raise Error('%s at %d' % (why, self.i))
    def at(self, s): return self.s.startswith(s, self.i)
    def ws(self):
        while self.i < len(self.s) and self.s[self.i] in ' \t': self.i += 1
    def nl(self):
        for s in ('\r\n', '\n'):
            if self.at(s):
                self.i += len(s)
                return True
        return False
    def comment(self):
        if self.at('#'):
            while self.i < len(self.s) and self.s[self.i] not in '\r\n':
                n = ord(self.s[self.i])
                if n < 32 and n != 9 or n == 127: self.bad('control in comment')
                self.i += 1
    def aws(self):
        while True:
            self.ws(); self.comment()
            if not self.nl(): break
    def string(self, key=False):
        q = self.s[self.i]
        multi = self.at(q*3)
        if key and multi: self.bad('multiline key')
        self.i += 3 if multi else 1
        if multi: self.nl()
        out = []
        esc = {'b':'\b','t':'\t','n':'\n','f':'\f','r':'\r','"':'"',chr(92):chr(92)}
        while self.i < len(self.s):
            c = self.s[self.i]
            if c == q:
                if not multi:
                    self.i += 1
                    return ''.join(out)
                j = self.i
                while j < len(self.s) and self.s[j] == q: j += 1
                n = j-self.i
                if n >= 3:
                    if n > 5: self.bad('excess closing quotes')
                    out.append(q*(n-3)); self.i = j
                    return ''.join(out)
                out.append(q*n); self.i = j
                continue
            if c == chr(92) and q == '"':
                self.i += 1
                if multi:
                    start = self.i
                    self.ws()
                    if self.nl():
                        while True:
                            self.ws()
                            if not self.nl(): break
                        continue
                    self.i = start
                if self.i == len(self.s): self.bad('unfinished escape')
                e = self.s[self.i]; self.i += 1
                if e in esc: out.append(esc[e])
                elif e in 'uU':
                    n = 4 if e == 'u' else 8
                    h = self.s[self.i:self.i+n]
                    if len(h) != n or not re.fullmatch('[a-fA-F0-9]+', h): self.bad('Unicode escape')
                    v = int(h,16)
                    if v > 0x10ffff or 0xd800 <= v <= 0xdfff: self.bad('Unicode scalar')
                    out.append(chr(v)); self.i += n
                else: self.bad('escape')
                continue
            if c in '\r\n':
                if not multi: self.bad('newline in string')
                self.nl(); out.append('\n'); continue
            if ord(c) < 32 and c != '\t' or ord(c) == 127: self.bad('control in string')
            out.append(c); self.i += 1
        self.bad('unclosed string')
    def key(self):
        parts = []
        while True:
            self.ws()
            if self.i < len(self.s) and self.s[self.i] in ('"', "'"):
                parts.append(self.string(True))
            else:
                m = re.match('[A-Za-z0-9_-]+', self.s[self.i:])
                if not m: self.bad('key')
                parts.append(m[0]); self.i += len(m[0])
            self.ws()
            if not self.at('.'): return parts
            self.i += 1
    def assign(self, t, path, v):
        for p in path[:-1]:
            if p not in t: t[p] = Table('dotted')
            t = t[p]
            # A dotted key defines its parent namespaces; header-defined or
            # inline namespaces cannot be defined again this way.
            if not isinstance(t, Table) or t.state in ('sealed', 'explicit'):
                self.bad('dotted key conflict')
            if t.state == 'implicit': t.state = 'dotted'
        if path[-1] in t: self.bad('duplicate key')
        t[path[-1]] = v
    def header(self):
        array = self.at('[[')
        self.i += 2 if array else 1
        path = self.key()
        end = ']]' if array else ']'
        if not self.at(end): self.bad('table close')
        self.i += len(end)
        t = self.root
        for p in path[:-1]:
            if p not in t: t[p] = Table()
            t = t[p]
            if isinstance(t, AOT): t = t[-1]
            if not isinstance(t, Table) or t.state == 'sealed': self.bad('table conflict')
        p = path[-1]
        if array:
            if p not in t: t[p] = AOT()
            if not isinstance(t[p], AOT): self.bad('array table conflict')
            child = Table('explicit'); t[p].append(child)
        else:
            if p not in t: t[p] = Table()
            child = t[p]
            if not isinstance(child, Table) or child.state != 'implicit': self.bad('table redefinition')
            child.state = 'explicit'
        self.cur = child
    def seal(self, t):
        t.state = 'sealed'
        for v in t.values():
            if isinstance(v, Table): self.seal(v)
    def value(self):
        if self.i == len(self.s): self.bad('missing value')
        c = self.s[self.i]
        if c in ('"', "'"): return tag('string', self.string())
        if c == '[':
            self.i += 1; a = []; self.aws()
            while not self.at(']'):
                a.append(self.value()); self.aws()
                if self.at(']'): break
                if not self.at(','): self.bad('array comma')
                self.i += 1; self.aws()
            self.i += 1
            return a
        if c == '{':
            self.i += 1; t = Table('inline'); self.ws()
            if not self.at('}'):
                while True:
                    p = self.key()
                    if not self.at('='): self.bad('equals')
                    self.i += 1; self.ws()
                    self.assign(t, p, self.value()); self.ws()
                    if not self.at(','): break
                    self.i += 1; self.ws()
            if not self.at('}'): self.bad('inline close')
            self.i += 1; self.seal(t)
            return t
        return self.atom()
    def date(self, s):
        try: datetime.date.fromisoformat(s)
        except ValueError: self.bad('date')
    def time(self, s):
        h,m,sec = map(int,s.split(':'))
        if h>23 or m>59 or sec>59: self.bad('time')
    def atom(self):
        start = self.i
        while self.i < len(self.s) and self.s[self.i] not in ' \t\r\n,#]}': self.i += 1
        s = self.s[start:self.i]
        if re.fullmatch(r'[0-9]{4}-[0-9]{2}-[0-9]{2}',s) and self.at(' '):
            m = re.match(r' [0-9]{2}:[0-9]{2}:[0-9]{2}[^ \t\r\n,\]#}]*',self.s[self.i:])
            if m: s += m[0]; self.i += len(m[0])
        if s in ('true','false'): return tag('bool',s)
        d = r'([0-9]{4}-[0-9]{2}-[0-9]{2})'
        t = r'([0-9]{2}:[0-9]{2}:[0-9]{2})(\.[0-9]+)?'
        m = re.fullmatch(d+r'[Tt ]'+t+r'([Zz]|[+-][0-9]{2}:[0-9]{2})?',s)
        if m:
            day, time, frac, zone = m.groups()
            self.date(day); self.time(time)
            if zone and zone not in ('z','Z') and (int(zone[1:3])>23 or int(zone[4:6])>59): self.bad('offset')
            return tag('datetime' if zone else 'datetime-local',day+'T'+time+(frac or '')+('Z' if zone in ('z','Z') else zone or ''))
        if re.fullmatch(d,s):
            self.date(s); return tag('date-local',s)
        m = re.fullmatch(t,s)
        if m:
            self.time(m[1]); return tag('time-local',s)
        dec = r'(?:0|[1-9](?:_?[0-9])*)'
        if re.fullmatch('[+-]?'+dec,s): return tag('integer',str(int(s.replace('_',''))))
        for prefix, digits, base in [('0x','[0-9a-fA-F]',16),('0o','[0-7]',8),('0b','[01]',2)]:
            if re.fullmatch(prefix+digits+'(?:_?'+digits+')*',s): return tag('integer',str(int(s.replace('_',''),base)))
        frac = r'\.[0-9](?:_?[0-9])*'
        exp = r'[eE][+-]?[0-9](?:_?[0-9])*'
        if re.fullmatch('[+-]?(?:'+dec+'(?:'+frac+'(?:'+exp+')?|'+exp+')|inf|nan)',s):
            return tag('float',str(float(s.replace('_',''))))
        self.bad('value')
    def parse(self):
        while True:
            self.ws(); self.comment()
            if self.nl(): continue
            if self.i == len(self.s): return self.root
            if self.at('['): self.header()
            else:
                p = self.key()
                if not self.at('='): self.bad('equals')
                self.i += 1; self.ws()
                self.assign(self.cur,p,self.value())
            self.ws(); self.comment()
            if self.i == len(self.s): return self.root
            if not self.nl(): self.bad('end of line')

def loads(s): return Parser(s).parse()
def main():
    try:
        result = loads(sys.stdin.buffer.read().decode('utf-8'))
        out = json.dumps(result,ensure_ascii=True,separators=(',',':'))
    except (ValueError, OverflowError, RecursionError) as e:
        print('Invalid TOML: '+str(e),file=sys.stderr)
        return 1
    print(out)
    return 0
if __name__ == '__main__': sys.exit(main())
