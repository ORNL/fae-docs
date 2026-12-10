#!/usr/bin/env python3
"""
Generate Sphinx documentation examples from FAE test suite.

This script parses test files from the hierarchical test documentation structure
and generates RST documentation organized by category and test group, plus
standalone snippets for inclusion in other documentation.

Structure expected (the fae_test_suite `tests/` directory as it is after
`run_all_suites.sh`; see fae_test_suite/tests/DOCS_FORMAT.md):
    {tests_dir}/{category}/docs/{group_num}/test_{test_id}/

Output structure:
    docs/examples/
    ├── index.rst
    ├── {category}/
    │   ├── index.rst
    │   └── group_{num}.rst
    └── snippets/
        └── {category}/
            └── test_{group}_{test}.rst

Usage:
    python generate_examples.py ../fae_test_suite/tests docs/api/
"""

import json
import re
import sys
from pathlib import Path
from typing import Optional


# Every default suite of run_all_suites.sh (DEFAULT_SUITES there). shared and
# fsprobe are left out: they need a provisioned multi-user environment.
#
# plugin_ingest covers two commands, `fae plugin` and `fae <path> ingest`.
# The suite may be split into `plugin` and `ingest`;
# when that lands, replace 'plugin_ingest' here with 'plugin' and 'ingest' so
# the examples are written into docs/api/plugin/ and docs/api/ingest/.
CATEGORIES = [
    'completion', 'edit', 'find', 'mv', 'plugin_ingest', 'rm', 'set_get',
    'tracebacks',
]

# Paths that only exist on the machine that ran the suite. The suite writes
# relative paths and placeholders already (tests/test_lib.sh doc_sanitize);
# this is the second line of defence, and scripts/check_paths.py the third.
_WORKSPACE_PREFIX = re.compile(
    r"(?:/[^\s'\"]+)*/tests/[A-Za-z0-9_]+/[A-Za-z0-9_]+(?:/repos?)?/"
)
_HOME_PREFIX = re.compile(r"(?:/home|/Users)/[^/\s'\"]+")


def parse_commands_file(filepath: Path) -> dict:
    """Parse a commands.sh file and extract test metadata and commands."""
    content = filepath.read_text()
    lines = content.strip().split('\n')

    result = {
        'test_id': '',
        'title': '',
        'description': '',
        'commands': [],
        'passed': False,
        # None for a narrative record (a scenario written with
        # doc_test_start and no result of its own): not a failed test.
        'result': None,
    }

    for line in lines:
        line = line.strip()

        # IDs are not only numbers: T15, 28a, 4.1a2, T19F-code.
        if match := re.match(r'^#\s*Test\s+(\S+):\s*(.+)$', line):
            result['test_id'] = match.group(1)
            result['title'] = match.group(2)

        # "#~" lines are written by the test library (result message,
        # "Checked: ...", helper comments), not by a test author: never prose.
        elif line.startswith('#~'):
            continue

        elif line.startswith('#') and not result['description'] and result['title']:
            desc = line.lstrip('# ').strip()
            if desc and not desc.startswith('Result:') and desc not in ('Set metadata', 'Get metadata'):
                result['description'] = desc

        elif line.startswith('# Result:'):
            result['result'] = line.split(':', 1)[1].strip()
            result['passed'] = result['result'] == 'pass'

        elif line and not line.startswith('#'):
            result['commands'].append(line)

    return result


def parse_output_file(filepath: Path) -> list[dict]:
    """Parse an output.txt file and extract command/output pairs."""
    content = filepath.read_text()
    lines = content.strip().split('\n')

    pairs = []
    current_command = None
    current_output = []

    for line in lines:
        if line.startswith('#'):
            continue

        if line.startswith('$ '):
            if current_command:
                pairs.append({
                    'command': current_command,
                    'output': '\n'.join(current_output).strip()
                })
            current_command = line[2:]
            current_output = []

        elif line.startswith('Result:') or line.startswith('JSON output'):
            continue

        elif current_command:
            if line.strip():
                current_output.append(line)

    if current_command:
        pairs.append({
            'command': current_command,
            'output': '\n'.join(current_output).strip()
        })

    return pairs


