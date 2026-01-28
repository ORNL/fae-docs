.. _example_set_get_test_test_24_8:

Example: Pipe key=value format
------------------------------

Pipe simple key=value assignment

**Command:**

.. code-block:: bash

   $ echo 'piped_key="piped_value"' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_keyvalue.txt" set
   key=value pipe worked

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_8`` in the FAE test suite.
