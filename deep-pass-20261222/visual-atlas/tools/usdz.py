"""The CAD objects as USDZ files, made from models/*.glb. A Mac shows such a file with the space bar. An iPhone or iPad puts the object on the table in front of you.
Own code. Needs usd-core (pip install usd-core, version 24.11 or later). Run by hand after tools/models.py.
usage: python tools/usdz.py [NAME ...]      writes models/NAME.usdz and its numbers into models/index.json

Each part of the GLB becomes one mesh, with the same triangles, normals, place, name and material. Its meaning stands in the documentation of the part. Sizes are
real: a millimetre of the CAD file is a millimetre on the table. The object stands on the ground, in the middle. The file is written again in the same way each time."""
import hashlib, json, os, struct, sys, tempfile, time
os.environ['TZ'] = 'UTC'                                                     # a zip file holds local times
time.tzset()
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import numpy as np
from pxr import Gf, Kind, Sdf, Usd, UsdGeom, UsdShade, UsdUtils, Vt

OUT, CM = os.path.join(ATLAS, 'models'), 100.                                 # the GLB is in metres, and the USDZ in centimetres, which every version of the viewer reads right


def glb(path):
    """the JSON part of a GLB file, and a function that reads one of its lists of numbers"""
    b = open(path, 'rb').read()
    n = struct.unpack('<I', b[12:16])[0]
    J, rest = json.loads(b[20:20 + n]), b[28 + n:]

    def numbers(i):
        a = J['accessors'][i]
        v = J['bufferViews'][a['bufferView']]
        kind, size = {5126: '<f4', 5125: '<u4', 5123: '<u2', 5121: 'u1'}[a['componentType']], {'SCALAR': 1, 'VEC3': 3}[a['type']]
        return np.frombuffer(rest, kind, a['count'] * size, v.get('byteOffset', 0) + a.get('byteOffset', 0)).reshape(-1, size)
    return J, numbers


def turn(q):
    """the rotation matrix of a quaternion x, y, z, w"""
    x, y, z, w = q
    return np.array([[1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w)], [2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w)], [2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y)]])


