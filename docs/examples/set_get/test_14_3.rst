.. _example_set_get_test_test_14_3:

Example: String with newlines
-----------------------------

Set string containing newline character

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'multiline="line1\nline2"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "multiline"
   "line1\nline2"
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_14_3`` in the FAE test suite.
