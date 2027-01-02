from proof import *
p=next(root.parent.glob('em-p2-c*/CarbonHelixProbe.lean'))
q=root/'work/repairs/HelixTail.lean'
q.write_text('import HelixPrefix\nset_option autoImplicit false\nset_option maxRecDepth 16384\nnamespace CarbonHelixStudy\nopen Obelisk Obelisk.BinarySign\n'+''.join(p.read_text().splitlines(True)[2400:]))
if any(x['file']=='HelixPrefix.lean' and x['Lean exit']=='0' for x in csv.DictReader(open('Proofs.csv'))):run('Repair',q,480)
else:print('no successful prefix')
