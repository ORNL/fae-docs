A key explicitly set to null prints null and exits 0; it is not a miss

.. code-block:: console

   $ fae "exit_codes.txt" set 'empty=null'

.. code-block:: console

   $ fae "exit_codes.txt" get empty
   null
   (exit code: 0)
   Exit code 0, stdout and stderr as expected
