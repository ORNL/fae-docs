.. _example_set_get_test_test_29_3:

Example: Combine inputs with process substitution
-------------------------------------------------

Merge JSON from multiple sources

**Command:**

.. code-block:: bash

   $ jq -s 'add' <(echo '{a:1}') <(echo '{b:2}') | set
   Inputs combined correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_29_3`` in the FAE test suite.
