.. _example_set_get_test_test_9_4:

Example: Add to array in object
-------------------------------

Append element to array within object

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[2]="verified"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"
   [
       "admin",
       "inactive",
       "verified"
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_9_4`` in the FAE test suite.
