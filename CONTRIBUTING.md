# CI/CD Pipeline

This project uses GitHub Actions for automated testing and code quality checks.

## Workflows

### Tests (`tests.yml`)

Runs on every push and pull request.

**What it does:**

- Runs tests on **Linux, macOS, Windows**
- Tests on **Python 3.9, 3.10, 3.11, 3.12**
- Generates coverage reports
- Tests command availability on final builds
- Uploads coverage to Codecov

**Matrix:**

```
OS:       ubuntu-latest, windows-latest, macos-latest
Python:   3.9, 3.10, 3.11, 3.12
Total:    12 test runs per push
```

### Code Quality (`quality.yml`)

Runs code quality checks.

**What it does:**

- Lints with ruff
- Format checks with black
- Security checks with bandit
- Quick test sanity check

### Coverage

Coverage reports are uploaded to Codecov on the main Python 3.11 / Ubuntu run.

Check coverage status here: `https://codecov.io/gh/developerdevice/dockit`

## Running Locally

### Install dev dependencies

```bash
pip install -e ".[dev]"
```

### Run tests

```bash
pytest
```

### Run linting

```bash
ruff check dockit tests
black --check dockit tests
```

### Run security checks

```bash
bandit -r dockit
```

### Format code

```bash
black dockit tests
```

## Pull Request Checks

Before submitting a PR, ensure:

1. **Tests pass:**

   ```bash
   pytest
   ```

2. **Code is formatted:**

   ```bash
   black dockit tests
   ```

3. **No linting issues:**

   ```bash
   ruff check dockit tests
   ```

4. **No security issues:**

   ```bash
   bandit -r dockit
   ```

## GitHub Actions Status

[![Tests](https://github.com/developerdevice/Dockit/workflows/Tests/badge.svg)](https://github.com/developerdevice/Dockit/actions/workflows/tests.yml)
[![Code Quality](https://github.com/developerdevice/Dockit/workflows/Code%20Quality/badge.svg)](https://github.com/developerdevice/Dockit/actions/workflows/quality.yml)

## Configuration Files

- `.github/workflows/tests.yml` - Main test workflow
- `.github/workflows/quality.yml` - Code quality checks
- `pyproject.toml` - Tool configuration (pytest, black, ruff)

## Debugging Failed Workflows

1. Check the workflow run on GitHub Actions
2. Look at the job logs
3. Try reproducing locally with same Python version
4. Open an issue if stuck
