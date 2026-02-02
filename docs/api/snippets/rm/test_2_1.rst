Remove a specific key from a deeply nested object

.. code-block:: bash

   $ (cd "rm_attr_test_dir" && fae "nested.txt" get)
   Expected:
   {"a":{"b":{"c":{"e":"other"}}}}
   Actual:
   {"a":{"b":{"c":{"e":"other"}}}}
