"""The build: it writes version.txt with the version and the commit."""
import subprocess
import missing_module

VERSION = "2"
sha = subprocess.run(["git", "rev-parse", "--short", "HEAD"], capture_output=True, text=True, check=True).stdout.strip()
with open("version.txt", "w") as f:
    f.write(f"version {VERSION} ({sha})\n")
print(f"built version {VERSION} ({sha})")
