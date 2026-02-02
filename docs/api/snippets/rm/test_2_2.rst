Remove an entire nested object branch

.. code-block:: bash

   $ (cd "rm_attr_test_dir" && fae "nested.txt" get)
   Expected:
   {"x":{"w":"shallow"}}
   Actual:
   {"x":{"w":"shallow"}}
