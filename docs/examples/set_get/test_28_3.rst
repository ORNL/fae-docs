.. _example_set_get_test_test_28_3:

Example: Pipe to invalid path
-----------------------------

Attempt to pipe to non-existent path

**Set metadata:**

.. code-block:: bash

   $ echo '{"test": 1}' | fae "/nonexistent/path/file.txt" set 2>&1
   File is not in a fae repo /nonexistent/path/file.txt
   Info test - output: File is not in a fae repo /nonexistent/path/file.txt

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_28_3`` in the FAE test suite.
