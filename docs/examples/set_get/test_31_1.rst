.. _example_set_get_test_test_31_1:

Example: Read, modify, save scenario
------------------------------------

Complete workflow: read JSON file, modify, save to metadata

**Command:**

.. code-block:: bash

   $ cat file.json | jq 'modify' | fae set
   Workflow completed successfully

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_1`` in the FAE test suite.
