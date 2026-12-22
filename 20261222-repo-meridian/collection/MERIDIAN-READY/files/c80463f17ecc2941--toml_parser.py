#!/usr/bin/env python3
"""Standalone TOML 1.0 parser producing tagged JSON."""
import sys
import json
import re
import datetime

class Invalid(ValueError):
    pass

class Table(dict):
    def __init__(self, kind='implicit'):
        super().__init__()
        self.kind = kind

class AoT(list):
    pass

def scalar(kind, value):
    return {'type': kind, 'value': value}

class Parser:
    def __init__(self, text):
        self.s = text
        self.i = 0
        self.n = len(text)
        self.root = Table('explicit')
        self.current = self.root

    def fail(self):
        raise Invalid('Invalid TOML at character %d' % self.i)

    def peek(self):
        return self.s[self.i:self.i + 1]

    def ws(self):
        while self.i < self.n and self.s[self.i] in ' \t':
            self.i += 1

    def newline(self):
        if self.s.startswith('\r\n', self.i):
            self.i += 2
        elif self.peek() == '\n':
            self.i += 1
        else:
            self.fail()

    def comment(self):
        if self.peek() == '#':
            while self.i < self.n and self.peek() not in '\r\n':
                c = ord(self.peek())
                if (c < 32 and c != 9) or c == 127:
                    self.fail()
                self.i += 1

    def array_ws(self):
        while True:
            self.ws()
            self.comment()
            if self.peek() in ('\r', '\n'):
                self.newline()
            else:
                return

    def string(self, key=False):
        q = self.peek()
        triple = not key and self.s.startswith(q * 3, self.i)
        self.i += 3 if triple else 1
        if triple and self.peek() in ('\r', '\n'):
            self.newline()
        out = []
        while self.i < self.n:
            c = self.peek()
            if c == q:
                if not triple:
                    self.i += 1
                    return ''.join(out)
                count = 0
                while self.s[self.i + count:self.i + count + 1] == q:
                    count += 1
                if count >= 3:
                    if count > 5:
                        self.fail()
                    out.append(q * (count - 3))
                    self.i += count
                    return ''.join(out)
                out.append(q * count)
                self.i += count
                continue
            if c in '\r\n':
                if not triple:
                    self.fail()
                self.newline()
                out.append('\n')
                continue
            if (ord(c) < 32 and c != '\t') or ord(c) == 127:
                self.fail()
            self.i += 1
            if q == '"' and c == '\\':
                c = self.peek()
                if triple and c in (' ', '\t', '\r', '\n'):
                    self.ws()
                    self.newline()
                    while True:
                        self.ws()
                        if self.peek() in ('\r', '\n'):
                            self.newline()
                        else:
                            break
                    continue
                escapes = {'b': '\b', 't': '\t', 'n': '\n', 'f': '\f', 'r': '\r', '"': '"', '\\': '\\'}
                if c in escapes:
                    out.append(escapes[c])
                    self.i += 1
                elif c in ('u', 'U'):
                    length = 4 if c == 'u' else 8
                    self.i += 1
                    digits = self.s[self.i:self.i + length]
                    if len(digits) != length or not re.fullmatch('[0-9a-fA-F]+', digits):
                        self.fail()
                    code = int(digits, 16)
                    if code > 0x10ffff or 0xd800 <= code <= 0xdfff:
                        self.fail()
                    out.append(chr(code))
                    self.i += length
                else:
                    self.fail()
            else:
                out.append(c)
        self.fail()

    def key(self):
        parts = []
        while True:
            self.ws()
            if self.peek() in ('"', "'"):
                part = self.string(key=True)
            else:
                m = re.match('[A-Za-z0-9_-]+', self.s[self.i:])
                if not m:
                    self.fail()
                part = m[0]
                self.i += len(part)
            parts.append(part)
            self.ws()
            if self.peek() != '.':
                return parts
            self.i += 1

    def assign(self, table, parts, value):
        for part in parts[:-1]:
            if part not in table:
                table[part] = Table('dotted')
            table = table[part]
            if not isinstance(table, Table) or table.kind == 'sealed':
                self.fail()
        if parts[-1] in table:
            self.fail()
        table[parts[-1]] = value

    def header(self):
        self.i += 1
        array = self.peek() == '['
        if array:
            self.i += 1
        parts = self.key()
        end = ']]' if array else ']'
        if not self.s.startswith(end, self.i):
            self.fail()
        self.i += len(end)
        table = self.root
        for part in parts[:-1]:
            if part not in table:
                table[part] = Table()
            table = table[part]
            if isinstance(table, AoT):
                table = table[-1]
            if not isinstance(table, Table) or table.kind == 'sealed':
                self.fail()
        last = parts[-1]
        if array:
            if last not in table:
                table[last] = AoT()
            if not isinstance(table[last], AoT):
                self.fail()
            child = Table('explicit')
            table[last].append(child)
        else:
            if last not in table:
                table[last] = Table()
            child = table[last]
            if not isinstance(child, Table) or child.kind != 'implicit':
                self.fail()
            child.kind = 'explicit'
        self.current = child

    def seal(self, table):
        table.kind = 'sealed'
        for v in table.values():
            if isinstance(v, Table):
                self.seal(v)

    def value(self):
        c = self.peek()
        if c in ('"', "'"):
            return scalar('string', self.string())
        if c == '[':
            self.i += 1
            result = []
            self.array_ws()
            if self.peek() == ']':
                self.i += 1
                return result
            while True:
                result.append(self.value())
                self.array_ws()
                c = self.peek()
                if c not in (',', ']'):
                    self.fail()
                self.i += 1
                if c == ']':
                    return result
                self.array_ws()
                if self.peek() == ']':
                    self.i += 1
                    return result
        if c == '{':
            self.i += 1
            result = Table('inline')
            self.ws()
            if self.peek() == '}':
                self.i += 1
                self.seal(result)
                return result
            while True:
                parts = self.key()
                if self.peek() != '=':
                    self.fail()
                self.i += 1
                self.ws()
                self.assign(result, parts, self.value())
                self.ws()
                c = self.peek()
                if c not in (',', '}'):
                    self.fail()
                self.i += 1
                if c == '}':
                    self.seal(result)
                    return result
                self.ws()
        return self.atom()

    def atom(self):
        m = re.match(r'[0-9]{4}-[0-9]{2}-[0-9]{2}(?:[Tt ][0-9]{2}:[0-9]{2}:[0-9]{2}(?:\.[0-9]+)?(?:[Zz]|[+-][0-9]{2}:[0-9]{2})?)?', self.s[self.i:])
        if m:
            token = m[0]
            self.i += len(token)
            try:
                datetime.date.fromisoformat(token[:10])
                if len(token) == 10:
                    return scalar('date-local', token)
                return self.time_value(token, True)
            except ValueError:
                self.fail()
        m = re.match(r'[0-9]{2}:[0-9]{2}:[0-9]{2}(?:\.[0-9]+)?', self.s[self.i:])
        if m:
            self.i += len(m[0])
            return self.time_value(m[0], False)
        start = self.i
        while self.i < self.n and self.peek() not in ' \t\r\n,#]}':
            self.i += 1
        token = self.s[start:self.i]
        if token in ('true', 'false'):
            return scalar('bool', token)
        if token in ('inf', '+inf', '-inf', 'nan', '+nan', '-nan'):
            return scalar('float', token.lstrip('+'))
        for base, pattern in ((16, r'0x[0-9a-fA-F](?:_?[0-9a-fA-F])*'), (8, r'0o[0-7](?:_?[0-7])*'), (2, r'0b[01](?:_?[01])*')):
            if re.fullmatch(pattern, token):
                return scalar('integer', str(int(token.replace('_', ''), base)))
        integer = r'[+-]?(?:0|[1-9](?:_?[0-9])*)'
        if re.fullmatch(integer, token):
            return scalar('integer', str(int(token.replace('_', ''))))
        digits = r'[0-9](?:_?[0-9])*'
        if re.fullmatch(integer + r'(?:\.' + digits + r'(?:[eE][+-]?' + digits + r')?|[eE][+-]?' + digits + r')', token):
            return scalar('float', repr(float(token.replace('_', ''))))
        self.fail()

    def time_value(self, token, dated):
        t = token[11:] if dated else token
        if int(t[:2]) > 23 or int(t[3:5]) > 59 or int(t[6:8]) > 59:
            self.fail()
        zone = re.search(r'([Zz]|[+-][0-9]{2}:[0-9]{2})$', t)
        if zone:
            z = zone[0]
            if z not in ('z', 'Z') and (int(z[1:3]) > 23 or int(z[4:]) > 59):
                self.fail()
        result = token
        if dated:
            result = token[:10] + 'T' + token[11:]
        if result.endswith('z'):
            result = result[:-1] + 'Z'
        return scalar('datetime' if dated and zone else 'datetime-local' if dated else 'time-local', result)

    def parse(self):
        while True:
            self.ws()
            self.comment()
            if self.i == self.n:
                return self.root
            if self.peek() in ('\r', '\n'):
                self.newline()
                continue
            if self.peek() == '[':
                self.header()
            else:
                parts = self.key()
                if self.peek() != '=':
                    self.fail()
                self.i += 1
                self.ws()
                self.assign(self.current, parts, self.value())
            self.ws()
            self.comment()
            if self.i < self.n:
                self.newline()

def main():
    try:
        text = sys.stdin.buffer.read().decode('utf-8')
        result = Parser(text).parse()
        output = json.dumps(result, ensure_ascii=True, separators=(',', ':'))
    except (ValueError, OverflowError, RecursionError) as exc:
        print(str(exc), file=sys.stderr)
        return 1
    print(output)
    return 0

if __name__ == '__main__':
    sys.exit(main())
