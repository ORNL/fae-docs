.. _examples_find_group_10:

Error Handling
==============

Tests that invalid inputs produce appropriate errors rather than undefined
behavior or silent failures. Good error handling is essential for usability.

DESIGN DECISIONS:

- Missing required arguments (query) produce clear error messages
- Malformed query syntax fails fast with parse error information
- Error messages should indicate WHAT went wrong, not just THAT something failed
- Non-zero exit codes signal failure for scripting integration
- Errors go to stderr, not stdout (Unix convention)

These tests verify the 'unhappy path' - when users make mistakes, they should
get helpful feedback rather than cryptic failures or silent misbehavior.


.. _example_find_test_10_1:

Missing query argument
~~~~~~~~~~~~~~~~~~~~~~

Find command without query argument should fail

**Command:**

.. code-block:: console

   $ fae 'file1.txt' find
   (Command failed as expected)
   Command failed as expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_10_1``.


.. _example_find_test_10_2:

Invalid query syntax
~~~~~~~~~~~~~~~~~~~~

Malformed query syntax should fail gracefully

**Find files:**

.. code-block:: console

   $ fae 'file1.txt' find 'invalid query >>>'
   (Command failed as expected)
   Command failed as expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_10_2``.

