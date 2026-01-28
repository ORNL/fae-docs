.. _example_set_get_test_test_1_5:

Example: String with escaped quotes
-----------------------------------

Set and retrieve a string containing escaped quotes

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'quoted="she said \"hello\""'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "quoted"
   "she said \"hello\""

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_5`` in the FAE test suite.
