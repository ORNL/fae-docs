With the daemon still working through the burst, a file is tagged and moved to another repository

.. code-block:: console

   $ touch file1.txt; fae file1.txt set 'name="test_file"'; fae file1.txt set 'value=42'

.. code-block:: console

   $ mv repo_a/file1.txt repo_b/file1.txt
