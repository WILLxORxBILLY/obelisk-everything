from .runtime import call,require
from .causal import interventions,fresh,cone,joins
def studies():
 return dict(cycle=fresh(),regular=cone(),odd=cone(1),switch=joins())
def post(a):
 if a.get('op')=='trace':
  from .expression import trace
  r=call(dict(op='audit',room=a['room']))
  require(a['version']==r['version'],'Changed room')
  return trace(r['events'],a['i'],a['through'])
 if a.get('op')=='causal':
  r=call(dict(op='audit',room=a['room']))
  require(a['version']==r['version'],'Changed room')
  return interventions(r['events'])
 return call(a)
