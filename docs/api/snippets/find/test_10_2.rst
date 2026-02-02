Malformed query syntax should fail gracefully

.. code-block:: bash

   $ fae 'file1.txt' find 'invalid query >>>'
   (Command failed as expected)
   Command failed as expected
