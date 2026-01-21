# Installation Guide

## Quick Install (Recommended)

### Linux / macOS

```bash
pip install dockit-tool
```

Then verify:

```bash
dockit version
```

### Windows

```bash
pip install dockit-tool
```

Then verify in PowerShell or CMD:

```bash
dockit version
```

---

## Global Installation Methods

### Method 1: pip (Standard)

The simplest and most reliable method.

**Install:**

```bash
pip install dockit-tool
```

**Usage:**

```bash
# Works from any directory
dockit ps
dockit logs myapp
dockit shell web
```

**Where is it installed?**

- **Linux/macOS:** `~/.local/bin/dockit`
- **Windows:** `%APPDATA%\Python\Scripts\dockit.exe`

**Verify it's in PATH:**

```bash
which dockit    # Linux/macOS
where dockit    # Windows
```

### Method 2: Automated Script (Linux/macOS)

For convenience:

```bash
bash install.sh
```

This runs the same `pip install` command with error checking.

### Method 3: From Source (Contributors)

For development:

```bash
git clone https://github.com/developerdevice/dockit.git
cd dockit
pip install -e .
```

The `-e` flag means changes to source are reflected immediately.

---

## Troubleshooting

### "dockit: command not found"

**Problem:** Installed but not in PATH.

**Solution 1: Add to PATH (Linux/macOS)**

Edit `~/.bashrc` or `~/.zshrc`:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Then:

```bash
source ~/.bashrc  # or ~/.zshrc
dockit version
```

**Solution 2: Use full path**

```bash
~/.local/bin/dockit ps
```

**Solution 3: Reinstall in global location (Linux)**

```bash
sudo pip install dockit-tool
```

Then it installs to `/usr/local/bin/dockit` (available everywhere).

### "Permission denied" on Linux

If you get permission errors, use `--user`:

```bash
pip install --user dockit
```

Or use `sudo` (less recommended):

```bash
sudo pip install dockit-tool
```

### Windows: "dockit.exe not found"

Python may not be in PATH. Verify:

```bash
python --version
```

If not found, reinstall Python and check "Add Python to PATH".

Alternatively, use python module directly:

```bash
python -m dockit.cli ps
```

### Still not working?

Check pip installation:

```bash
pip show dockit
```

If installed, verify entry point:

```bash
pip show -f dockit | grep Location
```

Then check that location is in your PATH.

---

## Uninstall

```bash
pip uninstall dockit
```

---

## Using with Virtual Environments

You can also use dockit within a specific project's venv:

```bash
python -m venv myproject
source myproject/bin/activate  # Linux/macOS
# or
myproject\Scripts\activate     # Windows

pip install dockit-tool
dockit ps
```

Exit the venv when done:

```bash
deactivate
```

---

## Docker Installation Alternative

If you prefer containers:

```bash
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock dockit:latest ps
```

(Requires building a Docker image — not included yet.)

---

## Upgrading

To upgrade to the latest version:

```bash
pip install --upgrade dockit
```

Or check current version:

```bash
dockit version
```

---

## Requirements

- **Python:** 3.9 or higher
- **Docker:** Any recent version or Podman
- **Docker Compose:** v1 or v2 (auto-detected)
- **OS:** Linux, macOS, Windows (10+)

---

## Next Steps

After installation, try:

```bash
dockit --help          # See all commands
dockit ps              # List containers
dockit logs --help     # See logs options
```

For detailed documentation, see [docs/wiki.md](docs/wiki.md).
