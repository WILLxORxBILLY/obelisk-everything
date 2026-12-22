import json,sys
for code in sys.argv[1:]:
 t=json.load(open(f'source/{code[0]}.json'))[int(code[1:])-1]
 print('>>>',code)
 for r in t:
  if r['role']=='A' or not any(i['role']=='A' for i in t):print(r['text'])
