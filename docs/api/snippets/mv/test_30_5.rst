project2 is a different FAE repository; it now holds the file and its metadata

.. code-block:: console

   $ fae results.csv set 'author="Jane"'

.. code-block:: console

   $ fae results.csv mv ../project2/

.. code-block:: console

   $ (cd ../project2 && fae results.csv get author)
   "Jane"
