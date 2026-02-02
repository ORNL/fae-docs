Update single property without affecting others

.. code-block:: bash

   $ fae "updates.txt" set 'b=20'

.. code-block:: bash

   $ fae "updates.txt" get
   {
       "a": 1,
       "b": 20,
       "c": 3
   }
