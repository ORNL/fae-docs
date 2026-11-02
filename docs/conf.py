# Configuration file for the Sphinx documentation builder.
#
# FAE - File Attribute Extensions
# A command-line tool for local metadata management on POSIX filesystems

import os
import sys

# -- Project information -----------------------------------------------------
project = 'FAE'
copyright = '2025, Oak Ridge National Laboratory'
author = 'OLCF Data Management Team'
release = '0.8.0'
version = '0.8'

# -- General configuration ---------------------------------------------------
extensions = [
    'sphinx.ext.autodoc',
    'sphinx.ext.viewcode',
    'sphinx.ext.napoleon',
    'sphinx.ext.intersphinx',
    'sphinx_copybutton',
    'myst_parser',
]

templates_path = ['_templates']
# Snippets are only ever pulled in with ``.. include::`` (which ignores this
# list), and each precursor_index.rst is copied into its index.rst by
# scripts/generate_examples.py; built as documents they are orphan pages,
# duplicate labels and hundreds of warnings.
exclude_patterns = [
    '_build', 'Thumbs.db', '.DS_Store', 'api/snippets', 'api/*/precursor_index.rst',
]

html_favicon = "_static/favicon.ico"

# Source file suffixes
source_suffix = {
    '.rst': 'restructuredtext',
    '.md': 'markdown',
}

# The master toctree document
master_doc = 'index'

# -- Options for HTML output -------------------------------------------------
html_theme = 'sphinx_rtd_theme'
html_static_path = ['_static']
html_css_files = ["fae.css"]
html_title = 'FAE Documentation'
html_logo = "_static/FAE_transparent_3.png"
# Theme options
html_theme_options = {
    'navigation_depth': 4,
    'collapse_navigation': False,
    'sticky_navigation': True,
}

# -- Extension configuration -------------------------------------------------

# Napoleon settings (for Google/NumPy style docstrings)
napoleon_google_docstring = True
napoleon_numpy_docstring = True

# Intersphinx mapping
intersphinx_mapping = {
    'python': ('https://docs.python.org/3', None),
}

# Copy button settings
copybutton_prompt_text = r">>> |\.\.\. |\$ "
copybutton_prompt_is_regexp = True
copybutton_only_copy_prompt_lines = True  # Add this

# -- Latex Build -------------------------------------------------------------
latex_engine = 'xelatex'

latex_elements = {
    'fontpkg': r'''
\defaultfontfeatures[\rmfamily,\sffamily]{Ligatures=TeX}
    ''',
    'preamble': r'''
\usepackage{xeCJK}
\setCJKmainfont{Noto Sans CJK SC}
\setCJKmonofont{Noto Sans Mono CJK SC}

% Keep Western punctuation out of the CJK character classes.
% Without this, xeCJK treats U+2019 as CJK punctuation, renders it
% full width from the CJK font, and adds inter script glue, which
% produces "FAE' s".
\xeCJKDeclareCharClass{Default}{"2018, "2019, "201C, "201D,
                                "2013, "2014, "2026, "00B7,
                                "2032, "2033, "00AB, "00BB}

% Fallback to Symbola for emoji and symbols
\usepackage{newunicodechar}
\newfontfamily{\symbola}{Symbola}
\DeclareTextFontCommand{\textsymbola}{\symbola}
''',
}
