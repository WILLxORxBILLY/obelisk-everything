from source import *
fs=collections.defaultdict(list)
for x in read('Files.csv'):fs[x['id']].append(x)
logs=collections.defaultdict(list)
for x in read('Logs.csv'):logs[x['id']].append(x)
def main(r):
 return next((x for x in r if x['excerpt'] and Path(x['source']).suffix in ['.md','.tex']),next((x for x in r if x['names']),r[0]))
if __name__=='__main__':
 for k,r in fs.items():
  x=main(r);t=' '.join(x['heading'].split(' • ')[:1]) or x['names'] or x['excerpt']
  print(k, t[:63] or dirs[int(k[1:])-1]['folder'], '='+x['first'] if x['first']!=k else '')
