.. _examples_mv_group_1:

Basic File Move Between Repos
=============================

Tests the fundamental daemon capability: detecting when a file with fae metadata
is moved from one repository to another and automatically transferring the
metadata to the destination repository's .fae folder.

DESIGN DECISIONS:

- The daemon uses inotify (Linux) or FSEvents (macOS) to watch for IN\_MOVED\_FROM
  and IN\_MOVED\_TO events across all registered fae repositories

- When a move is detected, the daemon correlates the source and destination by
  matching inode or move cookie, then transfers metadata atomically

- Metadata is MOVED, not copied - the source repo should have no trace after
- Round-trip moves (A->B->A) must preserve metadata integrity
- The daemon must handle moves in both directions between any pair of repos

This is the core value proposition of the daemon: seamless metadata portability
across repository boundaries without manual intervention.


.. _example_mv_test_1_1:

Simple file move with metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Move a file with metadata from repo A to repo B

**Command:**

.. code-block:: console

   $ touch file1.txt

**Set metadata:**

.. code-block:: console

   $ fae file1.txt set 'name="test_file"'

**Set metadata:**

.. code-block:: console

   $ fae file1.txt set 'value=42'

**Command:**

.. code-block:: console

   $ mv file1.txt file1.txt
   Metadata successfully moved with file

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_1``.

