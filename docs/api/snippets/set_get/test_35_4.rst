config exists but config.nope does not

.. code-block:: console

   $ fae "exit_codes.txt" set 'config.debug=true'

.. code-block:: console

   $ fae "exit_codes.txt" get config.nope
   (exit code: 3)
   Exit code 3, stdout and stderr as expected
