import json,sys
for line in open(sys.argv[1]):
    r=json.loads(line); a=r['args']
    lab="%s th=%s E0=%s ao=%s"%(a.get('pull','both'),a['theta'],a['E0'],a.get('always_on',False))
    print(lab, 'thalf=%.4f'%r['thalf'] if r['thalf'] else None)
    print('  share', [round(o['share'],4) for o in r['out'].values()])
    print('  Mcore', [round(o['Mcore'],4) for o in r['out'].values()])
    print('  U', [o['U'] for o in r['out'].values()], 'u00', [round(o['u00'],4) for o in r['out'].values()])
