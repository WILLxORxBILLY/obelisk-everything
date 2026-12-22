"""Pure offline successor example. Standard library only. This has no production privileges."""
import sys,json
def resume(expected,packet,request,permit=False):
 # The expected contract is provisioned separately, never chosen by a presented record.
 if not permit:return 'NoPermission'
 if type(packet)!=dict or set(packet)!={'profile','value'}:return 'BadEnvelope'
 if packet['profile']!=expected:return 'WrongEdition'
 code=packet['value']
 if type(code)!=str or len(code)!=3 or set(code)-{'0','1'}:return 'BadRecord'
 if type(request)!=int or request not in range(4):return 'BadRequest'
 # Index bits, high to low: answer, fifth, seventh. Decoder belongs to this software image.
 w=[750,678,744,488,665,657,412,404][int(code,2)]
 return [w,*step(w,request)]
def step(w,j):
 def e(x,y):
  if x>y:x,y=y,x
  return (w>>([0,4,7,9][x]+y-x-1))&1
 if not e(j,j+1):return 0,w
 z=w
 for k in range(5):
  if k in [j,j+1]:continue
  for site,change in [(j,e(j+1,k)),(j+1,e(j,k)^e(j+1,k))]:
   i,h=sorted((site,k));z^=change<<([0,4,7,9][i]+h-i-1)
 return 1,z
if __name__=='__main__':
 expected,packets=json.load(sys.stdin)
 print(json.dumps([[resume(expected,p,j,True) for j in range(4)]for p in packets]))
