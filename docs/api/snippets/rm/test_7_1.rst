Attempting to remove a key that doesn't exist should fail

.. code-block:: console

   $ fae_rm_attr 'fruits.txt' '.nonexistent'
   Exit code: 1
   ERROR Key not found: nonexistent
   Command failed with expected error
