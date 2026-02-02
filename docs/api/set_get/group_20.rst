.. _examples_set_get_group_20:

Error Handling
==============

Tests behavior when operations fail or encounter invalid input.

DESIGN DECISIONS:

- Getting non-existent keys returns null or empty (not an error)
- Invalid JSON syntax produces clear error messages
- Getting from file with no metadata returns empty/null
- Out-of-bounds array access returns null (not an error)
- Errors should be informative but not catastrophic

The system is designed to be forgiving. Missing keys aren't errors -
they're just absent. This makes scripting easier: you don't need to
check if a key exists before reading it.


.. _example_set_get_test_20_1:

Get non-existent key
~~~~~~~~~~~~~~~~~~~~

Attempt to get a key that doesn't exist

**Get metadata:**

.. code-block:: console

   $ fae "errors.txt" get "nonexistent" 2>&1
   null
   Info test - output: null

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_1``.


.. _example_set_get_test_20_2:

Invalid JSON syntax
~~~~~~~~~~~~~~~~~~~

Attempt to set invalid JSON

**Set metadata:**

.. code-block:: console

   $ fae "errors.txt" set 'invalid json {{{{' 2>&1
   Unrecognized assignment syntax, missing ':' or '=' followed by value in invalid json {{{{
   Info test - output: Unrecognized assignment syntax, missing ':' or '=' followed by value in invalid json {{{{

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_2``.


.. _example_set_get_test_20_3:

Get from empty metadata
~~~~~~~~~~~~~~~~~~~~~~~

Get from file with no metadata set

**Get metadata:**

.. code-block:: console

   $ fae "no_metadata.txt" get 2>&1
   Info test - output:

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_3``.


.. _example_set_get_test_20_4:

Array out of bounds
~~~~~~~~~~~~~~~~~~~

Access array index beyond array length

**Get metadata:**

.. code-block:: console

   $ fae "errors.txt" get "arr[100]" 2>&1
   null
   Info test - output: null

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_4``.

