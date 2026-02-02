Create and access very deeply nested structure

.. code-block:: bash

   $ fae "nested.txt" set 'a.b.c.d.e.f="deep"'

.. code-block:: bash

   $ fae "nested.txt" get "a.b.c.d.e.f"
   "deep"
