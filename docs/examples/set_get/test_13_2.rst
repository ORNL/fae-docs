.. _example_set_get_test_test_13_2:

Example: Emoji characters
-------------------------

Set and retrieve emoji characters

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'emoji="🎉🎊🎁"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "emoji"
   "🎉🎊🎁"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_13_2`` in the FAE test suite.
