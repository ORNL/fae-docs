.. _example_set_get_test_test_4_1:

Example: Null value
-------------------

Set and retrieve null value

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" set 'nothing=null'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" get "nothing"
   null

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_1`` in the FAE test suite.
