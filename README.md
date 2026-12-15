# FAE Documentation

This repository contains the Sphinx documentation for FAE (File Attribute Extensions),
a command-line tool for local metadata management on POSIX filesystems developed at OLCF.

**Read the documentation: <https://ornl.github.io/fae-docs>**

## New release

A new release of the documentation will require making changes to the
release and version qualifiers in docs/conf.py.

## Building the Documentation

The rendered documentation is published at <https://ornl.github.io/fae-docs>
and is rebuilt on every push to `main` (see `.github/workflows/pages.yml`).
The steps below build it locally.

### Prerequisites

Install documentation dependencies:

```bash
pip install -r requirements.txt
```

The command examples are generated from a run of the test suite; see
[Generating Examples from Tests](#generating-examples-from-tests) below.

### Build HTML Documentation

```bash
make html
```

The built documentation will be in `docs/_build/html/`.


### Building pdf Document

To build a pdf you will first need to create latex and then install a bunch of
dependencies to support he latex build.

```
apt-get install latexmk texlive-xetex fonts-freefont-otf texlive-lang-chinese fonts-noto-cjk fonts-symbola sphinx
make latext
cd docs/_build/latex
make all
```

### Development Server

You need to install sphinx for this.

```
python3 -m venv venv
source venv/bin/activate
pip install sphinx sphinx-autobuild sphinx-copybutton  myst_parser sphinx_rtd_theme
```

For live reloading during development:

```bash
make livehtml
```

Or if you need port forwarding.

```bash
make livehtml SPHINXOPTS="" O="--host 0.0.0.0"
```

## Generating Examples from Tests

Examples in the documentation are generated from the FAE test suite
(`fae_test_suite`), so every example is a command that was actually run and
checked. The generator reads the suite's records **in place**; nothing is
copied into this repository.

### 1. Run the test suite until it is green

```bash
cd <fae_test_suite>/tests
./run_all_suites.sh
```

A full run clears each suite's previous records first, so what is left is
exactly this run. Every test, passing or failing, is published: a failing one
appears with a "✗ failing" box, so only import a run where everything passed.

### 2. Generate the example pages

```bash
make generate-examples                                  # suite at ../fae_test_suite
make generate-examples TEST_SUITE_DIR=/path/to/fae_test_suite/tests
```

This imports all eight default suites -- completion, edit, find, mv,
plugin_ingest, rm, set_get and tracebacks -- into `docs/api/<suite>/`
(`group_N.rst` per test group, `index.rst`) and `docs/api/snippets/<suite>/`
(one includable snippet per test). Full test groups are linked from the final Test Case Appendix; command pages
link there and guide pages include command/output excerpts. Pages from a
previous import are removed first, so tests that no longer exist do not linger.
If a group is present but skipped (no command records), its previously captured
examples are retained with a visible note; they are not results of the latest run. Hand-written introductions
live in `docs/api/<suite>/precursor_index.rst`; `index.rst` is rebuilt from it
on every import, so do not edit `index.rst` directly.

### 3. Check for machine-specific paths

```bash
make check-paths
```

Fails if any page names a home directory, `/tmp`, or this machine's user or
host name. The suite already writes relative paths and placeholders such as
`<outside-dir>` and `<host>`; this catches anything that slipped through.

### 4. Review and build

Review `git status` / `git diff` in this repository, then:

```bash
make html
```

`make build` runs steps 2-4 in one go.

### Record format

What the suite writes for each test, and what the generator reads, is
described in `fae_test_suite/tests/DOCS_FORMAT.md`: per test group
`<suite>/docs/<group>/`, per test `test_<id>/` with `metadata.json`,
`commands.sh` and `output.txt`.

## Adding New Documentation

1. Create new `.rst` files in the appropriate directory
2. Add the file to the relevant `toctree` directive
3. Build and verify: `make html`

## Contributing

When adding examples:

1. Create a test in the test suite first
2. Run `make generate-examples` to update documentation
3. This ensures all documented examples are verified working