def parse_metadata_file(filepath: Path) -> dict:
    """Parse a metadata.json file."""
    if not filepath.exists():
        return {}
    try:
        return json.loads(filepath.read_text())
    except (json.JSONDecodeError, IOError):
        return {}


def parse_group_description(filepath: Path) -> tuple[str, str]:
    """Parse a group_description.txt file, returning (title, description)."""
    if not filepath.exists():
        return '', ''

    content = filepath.read_text().strip()
    lines = content.split('\n')

    if not lines:
        return '', ''

    title = lines[0].strip()
    description = '\n'.join(lines[1:]).strip()

    return title, description

def rst_escape(text: str) -> str:
    """Escape special RST characters."""
    escaped = (
        text
        .replace("\\", r"\\")
        .replace("*", r"\*")
        .replace("_", r"\_")
        .replace("`", r"\`")
    )
    # A leading "- " or "+ " would make the line a bullet list item (e.g. the
    # title "- at a terminal, ..."); escape the marker so it stays text.
    if escaped[:2] in ("- ", "+ "):
        escaped = "\\" + escaped
    return escaped


def parse_test_name(name: str) -> tuple:
    """Parse test name for sorting, handling non-numeric suffixes."""
    parts = name.split('_')
    result = []
    for part in parts[1:]:  # Skip 'test' prefix
        match = re.match(r'^(\d+)(.*)$', part)
        if match:
            result.append((int(match.group(1)), match.group(2)))
        else:
            result.append((0, part))
    return tuple(result)


def format_description_for_rst(text: str) -> str:
    """Format description text for proper RST rendering."""
    lines = text.strip().split('\n')
    result = []
    prev_was_list = False

    for line in lines:
        stripped = line.strip()
        is_list_item = stripped.startswith('- ') or stripped.startswith('* ')

        # Add blank line before first list item
        if is_list_item and not prev_was_list and result and result[-1] != '':
            result.append('')

        result.append(line)
        prev_was_list = is_list_item

    return '\n'.join(result)


def deduplicate_output_pairs(output_pairs: list[dict]) -> list[dict]:
    """Deduplicate command/output pairs, preferring versions with output."""
    seen_commands = {}
    for pair in output_pairs:
        cmd_normalized = pair['command'].strip()
        if cmd_normalized not in seen_commands:
            seen_commands[cmd_normalized] = pair
        elif pair['output'] and not seen_commands[cmd_normalized]['output']:
            seen_commands[cmd_normalized] = pair
    return list(seen_commands.values())


# `fae` as a command word: at the start, or after whitespace, ; & | or (.
# `fae-daemon` counts; `fae_x` and `fae-foo` do not.
_FAE_CMD = re.compile(r'(^|[\s;&|(])fae(-daemon)?(\s|$)')

# Tests left out of the documentation because they show no fae command.
omitted_tests = 0


def shows_fae_command(output_pairs: list[dict]) -> bool:
    """True when a test shows at least one fae command, which is what makes
    an example worth publishing. A value check with no command, or a test
    whose only commands are plain shell, documents nothing about fae."""
    return any(_FAE_CMD.search(pair['command']) for pair in output_pairs)


def format_command_block(pair: dict) -> list[str]:
    """Format a single command/output pair as RST."""
    rst_lines = []

    cmd = clean_command_path(pair['command'])

    rst_lines.extend([
        ".. code-block:: console",
        "",
        f"   $ {cmd}",
    ])

    if pair['output']:
        for line in pair['output'].splitlines():
            if not re.match(r'^(Output matched expected|Result:.*|JSON output matched.*)$', line):
                rst_lines.append(f"   {clean_command_path(line)}")

    rst_lines.append("")
    return rst_lines


