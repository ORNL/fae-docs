.. _example_set_get_test_test_13_3:

Example: Chinese characters
---------------------------

Set and retrieve Chinese Unicode string

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'chinese="你好世界"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "chinese"
   "你好世界"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_13_3`` in the FAE test suite.
