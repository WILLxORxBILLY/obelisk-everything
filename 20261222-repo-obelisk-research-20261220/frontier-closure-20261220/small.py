from proof import *
a=root.parent/'frontier-second-pass-20261220/work'
p=root/'FinalTail.lean'
p.write_text((a/'repairs/HelixRepaired.lean').read_text().replace('List.nil_reverse','List.reverse_nil'))
run('Small',p,900,[a/'lean/Repair'])
