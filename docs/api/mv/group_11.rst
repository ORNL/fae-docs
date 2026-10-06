.. _examples_mv_group_11:

Move to Nested Locations
========================

Tests moving files to and from deeply nested directory structures.

DESIGN DECISIONS:

- Path depth should not affect metadata transfer correctness
- Moving to a deep destination must create all necessary metadata path entries
- Moving from a deep source must correctly identify the source repo
- Relative paths in metadata storage must handle arbitrary nesting
- No hardcoded path depth limits

Deep directory structures are common in large projects. The daemon must
handle paths of any reasonable length.


.. _example_mv_test_11_1a:

Deep nesting destination
~~~~~~~~~~~~~~~~~~~~~~~~

11.1a Deep nesting destination

**Command:**

.. code-block:: console

   $ fae repo_c/deep/nested/dir/to_nest.txt get
   (metadata present)
   11.1a Deep nesting destination


.. _example_mv_test_11_1b:

Deep nesting value correct
~~~~~~~~~~~~~~~~~~~~~~~~~~

11.1b Deep nesting value correct

**Get metadata:**

.. code-block:: console

   $ fae repo_c/deep/nested/dir/to_nest.txt get nesting
   test
   11.1b Deep nesting value correct


.. _example_mv_test_11_1c:

Deep nesting - source cleaned
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

11.1c Deep nesting - source cleaned

**Command:**

.. code-block:: console

   $ fae repo_a/to_nest.txt get
   (no metadata)
   11.1c Deep nesting - source cleaned


.. _example_mv_test_11_2a:

From deep nesting
~~~~~~~~~~~~~~~~~

11.2a From deep nesting

**Command:**

.. code-block:: console

   $ fae repo_a/from_deep.txt get
   (metadata present)
   11.2a From deep nesting


.. _example_mv_test_11_2b:

From deep nesting value
~~~~~~~~~~~~~~~~~~~~~~~

11.2b From deep nesting value

**Get metadata:**

.. code-block:: console

   $ fae repo_a/from_deep.txt get source
   deep
   11.2b From deep nesting value


.. _example_mv_test_11_2c:

From deep nesting - source cleaned
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

11.2c From deep nesting - source cleaned

**Command:**

.. code-block:: console

   $ fae repo_c/deep/nested/dir/from_deep.txt get
   (no metadata)
   11.2c From deep nesting - source cleaned

