"""Tessellate the STEP assembly for optional exploded CAD rendering."""
import cadquery as cq, csv,json,sys
solids=cq.importers.importStep('mechanism/IX.step').solids().vals()
rows=list(csv.DictReader(open('mechanism/installation.csv')))
parts={}
for s in solids:
    b=s.BoundingBox()
    vals=[b.xmin,b.ymin,b.zmin,b.xmax,b.ymax,b.zmax]
    row=min(rows,key=lambda t:max(abs(i-float(j)) for i,j in zip(vals,list(t.values())[1:7])))
    rows.remove(row)
    pts,f=s.tessellate(.08,.12)
    parts[row['solid']]=[[[round(x,5) for x in p.toTuple()] for p in pts],f]
with open(sys.argv[1],'w') as h:json.dump(parts,h,separators=(',',':'))
