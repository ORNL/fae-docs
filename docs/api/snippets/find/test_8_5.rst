Multiple directory arguments without -r are all skipped

.. code-block:: bash

   $ fae "subdir1" "subdir2" find 'category=="fruit"'
   (Expected: empty)
   Correctly returned empty
