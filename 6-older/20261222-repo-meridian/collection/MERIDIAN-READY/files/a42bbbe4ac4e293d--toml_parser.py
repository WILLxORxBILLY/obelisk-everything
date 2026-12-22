import sys, re, json, datetime as dt

class ParseError(ValueError): pass
class Table(dict):
    def __init__(self, defined=False, dotted=False):
        super().__init__()
        self.defined, self.dotted, self.frozen = defined, dotted, False
class TableArray(list): pass

def scalar(kind, value): return {'type':kind, 'value':value}

class Parser:
    def __init__(self, source):
        self.s = source.replace('\r\n','\n')
        self.i, self.n = 0, len(self.s)
        self.root = Table(defined=True)
        self.current = self.root
    def error(self, msg='Invalid TOML'):
        raise ParseError(msg + ' at line ' + str(self.s.count('\n',0,self.i)+1))
    def peek(self): return self.s[self.i:self.i+1]
    def ws(self):
        while self.i < self.n and self.s[self.i] in ' \t': self.i += 1
    def comment(self):
        if self.peek() == '#':
            while self.i < self.n and self.s[self.i] != '\n':
                c = ord(self.s[self.i])
                if (c < 32 and c != 9) or c == 127: self.error('Control in comment')
                self.i += 1
    def array_ws(self):
        while True:
            self.ws(); self.comment()
            if self.peek() != '\n': return
            self.i += 1
    def expect(self, text):
        if not self.s.startswith(text,self.i): self.error('Expected '+repr(text))
        self.i += len(text)
    def string(self, key=False):
        quote = self.peek()
        multi = not key and self.s.startswith(quote*3,self.i)
        self.i += 3 if multi else 1
        if multi and self.peek() == '\n': self.i += 1
        out = []
        while self.i < self.n:
            ch = self.s[self.i]
            if ch == quote:
                if not multi:
                    self.i += 1
                    return ''.join(out)
                end = self.i
                while end < self.n and self.s[end] == quote: end += 1
                count = end-self.i
                if count >= 3:
                    if count > 5: self.error('Too many closing quotes')
                    out.append(quote*(count-3)); self.i=end
                    return ''.join(out)
                out.append(quote*count); self.i=end
                continue
            if ch == '\\' and quote == '"':
                self.i += 1
                if multi and self.peek() in (' ','\t','\n'):
                    self.ws()
                    if self.peek() != '\n': self.error('Invalid continuation')
                    self.i += 1
                    while self.i < self.n and self.s[self.i] in ' \t\n': self.i += 1
                    continue
                esc = self.peek()
                escapes = {'b':'\b','t':'\t','n':'\n','f':'\f','r':'\r','"':'"','\\':'\\'}
                if esc in escapes:
                    out.append(escapes[esc]); self.i += 1
                elif esc in ('u','U'):
                    self.i += 1
                    size = 4 if esc == 'u' else 8
                    digits = self.s[self.i:self.i+size]
                    if len(digits)!=size or not re.fullmatch('[0-9a-fA-F]+',digits): self.error('Invalid Unicode escape')
                    value = int(digits,16)
                    if value > 0x10ffff or 0xd800 <= value <= 0xdfff: self.error('Invalid Unicode scalar')
                    out.append(chr(value)); self.i += size
                else: self.error('Invalid escape')
                continue
            code = ord(ch)
            if (code < 32 and ch != '\t' and not (multi and ch == '\n')) or code == 127: self.error('Control in string')
            out.append(ch); self.i += 1
        self.error('Unterminated string')
    def key(self):
        parts=[]
        while True:
            self.ws()
            if self.peek() in ('"',"'"): parts.append(self.string(key=True))
            else:
                m = re.match(r'[A-Za-z0-9_-]+',self.s[self.i:])
                if not m: self.error('Expected key')
                parts.append(m.group()); self.i += len(m.group())
            self.ws()
            if self.peek() != '.': return parts
            self.i += 1
    def descend(self, table, part, dotted=False):
        if table.frozen: self.error('Cannot extend inline table')
        if part not in table: table[part]=Table(dotted=dotted)
        child=table[part]
        if isinstance(child,TableArray): child=child[-1]
        if not isinstance(child,Table) or child.frozen: self.error('Not an extensible table')
        if dotted:
            if child.defined: self.error('Cannot redefine explicit table with dotted key')
            child.dotted=True
        return child
    def assign(self, table, parts, value):
        for part in parts[:-1]: table=self.descend(table,part,dotted=True)
        if table.frozen or parts[-1] in table: self.error('Duplicate key')
        table[parts[-1]]=value
    def freeze(self,value):
        if isinstance(value,Table):
            value.frozen=True
            for child in value.values(): self.freeze(child)
        elif isinstance(value,list):
            for child in value: self.freeze(child)
    def value(self):
        ch=self.peek()
        if ch in ('"',"'"): return scalar('string',self.string())
        if ch == '[':
            self.i += 1; result=[]; self.array_ws()
            if self.peek()==']': self.i+=1; return result
            while True:
                result.append(self.value()); self.array_ws()
                if self.peek()==']': self.i+=1; return result
                self.expect(','); self.array_ws()
                if self.peek()==']': self.i+=1; return result
        if ch == '{':
            self.i+=1; table=Table(); self.ws()
            if self.peek()=='}':
                self.i+=1; self.freeze(table); return table
            while True:
                parts=self.key(); self.expect('='); self.ws()
                self.assign(table,parts,self.value()); self.ws()
                if self.peek()=='}':
                    self.i+=1; self.freeze(table); return table
                self.expect(','); self.ws()
        start=self.i
        while self.i < self.n and self.s[self.i] not in ',]}#\n': self.i+=1
        return self.atom(self.s[start:self.i].rstrip(' \t'))
    def atom(self,token):
        if token in ('true','false'): return scalar('bool',token)
        date=r'[0-9]{4}-[0-9]{2}-[0-9]{2}'
        time=r'[0-9]{2}:[0-9]{2}:[0-9]{2}(?:\.[0-9]+)?'
        offset=r'(?:[Zz]|[+-][0-9]{2}:[0-9]{2})'
        if re.fullmatch(date+r'[Tt ]'+time+'(?:'+offset+')?',token):
            normalized=token[:10]+'T'+token[11:]
            if normalized.endswith('z'): normalized=normalized[:-1]+'Z'
            if re.search(r'[+-][0-9]{2}:[0-9]{2}$',normalized):
                if int(normalized[-2:])>59 or int(normalized[-5:-3])>23: self.error('Invalid offset')
            try: parsed=dt.datetime.fromisoformat(normalized)
            except ValueError: self.error('Invalid datetime')
            return scalar('datetime' if parsed.tzinfo is not None else 'datetime-local',normalized)
        if re.fullmatch(date,token):
            try: dt.date.fromisoformat(token)
            except ValueError: self.error('Invalid date')
            return scalar('date-local',token)
        if re.fullmatch(time,token):
            try: dt.time.fromisoformat(token)
            except ValueError: self.error('Invalid time')
            return scalar('time-local',token)
        decimal=r'(?:0|[1-9](?:_?[0-9])*)'
        if re.fullmatch(r'[+-]?'+decimal,token): return scalar('integer',str(int(token.replace('_',''))))
        for prefix,digits,base in [('0x','[0-9a-fA-F]',16),('0o','[0-7]',8),('0b','[01]',2)]:
            if re.fullmatch(prefix+digits+'(?:_?'+digits+')*',token): return scalar('integer',str(int(token.replace('_',''),base)))
        digits=r'[0-9](?:_?[0-9])*'
        exponent=r'[eE][+-]?'+digits
        pattern=r'[+-]?'+decimal+r'(?:\.'+digits+'(?:'+exponent+')?|'+exponent+')'
        if re.fullmatch(pattern,token) or re.fullmatch(r'[+-]?(?:inf|nan)',token):
            return scalar('float',repr(float(token.replace('_',''))))
        self.error('Invalid value '+repr(token))
    def header(self):
        self.i+=1; array=self.peek()=='['
        if array: self.i+=1
        parts=self.key(); self.expect(']]' if array else ']')
        table=self.root
        for part in parts[:-1]: table=self.descend(table,part)
        name=parts[-1]
        if table.frozen: self.error('Cannot extend inline table')
        if array:
            if name not in table: table[name]=TableArray()
            if not isinstance(table[name],TableArray): self.error('Conflicting array table')
            child=Table(defined=True); table[name].append(child)
        else:
            if name not in table: table[name]=Table()
            child=table[name]
            if not isinstance(child,Table) or child.defined or child.dotted or child.frozen: self.error('Table redefinition')
            child.defined=True
        self.current=child
    def parse(self):
        while self.i < self.n:
            self.ws()
            if self.peek()=='#': self.comment()
            elif self.peek() not in ('','\n'):
                if self.peek()=='[': self.header()
                else:
                    parts=self.key(); self.expect('='); self.ws()
                    self.assign(self.current,parts,self.value())
                self.ws(); self.comment()
            if self.i==self.n: break
            self.expect('\n')
        return self.root

def loads(source): return Parser(source).parse()
def main():
    try:
        source=sys.stdin.buffer.read().decode('utf-8',errors='strict')
        result=loads(source)
        output=json.dumps(result,ensure_ascii=True,separators=(',',':'),allow_nan=False)
    except (ValueError,RecursionError,OverflowError) as exc:
        print(str(exc),file=sys.stderr); return 1
    sys.stdout.write(output+'\n'); return 0
if __name__=='__main__': sys.exit(main())
