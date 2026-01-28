.. _example_set_get_test_test_24_5:

Example: Pipe multiline JSON
----------------------------

Pipe formatted multiline JSON

**Command:**

.. code-block:: bash

   $ cat << 'EOF' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_multiline.txt" set
   Multiline JSON parsed correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_5`` in the FAE test suite.
