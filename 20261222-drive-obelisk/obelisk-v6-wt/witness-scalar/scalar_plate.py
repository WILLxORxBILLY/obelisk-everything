#!/usr/bin/env python3
"""Draw every directed permutation root, without raster files or third-party packages."""
import sys
sys.dont_write_bytecode = True
from html import escape
from itertools import permutations
from math import hypot
from pathlib import Path
from random import Random
from gate_check import F, B, E, J, add, root, commutes, compose, d

X, Z = add(2), root(0, 1)
roots = {p for p in permutations(E) if compose(p, p) == J}
places = [('I',1,2),('P',3,2),('Q',1,3),('R',2,1),('S',2,3),('U',3,1)]
classes = {(True,True):('BOTH','#6FF3CC'), (True,False):('X ONLY','#FCC074'),
           (False,True):('Z ONLY','#C9ACFF'), (False,False):('NEITHER','#93BAE7')}
paper,muted = '#F0F5FD','#AFBFD1'
sans,mono,serif = 'Avenir Next, Arial, sans-serif','Menlo, monospace','Georgia, serif'
out = []
put = out.append
put('''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img" aria-labelledby="title desc">
<title id="title">The Two Orientations Theorem</title>
<desc id="desc">All twelve square roots of the partner reversal on eight witnesses. Exactly I and its inverse commute with both gates. Each panel compares a forward permutation with its reverse. Each of their two planes is a four-cycle.</desc>
<defs>
 <radialGradient id="space" cx="15%" cy="20%" r="96%"><stop stop-color="#113340"/><stop offset=".53" stop-color="#0B1629"/><stop offset="1" stop-color="#060F20"/></radialGradient>
 <linearGradient id="panel" x2=".85" y2="1"><stop stop-color="#12233A"/><stop offset="1" stop-color="#0B172A"/></linearGradient>
 <linearGradient id="primary" x2="1" y2=".7"><stop stop-color="#14403F"/><stop offset="1" stop-color="#0D2530"/></linearGradient>
 <radialGradient id="halo"><stop stop-color="#64FFE0" stop-opacity=".19"/><stop offset="1" stop-color="#64FFE0" stop-opacity="0"/></radialGradient>
</defs>
<rect width="1800" height="1125" fill="url(#space)"/>''')

def txt(x,y,text,size,col=paper,family=sans,anchor='start',bold=500,spacing=0,ital=False):
    style = 'italic' if ital else 'normal'
    put(f'<text xml:space="preserve" style="white-space:pre" x="{x}" y="{y}" fill="{col}" font-family="{family}" font-weight="{bold}" font-size="{size}" font-style="{style}" text-anchor="{anchor}" letter-spacing="{spacing}">{escape(str(text))}</text>')

def line(x,y,X,Y,color,width=1,opacity=1,dash='none'):
    put(f'<path d="M{x} {y} L{X} {Y}" stroke="{color}" stroke-width="{width}" opacity="{opacity}" stroke-dasharray="{dash}"/>')

def rect(x,y,w,h,fill,stroke,sw=1,r=6,so=1):
    put(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}" stroke-opacity="{so}"/>')

rng = Random(2312)
for j in range(690):
    x,y = rng.randrange(1800),rng.randrange(1125)
    put(f'<circle cx="{x}" cy="{y}" r="{rng.choice([0.5,0.6,0.9,1.15])}" fill="#DFEDFF" opacity="{rng.uniform(.11,.45):.2f}"/>')
for x,y in [(778,45),(1020,98),(1744,173),(39,955),(1769,1024)]:
    line(x-5,y,x+5,y,paper,.8,.65)
    line(x,y-5,x,y+5,paper,.8,.65)
txt(60,49,'OBELISK    /    WITNESS ALGEBRA',16,'#87DBD2',mono,spacing=2.2)
txt(58,120,'The Two Orientations Theorem',61,paper,serif,bold=400,spacing=-1.2)
txt(60,167,'Of the twelve square roots of the partner swap J, exactly I and its inverse commute with both X and Z.',23)
txt(1100,49,'ROOTS BY COMMUTING GATE',15,muted,mono,spacing=1.7)
for j,(key,(category,c)) in enumerate(classes.items()):
    n=sum((commutes(p,X),commutes(p,Z))==key for p in roots)
    x=1100+164*j
    if j: line(x-19,69,x-19,122,muted,1,.38)
    txt(x,115,str(n),51,c,serif)
    txt(x+41,109,category,15,c,mono,bold=700)
line(60,192,1740,192,muted,1,.37)

def arrow(a,b,color):
    x,y=a
    u,v=b
    length=hypot(u-x,v-y)
    dx,dy=(u-x)/length,(v-y)/length
    line(x,y,u,v,color,2.35,.95)
    # A directional chevron at the midspan keeps the witness labels unobscured.
    cx,cy=(x+u)/2+8*dx,(y+v)/2+8*dy
    put(f'<path d="M{cx:.2f} {cy:.2f} l{-16*dx-6*dy:.2f} {-16*dy+6*dx:.2f} l{4*dx+6*dy:.2f} {4*dy-6*dx:.2f} l{-4*dx+6*dy:.2f} {-4*dy-6*dx:.2f} Z" fill="{color}"/>')

