"""Probe (starscream, tracker #81): Federal Farmer letters dated by pamphlet (one look per pamphlet), as Federalist 78-85 are by book date.
Pamphlet dates here are placeholders (one per pamphlet); only the merging matters."""
import sys, runpy
from datetime import date
sys.argv=[sys.argv[1]]
g = runpy.run_path(sys.argv[0], run_name='probe')
ESS=g['ESS']
for i in range(1,19):
    k=f'federal-farmer-{i}'
    ESS[k]= date(1787,11,8) if i<=5 else date(1788,5,2)
for nm,sub in [('b-unit',g['subjects_b']('unit')),('b-section',g['subjects_b']('section'))]:
    st=g['stands'](sub,g['writer_w1'])
    for k in (4,6):
        lo,hi,ch=g['disjoint'](st,k)
        print(nm,k,'all',sum(1 for v in st.values() if v['looks']>=k),'greedy',lo,'upper',hi,'writers',len({c[0] for c in ch}))
