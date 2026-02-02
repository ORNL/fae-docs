Set array as property of nested object

.. code-block:: bash

   $ fae "arrays_in_objects.txt" set 'user.tags=["admin", "active"]'

.. code-block:: bash

   $ fae "arrays_in_objects.txt" get "user.tags"
   [
       "admin",
       "active"
   ]
