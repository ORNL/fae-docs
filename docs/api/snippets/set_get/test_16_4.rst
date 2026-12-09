.. code-block:: console

   $ fae "nested_update.txt" set 'parent.child1="ONE"'

.. code-block:: console

   $ fae "nested_update.txt" get "parent"
   {
       "child1": "ONE",
       "child2": "two"
   }
