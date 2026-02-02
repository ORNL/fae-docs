Returns empty when no single element satisfies both conditions

.. code-block:: bash

   $ fae *.txt *.json find 'people[x].age>40 and people[x].department=="Engineering"'
   (Expected: empty)
   Correctly returned empty
