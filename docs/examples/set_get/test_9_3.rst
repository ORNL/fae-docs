.. _example_set_get_test_test_9_3:

Example: Set array element in object
------------------------------------

Modify specific element of array within object

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[1]="inactive"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags[1]"
   "inactive"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_9_3`` in the FAE test suite.
