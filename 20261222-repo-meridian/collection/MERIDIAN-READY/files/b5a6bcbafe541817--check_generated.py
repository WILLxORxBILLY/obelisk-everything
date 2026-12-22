from toml_parser import loads, TOMLError
count = 0
def check(text, valid, expected=None):
    global count
    try: result = loads(text)
    except TOMLError:
        assert not valid, repr(text)
    else:
        assert valid, repr(text)
        if expected is not None: assert result['x'] == expected, (text, result)
    count += 1
for code in range(128):
    c = chr(code)
    for quote in ('"', "'"):
        if c == quote or (quote == '"' and c == '\\'): continue
        permitted = code == 9 or (code >= 32 and code != 127)
        check('x='+quote+c+quote, permitted)
        multiline = quote*3
        check('x='+multiline+'a'+c+'b'+multiline, permitted or code == 10)
    check('#'+c, code in (9,10) or 32 <= code < 127)
for number in range(-100,101):
    check('x='+str(number), True, {'type':'integer','value':str(number)})
for number in range(101):
    for spelling in (hex(number), oct(number), bin(number)):
        check('x='+spelling, True, {'type':'integer','value':str(number)})
    if number:
        check('x=0'+str(number), False)
for month in range(1,13):
    import calendar
    days = calendar.monthrange(2024,month)[1]
    check('x=2024-%02d-%02d' % (month, days), True)
    check('x=2024-%02d-%02d' % (month, days+1), False)
for h in range(25):
    for m in (0,59,60):
        for sec in (0,59,60):
            check('x=%02d:%02d:%02d' % (h,m,sec), h<24 and m<60 and sec<60)
for escape in ['e','x00','u123','uGGGG','UFFFFFFFF','uDFFF']:
    check('x="\\'+escape+'"', False)
for code in [0,9,10,13,31,127,0x80,0xFFFF,0x10000,0x10FFFF]:
    check('x="\\U%08X"'%code, True, {'type':'string','value':chr(code)})
print('Passed', count, 'generated lexical and scalar checks')

