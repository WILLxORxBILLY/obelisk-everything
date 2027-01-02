"""KiCad 9 through-hole board from the physical pin plan and checked routes."""
from design import *
from uuid import uuid5,NAMESPACE_URL
def uid(*xs):return str(uuid5(NAMESPACE_URL,'obelisk-viii/'+str(xs)))
def xy(x,y):return f'{1.27*x:.4f} {1.27*y:.4f}'
def stroke(w):return f'(stroke (width {w}) (type default))'
def font(h=1):return f'(effects (font (size {h} {h})(thickness {max(.15,round(h*.16,2))})))'
def fp(ref,r,ids,library=False):
    m=r['model']
    x,y=r['x'],r['y']
    value=r['value']
    name=m if library else 'Obelisk:'+m
    out=[f'(footprint "{name}"']
    if library:out+=['(version 20241229)(generator "pcbnew")']
    out+=['(layer "F.Cu")']
    if not library:out+=[f'(uuid "{uid("fp",ref)}")(at {xy(x,y)})']
    out+=[f'(property "Reference" "{ref if not library else "REF**"}" (at 0 -2 0)(layer "F.Fab")(hide yes){font()})',
          f'(property "Value" "{value if not library else m}" (at 0 2 0)(layer "F.Fab")(hide yes){font()})']
    if not library:out+=[f'(path "/{uid("sch",ref)}")']
    out+=['(attr through_hole)']
    def line(a,b,c,d,w=.17):
        out.append(f'(fp_line(start {xy(a,b)})(end {xy(c,d)}){stroke(w)}(layer "F.SilkS"))')
    def rect(a,b,c,d,court=False):
        layer='F.CrtYd' if court else 'F.SilkS'
        out.append(f'(fp_rect(start {xy(a,b)})(end {xy(c,d)}){stroke(.05 if court else .16)}(fill none)(layer "{layer}"))')
    def txt(a,b,h=.92):
        if not library:out.append(f'(fp_text user "{ref}" (at {xy(a,b)} 0)(layer "F.SilkS"){font(h)})')
    if m.startswith('DIP'):
        width=12 if m=='DIP40' else 6
        h=int(m[3:])-2
        rect(-1,-1.55,width+1,h+1.55)
        rect(-1.35,-1.9,width+1.35,h+1.9,True)
        line(width/2-1,-1.1,width/2+1,-1.1,.5)
        txt(width/2,h/2)
    if m=='FILM':
        rect(-2.5,-1.95,6.5,1.95)
        rect(-2.75,-2.2,6.75,2.2,True)
        txt(2,0)
    if m=='MOS':
        rect(-2.3,-2.9,6.3,1.5)
        line(-2,-2.35,6,-2.35,.55)
        rect(-2.6,-3.2,6.6,1.8,True)
        txt(2,-1.32)
    if m=='REF':
        rect(-1,-1.8,5,1.8)
        rect(-1.3,-2,5.3,2,True)
        line(.1,1.4,3.9,1.4,.43)
        txt(2,2.8)
    if m=='XTAL':
        rect(-2.45,-1.85,6.45,1.85)
        rect(-2.65,-2.1,6.65,2.1,True)
        txt(2,0)
    if m in ('CAP','BULK'):
        k=2.1 if m=='CAP' else 2.7
        rect(1-k,-1.05 if m=='CAP' else -k,1+k,1.05 if m=='CAP' else k)
        yy=1.34 if m=='CAP' else k+.23
        rect(.77-k,-yy,1.23+k,yy,True)
        txt(1,yy+.81)
    if m=='TQ':
        rect(-1.78,-6.79,9.78,.79)
        rect(-2.05,-7.1,10.05,1.1,True)
        line(-1.35,-5.65,-1.35,-.35,.6)
        if not library:out.append(f'(fp_text user "TQ2-L2-5V" (at {xy(4,-3)} 0)(layer "F.SilkS"){font(.92)})')
    if m.startswith('H'):
        w,h=map(int,m[1:].split('_'))
        rect(-1,-1,2*w-1,2*h-1)
        rect(-1.25,-1.25,2*w-.75,2*h-.75,True)
    if m in ('DIO','RES','TVS'):
        cx,dx,dy={'DIO':(4,1.9,.86),'RES':(4,2.58,1.15),'TVS':(5,3,1.45)}[m]
        rect(cx-dx,-dy,cx+dx,dy)
        rect(-1,-dy-.21,cx*2+1,dy+.21,True)
        line(.87,0,cx-dx,0)
        line(cx+dx,0,cx*2-.87,0)
        if m=='DIO':line(2.55,-.78,2.55,.78,.46)
        txt(cx+.26 if m=='DIO' else cx,0)
    if m=='LED':
        out.append(f'(fp_circle(center 1.27 0)(end 3.79 0){stroke(.16)}(fill none)(layer "F.SilkS"))')
        line(-1.18,-1.13,-1.18,1.13,.32)
        rect(-1.44,-2.25,3.26,2.25,True)
        txt(-2.9,0)
    for i,(px,py,n) in r['pads'].items():
        shape='rect' if i==1 and m not in ('TVS','RES') else 'circle'
        net='' if library else f'(net {ids[n]} "{n}")(pintype "passive")'
        drill=1 if m in ('TQ','REF') or m.startswith('DIP') else 1.35 if m=='MOS' else 1.2 if m=='LED' else 1.1 if m=='TVS' or m.startswith('H') else .9
        out.append(f'(pad "{i}" thru_hole {shape} (at {xy(px-x,py-y)})(size 1.7 1.7)(drill {drill})(layers "*.Cu" "*.Mask"){net})')
    return '\n'.join(out+[')'])
