"""Lossless portable Pluto replay. The viewer builder calls load_model(path).

Only the dense physical samples are sharded; all numbers survive a round trip.
Each shard is a zlib stream of row-major little-endian binary64, not display RGB.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import tempfile
import zlib

import numpy as np


SCHEMA = 'pluto-model/1'
SHARD_ROWS = 24
MAX_FILE = 2 * 1024**2


def sha(data):
    return hashlib.sha256(data).hexdigest()


def json_bytes(data):
    return (json.dumps(data, ensure_ascii=False, allow_nan=False, separators=(',', ':')) + '\n').encode()


def put(path, data):
    """Same-directory atomic replacement; leave the last valid artifact on failure."""
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as f:
        tmp = Path(f.name)
        try:
            f.write(data)
        except BaseException:
            tmp.unlink(missing_ok=True)
            raise
    tmp.replace(path)


def pack_density(branch, frames, root):
    """Externalize physical samples of one branch and annotate its frame rows."""
    shards = []
    for start in range(0, len(frames), SHARD_ROWS):
        group = frames[start:start + SHARD_ROWS]
        matrix = np.asarray([f.pop('density') for f in group], dtype='<f8')
        if matrix.ndim != 2 or not np.isfinite(matrix).all() or matrix.min() < 0:
            raise ValueError('invalid physical sample matrix')
        payload = zlib.compress(matrix.tobytes(order='C'), level=6)
        digest = sha(payload)
        name = f'model_fields/{branch}-{start:04d}-{digest[:12]}.f64z'
        if len(payload) > MAX_FILE:
            raise ValueError('density shard exceeds repository size budget')
        put(root / name, payload)
        shards.append(dict(file=name, sha256=digest, start=start, rows=len(group), cols=matrix.shape[1]))
        for i, frame in enumerate(group, start):
            frame['density_sha256'] = sha(matrix[i-start].tobytes())
            frame['density_row'] = i
    return shards


def load_model(path):
    """Read, verify and expand an offline field manifest into the viewer contract."""
    path = Path(path)
    model = json.loads(path.read_bytes())
    if model['schema'] != SCHEMA:
        raise ValueError('unsupported Pluto model')
    for name, branch in model['branches'].items():
        frames = branch['frames']
        cursor = 0
        for shard in branch['density_shards']:
            start, rows, cols = (shard[k] for k in ('start', 'rows', 'cols'))
            file = shard['file']
            if file != f"model_fields/{name}-{start:04d}-{shard['sha256'][:12]}.f64z":
                raise ValueError('wrong density shard for branch or start frame: ' + file)
            if (start != cursor or not 0 < rows <= SHARD_ROWS or start + rows > len(frames)
                    or cols != len(model['probes']['xyz'])):
                raise ValueError('invalid field coverage or shape: ' + file)
            payload = (path.parent / shard['file']).read_bytes()
            if sha(payload) != shard['sha256']:
                raise ValueError('density checksum mismatch: ' + shard['file'])
            try:
                data = np.frombuffer(zlib.decompress(payload), dtype='<f8').reshape(rows, cols)
            except (zlib.error, ValueError) as exc:
                raise ValueError('invalid field encoding: ' + file) from exc
            if not np.isfinite(data).all() or np.any(data < 0):
                raise ValueError('nonphysical field sample')
            for i, row in enumerate(data, start):
                if frames[i]['density_row'] != i or sha(row.tobytes()) != frames[i]['density_sha256']:
                    raise ValueError(f'field-to-frame mismatch at {i}: ' + file)
                frames[i]['density'] = row.tolist()
            cursor += rows
        if cursor != len(frames):
            raise ValueError('incomplete field coverage')
    return model
