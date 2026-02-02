Search for non-existent name returns empty result

.. code-block:: bash

   $ fae *.txt *.json find 'name=="nonexistent"'
   (Expected: empty)
   Correctly returned empty
