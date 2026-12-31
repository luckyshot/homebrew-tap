#!/usr/bin/env python3
"""Update a formula to the latest published GitHub release."""
import hashlib
import json
import re
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPOS = {
    "batterybar": "batterybar",
    "disk-analyzer-lite": "disk-analyzer-lite",
    "screeen": "screeen",
    "teext": "teext",
    "traceless": "traceless",
    "youget": "youget",
}
# Rust apps install the published macOS build. The others compile the tagged source.
ASSETS = {
    "disk-analyzer-lite": r"Disk\.Analyzer\.Lite.*_universal\.app\.tar\.gz",
    "youget": r"YouGet_.*_universal\.dmg",
}


def fetch(url):
    request = urllib.request.Request(url, headers={"User-Agent": "luckyshot-homebrew-tap"})
    with urllib.request.urlopen(request, timeout=60) as response:
        return response.read()


def update(name):
    repo = REPOS[name]
    release = json.loads(fetch(f"https://api.github.com/repos/luckyshot/{repo}/releases/latest"))
    tag = release["tag_name"]
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        raise ValueError(f"Unexpected release tag: {tag}")
    if name in ASSETS:
        urls = [a["browser_download_url"] for a in release["assets"] if re.fullmatch(ASSETS[name], a["name"])]
        if len(urls) != 1:
            raise ValueError(f"Expected one macOS build in {repo} {tag}, found {len(urls)}")
        url = urls[0]
    else:
        url = f"https://github.com/luckyshot/{repo}/archive/refs/tags/{tag}.tar.gz"
    checksum = hashlib.sha256(fetch(url)).hexdigest()
    path = ROOT / "Formula" / f"{name}.rb"
    source = path.read_text()
    source, urls = re.subn(r'^  url "[^"]*"', f'  url "{url}"', source, count=1, flags=re.M)
    source, hashes = re.subn(r'^  sha256 ".*"$', f'  sha256 "{checksum}"', source, count=1, flags=re.M)
    if urls != 1 or hashes != 1:
        raise ValueError(f"Missing URL or checksum in {path}")
    if source != path.read_text():
        path.write_text(source)
        print(f"Updated {name} to {tag}")
    else:
        print(f"{name} already matches {tag}")


if __name__ == "__main__":
    for package in sys.argv[1:] or REPOS:
        if package not in REPOS:
            raise SystemExit(f"Unknown package: {package}")
        update(package)
