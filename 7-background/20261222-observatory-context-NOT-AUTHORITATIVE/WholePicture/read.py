import json,sys
D=json.load(open('sources.json'))['D']
if __name__=='__main__':
 for arg in sys.argv[1:]:
  k=arg[0];b=arg[1:].split('-');s=int(b[0]);e=int(b[-1])
  for i in range(s,e+1):
   row=D[k][i-1];print('\n'+k+str(i),row['role'],row['s'])
