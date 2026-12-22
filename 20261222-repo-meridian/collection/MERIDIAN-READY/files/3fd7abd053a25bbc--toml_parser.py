#!/usr/bin/env python3
"""Standalone TOML 1.0 parser and tagged JSON command-line adapter."""
import sys, json, re, datetime

class TOMLError(ValueError): pass
class Table(dict):
    def __init__(self, kind='implicit'):
        super().__init__()
        self.kind = kind
        self.frozen = False
class AoT(list): pass

def scalar(kind, value): return {'type': kind, 'value': value}

class Parser:
    def __init__(self, source):
        self.s, self.i = source, 0
        self.root = Table('explicit')
        self.current = self.root
    def fail(self, message='Invalid TOML'):
        raise TOMLError(f'{message} at character {self.i}')
    def peek(self, text): return self.s.startswith(text, self.i)
    def ws(self):
        while self.i < len(self.s) and self.s[self.i] in ' \t': self.i += 1
    def newline(self):
        if self.peek('\r\n'): self.i += 2; return True
        if self.peek('\n'): self.i += 1; return True
        return False
    def comment(self):
        if not self.peek('#'): return
        while self.i < len(self.s) and self.s[self.i] not in '\r\n':
            c = ord(self.s[self.i])
            if (c < 32 and c != 9) or c == 127: self.fail('Control in comment')
            self.i += 1
    def array_ws(self):
        while True:
            old = self.i
            self.ws(); self.comment(); self.newline()
            if old == self.i: break
    def string(self, key=False):
        q = self.s[self.i]
        multi = not key and self.peek(q * 3)
        self.i += 3 if multi else 1
        if multi: self.newline()
        out = []
        while self.i < len(self.s):
            c = self.s[self.i]
            if c == q:
                if not multi: self.i += 1; return ''.join(out)
                n = 0
                while self.i+n < len(self.s) and self.s[self.i+n] == q: n += 1
                if n >= 3:
                    if n > 5: self.fail('Too many closing quotes')
                    out.append(q * (n-3)); self.i += n
                    return ''.join(out)
                out.append(q*n); self.i += n; continue
            if c in '\r\n':
                if not multi or not self.newline(): self.fail('Invalid string newline')
                out.append('\n'); continue
            if (ord(c) < 32 and c != '\t') or ord(c) == 127: self.fail('Control in string')
            self.i += 1
            if q == '"' and c == '\\':
                if multi:
                    start = self.i
                    self.ws()
                    if self.newline():
                        while True:
                            self.ws()
                            if not self.newline(): break
                        continue
                    self.i = start
                if self.i == len(self.s): self.fail('Unfinished escape')
                e = self.s[self.i]; self.i += 1
                escapes = {'b':'\b','t':'\t','n':'\n','f':'\f','r':'\r','"':'"','\\':'\\'}
                if e in escapes: out.append(escapes[e])
                elif e in 'uU':
                    n = 4 if e == 'u' else 8
                    h = self.s[self.i:self.i+n]
                    if len(h) != n or not re.fullmatch('[0-9a-fA-F]+', h): self.fail('Invalid Unicode escape')
                    cp = int(h, 16)
                    if cp > 0x10ffff or 0xd800 <= cp <= 0xdfff: self.fail('Invalid Unicode scalar')
                    out.append(chr(cp)); self.i += n
                else: self.fail('Unknown escape')
            else: out.append(c)
        self.fail('Unterminated string')
    def key(self):
        parts = []
        while True:
            self.ws()
            if self.i < len(self.s) and self.s[self.i] in ('"', "'"):
                part = self.string(key=True)
            else:
                m = re.match(r'[A-Za-z0-9_-]+', self.s[self.i:])
                if not m: self.fail('Expected key')
                part = m.group(); self.i += len(part)
            parts.append(part); self.ws()
            if not self.peek('.'): return parts
            self.i += 1
    def assign(self, table, keys, value):
        for key in keys[:-1]:
            if key not in table: table[key] = Table('dotted')
            table = table[key]
            if not isinstance(table, Table) or table.frozen: self.fail('Cannot extend value')
            # Dotted keys may extend dotted or implicit namespaces, but
            # cannot redefine a namespace already declared by a header.
            if table.kind == 'explicit': self.fail('Cannot redefine explicit table with dotted key')
            if table.kind == 'implicit': table.kind = 'dotted'
        if table.frozen or keys[-1] in table: self.fail('Duplicate key')
        table[keys[-1]] = value
    def freeze(self, value):
        if isinstance(value, Table):
            value.frozen = True
            for v in value.values(): self.freeze(v)
        elif isinstance(value, list):
            for v in value: self.freeze(v)
    def value(self):
        if self.i == len(self.s): self.fail('Missing value')
        c = self.s[self.i]
        if c in ('"', "'"): return scalar('string', self.string())
        if c == '[':
            self.i += 1; a = []; self.array_ws()
            if self.peek(']'): self.i += 1; return a
            while True:
                a.append(self.value()); self.array_ws()
                if self.peek(']'): self.i += 1; return a
                if not self.peek(','): self.fail('Expected array comma')
                self.i += 1; self.array_ws()
                if self.peek(']'): self.i += 1; return a
        if c == '{':
            self.i += 1; t = Table('inline'); self.ws()
            if self.peek('}'): self.i += 1; self.freeze(t); return t
            while True:
                keys = self.key()
                if not self.peek('='): self.fail('Expected equals')
                self.i += 1; self.ws()
                self.assign(t, keys, self.value()); self.ws()
                if self.peek('}'): self.i += 1; self.freeze(t); return t
                if not self.peek(','): self.fail('Expected inline comma')
                self.i += 1; self.ws()
        m = re.match(r'[^\s,\]\}#]+', self.s[self.i:])
        if not m: self.fail('Expected value')
        token = m.group(); self.i += len(token)
        if re.fullmatch(r'[0-9]{4}-[0-9]{2}-[0-9]{2}', token) and self.peek(' '):
            m = re.match(r' [0-9]{2}:[^\s,\]\}#]*', self.s[self.i:])
            if m: token += m.group(); self.i += len(m.group())
        return self.atom(token)
    def atom(self, t):
        if t in ('true', 'false'): return scalar('bool', t)
        if re.fullmatch(r'[+-]?(inf|nan)', t): return scalar('float', t.lstrip('+'))
        date = r'[0-9]{4}-[0-9]{2}-[0-9]{2}'
        time = r'[0-9]{2}:[0-9]{2}:[0-9]{2}(?:\.[0-9]+)?'
        if re.fullmatch(date + r'[Tt ]' + time + r'(?:[Zz]|[+-][0-9]{2}:[0-9]{2})?', t):
            norm = t[:10] + 'T' + t[11:]
            if norm[-1:] in ('z', 'Z'): norm = norm[:-1] + 'Z'
            try:
                datetime.datetime.fromisoformat(norm)
                if re.search(r'[+-][0-9]{2}:[0-9]{2}$', norm):
                    if int(norm[-5:-3]) > 23 or int(norm[-2:]) > 59: self.fail('Invalid offset')
            except ValueError: self.fail('Invalid datetime')
            kind = 'datetime' if norm.endswith('Z') or re.search(r'[+-][0-9]{2}:[0-9]{2}$', norm) else 'datetime-local'
            return scalar(kind, norm)
        if re.fullmatch(date, t):
            try: datetime.date.fromisoformat(t)
            except ValueError: self.fail('Invalid date')
            return scalar('date-local', t)
        if re.fullmatch(time, t):
            try: datetime.time.fromisoformat(t)
            except ValueError: self.fail('Invalid time')
            return scalar('time-local', t)
        dec = r'(?:0|[1-9](?:_?[0-9])*)'
        if re.fullmatch(r'[+-]?' + dec, t): return scalar('integer', str(int(t.replace('_', ''))))
        for prefix, digits, base in [('0x','[0-9a-fA-F]',16),('0o','[0-7]',8),('0b','[01]',2)]:
            if re.fullmatch(prefix + digits + '(?:_?' + digits + ')*', t):
                return scalar('integer', str(int(t.replace('_', ''), base)))
        frac = r'\.[0-9](?:_?[0-9])*'
        exponent = r'[eE][+-]?[0-9](?:_?[0-9])*'
        if re.fullmatch(r'[+-]?' + dec + '(?:' + frac + '(?:' + exponent + ')?|' + exponent + ')', t):
            return scalar('float', repr(float(t.replace('_', ''))))
        self.fail('Invalid scalar')
    def header(self):
        array = self.peek('[['); self.i += 2 if array else 1
        keys = self.key(); end = ']]' if array else ']'
        if not self.peek(end): self.fail('Invalid table header')
        self.i += len(end); table = self.root
        for key in keys[:-1]:
            if key not in table: table[key] = Table()
            child = table[key]
            if isinstance(child, AoT): child = child[-1]
            if not isinstance(child, Table) or child.frozen: self.fail('Invalid table parent')
            table = child
        key = keys[-1]
        if array:
            if key not in table: table[key] = AoT()
            if not isinstance(table[key], AoT): self.fail('Table array conflict')
            child = Table('explicit'); table[key].append(child)
        else:
            if key not in table: table[key] = Table()
            child = table[key]
            if not isinstance(child, Table) or child.frozen or child.kind != 'implicit': self.fail('Table redefinition')
            child.kind = 'explicit'
        self.current = child
    def parse(self):
        while True:
            self.ws(); self.comment()
            if self.i == len(self.s): return self.root
            if self.newline(): continue
            if self.peek('['): self.header()
            else:
                keys = self.key()
                if not self.peek('='): self.fail('Expected equals')
                self.i += 1; self.ws()
                self.assign(self.current, keys, self.value())
            self.ws(); self.comment()
            if self.i != len(self.s) and not self.newline(): self.fail('Expected end of line')

def loads(source): return Parser(source).parse()
def main():
    try:
        source = sys.stdin.buffer.read().decode('utf-8')
        result = loads(source)
        encoded = json.dumps(result, ensure_ascii=True, separators=(',', ':'))
    except (ValueError, RecursionError, OverflowError) as e:
        print(str(e), file=sys.stderr); return 1
    print(encoded); return 0
if __name__ == '__main__': sys.exit(main())
