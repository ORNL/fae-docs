Attempting to remove from a path that doesn't exist should fail

.. code-block:: console

   $ fae_rm_attr 'fruits.txt' '.a.x.y'
   Exit code: 1
   ERROR Key not found: x
   Command failed with expected error
