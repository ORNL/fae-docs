.. _example_set_get_test_test_14_1:

Example: String with leading/trailing spaces
--------------------------------------------

Preserve spaces in string values

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'padded="  spaces  "'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "padded"
   "  spaces  "

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_14_1`` in the FAE test suite.
