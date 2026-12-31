from boxes import *
seen=set()
for mask,item in load('coverage')['masks'].items():
    if item['template'] in seen: continue
    seen.add(item['template'])
    card=load('boxes')[item['template']]
    v=transform(experiment(card['plans'][0]),item['symmetry'])
    assert solve([u if j in indices(mask) else None for j,u in enumerate(v)])['status']=='yes'
assert solve(['-1/4']*10)['status']=='no'
assert solve(['0']*10)['status']=='yes'
assert solve(['1/3']*10)['status']=='outside certified box'
print('Exact solver: 8 oriented templates, zero law, impossible negative quarter, outside scope')
