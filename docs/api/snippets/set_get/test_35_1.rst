A key that exists prints its value and exits 0

.. code-block:: console

   $ fae "exit_codes.txt" set 'exists="yes"'

.. code-block:: console

   $ fae "exit_codes.txt" get exists
   "yes"
   (exit code: 0)
   Exit code 0, stdout and stderr as expected
