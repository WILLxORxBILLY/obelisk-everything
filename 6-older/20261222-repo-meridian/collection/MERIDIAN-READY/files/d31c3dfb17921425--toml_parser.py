import sys, json, re, datetime

class TOMLError(ValueError): pass
class Table(dict):
    def __init__(self, kind='implicit'):
        super().__init__()
        self.kind = kind
class AoT(list): pass

def scalar(kind, value): return {'type': kind, 'value': value}

class Parser:
    def __init__(self, text):
        self.s = text.replace('\r\n', '\n')
        self.i = 0
        self.n = len(self.s)
        self.root = Table('explicit')
        self.current = self.root
    def fail(self, message='Invalid TOML'):
        raise TOMLError('%s at character %d' % (message, self.i))
    def peek(self): return self.s[self.i:self.i+1]
    def ws(self):
        while self.i < self.n and self.s[self.i] in ' \t': self.i += 1
    def comment(self):
        if self.peek() == '#':
            while self.i < self.n and self.s[self.i] != '\n':
                c = ord(self.s[self.i])
                if (c < 32 and c != 9) or c == 127: self.fail('Control in comment')
                self.i += 1
    def array_ws(self):
        while True:
            self.ws()
            self.comment()
            if self.peek() != '\n': return
            self.i += 1
    def string(self):
        quote = self.peek()
        triple = self.s.startswith(quote * 3, self.i)
        self.i += 3 if triple else 1
        if triple and self.peek() == '\n': self.i += 1
        out = []
        while self.i < self.n:
            c = self.s[self.i]
            if c == quote:
                if not triple:
                    self.i += 1
                    return ''.join(out)
                j = self.i
                while j < self.n and self.s[j] == quote: j += 1
                count = j - self.i
                if count >= 3:
                    if count > 5: self.fail('Too many quotes')
                    out.append(quote * (count - 3))
                    self.i = j
                    return ''.join(out)
                out.append(quote * count)
                self.i = j
                continue
            if (ord(c) < 32 and c != '\t' and not (triple and c == '\n')) or ord(c) == 127:
                self.fail('Control in string')
            if quote == '"' and c == '\\':
                self.i += 1
                if triple and self.peek() and self.peek() in ' \t\n':
                    self.ws()
                    if self.peek() != '\n': self.fail('Continuation requires newline')
                    while self.i < self.n and self.s[self.i] in ' \t\n': self.i += 1
                    continue
                escape = self.peek()
                escapes = {'b':'\b', 't':'\t', 'n':'\n', 'f':'\f', 'r':'\r', '"':'"', '\\':'\\'}
                if escape in escapes:
                    out.append(escapes[escape])
                    self.i += 1
                    continue
                if escape in ('u', 'U'):
                    length = 4 if escape == 'u' else 8
                    digits = self.s[self.i+1:self.i+1+length]
                    if len(digits) != length or not re.fullmatch('[0-9a-fA-F]+', digits): self.fail('Unicode escape')
                    code = int(digits, 16)
                    if code > 0x10ffff or 0xd800 <= code <= 0xdfff: self.fail('Unicode scalar')
                    out.append(chr(code))
                    self.i += length + 1
                    continue
                self.fail('Invalid escape')
            out.append(c)
            self.i += 1
        self.fail('Unterminated string')
    def key(self):
        result = []
        while True:
            self.ws()
            c = self.peek()
            if c in ('"', "'"):
                if self.s.startswith(c * 3, self.i): self.fail('Multiline key')
                part = self.string()
            else:
                match = re.match(r'[A-Za-z0-9_-]+', self.s[self.i:])
                if not match: self.fail('Expected key')
                part = match.group()
                self.i += len(part)
            result.append(part)
            self.ws()
            if self.peek() != '.': return result
            self.i += 1
    def assign(self, table, keys, value):
        for k in keys[:-1]:
            if k not in table: table[k] = Table('dotted')
            table = table[k]
            if not isinstance(table, Table) or table.kind in ('sealed', 'explicit'):
                self.fail('Cannot redefine table through dotted key')
            # Dotted keys define their intermediate tables, including implicit
            # parents previously introduced by a deeper table header.
            table.kind = 'dotted'
        if keys[-1] in table: self.fail('Duplicate key')
        table[keys[-1]] = value
    def header(self):
        self.i += 1
        array = self.peek() == '['
        if array: self.i += 1
        keys = self.key()
        end = ']]' if array else ']'
        if not self.s.startswith(end, self.i): self.fail('Table header')
        self.i += len(end)
        table = self.root
        for k in keys[:-1]:
            if k not in table: table[k] = Table()
            table = table[k]
            if isinstance(table, AoT): table = table[-1]
            if not isinstance(table, Table) or table.kind == 'sealed': self.fail('Invalid table parent')
        k = keys[-1]
        if array:
            if k not in table: table[k] = AoT()
            if not isinstance(table[k], AoT): self.fail('Array table conflict')
            child = Table('explicit')
            table[k].append(child)
        else:
            if k not in table: table[k] = Table()
            child = table[k]
            if not isinstance(child, Table) or child.kind != 'implicit': self.fail('Table redefinition')
            child.kind = 'explicit'
        self.current = child
    def value(self):
        self.ws()
        c = self.peek()
        if c in ('"', "'"): return scalar('string', self.string())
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
                if self.peek() == ']':
                    self.i += 1
                    return result
                if self.peek() != ',': self.fail('Expected array comma')
                self.i += 1
                self.array_ws()
                if self.peek() == ']':
                    self.i += 1
                    return result
        if c == '{':
            self.i += 1
            result = Table('inline')
            self.ws()
            if self.peek() != '}':
                while True:
                    keys = self.key()
                    if self.peek() != '=': self.fail('Expected equals')
                    self.i += 1
                    self.assign(result, keys, self.value())
                    self.ws()
                    if self.peek() == '}': break
                    if self.peek() != ',': self.fail('Expected inline comma')
                    self.i += 1
                    self.ws()
            self.i += 1
            self.seal(result)
            return result
        return self.atom()
    def seal(self, table):
        table.kind = 'sealed'
        for value in table.values():
            if isinstance(value, Table): self.seal(value)
    def atom(self):
        start = self.i
        while self.i < self.n and self.s[self.i] not in ' \t\n\r,#]}': self.i += 1
        token = self.s[start:self.i]
        if re.fullmatch(r'[0-9]{4}-[0-9]{2}-[0-9]{2}', token) and self.peek() == ' ':
            match = re.match(r' [0-9]{2}:[0-9]{2}:[0-9]{2}[^ \t\n\r,#\]}]*', self.s[self.i:])
            if match:
                token += match.group()
                self.i += len(match.group())
        if token in ('true', 'false'): return scalar('bool', token)
        date = r'[0-9]{4}-[0-9]{2}-[0-9]{2}'
        time = r'[0-9]{2}:[0-9]{2}:[0-9]{2}(?:\.[0-9]+)?'
        if re.fullmatch(date + r'[Tt ]' + time + r'(?:[Zz]|[+-][0-9]{2}:[0-9]{2})?', token):
            normalized = token[:10] + 'T' + token[11:]
            if normalized[-1:] in ('z', 'Z'): normalized = normalized[:-1] + 'Z'
            try:
                datetime.date.fromisoformat(token[:10])
                self.check_time(token[11:19])
                offset = re.search(r'([+-])([0-9]{2}):([0-9]{2})$', token)
                if offset and (int(offset[2]) > 23 or int(offset[3]) > 59): self.fail('Invalid offset')
            except ValueError: self.fail('Invalid datetime')
            kind = 'datetime' if normalized.endswith('Z') or offset else 'datetime-local'
            return scalar(kind, normalized)
        if re.fullmatch(date, token):
            try: datetime.date.fromisoformat(token)
            except ValueError: self.fail('Invalid date')
            return scalar('date-local', token)
        if re.fullmatch(time, token):
            self.check_time(token[:8])
            return scalar('time-local', token)
        integer = r'[+-]?(?:0|[1-9](?:_?[0-9])*)'
        if re.fullmatch(integer, token): return scalar('integer', str(int(token.replace('_', ''))))
        for prefix, digits, base in [('0x', '[0-9a-fA-F]', 16), ('0o', '[0-7]', 8), ('0b', '[01]', 2)]:
            if re.fullmatch(prefix + digits + '(?:_?' + digits + ')*', token):
                return scalar('integer', str(int(token.replace('_', ''), base)))
        decimal = r'(?:0|[1-9](?:_?[0-9])*)'
        fraction = r'\.[0-9](?:_?[0-9])*'
        exponent = r'[eE][+-]?[0-9](?:_?[0-9])*'
        if re.fullmatch(r'[+-]?' + decimal + '(?:' + fraction + '(?:' + exponent + ')?|' + exponent + ')', token) or re.fullmatch(r'[+-]?(?:inf|nan)', token):
            return scalar('float', str(float(token.replace('_', ''))))
        self.fail('Invalid value')
    def check_time(self, value):
        h, m, s = map(int, value.split(':'))
        if h > 23 or m > 59 or s > 59: self.fail('Invalid time')
    def parse(self):
        while True:
            self.ws()
            self.comment()
            if self.i == self.n: return self.root
            if self.peek() == '\n':
                self.i += 1
                continue
            if self.peek() == '[': self.header()
            else:
                keys = self.key()
                if self.peek() != '=': self.fail('Expected equals')
                self.i += 1
                self.assign(self.current, keys, self.value())
            self.ws()
            self.comment()
            if self.i != self.n and self.peek() != '\n': self.fail('Expected line end')

def loads(text):
    if not isinstance(text, str): raise TypeError('Expected str')
    if any(0xd800 <= ord(c) <= 0xdfff for c in text): raise TOMLError('Invalid Unicode scalar')
    return Parser(text).parse()

def main():
    try:
        document = loads(sys.stdin.buffer.read().decode('utf-8', errors='strict'))
        output = json.dumps(document, ensure_ascii=True, separators=(',', ':'))
    except (ValueError, RecursionError, OverflowError) as exc:
        print(str(exc), file=sys.stderr)
        return 1
    print(output)
    return 0
if __name__ == '__main__': sys.exit(main())

