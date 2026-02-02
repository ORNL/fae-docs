Combine metadata from two files into one

.. code-block:: bash

   $ jq -s '.[0] * .[1]' <(get file1) <(get file2) | set file3
   Files merged correctly
