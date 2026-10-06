Using .array.0 instead of .array[0] should fail with helpful message

.. code-block:: console

   $ fae_rm_attr 'fruits.txt' '.numbers.0'
   Exit code: 1
   ERROR Invalid path: numeric key '.0' must use bracket notation '[0]'
   Command failed with expected error
