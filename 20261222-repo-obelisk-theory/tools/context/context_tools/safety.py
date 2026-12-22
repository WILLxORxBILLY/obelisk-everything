"""Conservative public-input, credential and filesystem boundaries (stdlib only)."""
from __future__ import annotations

import ipaddress
import json
import math
import os
from pathlib import Path
import re
import socket
import stat
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
KEY_NAME = "CONTEXT_DEV_API_KEY"


class ToolError(Exception):
    """Only static codes and allowlisted metadata may cross the CLI boundary."""
    def __init__(self, code, **metadata):
        super().__init__(code)
        self.code = code
        self.metadata = metadata


def public_url(value, *, resolve=False):
    if not isinstance(value, str) or len(value) > 2048 or re.search(r"[\s\\\x00-\x1f\x7f]", value):
        raise ToolError("invalid_public_url")
    try:
        parsed = urlsplit(value)
        host = parsed.hostname or ""
        port = parsed.port
        if (parsed.scheme not in ("http", "https") or parsed.username is not None
                or parsed.password is not None or parsed.query or parsed.fragment
                or port not in (None, 80, 443) or host.endswith(".")):
            raise ValueError
        host.encode("ascii")
        if not re.fullmatch(r"[A-Za-z0-9](?:[A-Za-z0-9.-]*[A-Za-z0-9])?", host):
            raise ValueError
        labels = host.lower().split(".")
        if (len(labels) < 2 or any(not x or len(x) > 63 or x.startswith("-") or x.endswith("-") for x in labels)
                or labels[-1] in {"local", "localhost", "localdomain", "internal", "intranet", "corp", "lan", "home", "test", "invalid", "example", "onion"}
                or host.lower().endswith(".localhost") or not re.fullmatch(r"[a-zA-Z]{2,63}", labels[-1])):
            raise ValueError
        try:
            ipaddress.ip_address(host)
        except ValueError:
            pass
        else:
            raise ValueError
    except (ValueError, UnicodeError):
        raise ToolError("invalid_public_url") from None
    if resolve:
        try:
            addresses = socket.getaddrinfo(host, port or (443 if parsed.scheme == "https" else 80), type=socket.SOCK_STREAM)
            if not addresses or any(not ipaddress.ip_address(a[4][0]).is_global for a in addresses):
                raise ToolError("nonpublic_dns")
        except (OSError, ValueError):
            raise ToolError("dns_check_failed") from None
    return value


def repo_url(value):
    public_url(value)
    parsed = urlsplit(value)
    if parsed.scheme != "https" or parsed.netloc.lower() != "github.com":
        raise ToolError("invalid_github_repository")
    parts = parsed.path.strip("/").split("/")
    if len(parts) != 2 or not all(re.fullmatch(r"[A-Za-z0-9_.-]{1,100}", p) and p not in (".", "..") for p in parts):
        raise ToolError("invalid_github_repository")
    owner, name = parts
    if name.endswith(".git"):
        name = name[:-4]
    if not name:
        raise ToolError("invalid_github_repository")
    return "https://github.com/" + owner + "/" + name


def explicit_urls(value):
    """Find explicitly schemed URLs in text or nested example keys/values."""
    if isinstance(value, str):
        for url in re.findall(r"\b[a-z][a-z0-9+.-]*://[^\s<>\"']+", value, flags=re.IGNORECASE):
            yield url.rstrip(".,);")
    elif isinstance(value, dict):
        for key, child in value.items():
            yield from explicit_urls(key)
            yield from explicit_urls(child)
    elif isinstance(value, list):
        for child in value:
            yield from explicit_urls(child)


def public_text(value):
    if not isinstance(value, str) or not value.strip() or re.search(r"[\x00-\x08\x0b-\x1f\x7f]", value):
        raise ToolError("invalid_public_text")
    # Heuristic only: public-input attestation remains required. Never infer secrecy is absent.
    if re.search(r"(?i)(?:bearer\s+\S+|(?:api[_ -]?key|password|secret|access[_ -]?token)\s*[:=]\s*\S+|-----BEGIN .*PRIVATE KEY|\b(?:sk|ghp|github_pat)[_-][a-z0-9_-]{8,}|(?:file|ftp|ssh)://|\b(?:localhost|127\.0\.0\.1)\b)", value):
        raise ToolError("potential_secret_or_private_input")
    for url in explicit_urls(value):
        public_url(url)
    return value


