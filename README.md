# FAE Documentation

This repository contains the Sphinx documentation for FAE (File Attribute Extension),
a command-line tool for local metadata management on POSIX filesystems developed at OLCF.

## Building the Documentation

### Prerequisites

Install documentation dependencies:

```bash
pip install -r requirements.txt
```

### Build HTML Documentation

```bash
make html
```

The built documentation will be in `docs/_build/html/`.

### Development Server

For live reloading during development:

```bash
make livehtml
```

Or if you need port forwarding.

```bash
make livehtml SPHINXOPTS="" O="--host 0.0.0.0"
```

## Generating Examples from Tests

Examples in the documentation are generated from the FAE test suite to ensure accuracy.

### Test Directory Structure

Test files should be organized as:

```
tests/test_documentation/
├── test_1_1/
│   ├── commands.sh    # Test commands
│   └── output.txt     # Expected output
├── test_1_2/
│   ├── commands.sh
│   └── output.txt
└── ...
```

### commands.sh Format

```bash
# Test 1.1: Simple string assignment
# Set and retrieve a simple string value
# Set metadata
fae "file.txt" set 'name="apple"'
# Get metadata
fae "file.txt" get "name"
# Result: pass
# JSON output matched expected
```

### Generate Examples

```bash
make generate-examples
```

Or manually:

```bash
python scripts/generate_examples.py tests/test_documentation docs/examples/
```

### Build with Fresh Examples

```bash
make build
```

This regenerates examples from tests and then builds the HTML documentation.

## Documentation Structure

```
docs/
├── index.rst                 # Main landing page
├── conf.py                   # Sphinx configuration
├── user_guide/
│   ├── installation.rst
│   ├── quickstart.rst
│   ├── concepts.rst
│   ├── basic_usage.rst
│   ├── metadata_operations.rst
│   ├── queries.rst
│   ├── plugins.rst
│   ├── background_service.rst
│   ├── datafed_integration.rst
│   └── constellation_integration.rst
├── examples/
│   ├── index.rst             # Examples index
│   └── test_*.rst            # Generated from tests
├── api/
│   ├── cli_reference.rst
│   └── configuration.rst
├── _static/                  # Static assets
└── _templates/               # Custom templates
```

## Adding New Documentation

1. Create new `.rst` files in the appropriate directory
2. Add the file to the relevant `toctree` directive
3. Build and verify: `make html`

## Contributing

When adding examples:

1. Create a test in the test suite first
2. Run `make generate-examples` to update documentation
3. This ensures all documented examples are verified working
