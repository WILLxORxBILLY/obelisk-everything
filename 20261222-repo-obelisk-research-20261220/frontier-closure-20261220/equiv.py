from proof import *
src=(root.parent/'open-probs-filed/P02-c4-helix-paulis-ext/CarbonHelixProbe.lean').read_text().splitlines(True)
deps=[root/'work/lean/Small',root.parent/'frontier-second-pass-20261220/work/lean/Repair']
if 'build' in sys.argv:
 q=root/'OriginalTrie.lean'
 q.write_text('import FinalTail\nset_option maxRecDepth 16384\nopen CarbonHelixStudy\nnamespace Legacy\n'+''.join(src[2678:2712]+src[2798:9382])+'\nend Legacy\n')
 if run('Bridge',q,350,deps):exit(1)
run('Bridge','Equivalence.lean',490,deps)
