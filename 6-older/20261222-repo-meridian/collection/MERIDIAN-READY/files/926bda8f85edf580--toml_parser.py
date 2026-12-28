#!/usr/bin/env python3
"""Self-contained TOML 1.0 parser with tagged JSON output."""
import sys
import re
import json
import datetime

class Invalid(ValueError):
    pass

class Table(dict):
    def __init__(self, kind='implicit'):
        super().__init__()
        self.kind = kind

class AoT(list):
    pass

def scalar(t, v):
    return {'type': t, 'value': v}

class Parser:
    def __init__(self, text):
        self.s, self.i, self.n = text, 0, len(text)
        self.root = Table('explicit')
        self.current = self.root

    def fail(self):
        raise Invalid('Invalid TOML at character %d' % self.i)

    def peek(self, text):
        return self.s.startswith(text, self.i)

    def ws(self):
        while self.i < self.n and self.s[self.i] in ' \t':
            self.i += 1

    def newline(self):
        if self.peek('\r\n'):
            self.i += 2
            return True
        if self.peek('\n'):
            self.i += 1
            return True
        return False

    def comment(self):
        if self.peek('#'):
            while self.i < self.n and self.s[self.i] not in '\r\n':
                c = ord(self.s[self.i])
                if c < 32 and c != 9 or c == 127:
                    self.fail()
                self.i += 1

    def space_lines(self):
        while True:
            self.ws()
            self.comment()
            if not self.newline():
                break

    def string(self, key=False):
        q = self.s[self.i]
        multi = not key and self.peek(q * 3)
        self.i += 3 if multi else 1
        if multi:
            self.newline()
        out = []
        while self.i < self.n:
            if self.peek(q):
                if not multi:
                    self.i += 1
                    return ''.join(out)
                j = self.i
                while j < self.n and self.s[j] == q:
                    j += 1
                count = j - self.i
                if count >= 3:
                    if count > 5:
                        self.fail()
                    out.append(q * (count - 3))
                    self.i = j
                    return ''.join(out)
                out.append(q * count)
                self.i = j
                continue
            c = self.s[self.i]
            if c in '\r\n':
                if not multi or not self.newline():
                    self.fail()
                out.append('\n')
                continue
            if ord(c) < 32 and c != '\t' or ord(c) == 127:
                self.fail()
            self.i += 1
            if q == '"' and c == '\\':
                if self.i == self.n:
                    self.fail()
                if multi and self.s[self.i] in ' \t\r\n':
                    self.ws()
                    if not self.newline():
                        self.fail()
                    while True:
                        self.ws()
                        if not self.newline():
                            break
                    continue
                c = self.s[self.i]
                self.i += 1
                escapes = {'b': '\b', 't': '\t', 'n': '\n', 'f': '\f', 'r': '\r', '"': '"', '\\': '\\'}
                if c in escapes:
                    out.append(escapes[c])
                elif c in 'uU':
                    size = 4 if c == 'u' else 8
                    digits = self.s[self.i:self.i + size]
                    if len(digits) != size or not re.fullmatch('[0-9a-fA-F]+', digits):
                        self.fail()
                    number = int(digits, 16)
                    if number > 0x10ffff or 0xd800 <= number <= 0xdfff:
                        self.fail()
                    out.append(chr(number))
                    self.i += size
                else:
                    self.fail()
            else:
                out.append(c)
        self.fail()

    def keys(self):
        result = []
        while True:
            self.ws()
            if self.i < self.n and self.s[self.i] in "\"'":
                result.append(self.string(key=True))
            else:
                m = re.match(r'[A-Za-z0-9_-]+', self.s[self.i:])
                if not m:
                    self.fail()
                result.append(m[0])
                self.i += len(m[0])
            self.ws()
            if not self.peek('.'):
                return result
            self.i += 1

    def descend(self, table, key, kind):
        if key not in table:
            table[key] = Table(kind)
        child = table[key]
        if isinstance(child, AoT):
            child = child[-1]
        if not isinstance(child, Table) or child.kind == 'inline':
            self.fail()
        return child

    def assign(self, table, keys, value):
        for key in keys[:-1]:
            table = self.descend(table, key, 'dotted')
        key = keys[-1]
        if key in table:
            self.fail()
        table[key] = value

    def pair(self, table):
        keys = self.keys()
        if not self.peek('='):
            self.fail()
        self.i += 1
        self.ws()
        self.assign(table, keys, self.value())

    def value(self):
        if self.i == self.n:
            self.fail()
        c = self.s[self.i]
        if c in "\"'":
            return scalar('string', self.string())
        if c == '[':
            self.i += 1
            result = []
            self.space_lines()
            while not self.peek(']'):
                result.append(self.value())
                self.space_lines()
                if self.peek(']'):
                    break
                if not self.peek(','):
                    self.fail()
                self.i += 1
                self.space_lines()
            self.i += 1
            return result
        if c == '{':
            self.i += 1
            result = Table()
            self.ws()
            if not self.peek('}'):
                while True:
                    self.pair(result)
                    self.ws()
                    if self.peek('}'):
                        break
                    if not self.peek(','):
                        self.fail()
                    self.i += 1
                    self.ws()
            self.i += 1
            result.kind = 'inline'
            return result
        m = re.match(r'\d{4}-\d{2}-\d{2}(?:[Tt ]\d{2}:\d{2}:\d{2}(?:\.\d+)?(?:[Zz]|[+-]\d{2}:\d{2})?)?|\d{2}:\d{2}:\d{2}(?:\.\d+)?', self.s[self.i:], re.ASCII)
        if m:
            token = m[0]
            self.i += len(token)
            return self.temporal(token)
        start = self.i
        while self.i < self.n and self.s[self.i] not in ' \t\r\n,]}#':
            self.i += 1
        token = self.s[start:self.i]
        if token in ('true', 'false'):
            return scalar('bool', token)
        if re.fullmatch(r'[+-]?(?:inf|nan)', token):
            return scalar('float', token.lstrip('+'))
        dec = r'(?:0|[1-9](?:_?[0-9])*)'
        if re.fullmatch('[+-]?' + dec, token):
            return scalar('integer', str(int(token.replace('_', ''))))
        for prefix, digits, base in [('0x', '[0-9a-fA-F]', 16), ('0o', '[0-7]', 8), ('0b', '[01]', 2)]:
            if re.fullmatch(prefix + digits + '(?:_?' + digits + ')*', token):
                return scalar('integer', str(int(token.replace('_', ''), base)))
        exponent = r'[eE][+-]?[0-9](?:_?[0-9])*'
        fraction = r'\.[0-9](?:_?[0-9])*'
        if re.fullmatch('[+-]?' + dec + '(?:' + fraction + '(?:' + exponent + ')?|' + exponent + ')', token):
            return scalar('float', token.replace('_', ''))
        self.fail()

    def temporal(self, token):
        token = token.replace('t', 'T').replace('z', 'Z').replace(' ', 'T')
        try:
            if len(token) == 10:
                datetime.date.fromisoformat(token)
                kind = 'date-local'
            elif 'T' not in token:
                datetime.time.fromisoformat(token)
                kind = 'time-local'
            else:
                datetime.datetime.fromisoformat(token)
                kind = 'datetime' if token.endswith('Z') or re.search(r'[+-]\d{2}:\d{2}$', token) else 'datetime-local'
                zone = re.search(r'[+-](\d{2}):(\d{2})$', token)
                if zone and (int(zone[1]) > 23 or int(zone[2]) > 59):
                    self.fail()
        except ValueError:
            self.fail()
        return scalar(kind, token)

    def header(self):
        array = self.peek('[[')
        self.i += 2 if array else 1
        keys = self.keys()
        close = ']]' if array else ']'
        if not self.peek(close):
            self.fail()
        self.i += len(close)
        table = self.root
        for key in keys[:-1]:
            table = self.descend(table, key, 'implicit')
        key = keys[-1]
        if array:
            if key not in table:
                table[key] = AoT()
            if not isinstance(table[key], AoT):
                self.fail()
            child = Table('explicit')
            table[key].append(child)
        else:
            if key not in table:
                table[key] = Table()
            child = table[key]
            if not isinstance(child, Table) or child.kind != 'implicit':
                self.fail()
            child.kind = 'explicit'
        self.current = child

    def parse(self):
        while True:
            self.space_lines()
            if self.i == self.n:
                return self.root
            if self.peek('['):
                self.header()
            else:
                self.pair(self.current)
            self.ws()
            self.comment()
            if self.i != self.n and not self.newline():
                self.fail()

def loads(text):
    return Parser(text).parse()

def main():
    try:
        text = sys.stdin.buffer.read().decode('utf-8')
        result = loads(text)
        output = json.dumps(result, ensure_ascii=True, separators=(',', ':'))
    except (ValueError, RecursionError, OverflowError) as exc:
        print(str(exc), file=sys.stderr)
        return 1
    print(output)
    return 0

if __name__ == '__main__':
    sys.exit(main())
