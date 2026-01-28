.. _example_set_get_test_test_20_2:

Example: Invalid JSON syntax
----------------------------

Attempt to set invalid JSON

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" set 'invalid json {{{{' 2>&1
   Unrecognized assignment syntax, missing ':' or '=' followed by value in invalid json {{{{
   Info test - output: Unrecognized assignment syntax, missing ':' or '=' followed by value in invalid json {{{{

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_2`` in the FAE test suite.
