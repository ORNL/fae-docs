.. _example_set_get_test_test_10_4:

Example: Set property of object in array
----------------------------------------

Modify property of object at specific array index

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[1].age=26'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[1].age"
   26

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_10_4`` in the FAE test suite.
