.. _example_set_get_test_test_22_1:

Example: Setup has all keys
---------------------------

Verify all keys are present before deletion tests

**Command:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/delete.txt" get
   {
       "keep": "stays",
       "remove": "goes",
       "nested": {
           "keep": "stays",
           "remove": "goes"
       }
   }
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_22_1`` in the FAE test suite.
