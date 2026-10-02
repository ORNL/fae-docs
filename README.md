# FAE Documentation

This repository contains the Sphinx documentation for FAE (File Attribute Extension),
a command-line tool for local metadata management on POSIX filesystems developed at OLCF.

## New release

A new release of the documentation will require making changes to the
release and version qualifiers in docs/conf.py.

## Building the Documentation

### Prerequisites

Install documentation dependencies:

```bash
pip install -r requirements.txt
```

You should have already run the tests in the test suite at this point. 

```
mkdir -p tests/test_documentation
cp -r <path_to_test_suite>/tests tests/test_documentation
```

### Build HTML Documentation

```bash
make html
```

The built documentation will be in `docs/_build/html/`.


### Building pdf Document

To build a pdf you will first need to create latex and then install a bunch of
dependencies to support he latex build.

```
apt-get install latexmk texlive-xetex fonts-freefont-otf texlive-lang-chinese fonts-noto-cjk fonts-symbola
make latext
cd docs/_build/latex
make all
```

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
python scripts/generate_examples.py tests/test_documentation docs/api/
```

### Build with Fresh Examples

```bash
make build
```

This regenerates examples from tests and then builds the HTML documentation.

## Adding New Documentation

1. Create new `.rst` files in the appropriate directory
2. Add the file to the relevant `toctree` directive
3. Build and verify: `make html`

## Contributing

When adding examples:

1. Create a test in the test suite first
2. Run `make generate-examples` to update documentation
3. This ensures all documented examples are verified working
