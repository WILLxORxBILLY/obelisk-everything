"""Retain the exact data, definitions and theorem types. Change only proof terms."""
import re
def proofs(source):
    bodies={}
    def cache(m):
        line=m[0];i=m[1]
        data=tuple(re.search('def '+v+'_'+i+'_list .*',source)[0].split(':=',1)[1] for v in ('fw','fq'))
        if data in bodies:return line.replace('by decide',bodies[data])
        bodies[data]='j_'+i+'_force_checked'
        return line
    s=re.sub(r'theorem j_(\d+)_force_checked .*:= by decide',cache,source)
    return s.replace(' rfl (by decide) ((fibre_iff',' (by decide +kernel) (by decide) ((fibre_iff').replace(':= by decide\n',':= by decide +kernel\n')
if __name__=='__main__':
    import sys
    print(proofs(sys.stdin.read()),end='')
