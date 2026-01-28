.. _example_set_get_test_test_31_4:

Example: Export to CSV-like format
----------------------------------

Transform metadata to CSV via jq

**Get metadata:**

.. code-block:: bash

   $ fae get | jq -r 'to_entries | .[] | "\(.key),\(.value)"'
   CSV export successful

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_4`` in the FAE test suite.
