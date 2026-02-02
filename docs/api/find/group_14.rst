.. _examples_find_group_14:

Recursive vs Non-Recursive Contrast
===================================

Directly compares recursive and non-recursive behavior on identical queries
to demonstrate the difference clearly. This helps users understand when to use -r.

DESIGN DECISIONS:

- The same query should produce different results based solely on -r flag
- Without -r: only top-level files (or glob matches) are searched
- With -r: entire directory tree is searched
- This contrast should be predictable and documentable
- Users can start without -r for speed, add -r when needed

These side-by-side comparisons serve as documentation-by-example, showing exactly
how the -r flag changes search behavior.


.. _example_find_test_14_1a:

test\_14\_1a
~~~~~~~~~~~~

**Find files:**

.. code-block:: console

   $ fae * find 'category=="vegetable"'
   file3.json

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_14_1a``.


.. _example_find_test_14_1b:

test\_14\_1b
~~~~~~~~~~~~

**Find files:**

.. code-block:: console

   $ fae "find_test_dir" -r find 'category=="vegetable"'
   file3.json
   subdir1/nested/file5.txt

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_14_1b``.


.. _example_find_test_14_2:

Recursive from subdirectory
~~~~~~~~~~~~~~~~~~~~~~~~~~~

Recursive search starting from a subdirectory

**Find files:**

.. code-block:: console

   $ fae "subdir1" -r find 'category=="vegetable"'
   subdir1/nested/file5.txt

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_14_2``.


.. _example_find_test_14_3:

Subdirectory glob no match
~~~~~~~~~~~~~~~~~~~~~~~~~~

Glob at subdirectory level where no files match at that depth

**Find files:**

.. code-block:: console

   $ fae * find 'category=="vegetable"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_14_3``.

