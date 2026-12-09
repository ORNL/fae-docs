# FAE Documentation Style

Conventions for every page under `docs/`. New pages start from one of the
templates below. When a page and this file disagree, fix the page.

## Where things live

| Material | Lives in |
|---|---|
| What a feature is, how to use it, what goes wrong | User Guide (`docs/user_guide/`) |
| Syntax, options, exit codes, lookup tables | Reference (`docs/api/`) |
| Metadata commands (`fae <path>... <action>`) | `docs/api/<command>/precursor_index.rst`, one page per command |
| Repository commands (`fae <command> ...`) | `docs/api/repository_commands.rst`, one section per command; `fae plugin` has its own page, `docs/api/plugin/` |
| Settings, environment variables, files on disk | `docs/api/configuration.rst` |
| Design records | `docs/design/` |

The two command families are called **Repository Commands** and **Metadata
Commands**, everywhere.

The command grammar is written the same way everywhere:

```
fae <path>... [-r] <action> [arguments]
fae <command> [subcommand] [options]
```

## Generated files

- `docs/api/<suite>/index.rst` is generated: `precursor_index.rst` followed by
  the example toctree from `scripts/generate_examples.py`. Edit the precursor,
  then either splice it into `index.rst` (replace everything above the
  `.. _examples_<suite>:` label) or run `make generate-examples`.
- `docs/api/<suite>/group_N.rst` and `docs/api/snippets/` are generated from
  `fae_test_suite`. Never edit them. Changes go to the test suite as prompts.

## Examples and output

- Command output comes from test-suite snippets:
  `.. include:: ../api/snippets/<suite>/test_<id>.rst`.
- Every example not taken from a snippet must be **verified**: run against the
  release the docs describe, with its output compared line by line. A page
  with such examples carries one comment saying so:

  ```rst
  .. Example output on this page not taken from a test is verified by hand
     against the release these docs describe; pending test-suite snippets.
  ```

- An example that cannot be run here (a second user, a second node, a batch
  scheduler) is kept, with a visible note directly after it:

  ```rst
  .. note::

     **Unverified example.** <why it could not be run>.
  ```

- Syntax blocks with placeholders (`fae <path>... rm 'KEY'`) are not output and
  need no comment.

### Example names in hand-written text

| Use | Name |
|---|---|
| A personal repository | `/data/run7` |
| A shared project space | `/project/phoenix`, group `avengers`, users Bob and Susan |
| A generic path in syntax or prose | `/path/to/project` |
| Machine name in output | `<host>` |

Test snippets keep whatever names the tests use.

## No Versions, Dates or Times

Nothing that changes from release to release, or run to run, is typed into a
page or a comment.

- **The FAE version is defined once**: `docs/conf.py` reads it from the test
  snippets. Pages use `|release|`; hand-written output uses `<version>`.
- **No dates or times**, in prose, comments or field lists. Git history
  records when something changed.
- **Volatile values in hand-written output are placeholders**: `<version>`,
  `<date>`, `<time>`, `<pid>`, `<hash>`, `<uuid>`, `<host>`, `<gid>`, and
  `<n>` for counts that depend on the fixture or the machine.
- **No references to working files** such as prompt or issue lists
  (`TEST_SUITE_PROMPTS.md`, `MINOR_ISSUES.md`) in `docs/`, `conf.py` or the
  scripts. They are not part of the documentation.
- Requirements of other software (Python 3.12 or later) are not FAE versions
  and may be stated.

## Headings

- **Title Case**: capitalise every word except articles (a, an, the),
  coordinating conjunctions (and, but, or, nor) and prepositions of three
  letters or fewer (as, at, by, for, in, of, off, on, per, to, up, via).
  The first and last words are always capitalised. Literals in backquotes
  keep their own case.
- Underline characters, in order: `=` page title, `-` section, `^`
  subsection, `~` sub-subsection. Never skip a level.
- One `=` title per page.
- Complete test cases belong in the final Test Case Appendix. Guide and reference pages use focused command/output excerpts, without test status boxes.

## Callouts

| Directive | Use for |
|---|---|
| `.. warning::` | Something that can lose data, expose files, or silently give wrong results |
| `.. important::` | A step that must be done or the feature will not work (trust a plugin, run `fae setup`, run `fae init` as each member) |
| `.. note::` | A helpful aside |

No other admonitions (`tip`, `caution`, `attention`, ...).

## Code blocks

| Language | Content |
|---|---|
| `console` | `$` commands, with their output |
| `bash` | Scripts and batch files, no `$` prompt |
| `toml`, `json` | File contents |
| `text` | Other output, messages without a command, file trees |

## Page templates

### User Guide page

```rst
Page Title
==========

One to three sentences: what the feature does and why you would use it.

Full syntax and options: :ref:`<reference label>`. (Optional: new to FAE?
Start with :doc:`quickstart`.)

<Concept sections>      what it is, how it works
<Task sections>         how to do things, with snippets
<Detail sections>       edge cases, rules, interactions

Troubleshooting
---------------

Symptom Named as the User Sees It
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Limitations
-----------

See Also
--------

* :doc:`<related guide page>`: what it adds
* :ref:`<reference label>`: what it adds
```

- Concept, Task and Detail are an order, not literal headings; leave out
  any that don't apply, never reorder.
- `Troubleshooting`, `Limitations` and `See Also` are literal headings, in
  that order, at the end. Leave out the first two if empty; `See Also` is
  always present. A local test coverage appendix, if needed, follows See Also.
- The full skeleton applies to the task pages (basic_usage, daemon, sharing,
  subrepos, completion, status, custom_plugins, hpc, publishing). Other
  guide pages (about, installation, quickstart, concepts, architecture,
  ingest_plans, roadmap) have the lead, the pointer and `See Also`.
- No "This section covers..." or "This page explains...".

### Metadata command reference page (`docs/api/<command>/precursor_index.rst`)

```rst
``command``
===========

One sentence: what the command does. Introduced in :doc:`<guide page>`. The
complete test cases are in the final appendix.

.. <provenance comment, if the page has hand-captured output>

Syntax
------

.. code-block:: console

   $ fae <path>... [-r] command [options] ARGS

Options
-------

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Option
     - Effect

<Topic sections, ``-``>

Exit Status
-----------

<codes>. See :ref:`exit-codes` for the codes shared by all commands.

```

Between Options and Exit Status come any topic sections the command needs
(and `Subcommands` before Options for a command that has them, such as
`fae plugin`). A link to the final Test Case Appendix follows. A page covering two commands
(`set` and `get`) has one `-` section per command and the sections above as
`^` subsections. Pages for things that are not a fae action (`mv`,
completion, tracebacks) replace Syntax and Options with `How It Works`.

### Repository command section (`docs/api/repository_commands.rst`)

```rst
.. _cmd-fae-<name>:

fae <name>
----------

One sentence: what it does.

Syntax
^^^^^^

Subcommands          (table, only for commands that have them)
^^^^^^^^^^^

Options
^^^^^^^

Exit Status
^^^^^^^^^^^

Explained In
^^^^^^^^^^^^
```

Leave out subsections that don't apply; never reorder them. A command may add
topic subsections (for example `Modes` for `fae share`, `Status States` and
`Platforms` for `fae daemon`) between Options and Exit Status.

### Option tables

Columns are `Option` / `Effect` (or `Subcommand` / `Effect`), widths
`20 80` unless the option names need more.
