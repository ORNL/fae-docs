.. _example_set_get_test_test_7_1:

Example: Simple object
----------------------

Set and retrieve a simple JSON object

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" set '{ "name": "John", "age": 30 }'

**Command:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" get
   {
       "name": "John",
       "age": 30
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_7_1`` in the FAE test suite.