def generate_test_snippet(test_dir: Path, category: str, output_dir: Path) -> Optional[Path]:
    """Generate a standalone includable snippet for a single test."""
    commands_file = test_dir / 'commands.sh'
    output_file = test_dir / 'output.txt'

    if not commands_file.exists():
        return None

    test_info = parse_commands_file(commands_file)

    output_pairs = []
    if output_file.exists():
        output_pairs = parse_output_file(output_file)

    if not shows_fae_command(output_pairs):
        return None

    rst_lines = []

    if test_info['description']:
        rst_lines.extend([rst_escape(test_info['description']), ""])

    unique_pairs = deduplicate_output_pairs(output_pairs)

    for pair in unique_pairs:
        rst_lines.extend(format_command_block(pair))

    snippet_file = output_dir / f"{test_dir.name}.rst"
    snippet_file.write_text('\n'.join(rst_lines))
    return snippet_file


def generate_test_rst(test_dir: Path, category: str) -> Optional[str]:
    """Generate RST snippet for a single test within a group page."""
    commands_file = test_dir / 'commands.sh'
    output_file = test_dir / 'output.txt'
    metadata_file = test_dir / 'metadata.json'

    if not commands_file.exists():
        return None

    test_info = parse_commands_file(commands_file)
    metadata = parse_metadata_file(metadata_file)

    output_pairs = []
    if output_file.exists():
        output_pairs = parse_output_file(output_file)

    if not shows_fae_command(output_pairs):
        global omitted_tests
        omitted_tests += 1
        return None

    test_name = test_dir.name
    anchor = f"example_{category}_{test_name}"

    title_raw = test_info['title'] or test_name
    title = rst_escape(title_raw)

    rst_lines = [
        f".. _{anchor}:",
        "",
        title,
        "~" * len(title),
        "",
    ]

    if test_info['description']:
        rst_lines.extend([rst_escape(test_info['description']), ""])

    unique_pairs = deduplicate_output_pairs(output_pairs)

    for pair in unique_pairs:
        cmd = clean_command_path(pair['command'])

        if ' set ' in cmd:
            rst_lines.append("**Set metadata:**")
        elif ' get ' in cmd:
            rst_lines.append("**Get metadata:**")
        elif ' find ' in cmd:
            rst_lines.append("**Find files:**")
        elif ' rm ' in cmd:
            rst_lines.append("**Remove metadata:**")
        elif ' mv ' in cmd:
            rst_lines.append("**Move metadata:**")
        else:
            rst_lines.append("**Command:**")

        rst_lines.append("")
        rst_lines.extend(format_command_block(pair))

    if test_info['result'] is None:
        return '\n'.join(rst_lines)

    status_class = "tip" if test_info['passed'] else "warning"
    status_symbol = "✓" if test_info['passed'] else "✗"
    status_text = "verified" if test_info['passed'] else "failing"

    rst_lines.extend([
        f".. admonition:: Test Status",
        f"   :class: {status_class}",
        "",
        f"   {status_symbol} This example is {status_text} by test ``{test_name}``.",
        "",
    ])

    return '\n'.join(rst_lines)


def clean_command_path(text: str) -> str:
    """Make a command or output line machine-independent.

    A path inside a suite workspace (`.../tests/<suite>/<workspace>/x.txt`)
    becomes relative (`x.txt`), and what is left of a home directory becomes
    `~`. Applied to output lines as well as commands: error messages name
    absolute paths too.
    """
    text = _WORKSPACE_PREFIX.sub('', text)
    return _HOME_PREFIX.sub('~', text)


