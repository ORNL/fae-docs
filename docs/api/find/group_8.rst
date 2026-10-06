.. _examples_find_group_8:

Directory Behavior
==================

Tests how the find command handles directory arguments with and without the
-r flag. This clarifies the explicit contract around directory handling.

DESIGN DECISIONS:

- Directory paths without -r are SILENTLY SKIPPED (not errors)
- This prevents accidental recursive searches of large directories
- Mixing files and directories: files are searched, directories skipped
- -r flag enables recursive traversal of directory arguments
- Subdirectory globs (dir/\*.txt) work for immediate children without -r
- Explicit file paths always work, regardless of nesting depth

The 'skip directories' behavior was chosen over 'error on directories' to allow
glob patterns that may include directories (e.g., /path/\*) to work gracefully.


.. _example_find_test_8_1:

Directory without -r skipped
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Passing a directory path without -r flag results in directory being skipped

**Find files:**

.. code-block:: console

   $ fae "subdir1" find 'category=="fruit"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_1``.


.. _example_find_test_8_2:

Recursive subdirectory
~~~~~~~~~~~~~~~~~~~~~~

Use -r on subdirectory to search it and all nested directories

**Find files:**

.. code-block:: console

   $ fae "subdir1" -r find 'price>5'
   subdir1/file4.txt
   subdir1/nested/file5.txt

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_2``.


.. _example_find_test_8_3:

Subdirectory glob
~~~~~~~~~~~~~~~~~

Use glob to search immediate contents of subdirectory

**Find files:**

.. code-block:: console

   $ fae subdir1/*.txt find 'category=="fruit"'
   subdir1/file4.txt

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_3``.


.. _example_find_test_8_4:

Explicit nested file
~~~~~~~~~~~~~~~~~~~~

Directly specify a deeply nested file path

**Find files:**

.. code-block:: console

   $ fae "subdir1/nested/file5.txt" find 'name=="eggplant"'
   subdir1/nested/file5.txt

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_4``.


.. _example_find_test_8_5:

Multiple directories skipped
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Multiple directory arguments without -r are all skipped

**Find files:**

.. code-block:: console

   $ fae "subdir1" "subdir2" find 'category=="fruit"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_5``.


.. _example_find_test_8_6:

Mix file and directory
~~~~~~~~~~~~~~~~~~~~~~

When mixing files and directories, only files are searched without -r

**Find files:**

.. code-block:: console

   $ fae "file1.txt" "subdir1" find 'category=="fruit"'
   file1.txt

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_6``.

