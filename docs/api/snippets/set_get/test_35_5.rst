exists is a string, so exists.deeper is absent

.. code-block:: console

   $ fae "exit_codes.txt" get exists.deeper
   (exit code: 3)
   Exit code 3, stdout and stderr as expected