def generate_group_rst(group_dir: Path, category: str, group_num: str) -> Optional[str]:
    """Generate RST for an entire test group."""
    group_desc_file = group_dir / 'group_description.txt'
    group_meta_file = group_dir / 'group_metadata.json'

    group_metadata = parse_metadata_file(group_meta_file)
    group_title_from_txt, group_desc_from_txt = parse_group_description(group_desc_file)

    test_dirs = sorted([
        d for d in group_dir.iterdir()
        if d.is_dir() and d.name.startswith('test_')
    ], key=lambda d: parse_test_name(d.name))

    if not test_dirs:
        return None

    # Priority: JSON name > txt first line > fallback
    title = group_metadata.get('name') or group_title_from_txt or f"Group {group_num}"
    title = rst_escape(title)

    # Priority: JSON description > txt content
    description = group_metadata.get('description') or group_desc_from_txt or ''

    rst_lines = [
        f".. _examples_{category}_group_{group_num}:",
        "",
        title,
        "=" * len(title),
        "",
    ]

    if description:
        formatted_desc = format_description_for_rst(rst_escape(description))
        rst_lines.extend([formatted_desc, "", ""])

    shown = 0
    for test_dir in test_dirs:
        test_rst = generate_test_rst(test_dir, category)
        if test_rst:
            shown += 1
            rst_lines.append(test_rst)
            rst_lines.append("")

    # Every test in the group was left out: there is no page to link to.
    if not shown:
        return None

    return '\n'.join(rst_lines)


def generate_category_index(category: str, groups: list[tuple[str, str]]) -> str:
    """Generate index.rst for a category.
    
    Args:
        category: Category name
        groups: List of (group_num, title) tuples
    """
    return f"See :ref:`appendix_{category}` for the complete test cases.\n"


def generate_main_index(categories: list[str]) -> str:
    """Generate the main examples index.rst."""
    rst_lines = [
        ".. _examples:",
        "",
        "Examples",
        "========",
        "",
        "The following examples are automatically generated from the FAE test suite.",
        "This ensures that all documented examples are verified and working.",
        "",
        ".. toctree::",
        "   :maxdepth: 2",
        "",
    ]

    for category in sorted(categories):
        rst_lines.append(f"   {category}/index")

    return '\n'.join(rst_lines)


