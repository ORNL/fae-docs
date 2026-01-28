.. _example_set_get_test_test_23_1b:

Example: test\_23\_1b
---------------------

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/document.pdf" get "document"
   {
       "title": "Annual Report 2024",
       "author": "Jane Smith",
       "created": "2024-01-15",
       "tags": [
           "finance",
           "quarterly",
           "public"
       ],
       "version": 2.1,
       "draft": false
   }
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_23_1b`` in the FAE test suite.
