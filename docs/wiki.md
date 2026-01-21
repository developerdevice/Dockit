# dockit Documentation

## Installation & Setup

### Global Installation (Recommended for Daily Use)

The recommended approach is to install dockit system-wide so it's available in any terminal:

```bash
pip install dockit-tool
```

Then use directly from anywhere:

```bash
dockit ps
dockit logs myapp
```

**Why global?**
- Available in any directory
- Works across projects
- No venv activation needed
- Easy to share in teams

### Development Installation

For contributors working on dockit itself:

```bash
git clone https://github.com/developerdevice/dockit.git
cd dockit
pip install -e .
```

The `-e` flag installs in editable mode, so changes to source are reflected immediately.

### Verify Installation

```bash
dockit version
# Output: dockit 0.1.0
```

### Uninstall

```bash
pip uninstall dockit
```

---

## Command Reference

### Container Operations

#### ps — List containers

```bash
dockit ps          # Running containers
dockit ps -a       # All containers
dockit ps --all    # Same, long form
```

**Equivalent Docker commands:**

```bash
docker ps
docker ps -a
```

**Output:** Formatted table with NAME, STATUS, UPTIME, PORTS, IMAGE.

#### logs — Show container logs

```bash
dockit logs myapp              # Print logs
dockit logs myapp -f           # Follow (stream)
dockit logs myapp --since 5m   # Last 5 minutes
dockit logs myapp --grep error # Filter by pattern
```

**Equivalent Docker commands:**

```bash
docker logs myapp
docker logs -f myapp
docker logs myapp --since 5m
docker logs myapp | grep error
```

#### shell — Open interactive shell

```bash
dockit shell myapp
```

**Equivalent Docker command:**

```bash
docker exec -it myapp /bin/bash
```

If bash is unavailable, falls back to `/bin/sh` automatically.

#### restart — Restart a container

```bash
dockit restart myapp
```

**Equivalent Docker command:**

```bash
docker restart myapp
```

#### start — Start a stopped container

```bash
dockit start myapp
```

**Equivalent Docker command:**

```bash
docker start myapp
```

#### stop — Stop a running container

```bash
dockit stop myapp
```

**Equivalent Docker command:**

```bash
docker stop myapp
```

#### rm — Remove a container

```bash
dockit rm myapp        # Normal removal
dockit rm myapp -f     # Force removal
dockit rm myapp --force
```

**Equivalent Docker commands:**

```bash
docker rm myapp
docker rm -f myapp
```

### Compose Operations

#### up — Start stack

```bash
dockit up           # Start in background
dockit up --build   # Build images first
```

**Equivalent Docker Compose commands:**

```bash
docker compose up -d
docker compose up -d --build
docker-compose up -d  # v1
docker-compose up -d --build
```

#### down — Stop and remove stack

```bash
dockit down       # Stop and remove
dockit down -v    # Remove volumes too
dockit down --volumes
```

**Equivalent Docker Compose commands:**

```bash
docker compose down
docker compose down -v
docker-compose down
docker-compose down -v
```

#### restart — Restart services

```bash
dockit restart          # Restart all
dockit restart myservice
```

**Equivalent Docker Compose commands:**

```bash
docker compose restart
docker compose restart myservice
```

### System Operations

#### clean — Clean up resources

```bash
dockit clean            # Remove dangling images/containers/volumes
dockit clean --all      # Remove all unused resources
dockit clean --dry-run  # Preview what would be removed
dockit clean -a
```

**Equivalent Docker commands:**

```bash
docker system prune -f
docker system prune -a -f
docker system prune --dry-run
```

#### version — Show version

```bash
dockit version
```

## Command-to-Docker Mapping

| dockit | Docker / Docker Compose |
|--------|---------|
| `dockit ps` | `docker ps` |
| `dockit ps -a` | `docker ps -a` |
| `dockit logs app` | `docker logs app` |
| `dockit logs app -f` | `docker logs -f app` |
| `dockit logs app --since 5m` | `docker logs app --since 5m` |
| `dockit shell app` | `docker exec -it app /bin/bash` |
| `dockit restart app` | `docker restart app` |
| `dockit start app` | `docker start app` |
| `dockit stop app` | `docker stop app` |
| `dockit rm app` | `docker rm app` |
| `dockit rm app -f` | `docker rm -f app` |
| `dockit up` | `docker compose up -d` |
| `dockit down` | `docker compose down` |
| `dockit clean` | `docker system prune -f` |
| `dockit clean --all` | `docker system prune -a -f` |

