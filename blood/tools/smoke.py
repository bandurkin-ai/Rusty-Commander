#!/usr/bin/env python3
"""Проверка собранного CLI на реальной файловой системе, без сторонних зависимостей."""
import json
import os
import subprocess
import tempfile
from pathlib import Path

binary = Path(os.environ.get("COMMANDER_BIN", Path(__file__).resolve().parents[1] / "commander")).resolve()
checks = 0


def run(*args, cwd=None, code=0):
    global checks
    result = subprocess.run([str(binary), *map(str, args)], cwd=cwd, capture_output=True, text=True, encoding="utf-8", timeout=15)
    assert result.returncode == code, (args, result.returncode, result.stdout, result.stderr)
    checks += 1
    return result


def snapshot(*args, cwd=None):
    return json.loads(run("--json", *args, cwd=cwd).stdout)


with tempfile.TemporaryDirectory(prefix="commander-blood-") as temporary:
    root = Path(temporary)
    left, right = root / "left", root / "right"
    left.mkdir()
    right.mkdir()
    (left / "Folder.ext").mkdir()
    for name, data in {"file10.TXT": "1234567890", "file2.txt": "xy", "Фото 9": "", "фото 10": "", ".hidden": "", ".rusty-commander-temp": ""}.items():
        (left / name).write_text(data)
    (right / "other").write_text("right")
    for name in ("file10.TXT", "file2.txt"):
        stamp = 1_000_000_000 if name == "file10.TXT" else 2_000_000_000
        os.utime(left / name, ns=(stamp, stamp))
    app = snapshot(left, right)
    entries = app["left"]["entries"]
    assert [e["name"] for e in entries] == ["Folder.ext", *([".hidden"] if os.name == "nt" else []), "file2.txt", "file10.TXT", "Фото 9", "фото 10"], entries
    assert entries[0]["is_dir"] and entries[0]["size"] == 0 and entries[0]["ext"] == ""
    file2 = next(e for e in entries if e["name"] == "file2.txt")
    assert file2["size"] == 2 and file2["ext"] == "txt"
    assert [e["name"] for e in app["right"]["entries"]] == ["other"]
    assert len(snapshot("--hidden", left)["left"]["entries"]) == 7
    for key in ("name", "ext", "size", "modified"):
        for descending in (False, True):
            args = ["--sort", key, *(["--desc"] if descending else []), left]
            sorted_entries = snapshot(*args)["left"]["entries"]
            assert sorted_entries[0]["is_dir"]
            if key in ("size", "modified"):
                values = [e[key] for e in sorted_entries[1:]]
                assert values == sorted(values, reverse=descending)
    assert snapshot(left)["left"] == snapshot(left)["right"]
    assert snapshot(cwd=right)["left"]["path"] == str(right)
    app = snapshot("--commands", "down,tab,down,sort,refresh", left, right)
    assert app["right_active"] and app["left"]["cursor"] == 1 and app["right"]["cursor"] == 0
    app = snapshot("--commands", "enter,parent", left, right)
    assert app["left"]["path"] == str(left)
    assert app["right"]["path"] == str(right)
    assert "Использование" in run("--help").stdout
    for args in [("--sort",), ("--sort", "bad"), ("--bad",), ("--commands",), ("--commands", "bad"), (left, right, left)]:
        assert run(*args, cwd=root, code=2).stderr
    assert run(root / "missing", code=1).stderr
    assert run(left / "file2.txt", code=1).stderr
    (root / "-dash").mkdir()
    assert snapshot("--", "-dash", cwd=root)["left"]["path"] == str(root / "-dash")
    if os.name != "nt":
        (left / "link-folder").symlink_to(left / "Folder.ext", target_is_directory=True)
        (left / "link-file").symlink_to(left / "file2.txt")
        (left / "dangling").symlink_to(left / "missing")
        links = {e["name"]: e for e in snapshot(left)["left"]["entries"]}
        assert links["link-folder"]["is_dir"] and links["link-file"]["size"] == 2
        assert "dangling" in links
        hazardous = "unsafe\x1b[31m\nfile"
        (left / hazardous).write_text("")
        result = run(left)
        assert "\x1b" not in result.stdout
        assert hazardous in {e["name"] for e in snapshot(left)["left"]["entries"]}
print(f"PASS: {checks} CLI invocations; listing, sorting, navigation, links, errors and escaping")
