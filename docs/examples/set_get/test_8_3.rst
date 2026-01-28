.. _example_set_get_test_test_8_3:

Example: Very deep nesting
--------------------------

Create and access very deeply nested structure

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'a.b.c.d.e.f="deep"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "a.b.c.d.e.f"
   "deep"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_3`` in the FAE test suite.
