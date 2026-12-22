def repair(name,s):
 if name!='../Derivations/volumes/O':return s
 for x,y in [('b=lceil n/4\nceil-1',r'b=\lceil n/4\rceil-1'),('s=sum S',r's=\sum S'),('sum_{xin S}',r'\sum_{x\in S}'),('(operatorname{rad}',r'(\operatorname{rad}'),('dimoperatorname{rad}',r'\dim\operatorname{rad}'),('sum_ilceillog_2 N_i\nceil',r'\sum_i\lceil\log_2 N_i\rceil'),('lceillog_2prod_i N_i\nceil',r'\lceil\log_2\prod_i N_i\rceil'),('$sum_{b,c}',r'$\sum_{b,c}'),('$prod_i M_i',r'$\prod_i M_i'),('$sum_bprod_i',r'$\sum_b\prod_i')]:
  assert x in s,x
  s=s.replace(x,y)
 return s
