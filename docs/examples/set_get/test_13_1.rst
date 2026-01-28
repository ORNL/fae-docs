.. _example_set_get_test_test_13_1:

Example: Japanese characters
----------------------------

Set and retrieve Japanese Unicode string

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'greeting="こんにちは"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "greeting"
   "こんにちは"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_13_1`` in the FAE test suite.
