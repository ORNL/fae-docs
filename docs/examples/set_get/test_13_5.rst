.. _example_set_get_test_test_13_5:

Example: Accented characters
----------------------------

Set and retrieve accented Latin characters

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'french="café résumé naïve"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "french"
   "café résumé naïve"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_13_5`` in the FAE test suite.
