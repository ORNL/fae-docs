Modify value deep within nested structure

.. code-block:: bash

   $ fae "complex.txt" set 'company.departments[0].employees[1].level=6'

.. code-block:: bash

   $ fae "complex.txt" get "company.departments[0].employees[1].level"
   6
