.. _example_set_get_test_test_13_4:

Example: Mixed Unicode
----------------------

Set and retrieve mixed Unicode content

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'mixed="Hello 世界 🌍"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "mixed"
   "Hello 世界 🌍"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_13_4`` in the FAE test suite.