def validate_shape(value):
    if not isinstance(value, dict) or not value:
        raise ToolError("invalid_example_object")
    if "$schema" in value or (value.get("type") == "object" and "properties" in value):
        raise ToolError("example_object_not_json_schema")
    try:
        serialized = json.dumps(value, ensure_ascii=False, allow_nan=False)
    except (TypeError, ValueError, RecursionError):
        raise ToolError("invalid_example_object") from None
    if len(serialized) > 16000:
        raise ToolError("example_object_too_large")
    count = 0
    def walk(item, depth):
        nonlocal count
        count += 1
        if depth > 8 or count > 500:
            raise ToolError("example_object_limits")
        if isinstance(item, dict):
            for key, child in item.items():
                if not isinstance(key, str):
                    raise ToolError("invalid_example_object")
                public_text(key)
                walk(child, depth + 1)
        elif isinstance(item, list):
            for child in item:
                walk(child, depth + 1)
        elif isinstance(item, str) and item:
            public_text(item)
        elif item is not None and not isinstance(item, (str, bool, int, float)):
            raise ToolError("invalid_example_object")
    walk(value, 1)
    return value


def safe_path(path):
    path = Path(os.path.abspath(str(path)))
    for part in (path,) + tuple(path.parents):
        if part.is_symlink():
            raise ToolError("symlink_path_rejected")
        if part.name.startswith(".") and part.name not in (".arkenos",):
            raise ToolError("hidden_or_secret_path_rejected")
        if part.name.lower() in {"id_rsa", "id_ed25519", "credentials", "secrets"} or part.suffix.lower() in {".key", ".pem"}:
            raise ToolError("secret_path_rejected")
    return path


def read_example(path):
    path = safe_path(path)
    if path.suffix.lower() != ".json":
        raise ToolError("example_requires_json_file")
    try:
        if path.stat().st_size > 16000:
            raise ToolError("example_object_too_large")
        value = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeError, ValueError, RecursionError):
        raise ToolError("invalid_example_file") from None
    return validate_shape(value)


def load_key(env=None, env_file=None):
    """Read one key only; never execute dotenv or modify any environment values."""
    env = os.environ if env is None else env
    value = env.get(KEY_NAME)
    if not value:
        path = ROOT / ".env.local" if env_file is None else Path(env_file)
        try:
            if any(part.is_symlink() for part in (path,) + tuple(path.parents)):
                raise ToolError("unsafe_key_file")
            info = path.stat()
            if not stat.S_ISREG(info.st_mode) or info.st_nlink != 1 or stat.S_IMODE(info.st_mode) != 0o600 or info.st_uid != os.getuid():
                raise ToolError("unsafe_key_file")
            if info.st_size > 16384:
                raise ToolError("unsafe_key_file")
            matches = []
            for line in path.read_text(encoding="utf-8").splitlines():
                if line.startswith(KEY_NAME + "="):
                    matches.append(line.split("=", 1)[1].strip())
            if len(matches) > 1:
                raise ToolError("invalid_key_file")
            value = matches[0] if matches else None
        except FileNotFoundError:
            pass
        except (OSError, UnicodeError):
            raise ToolError("unreadable_key_file") from None
    if not value:
        raise ToolError("missing_api_key")
    if not isinstance(value, str) or not re.fullmatch(r"[A-Za-z0-9_.-]{8,512}", value):
        raise ToolError("invalid_api_key_format")
    return value


def credit_number(value):
    if isinstance(value, bool):
        return None
    try:
        number = float(value)
        return number if math.isfinite(number) and number >= 0 else None
    except (TypeError, ValueError, OverflowError):
        return None


def redact(value, key):
    if isinstance(value, str):
        return value.replace(key, "[REDACTED]")
    if isinstance(value, dict):
        return {str(k).replace(key, "[REDACTED]"): redact(v, key) for k, v in value.items()}
    if isinstance(value, list):
        return [redact(v, key) for v in value]
    return value


def output_preflight(directory, names, overwrite=False):
    directory = safe_path(directory)
    if directory.exists() and not directory.is_dir():
        raise ToolError("output_not_directory")
    for name in names:
        if not isinstance(name, str) or not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9_.-]*", name):
            raise ToolError("invalid_output_filename")
        target = safe_path(directory / name)
        if target.exists() and (not overwrite or not target.is_file() or target.stat().st_nlink != 1):
            raise ToolError("output_exists_or_unsafe")
    return directory


def write_outputs(directory, files, overwrite=False):
    directory = output_preflight(directory, files, overwrite)
    directory.mkdir(parents=True, exist_ok=True, mode=0o700)
    for name, content in files.items():
        target = safe_path(directory / name)
        # No truncation before verifying the opened inode; O_NOFOLLOW also guards a final-component race.
        flags = os.O_WRONLY | os.O_CREAT | os.O_NOFOLLOW
        if not overwrite:
            flags |= os.O_EXCL
        fd = os.open(target, flags, 0o600)
        try:
            info = os.fstat(fd)
            if not stat.S_ISREG(info.st_mode) or info.st_nlink != 1:
                raise ToolError("output_exists_or_unsafe")
            os.ftruncate(fd, 0)
            with os.fdopen(fd, "w", encoding="utf-8", closefd=False) as stream:
                stream.write(content)
                stream.flush()
                os.fsync(fd)
        finally:
            os.close(fd)
