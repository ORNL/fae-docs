Restructure data using jq

.. code-block:: bash

   $ get person | jq '{fullName: ...}' | set
   Data reformatted correctly
