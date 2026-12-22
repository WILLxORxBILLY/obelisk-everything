from verify import *
d=json.load(open('downloads/extended.json'))
assert all(verify(k)and not verify(k)['errors']for k in d)
s=['# Last additions to the reading']+[Path('notes/'+k+'.md').read_text()for k in d]+[Path(p+'.md').read_text()for p in ['Return','Acquisition']]
Path('history/annex').write_text('\n\n'.join(s))
print(len(pages('annex')),len(d),sum(len(pages(k))for k in d))
