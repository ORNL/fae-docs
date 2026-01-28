.. _example_set_get_test_test_14_2:

Example: String with tabs
-------------------------

Set string containing tab character

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'tabbed="hello\tworld"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "tabbed"
   "hello\tworld"
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_14_2`` in the FAE test suite.