def main():
    if len(sys.argv) < 3:
        print("Usage: python generate_examples.py <tests_dir> <output_dir>")
        print("Example: python generate_examples.py tests/test_documentation docs/examples/")
        sys.exit(1)

    tests_dir = Path(sys.argv[1])
    output_dir = Path(sys.argv[2])

    if not tests_dir.exists():
        print(f"Error: Tests directory '{tests_dir}' does not exist")
        sys.exit(1)

    output_dir.mkdir(parents=True, exist_ok=True)

    # Create snippets directory
    snippets_base_dir = output_dir / 'snippets'
    snippets_base_dir.mkdir(parents=True, exist_ok=True)

    categories_processed = []
    total_snippets = 0

    for category in CATEGORIES:
        category_dir = tests_dir / category / 'docs'

        if not category_dir.exists():
            print(f"Warning: Category directory '{category_dir}' not found, skipping")
            continue

        group_dirs = sorted([
            d for d in category_dir.iterdir()
            if d.is_dir() and d.name.isdigit()
        ], key=lambda d: int(d.name))

        if not group_dirs:
            print(f"Warning: No test groups found in {category_dir}")
            continue

        print(f"Processing category '{category}': {len(group_dirs)} groups")

        category_output_dir = output_dir / category
        category_output_dir.mkdir(parents=True, exist_ok=True)

        # Create snippets directory for this category
        snippets_dir = snippets_base_dir / category
        snippets_dir.mkdir(parents=True, exist_ok=True)

        # A skipped group has no command records. Keep its previously captured
        # examples, visibly marked, so guide includes do not become broken.
        skipped = {d.name for d in group_dirs
                   if not list(d.glob('test_*/commands.sh'))
                   and (category_output_dir / f'group_{d.name}.rst').exists()}

        # Start the category FRESH: a test or group removed from the suite
        # must not leave its page behind. Only generated files are removed;
        # precursor_index.rst is hand-written and index.rst is rebuilt below.
        for stale in list(category_output_dir.glob('group_*.rst')) + list(
            snippets_dir.glob('*.rst')
        ):
            if stale.parent == category_output_dir:
                group = stale.stem.removeprefix('group_')
            else:
                group = stale.stem.removeprefix('test_').split('_')[0]
            if group not in skipped:
                stale.unlink()

        group_nums = []
        category_snippets = 0

        for group_dir in group_dirs:
            group_num = group_dir.name
            
            # Get title for index
            group_metadata = parse_metadata_file(group_dir / 'group_metadata.json')
            group_title_from_txt, _ = parse_group_description(group_dir / 'group_description.txt')
            group_title = group_metadata.get('name') or group_title_from_txt or f"Group {group_num}"

            if group_num in skipped:
                group_file = category_output_dir / f'group_{group_num}.rst'
                content = group_file.read_text()
                notice = ('.. note::\n\n   This group was skipped in the latest suite run. '
                          'These are previously captured results.\n\n')
                if notice not in content:
                    title_end = content.index('\n\n', content.index('\n\n') + 2)
                    content = content[:title_end + 2] + notice + content[title_end + 2:]
                    group_file.write_text(content)
                group_nums.append((group_num, group_title))
                continue

            # Generate group page
            group_rst = generate_group_rst(group_dir, category, group_num)

            if group_rst:
                group_file = category_output_dir / f"group_{group_num}.rst"
                group_file.write_text(group_rst)
                print(f"  Generated: {group_file}")
                group_nums.append((group_num, group_title))

            # Generate individual snippets for each test in this group
            test_dirs = [
                d for d in group_dir.iterdir()
                if d.is_dir() and d.name.startswith('test_')
            ]

            for test_dir in test_dirs:
                snippet_file = generate_test_snippet(test_dir, category, snippets_dir)
                if snippet_file:
                    category_snippets += 1

        print(f"  Generated {category_snippets} snippets in {snippets_dir}")
        total_snippets += category_snippets

        if group_nums:
            index_content = generate_category_index(category, group_nums)
            index_file = category_output_dir / "index.rst"
            precursor_file = category_output_dir / "precursor_index.rst"
        
            # Read content from precursor_index.rst if it exists
            if precursor_file.exists():
                base_content = precursor_file.read_text()
            else:
                base_content = ""
        
            # Combine precursor content with generated content
            full_content = base_content + "\n" + index_content
        
            # Write fresh index.rst each time
            index_file.write_text(full_content)
            print(f"  Generated: {index_file}")
            categories_processed.append(category)


    appendix_dir = output_dir.parent / 'appendix'
    appendix_dir.mkdir(exist_ok=True)
    entries = []
    for category in categories_processed:
        title = category.replace('_', ' ').title()
        groups = sorted((output_dir / category).glob('group_*.rst'),
                        key=lambda p: int(p.stem.split('_')[1]))
        content = [f'.. _appendix_{category}:', '', title, '=' * len(title), '',
                   f'.. _examples_{category}:', '', '.. toctree::',
                   '   :maxdepth: 2', '']
        content.extend(f'   ../api/{category}/{g.stem}' for g in groups)
        (appendix_dir / f'{category}.rst').write_text('\n'.join(content) + '\n')
        entries.append(f'   {category}')
    (appendix_dir / 'index.rst').write_text(
        'Test Case Appendix\n==================\n\n'
        'Complete command sequences, captured output and test results live here.\n'
        'The guide and reference use excerpts from these records to explain individual features.\n\n'
        '.. toctree::\n   :maxdepth: 2\n\n' + '\n'.join(entries) + '\n')

    #if categories_processed:
    #    main_index = generate_main_index(categories_processed)
    #    main_index_file = output_dir / "index.rst"
    #    main_index_file.write_text(main_index)
    #    print(f"Generated: {main_index_file}")

    print(f"\nProcessed {len(categories_processed)} categories")
    print(f"Generated {total_snippets} includable snippets")
    print(f"Omitted {omitted_tests} tests that show no fae command")


if __name__ == '__main__':
    main()
