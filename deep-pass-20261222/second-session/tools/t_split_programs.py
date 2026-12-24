#!/usr/bin/env python3
"""PROGRAMS.md has passed 1 MB with its table of sources. Put the table into PROGRAMS-SOURCES.md, as for the thread.
usage: python3 -I t_split_programs.py   (last step, after t_final5.py has written PROGRAMS.md)"""
R='/home/user/obelisk-everything/deep-pass-20261222/second-session'
t=open(R+'/PROGRAMS.md',encoding='utf8').read()
k=t.find('\n## Sources\n')
if k<0 or 'PROGRAMS-SOURCES.md' in t[k:k+400]: print('nothing to split'); raise SystemExit
body=t[:k].rstrip()+'\n\n## Sources\n\nThe table of every id cited above is a file of its own: `PROGRAMS-SOURCES.md` (file, line, date and exact words of each record).\n'
open(R+'/PROGRAMS-SOURCES.md','w',encoding='utf8').write('# Sources of `PROGRAMS.md`\n\nAgent-written, second deep-pass session. Every id that `PROGRAMS.md` cites.\n'+t[k:])
open(R+'/PROGRAMS.md','w',encoding='utf8').write(body)
print('PROGRAMS.md', len(body.encode()), 'bytes | PROGRAMS-SOURCES.md', len(t[k:].encode()), 'bytes')
