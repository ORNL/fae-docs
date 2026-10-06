After 'rm', the key is absent again

.. code-block:: console

   $ fae "exit_codes.txt" set 'temp="gone soon"'; fae "exit_codes.txt" rm temp

.. code-block:: console

   $ fae "exit_codes.txt" get temp
   (exit code: 3)
   Exit code 3, stdout and stderr as expected