def build():
    root=Path('Obelisk.pretty')
    root.mkdir(exist_ok=True)
    for ref,r in parts.items():
        for i,(x,y,n) in r["pads"].items():
            if n.startswith("NC") and "_" in n or n in ("TA","TB"):
                r["pads"][i]=(x,y,f"unconnected-({ref}-Pad{i})")
    ids={n:i+1 for i,n in enumerate(sorted({z[2] for r in parts.values() for z in r['pads'].values()}))}
    board=['''(kicad_pcb(version 20241229)(generator "pcbnew")
(general(thickness 1.6))(paper "A4")
(layers (0 "F.Cu" signal)(2 "B.Cu" signal)(5 "F.SilkS" user "F.Silkscreen")(7 "B.SilkS" user "B.Silkscreen")(1 "F.Mask" user)(3 "B.Mask" user)(25 "Edge.Cuts" user)(31 "F.CrtYd" user "F.Courtyard")(35 "F.Fab" user))
(setup
(stackup
(layer "F.SilkS" (type "Top Silk Screen"))
(layer "F.Mask" (type "Top Solder Mask")(thickness 0.01))
(layer "F.Cu" (type "copper")(thickness 0.07))
(layer "dielectric 1" (type "core")(thickness 1.44)(material "FR4")(epsilon_r 4.5)(loss_tangent 0.02))
(layer "B.Cu" (type "copper")(thickness 0.07))
(layer "B.Mask" (type "Bottom Solder Mask")(thickness 0.01))
(layer "B.SilkS" (type "Bottom Silk Screen"))
(copper_finish "ENIG")(dielectric_constraints no))
(pad_to_mask_clearance 0.05)(tenting front back))
(net 0 "")''']
    board.extend(f'(net {i} "{n}")' for n,i in ids.items())
    board.append(f'(gr_rect(start 0 0)(end {xy(W,H)}){stroke(.05)}(fill no)(layer "Edge.Cuts"))')
    for ref,r in parts.items():
        board.append(fp(ref,r,ids))
        (root/(r['model']+'.kicad_mod')).write_text(fp(ref,r,ids,True)+'\n')
    for i,(x,y) in enumerate(holes):
        board.append(f'(footprint "M3"(layer "F.Cu")(at {xy(x,y)})(property "Reference" "MH{i+1}" (at 0 0)(layer "F.Fab")(hide yes){font()})(attr exclude_from_pos_files exclude_from_bom board_only)(pad "" np_thru_hole circle (at 0 0)(size 3.2 3.2)(drill 3.2)(layers "*.Cu" "*.Mask")))')
    for x,y,t,h in legend:board.append(f'(gr_text "{t}" (at {xy(x,y)}) (layer "F.SilkS"){font(h)})')
    for ln in Path('tracks.txt').read_text().splitlines():
        n,*a=ln.split()
        x,y,l,X,Y,L=map(int,a)
        if l==L:
            board.append(f'(segment(start {xy(x,y)})(end {xy(X,Y)})(width 0.32)(layer "{"FB"[l]}.Cu")(net {ids[n]}))')
        else:board.append(f'(via (at {xy(x,y)})(size 0.75)(drill 0.35)(layers "F.Cu" "B.Cu")(net {ids[n]}))')
    Path('VIII.kicad_pcb').write_text('\n'.join(board+[')'])+'\n')
    Path('fp-lib-table').write_text('(fp_lib_table (version 7)(lib (name "Obelisk")(type "KiCad")(uri "${KIPRJMOD}/Obelisk.pretty")(options "")(descr "")))\n'.replace('\\$','$'))
    settings={'board':{'design_settings':{'rules':{'min_clearance':.2,'min_track_width':.25,'min_via_diameter':.65,'min_through_hole_diameter':.3,'min_hole_clearance':.24,'min_via_annular_width':.15,'min_copper_edge_clearance':.5,'solder_mask_clearance':.05}}},
              'net_settings':{'classes':[{'name':'Default','clearance':.2,'track_width':.32,'via_diameter':.75,'via_drill':.35}]}}
    Path('VIII.kicad_pro').write_text(json.dumps(settings,indent=2)+'\n')
if __name__=='__main__':build()
