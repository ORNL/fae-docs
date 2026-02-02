Name binding works with recursive search

.. code-block:: bash

   $ fae "find_test_dir" -r find 'people[x].age>30 and people[x].department=="Engineering"'
   file1.txt
