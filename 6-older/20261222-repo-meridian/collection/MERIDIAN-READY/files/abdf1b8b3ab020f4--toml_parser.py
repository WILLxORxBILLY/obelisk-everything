#!/usr/bin/env python3
"""Dependency-free TOML 1.0 reader with tagged JSON output."""
import sys
import re
import json
import datetime

class ParseError(ValueError):
    pass

class Table(dict):
    def __init__(self, kind='implicit'):
        super().__init__()
        self.kind = kind
        self.closed = False

class TableArray(list):
    pass

def scalar(kind, value):
    return {'type': kind, 'value': value}

class Parser:
    def __init__(self, text):
        self.s = text
        self.i = 0
        self.n = len(text)
        self.root = Table('explicit')

    def fail(self, message='invalid TOML'):
        raise ParseError('%s at character %d' % (message, self.i))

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
        if not self.peek('#'):
            return
        while self.i < self.n and self.s[self.i] not in '\r\n':
            c = ord(self.s[self.i])
            if c < 32 and c != 9 or c == 127:
                self.fail('control in comment')
            self.i += 1

    def space_lines(self):
        while True:
            self.ws()
            self.comment()
            if not self.newline():
                return

    def string(self, key=False):
        quote = self.s[self.i]
        multi = not key and self.peek(quote * 3)
        self.i += 3 if multi else 1
        out = []
        if multi:
            self.newline()
        while self.i < self.n:
            c = self.s[self.i]
            if c == quote:
                if not multi:
                    self.i += 1
                    return ''.join(out)
                j = self.i
                while j < self.n and self.s[j] == quote:
                    j += 1
                count = j - self.i
                if count >= 3:
                    if count > 5:
                        self.fail('too many quotes')
                    out.append(quote * (count - 3))
                    self.i = j
                    return ''.join(out)
                out.append(quote * count)
                self.i = j
                continue
            if c in '\r\n':
                if not multi or not self.newline():
                    self.fail('newline in string')
                out.append('\n')
                continue
            if ord(c) < 32 and c != '\t' or ord(c) == 127:
                self.fail('control in string')
            self.i += 1
            if c != '\\' or quote == "'":
                out.append(c)
                continue
            if self.i >= self.n:
                self.fail('unfinished escape')
            if multi and self.s[self.i] in ' \t\r\n':
                self.ws()
                if not self.newline():
                    self.fail('invalid line continuation')
                while True:
                    self.ws()
                    if not self.newline():
                        break
                continue
            e = self.s[self.i]
            self.i += 1
            escapes = {'b':'\b', 't':'\t', 'n':'\n', 'f':'\f', 'r':'\r', '"':'"', '\\':'\\'}
            if e in escapes:
                out.append(escapes[e])
            elif e in 'uU':
                length = 4 if e == 'u' else 8
                h = self.s[self.i:self.i + length]
                if len(h) != length or not re.fullmatch('[0-9a-fA-F]+', h):
                    self.fail('invalid unicode escape')
                code = int(h, 16)
                if code > 0x10ffff or 0xd800 <= code <= 0xdfff:
                    self.fail('invalid unicode scalar')
                out.append(chr(code))
                self.i += length
            else:
                self.fail('unknown escape')
        self.fail('unterminated string')

    def key(self):
        parts = []
        while True:
            self.ws()
            if self.i < self.n and self.s[self.i] in '\"\'':
                part = self.string(key=True)
            else:
                m = re.match(r'[A-Za-z0-9_-]+', self.s[self.i:])
                if not m:
                    self.fail('expected key')
                part = m[0]
                self.i += len(part)
            parts.append(part)
            self.ws()
            if not self.peek('.'):
                return parts
            self.i += 1

    def put(self, table, path, value):
        for key in path[:-1]:
            if key not in table:
                table[key] = Table('dotted')
            table = table[key]
            if not isinstance(table, Table) or table.closed:
            if isinstance(table, Table) and table.kind == 'explicit':
                self.fail('cannot redefine explicit table with dotted key')
                self.fail('cannot extend value')
        key = path[-1]
        if table.closed or key in table:
            self.fail('duplicate key')
        table[key] = value

    def assignment(self, table):
        path = self.key()
        if not self.peek('='):
            self.fail('expected equals')
        self.i += 1
        self.ws()
        self.put(table, path, self.value())

    def close(self, table):
        if isinstance(table, Table):
            table.closed = True
            for val in table.values():
                self.close(val)

    def value(self):
        if self.i >= self.n:
            self.fail('missing value')
        c = self.s[self.i]
        if c in '\"\'':
            return scalar('string', self.string())
        if c == '[':
            self.i += 1
            array = []
            self.space_lines()
            if self.peek(']'):
                self.i += 1
                return array
            while True:
                array.append(self.value())
                self.space_lines()
                if self.peek(']'):
                    self.i += 1
                    return array
                if not self.peek(','):
                    self.fail('expected array comma')
                self.i += 1
                self.space_lines()
                if self.peek(']'):
                    self.i += 1
                    return array
        if c == '{':
            self.i += 1
            table = Table('inline')
            self.ws()
            if not self.peek('}'):
                while True:
                    self.assignment(table)
                    self.ws()
                    if self.peek('}'):
                        break
                    if not self.peek(','):
                        self.fail('expected inline comma')
                    self.i += 1
                    self.ws()
            self.i += 1
            self.close(table)
            return table
        # A date-time may contain a single space between its date and time.
        start = self.i
        while self.i < self.n and self.s[self.i] not in ' \t\r\n,#]}':
            self.i += 1
        token = self.s[start:self.i]
        if re.fullmatch(r'[0-9]{4}-[0-9]{2}-[0-9]{2}', token) and self.peek(' '):
            if re.match(r'[0-9]{2}:', self.s[self.i+1:]):
                self.i += 1
                while self.i < self.n and self.s[self.i] not in ' \t\r\n,#]}':
                    self.i += 1
                token = self.s[start:self.i]
        return self.atom(token)

    def atom(self, t):
        if t in ('true', 'false'):
            return scalar('bool', t)
        date = r'([0-9]{4})-([0-9]{2})-([0-9]{2})'
        time = r'([0-9]{2}):([0-9]{2}):([0-9]{2})(\.[0-9]+)?'
        m = re.fullmatch(date + r'(?:[Tt ]' + time + r'([Zz]|[+-][0-9]{2}:[0-9]{2})?)?', t)
        if m:
            y, mo, d = map(int, m.group(1,2,3))
            datetime.date(y, mo, d)
            if m[4] is None:
                return scalar('date-local', t)
            self.check_time(m[4], m[5], m[6])
            zone = m[8]
            if zone and zone not in ('Z','z'):
                if int(zone[1:3]) > 23 or int(zone[4:6]) > 59:
                    self.fail('invalid offset')
            canonical = t[:10] + 'T' + t[11:]
            if canonical.endswith('z'):
                canonical = canonical[:-1] + 'Z'
            return scalar('datetime' if zone else 'datetime-local', canonical)
        m = re.fullmatch(time, t)
        if m:
            self.check_time(m[1], m[2], m[3])
            return scalar('time-local', t)
        if t in ('inf', '+inf', '-inf', 'nan', '+nan', '-nan'):
            return scalar('float', t.lstrip('+'))
        digits = r'[0-9](?:_?[0-9])*'
        integer = r'[+-]?(?:0|[1-9](?:_?[0-9])*)'
        if re.fullmatch(integer, t):
            return scalar('integer', str(int(t.replace('_',''))))
        for prefix, pat, base in [('0x',r'[0-9a-fA-F](?:_?[0-9a-fA-F])*',16), ('0o',r'[0-7](?:_?[0-7])*',8), ('0b',r'[01](?:_?[01])*',2)]:
            if t.startswith(prefix) and re.fullmatch(pat, t[2:]):
                return scalar('integer', str(int(t[2:].replace('_',''), base)))
        fp = integer + r'(?:\.' + digits + r'(?:[eE][+-]?' + digits + r')?|[eE][+-]?' + digits + r')'
        if re.fullmatch(fp, t):
            return scalar('float', repr(float(t.replace('_',''))))
        self.fail('invalid value')

    def check_time(self, h, m, s):
        if int(h) > 23 or int(m) > 59 or int(s) > 59:
            self.fail('invalid time')

    def header(self):
        array = self.peek('[[')
        self.i += 2 if array else 1
        path = self.key()
        ending = ']]' if array else ']'
        if not self.peek(ending):
            self.fail('invalid table header')
        self.i += len(ending)
        table = self.root
        for key in path[:-1]:
            if key not in table:
                table[key] = Table()
            table = table[key]
            if isinstance(table, TableArray):
                table = table[-1]
            if not isinstance(table, Table) or table.closed:
                self.fail('invalid table parent')
        key = path[-1]
        if array:
            if key not in table:
                table[key] = TableArray()
            if not isinstance(table[key], TableArray):
                self.fail('table array conflict')
            result = Table('explicit')
            table[key].append(result)
            return result
        if key not in table:
            table[key] = Table()
        result = table[key]
        if not isinstance(result, Table) or result.closed or result.kind != 'implicit':
            self.fail('table redefinition')
        result.kind = 'explicit'
        return result

    def parse(self):
        current = self.root
        while True:
            self.space_lines()
            if self.i == self.n:
                return self.root
            if self.peek('['):
                current = self.header()
            else:
                self.assignment(current)
            self.ws()
            self.comment()
            if self.i != self.n and not self.newline():
                self.fail('expected end of line')

def loads(text):
    return Parser(text).parse()

def main():
    try:
        text = sys.stdin.buffer.read().decode('utf-8', errors='strict')
        result = loads(text)
        encoded = json.dumps(result, ensure_ascii=True, separators=(',', ':'))
    except (ValueError, OverflowError, RecursionError) as exc:
        print(str(exc), file=sys.stderr)
        return 1
    print(encoded)
    return 0

if __name__ == '__main__':
    sys.exit(main())
