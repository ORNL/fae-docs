Update nested property without affecting siblings

.. code-block:: bash

   $ fae "nested_update.txt" set 'parent.child1="ONE"'

.. code-block:: bash

   $ fae "nested_update.txt" get "parent"
   {
       "child1": "ONE",
       "child2": "two"
   }
