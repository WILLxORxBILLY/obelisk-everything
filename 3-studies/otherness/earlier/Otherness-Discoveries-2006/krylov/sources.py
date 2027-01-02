"""Write hashes and line pointers for pinned inputs. Fetch nothing."""
import hashlib, subprocess, sys
rev='996aee5510195f25c271736a74e0aa4a9e0d9e0d'
sources={
    'core/Obelisk/Readings/ProductChannel.lean':'62-68,311-325,520-591',
    'core/Obelisk/Readings/ConeReductions.lean':'1119-1151',
    'ObeliskV6/Analysis/KrylovPBH.lean':'49-77,421-425,469-519,552-618,708-722',
    'ObeliskV6/Analysis/KrylovPBHSmall.lean':'sheetsDisjoint_three,four',
    'ObeliskV6/Analysis/KrylovPBHCert.lean':'70-77,182-219,242-296,350-364',
    'OPEN.md':'2098-2127',
    'engine/arena/certs/s2/REPORT.md':'1-31',
    'engine/arena/README.md':'8-20'
}
for name in ['Five','Six','Seven','Eight','Nine','Ten']:
    sources['ObeliskV6/Analysis/KrylovPBHCert'+name+'.lean']='all'
print('commit\tpath\tlines_or_symbol\tgit_blob\tbytes\tsha256')
for path,lines in sources.items():
    raw=subprocess.check_output(['git','-C',sys.argv[1],'show',rev+':'+path])
    h=hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()
    print(rev,path,lines,h,len(raw),hashlib.sha256(raw).hexdigest(),sep='\t')
