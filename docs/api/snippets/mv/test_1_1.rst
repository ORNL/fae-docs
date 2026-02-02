Move a file with metadata from repo A to repo B

.. code-block:: bash

   $ touch file1.txt

.. code-block:: bash

   $ fae file1.txt set 'name="test_file"'

.. code-block:: bash

   $ fae file1.txt set 'value=42'

.. code-block:: bash

   $ mv file1.txt file1.txt
   Metadata successfully moved with file
