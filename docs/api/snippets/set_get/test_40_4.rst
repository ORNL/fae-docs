.. code-block:: console

   $ printf 'stdin/star*.txt\n' | fae - set lit=1

.. code-block:: console

   $ fae 'stdin/star*.txt' get lit
   1
