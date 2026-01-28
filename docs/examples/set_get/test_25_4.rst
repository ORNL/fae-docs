.. _example_set_get_test_test_25_4:

Example: Pipe get array to jq
-----------------------------

Pipe array from get through jq to access element

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "tags" | jq -r '.[1]'
   Array element accessed via jq

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_4`` in the FAE test suite.