def xyz(pos,level):
    # Parallel projection of two squares, with paired witnesses on opposite corners.
    i,j = ((0,0),(1,0),(1,1),(0,1))[pos]
    return (99*(i-.5)+69*(j-.5)+16*(level-.5),-34*(i-.5)+44*(j-.5)+108*(level-.5))

def diagram(cx,cy,p,u,color,name):
    # Use identical node positions for each inverse pair and for a shared translation u.
    # T changes the two low bits by u. Opposite corners change by d alone.
    other=min(i for i in (1,2,3) if i!=u)
    nodes = {}
    for layer,base in enumerate((0,other)):
        for pos,i in enumerate((base,base^u,base^4,base^u^4)):
            nodes[i] = xyz(pos,layer)
    assert set(nodes)==set(E)
    assert all(F[i]^d==F[J[i]] and J[i]==(i^4) for i in E)
    edge_lengths = {(99,34), (69,44)}
    assert all(tuple(abs(x-y) for x,y in zip(nodes[i],nodes[p[i]])) in edge_lengths for i in E)
    assert all(compose(p,p)[i]==J[i] for i in E)
    put(f'<g transform="translate({cx} {cy})"><title>{name} — '+' · '.join(f'{F[i]:04b} → {F[p[i]]:04b}' for i in E)+'</title>')
    for i in range(4):
        line(*xyz(i,0),*xyz(i,1),color,1,.28,'3 5')
    for j in (0,1):
        pts = ' '.join(f'{x},{y}' for x,y in [xyz(i,j) for i in range(4)])
        put(f'<polygon points="{pts}" fill="{color}" fill-opacity=".065"/>')
        yy=108*(j-.5)
        xx=16*(j-.5)
        line(xx-4,yy,xx+4,yy,color,.9,.52)
        line(xx,yy-4,xx,yy+4,color,.9,.52)
    for i in E: arrow(nodes[i],nodes[p[i]],color)
    for i,(x,y) in nodes.items():
        rect(x-24,y-12,48,24,'#071524',color,1,4,.76)
        txt(x,y+5,f'{F[i]:04b}',15,paper,mono,'middle')
    put('</g>')

plotted = set()
for j,(name,u,v) in enumerate(places):
    x=60+(j%3)*566
    y=215+(j//3)*357
    p=root(u,v)
    inv=compose(p,J)
    assert compose(p,inv)==E and compose(inv,p)==E
    plotted.update((p,inv))
    key=commutes(p,X),commutes(p,Z)
    category,col=classes[key]
    focus=all(key)
    put(f'<g transform="translate({x} {y})">')
    rect(0,0,548,338,'url(#primary)' if focus else 'url(#panel)',col,2 if focus else 1,10,.92 if focus else .38)
    if focus: put('<ellipse cx="274" cy="190" rx="264" ry="150" fill="url(#halo)"/>')
    txt(20,31,('X AND Z' if focus else category),16,col,mono,bold=700,spacing=1.2)
    txt(526,31,f'u = {u:04b}   v = {v:04b}',16,paper,mono,'end')
    line(18,48,530,48,col,1,.3)
    line(274,62,274,318,col,1,.23)
    for k,q in enumerate((p,inv)):
        xx=137+274*k
        txt(xx-(6 if k else 0),83,name,31,col,serif,'middle',bold=500,ital=True)
        if k: txt(xx+8,70,'−1',16,col,mono)
        diagram(xx,211,q,u,col,name+(' inverse' if k else ''))
    put('</g>')
assert plotted == roots and len(roots)==12
line(60,937,1740,937,muted,1,.38)
for x,title in [(60,'01   THE EIGHT WITNESSES'),(645,'02   THE TWO GATES'),(1180,'03   THE TWELVE ROOTS')]:
    txt(x,972,title,15,'#88D8CF',mono,bold=600,spacing=1.2)
txt(60,1009,'d = 1000      a = 0010      b = 0001',18,paper,mono)
txt(60,1044,'B(s,t) = s₁t₂ + s₂t₁ + s₃t₄ + s₄t₃',21,paper)
txt(60,1078,'Each label t satisfies B(d,t) = 1. Sums use XOR.',19,muted)
txt(645,1009,'X(t) = t + a      Z(t) = t + B(t,b)d',18,paper,mono)
txt(645,1044,'J(t) = t + d     R = XZ     I = T(b,a)',20,paper)
txt(645,1078,'Two arrows always lead to the partner J(t).',19,muted)
txt(1180,1009,'T(u,v)(t) = t + u + B(t,v)d',18,paper,mono)
txt(1180,1044,'Left and right show T and its inverse. Both square to J.',19,paper)
txt(1180,1078,'Planes separate cycles. Dashed lines guide the eye.',19,muted)
put('</svg>')
Path(__file__).with_name('scalar-plate.svg').write_text('\n'.join(out), encoding='utf-8')
