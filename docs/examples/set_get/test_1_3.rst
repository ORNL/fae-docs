.. _example_set_get_test_test_1_3:

Example: Empty string
---------------------

Set and retrieve an empty string value

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set empty = ""

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "empty"
   ""

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_3`` in the FAE test suite.