## How Detection Works

### Docker Engine Detection

dockit finds your Docker installation in this order:

1. Checks for `docker` command in PATH via `which docker`
2. Falls back to `podman` if Docker not found
3. Raises `DockerNotFoundError` if neither exists

The detected engine is used for all subsequent operations.

### Docker Compose Detection

Compose detection handles both v1 and v2:

1. Checks for `docker compose` (v2) by running `docker compose version`
2. Falls back to `docker-compose` (v1) command if available
3. Raises `ComposeNotFoundError` if neither found

When using Compose commands (`up`, `down`, `restart`), dockit also:

1. Looks for `compose.yaml` in current directory (v2 standard)
2. Falls back to `docker-compose.yml` (v1 standard)
3. Raises `DockitError` if no compose file found

### Docker Swarm Mode Detection

For advanced use cases, `detect_swarm_mode()` checks:

```python
docker info --format={{.Swarm.LocalNodeState}}
```

Returns `True` if Swarm is active, `False` otherwise.

## Output Formatting

### Tables

Container listings use Rich tables for clean, scannable output:

```
┏━━━━━━━━━━┳━━━━━━━━┳━━━━━━━━━━┳━━━━━━━━━━┳━━━━━━━━━┓
┃ NAME    ┃ STATUS ┃ UPTIME   ┃ PORTS    ┃ IMAGE   ┃
┡━━━━━━━━━━╇━━━━━━━━╇━━━━━━━━━━╇━━━━━━━━━━╇━━━━━━━━━┩
│ web     │ running│ 2 hours  │ 80->80   │ nginx   │
│ db      │ running│ 1 day    │ 5432    │ postgres│
└─────────┴────────┴──────────┴──────────┴─────────┘
```

No truncation. All columns fully visible.

### Messages

Colored status messages for user feedback:

```python
print_success("Container 'web' restarted")     # Green
print_error("Container 'xyz' not found")       # Red
print_info("Docker version: 24.0.0")           # Blue
print_warning("This action cannot be undone")  # Yellow
```

## Architecture

### Core Layer

`dockit/core/` contains the detection and execution logic:

- **detect.py** — Engine and Compose detection
- **docker.py** — Docker wrapper class
- **compose.py** — Compose wrapper class
- **output.py** — Formatting utilities
- **utils.py** — Shell command execution
- **errors.py** — Exception classes
- **autocomplete.py** — Completion data providers

### Commands Layer

`dockit/commands/` has individual command files. Each module:

1. Imports from core
2. Defines a Typer app
3. Implements one logical operation

This structure allows:

- Easy testing (mock Docker, not CLI)
- Clear separation of concerns
- Simple extension (add new commands)

### CLI Layer

`dockit/cli.py` aggregates all commands into a single Typer app, exposed via the `dockit` command.

## Error Handling

### Exception Hierarchy

```python
DockitError                      # Base exception
├── DockerNotFoundError          # Docker/Podman not found
├── ComposeNotFoundError         # Docker Compose not available
├── ContainerNotFoundError       # Container name not found
└── CommandExecutionError        # Docker command failed
```

### User-Facing Errors

All errors are caught and printed in red:

```
Error: Container 'xyz' not found
```

The tool exits with code 1 on failure.

### No Silent Failures

If a command fails, the user always sees:

1. What went wrong
2. Why it happened
3. How to fix it (when possible)

## Testing Strategy

### Unit Tests

All tests are in `tests/` and mock Docker operations:

```python
@patch("dockit.core.docker.Docker")
def test_restart_container(mock_docker_class):
    docker = mock_docker_class.return_value
    # Test without touching real Docker
```

Run tests with:

```bash
pytest              # Run all tests
pytest -v           # Verbose output
pytest --cov=dockit # Coverage report
```

### Why Mock, Not Integration Tests?

1. **Speed** — No Docker daemon startup needed
2. **Isolation** — No risk of affecting real containers
3. **CI/CD** — Works in any environment
4. **Reliability** — No flaky network calls

Tests validate the logic, not Docker itself.

## Autocomplete

### How It Works

Typer provides built-in completion support. When you type:

```bash
dockit logs <TAB>
```

The system:

1. Calls `get_running_container_names()`
2. Runs `docker ps --format=json` internally
3. Parses output and returns list
4. Shell suggests matching names

### Installation

Completion is installed once:

```bash
dockit --install-completion
```

