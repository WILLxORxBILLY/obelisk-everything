import networkx as nx,subprocess as sp,os,sys
n=int(sys.argv[1])
def emit(g):
 print(nx.to_graph6_bytes(g,header=False).decode().strip())
for k,m in ([(11,10),(11,11),(12,11)] if n==11 else [(13,12)]):
 for row in sp.check_output([os.environ['GENG'],'-cq',str(k),f'{m}:{m}']).splitlines():
  E=list(nx.from_graph6_bytes(row).edges())
  for w in ([E] if len(E)==n else [E+[e] for e in E]):
   g=nx.empty_graph(n)
   for i in range(n):
    for j in range(i):
     if len(set(w[i])&set(w[j]))==1:g.add_edge(i,j)
   emit(g)
if n==12:
 g=nx.cycle_graph(11)
 g.add_edge(11,0);emit(g)
 g.add_edge(11,2);emit(g)
