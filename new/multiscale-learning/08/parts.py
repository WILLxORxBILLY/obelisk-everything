"""Grouped fitted values and counts per assembly and per instrument."""
import csv
from collections import defaultdict
with open('BOM.csv','w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['board','per_board','total','part_or_value','package_or_use','references_per_board'])
    for u,count in [('Cell',7),('Mesh',1)]:
        w.writerow([u,1,count,'VIII Rev C','FR4 2-layer ENIG 1.6mm 2oz/side','PCB'])
        parts=defaultdict(list)
        pins=list(csv.DictReader(open(u+'/pins.csv')))
        for a in pins:
            if a['pin']!='1':continue
            ref=a['ref']
            v=a['part']
            name={'TQ2-L2-5V':'Panasonic TQ2-L2-5V ATQ229','IRLZ44N':'Infineon IRLZ44NPbF',
              'LM4040-2.5':'TI LM4040AIZ-2.5/NOPB','1N4148':'Vishay 1N4148','WP710A10LID':'Kingbright WP710A10LID'}.get(v,v)
            role=a['function']
            if ref.startswith('J'):
                size=sum(t['ref']==ref for t in pins)
                name='2.54 mm vertical header'
                role='1x2' if v=='DC' else '2x'+str(size//2)
            if v.startswith(('SN74','LM393')):name='TI '+v
            if ref.startswith('R') and u=='Cell' and int(ref[1:])>=13:role='RES 0.05%'
            parts[name,role].append(ref)
        for (name,role),refs in parts.items():w.writerow([u,len(refs),count*len(refs),name,role,' '.join(refs)])
    w.writerow(['kit',7,7,'2x5 straight female-female 10 conductor','signal links','Mesh J1-J7 to Cell J1'])
    w.writerow(['kit',8,8,'1x2 DC harness','common supply star','Mesh J8 and Cell J2'])
    w.writerow(['kit',1,1,'2.54 mm jumper','optional for live service','J9'])
