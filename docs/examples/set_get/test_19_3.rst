.. _example_set_get_test_test_19_3:

Example: Deep nesting (10 levels)
---------------------------------

Create and access 10-level deep nesting

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/deep_nesting.txt" set 'l1.l2.l3.l4.l5.l6.l7.l8.l9.l10="bottom"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/deep_nesting.txt" get "l1.l2.l3.l4.l5.l6.l7.l8.l9.l10"
   "bottom"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_19_3`` in the FAE test suite.
