from roots import *
r=json.load(open('../discovery-37/routes.json'))
p={v[0] for v in json.load(open('../discovery-37/native/deployment.json'))}
for x in axes:print(x,len(r[str(x)][1]),int(x in p),*(axes.index(t[x]) for t in turns))
