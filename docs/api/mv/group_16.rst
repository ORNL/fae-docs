.. _examples_mv_group_16:

Symlinks
========

Tests daemon behavior with symbolic links.

DESIGN DECISIONS:

- Metadata is associated with the real file, not symlinks
- Moving the real file moves the metadata; symlinks become dangling
- The daemon should not follow symlinks when scanning directories
- Symlinks themselves should not have fae metadata
- The daemon must not crash when encountering symlinks

Symlinks add complexity. The daemon takes a simple approach: ignore them
and focus on real files. This avoids infinite loops and confusion.


.. _example_mv_test_16_1:

Real file metadata moved
~~~~~~~~~~~~~~~~~~~~~~~~

16.1 Real file metadata moved

**Command:**

.. code-block:: console

   $ fae repo_b/real_file.txt get
   (metadata present)
   16.1 Real file metadata moved


.. _example_mv_test_16_1b:

Symlink scenario - source cleaned
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

16.1b Symlink scenario - source cleaned

**Command:**

.. code-block:: console

   $ fae repo_a/real_file.txt get
   (no metadata)
   16.1b Symlink scenario - source cleaned


.. _example_mv_test_16_2:

Daemon handles symlink scenarios
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Check the daemon is running

**Command:**

.. code-block:: console

   $ fae daemon status
   16.2 Daemon handles symlink scenarios

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_2``.

