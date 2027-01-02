from source import *
from verify import verify
D.update(json.load(open("downloads/extra.json")))
assert all(verify(k)and not verify(k)['errors']for k in D)
texts=['# Fresh reviews of the entire source roster']
for k in D:
 s=P(f'notes/{k}.md').read_text()
 texts.append(re.sub('(?m)^(Pages|Supplement) [a-fA-F0-9 .,·-]+$','',s))
for p in ['Downloads.md','Review.md','Integration.md','Duties.md','Verification.md','../house-29203/Grand-Plan.md','../GrandFinal/Report.md','../GrandFinal/Language.md','../GrandFinal/House.md']:
 texts.append(P(p).read_text())
P('history/weave').write_text('\n\n'.join(texts))
