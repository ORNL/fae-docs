nums has three elements; nums[10] is absent

.. code-block:: console

   $ fae "exit_codes.txt" set 'nums=[1,2,3]'

.. code-block:: console

   $ fae "exit_codes.txt" get 'nums[10]'
   (exit code: 3)
   Exit code 3, stdout and stderr as expected