This updates your shell config to load dockit completions.

### Shell Support

Tested and working on:

- bash 4+
- zsh 5+
- fish 3+
- PowerShell 5+

### Performance

Completion calls Docker directly, so:

- First suggestion takes ~100ms (Docker startup)
- Subsequent calls are instant (cached by shell)
- No background processes

## Design Decisions

### Why No Config Files?

dockit intentionally has zero configuration.

- Reduces complexity
- No YAML pitfalls
- Works anywhere without setup
- Uses Docker's own config

If you need custom behavior, use Docker directly.

### Why No Daemon?

Each `dockit` command is a fresh process:

- Instant startup (no waiting)
- No background services to manage
- Easy debugging (standard stderr/stdout)
- Works in containers, CI/CD, scripts

### Why No JSON Output by Default?

Most use cases need human-readable output. JSON is available where it makes sense (logs, system info).

Encouraging readable output:

- Makes the tool discoverable
- Reduces cognitive load
- Works in terminal and scripts

### Why Container Names, Not IDs?

IDs are meant for machines, not humans.

Names are:

- Memorable
- Scriptable (no parsing needed)
- Consistent (survive container recreates in Compose)

## Extending dockit

### Adding a New Command

1. Create `dockit/commands/mycommand.py`:

```python
import typer
from ..core import Docker, print_success

app = typer.Typer()

@app.command()
def mycommand(name: str = typer.Argument(...)):
    """My new command"""
    try:
        docker = Docker()
        docker.my_operation(name)
        print_success(f"Done with {name}")
    except Exception as e:
        print_error(str(e))
        raise typer.Exit(1)
```

2. Import in `dockit/cli.py` and add to main app
3. Create `tests/test_mycommand.py` with mocks
4. Document in this wiki

### Adding Docker Functionality

To expose new Docker capabilities, add methods to `Docker` class in `dockit/core/docker.py`:

```python
class Docker:
    def my_operation(self, container: str) -> str:
        """Do something with a container"""
        container_id = self.resolve_container_id(container)
        _, stdout, _ = run_command([
            self.cmd, "inspect", container_id
        ])
        return stdout
```

Then call from your command handler.

### Testing New Code

Mock `Docker` class and `run_command` function:

```python
@patch("dockit.core.docker.Docker")
def test_my_operation(mock_docker_class):
    mock_docker = mock_docker_class.return_value
    mock_docker.my_operation.return_value = "result"
    
    # Call your command
    # Assert behavior
```

## Performance Characteristics

### Startup Overhead

- dockit invocation: ~50-100ms (Python startup)
- Docker detection: ~10ms (cached)
- Docker command execution: depends on Docker

Total overhead is negligible compared to Docker operations.

### No Caching Across Commands

Each `dockit` invocation:

- Re-detects Docker
- Makes fresh container lookups
- Executes one command

This ensures:

- Consistency (always fresh data)
- Simplicity (no cache invalidation)
- Predictability (no surprises)

For bulk operations, consider:

- Using Docker directly
- Writing a shell script
- Using Python API directly

## Troubleshooting

### "Docker not found"

**Error:** `DockerNotFoundError`

**Fix:** Ensure Docker or Podman is installed and in PATH.

```bash
which docker
which podman
```

### "Docker Compose not found"

**Error:** `ComposeNotFoundError`

**Fix:** Install Docker Compose v2 or v1:

```bash
# v2 (modern, built into Docker Desktop/Engine 20.10+)
docker compose version

# v1 (legacy)
docker-compose version
```

### "compose.yaml not found"

**Error:** `DockitError: No compose.yaml or docker-compose.yml found`

**Fix:** Run dockit from the directory containing your compose file, or create one.

### Shell completion not working

**Fix:** Reinstall completions and restart shell:

```bash
dockit --install-completion
exec $SHELL
```

## Performance Optimization

dockit is intentionally simple, not heavily optimized.

If you identify a real bottleneck:

1. Profile it: `python -m cProfile -s cumtime -c "dockit ps"`
2. File an issue with profile output
3. We'll consider optimization

Optimization will only happen if:

- Real production impact is demonstrated
- Simple code changes are exhausted
- Complexity doesn't increase significantly

## Contributing Guidelines

See [README.md](../README.md) for contribution process.

Additional guidance:

- Keep commands simple (one job per command)
- Make error messages actionable
- Test with real Docker when possible
- Document new commands here
- Maintain backward compatibility
