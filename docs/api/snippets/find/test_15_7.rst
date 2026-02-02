Index beyond array length returns no matches

.. code-block:: bash

   $ fae *.txt *.json find 'people[10].age>0'
   (Expected: empty)
   Correctly returned empty
