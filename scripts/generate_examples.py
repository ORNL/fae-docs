#!/usr/bin/env python3
"""
Generate Sphinx documentation examples from FAE test suite.

This script parses test files (commands.sh and output.txt) and generates
RST documentation snippets that can be included in the main documentation.

Usage:
    python generate_examples.py /path/to/tests/test_documentation docs/examples/
"""

import os
import re
import sys
from pathlib import Path
from typing import Optional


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
    }
    
    for line in lines:
        line = line.strip()
        
        # Extract test ID and title from first comment
        if match := re.match(r'^#\s*Test\s+([\d.]+):\s*(.+)$', line):
            result['test_id'] = match.group(1)
            result['title'] = match.group(2)
        
        # Extract description from second comment
        elif line.startswith('#') and not result['description'] and result['title']:
            desc = line.lstrip('# ').strip()
            if desc and not desc.startswith('Result:') and desc not in ('Set metadata', 'Get metadata'):
                result['description'] = desc
        
        # Check for pass/fail status
        elif '# Result: pass' in line:
            result['passed'] = True
        
        # Extract actual commands (non-comment, non-empty lines)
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
        # Skip comment lines
        if line.startswith('#'):
            continue
        
        # Command line starts with $
        if line.startswith('$ '):
            # Save previous command/output pair
            if current_command:
                pairs.append({
                    'command': current_command,
                    'output': '\n'.join(current_output).strip()
                })
            current_command = line[2:]  # Remove '$ ' prefix
            current_output = []
        
        # Skip result lines
        elif line.startswith('Result:') or line.startswith('JSON output'):
            continue
        
        # Output line - collect any non-command, non-skip line
        elif current_command:
            # Include non-empty lines as output
            if line.strip():
                current_output.append(line)
    
    # Don't forget the last pair
    if current_command:
        pairs.append({
            'command': current_command,
            'output': '\n'.join(current_output).strip()
        })
    
    return pairs


def generate_rst(test_dir: Path) -> Optional[str]:
    """Generate RST documentation from a test directory."""
    commands_file = test_dir / 'commands.sh'
    output_file = test_dir / 'output.txt'
    
    if not commands_file.exists():
        print(f"Warning: {commands_file} not found, skipping")
        return None
    
    test_info = parse_commands_file(commands_file)
    
    # Parse output if available
    output_pairs = []
    if output_file.exists():
        output_pairs = parse_output_file(output_file)
    
    # Generate RST content
    test_id = test_info['test_id'] or test_dir.name
    category = test_dir.parent.name
    anchor = f"example_{category}_{test_dir.name}"

    def rst_escape(text: str) -> str:
        return (
            text
            .replace("\\", r"\\")
            .replace("*", r"\*")
            .replace("_", r"\_")
            .replace("`", r"\`")
        )

    title_raw = test_info['title'] or test_dir.name
    title = rst_escape(title_raw)
    
    rst_lines = [
        f".. _{anchor}:",
        "",
        f"Example: {title}",
        "-" * (9 + len(title)),
        "",
    ]
    
    if test_info['description']:
        rst_lines.extend([rst_escape(test_info['description']), ""])
    
    # Deduplicate commands, keeping ones with output over ones without
    seen_commands = {}
    for pair in output_pairs:
        # Normalize command for comparison
        cmd_normalized = pair['command'].strip()
        if cmd_normalized not in seen_commands:
            seen_commands[cmd_normalized] = pair
        elif pair['output'] and not seen_commands[cmd_normalized]['output']:
            # Prefer the version with output
            seen_commands[cmd_normalized] = pair
    
    unique_pairs = list(seen_commands.values())
    
    # Generate command blocks
    for i, pair in enumerate(unique_pairs):
        # Simplify the file path for documentation
        cmd = pair['command']
        # Replace long test paths with simpler versions
        cmd = re.sub(r'/home/\w+/fae_test_suite/tests/test_workspace/', '', cmd)
        
        # Determine command type for labeling
        if ' set ' in cmd:
            rst_lines.append("**Set metadata:**")
        elif ' get ' in cmd:
            rst_lines.append("**Get metadata:**")
        elif ' find ' in cmd:
            rst_lines.append("**Find files:**")
        elif ' rm ' in cmd:
            rst_lines.append("**Remove metadata:**")
        else:
            rst_lines.append("**Command:**")
        
        rst_lines.extend([
            "",
            ".. code-block:: bash",
            "",
            f"   $ {cmd}",
        ])
        
        if pair['output']:
            for line in pair['output'].splitlines():
                # Skip verification lines
                if re.match(r'^(Output matched expected|Result:.*|JSON output matched.*)$', line):
                    continue
                rst_lines.append(f"   {line}")
        
        rst_lines.append("")
    
    # Add test status badge
    status_class = "tip" if test_info['passed'] else "warning"
    status_symbol = "✓" if test_info['passed'] else "✗"
    status_text = "verified" if test_info['passed'] else "failing"
    
    rst_lines.extend([
        f".. admonition:: Test Status",
        f"   :class: {status_class}",
        "",
        f"   {status_symbol} This example is {status_text} by test ``{test_dir.name}`` in the FAE test suite.",
        "",
    ])
    
    return '\n'.join(rst_lines)


def generate_index(test_dirs: list[Path], output_dir: Path) -> str:
    """Generate an index.rst file for all examples."""
    title = output_dir.name.replace('_', ' ')
    rst_lines = [
        f"{title}",
        "=" * len(title),
        "",
        "The following examples are automatically generated from the FAE test suite.",
        "This ensures that all documented examples are verified and working.",
        "",
        ".. toctree::",
        "   :maxdepth: 1",
        "",
    ]
    
    for test_dir in sorted(test_dirs):
        rst_lines.append(f"   {test_dir.name}")
    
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
    
    # Find all test directories
    test_dirs = [d for d in tests_dir.iterdir() if d.is_dir() and d.name.startswith('test_')]
    
    if not test_dirs:
        print(f"Warning: No test directories found in {tests_dir}")
        sys.exit(0)
    
    print(f"Found {len(test_dirs)} test directories")
    
    # Generate RST for each test
    generated = []
    for test_dir in sorted(test_dirs):
        rst_content = generate_rst(test_dir)
        if rst_content:
            output_file = output_dir / f"{test_dir.name}.rst"
            output_file.write_text(rst_content)
            print(f"Generated: {output_file}")
            generated.append(test_dir)
    
    # Generate index
    if generated:
        index_content = generate_index(generated, output_dir)
        index_file = output_dir / "index.rst"
        index_file.write_text(index_content)
        print(f"Generated: {index_file}")
    
    print(f"\nSuccessfully generated {len(generated)} example files")


if __name__ == '__main__':
    main()
