import re,sys
s=open(sys.argv[1]).read(); ab=len(sys.argv)>2
for e in re.findall(r'<entry>(.*?)</entry>',s,re.S):
    g=lambda p:re.sub(r'\s+',' ',(re.search(p,e,re.S) or [0,''])[1])
    print('##',g(r'<id>.*?abs/(.*?)</id>'),g(r'<published>(.{10})'),g(r'<title>(.*?)</title>'),'|',', '.join(re.findall(r'<name>(.*?)</name>',e))[:110],'|',g(r'journal_ref[^>]*>(.*?)<'),'|',g(r'arxiv:comment[^>]*>(.*?)<')[:80])
    if ab: print('   ',g(r'<summary>(.*?)</summary>'))