def write(name, title, folder):
    J, numbers = glb(os.path.join(OUT, name + '.glb'))
    parts = [v for v in J['nodes'] if 'mesh' in v]
    assert all(set(v) <= {'mesh', 'name', 'translation', 'rotation', 'scale', 'extras'} for v in parts)
    place = lambda v: (np.array(v.get('translation', (0, 0, 0)), float), turn(v.get('rotation', (0, 0, 0, 1))), np.array(v.get('scale', (1, 1, 1)), float))
    shape = [(numbers(p['attributes']['POSITION']) * CM, numbers(p['attributes']['NORMAL']), numbers(p['indices']).ravel(), p['material']) for m in J['meshes'] for p in m['primitives']]
    assert all(len(m['primitives']) == 1 for m in J['meshes'])
    box = []
    for v in parts:
        t, R, s = place(v)
        P = (shape[v['mesh']][0] * s) @ R.T + t * CM
        box += [P.min(0), P.max(0)]
    lo, hi = np.min(box, 0), np.max(box, 0)
    top = '/' + name.replace('-', '_')                                        # a name in USD holds no hyphen
    src = os.path.join(folder, name + '.usdc')
    stage = Usd.Stage.CreateNew(src)
    UsdGeom.SetStageUpAxis(stage, UsdGeom.Tokens.y)
    UsdGeom.SetStageMetersPerUnit(stage, 1 / CM)
    root = UsdGeom.Xform.Define(stage, top)
    stage.SetDefaultPrim(root.GetPrim())
    Usd.ModelAPI(root).SetKind(Kind.Tokens.component)
    root.GetPrim().SetDisplayName(title)
    root.GetPrim().SetDocumentation('Obelisk visual atlas: %s. Agent-written. Made by tools/usdz.py from models/%s.glb' % (title, name))
    root.AddTranslateOp().Set(Gf.Vec3d(*(float(round(-v, 6)) for v in ((lo[0] + hi[0]) / 2, lo[1], (lo[2] + hi[2]) / 2))))
    UsdGeom.Scope.Define(stage, top + '/Materials')
    made = []
    for m in J['materials']:
        p, path = m['pbrMetallicRoughness'], '%s/Materials/%s' % (top, re.sub(r'\W', '_', m['name']))
        M, S = UsdShade.Material.Define(stage, path), UsdShade.Shader.Define(stage, path + '/surface')
        S.CreateIdAttr('UsdPreviewSurface')
        S.CreateInput('diffuseColor', Sdf.ValueTypeNames.Color3f).Set(Gf.Vec3f(*p['baseColorFactor'][:3]))
        S.CreateInput('metallic', Sdf.ValueTypeNames.Float).Set(p.get('metallicFactor', 0))
        S.CreateInput('roughness', Sdf.ValueTypeNames.Float).Set(p.get('roughnessFactor', 1))
        M.CreateSurfaceOutput().ConnectToSource(S.ConnectableAPI(), 'surface')
        made.append((M, m.get('doubleSided', False)))
    for i, v in enumerate(parts):
        P, N, F, mat = shape[v['mesh']]
        t, _, s = place(v)
        q = v.get('rotation', (0, 0, 0, 1))
        g = UsdGeom.Mesh.Define(stage, '%s/part_%04d' % (top, i + 1))
        g.GetPrim().SetDisplayName(v['name'])
        g.GetPrim().SetDocumentation(v['extras']['meaning'])
        g.AddTranslateOp().Set(Gf.Vec3d(*(float(x * CM) for x in t)))
        g.AddOrientOp().Set(Gf.Quatf(q[3], q[0], q[1], q[2]))
        g.AddScaleOp().Set(Gf.Vec3f(*map(float, s)))
        g.CreatePointsAttr(Vt.Vec3fArray.FromNumpy(P.astype('f4')))
        g.CreateNormalsAttr(Vt.Vec3fArray.FromNumpy(N.astype('f4')))
        g.SetNormalsInterpolation(UsdGeom.Tokens.vertex)
        g.CreateFaceVertexIndicesAttr(Vt.IntArray.FromNumpy(F.astype('i4')))
        g.CreateFaceVertexCountsAttr(Vt.IntArray.FromNumpy(np.full(len(F) // 3, 3, 'i4')))
        g.CreateSubdivisionSchemeAttr(UsdGeom.Tokens.none)
        g.CreateExtentAttr([Gf.Vec3f(*map(float, P.min(0))), Gf.Vec3f(*map(float, P.max(0)))])
        g.CreateDoubleSidedAttr(made[mat][1])
        UsdShade.MaterialBindingAPI.Apply(g.GetPrim()).Bind(made[mat][0])
    stage.GetRootLayer().Save()
    os.utime(src, (315619200, 315619200))                                     # the package holds the time of its parts: always the same one, 2 January 1980
    out = os.path.join(OUT, name + '.usdz')
    here = os.getcwd()
    os.chdir(folder)                                                          # so that no path of this machine gets into the file
    try:
        assert UsdUtils.CreateNewUsdzPackage(Sdf.AssetPath(name + '.usdc'), name + '.usdz')
        data = open(name + '.usdz', 'rb').read()
    finally:
        os.chdir(here)
    with open(out, 'wb') as f:
        f.write(data)
    # read it again: the same parts, triangles and box as in the GLB, and no path of this machine
    st = Usd.Stage.Open(out)
    assert not re.search(r'/tmp|/home|/Users|' + re.escape(folder), st.GetRootLayer().ExportToString())
    M = [UsdGeom.Mesh(p) for p in st.Traverse() if p.IsA(UsdGeom.Mesh)]
    b = UsdGeom.BBoxCache(Usd.TimeCode.Default(), [UsdGeom.Tokens.default_]).ComputeWorldBound(st.GetDefaultPrim()).ComputeAlignedRange()
    got, want = np.array([*b.GetMin(), *b.GetMax()]), np.array([(lo[0] - hi[0]) / 2, 0, (lo[2] - hi[2]) / 2, (hi[0] - lo[0]) / 2, hi[1] - lo[1], (hi[2] - lo[2]) / 2])
    tri = sum(len(m.GetFaceVertexCountsAttr().Get()) for m in M)
    assert len(M) == len(parts) and tri == sum(len(shape[v['mesh']][2]) // 3 for v in parts) and all(abs(x - round(float(x), 6)) < 1e-5 for x in got)
    assert (got <= want + .35).all() and (got >= want - .35).all(), (got, want)                                        # the box of turned boxes is a little larger
    return dict(meshes=len(M), triangles=tri, size_cm=[round(float(x), 2) for x in hi - lo], bytes=len(data), glb=hashlib.sha256(open(os.path.join(OUT, name + '.glb'), 'rb').read()).hexdigest())


if __name__ == '__main__':
    p = os.path.join(OUT, 'index.json')
    rows = json.load(open(p, encoding='utf8'))
    with tempfile.TemporaryDirectory() as tmp:
        for r in rows:
            if not sys.argv[1:] or r['id'] in sys.argv[1:]:
                r['usdz'] = write(r['id'], r['title'], tmp)
                print(r['id'], r['usdz']['meshes'], 'meshes', r['usdz']['triangles'], 'triangles', r['usdz']['bytes'] // 1024, 'kB', r['usdz']['size_cm'], 'cm')
    with open(p, 'w', encoding='utf8') as f:
        json.dump(rows, f, indent=1)                                          # as tools/models.py writes it
    write_js('models.js', 'models', {r['id']: {k: r[k] for k in ('parts', 'spec', 'glb', 'stl', 'step', 'usdz')} for r in rows}, 'Sizes and counts of the CAD files in models/.')
