.. _examples_set_get_group_26:

Complex Pipe Chains
===================

Tests multi-step pipe chains combining multiple transformations.

DESIGN DECISIONS:

- Multiple jq transformations can be chained
- Command outputs can be assembled into JSON and piped
- Round-trip transformations (get | transform | set back) work
- Multiple files can be merged via piping
- Filtering and extraction work in pipe chains

These tests demonstrate advanced workflows that power users need:
aggregation, transformation, and multi-file operations.


.. _example_set_get_test_26_1:

Pipe through jq transformation
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Transform data with jq calculations

**Command:**

.. code-block:: console

   $ echo '{...}' | jq '{sum: (.a + .b + .c)}' | fae "pipe_chain.txt" set
   jq sum calculation correct

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_1``.


.. _example_set_get_test_26_2:

Build JSON from commands
~~~~~~~~~~~~~~~~~~~~~~~~

Construct JSON from shell command outputs

**Command:**

.. code-block:: console

   $ Build JSON with whoami, pwd, date | fae "pipe_build.txt" set
   Command output JSON built correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_2``.


.. _example_set_get_test_26_3:

Round-trip transformation
~~~~~~~~~~~~~~~~~~~~~~~~~

Get, transform, and set back to same file

**Get metadata:**

.. code-block:: console

   $ fae pipe_round_trip.txt get | jq '.value = .value * 2' | fae pipe_round_trip.txt set
   Round-trip doubled value correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_3``.


.. _example_set_get_test_26_4:

Merge two files via pipe
~~~~~~~~~~~~~~~~~~~~~~~~

Combine metadata from two files into one

**Set metadata:**

.. code-block:: console

   $ jq -s '.[0] * .[1]' <(get file1) <(get file2) | set file3
   Files merged correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_4``.


.. _example_set_get_test_26_5:

Filter array via pipe
~~~~~~~~~~~~~~~~~~~~~

Use jq to filter array elements

**Set metadata:**

.. code-block:: console

   $ get numbers | jq '[.[] | select(. > 5)]' | set filtered
   Array filtered correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_5``.


.. _example_set_get_test_26_6:

Extract and reformat via pipe
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Restructure data using jq

**Command:**

.. code-block:: console

   $ get person | jq '{fullName: ...}' | set
   Data reformatted correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_6``.

