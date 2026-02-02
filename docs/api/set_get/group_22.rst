.. _examples_set_get_group_22:

Removing/Deleting Values
========================

Tests the ability to delete metadata keys and values.

DESIGN DECISIONS:

- The 'rm' command removes a file's metadata
- Individual keys may be removable via 'rm key'
- Removing a nested key preserves siblings
- Removing a key makes it 'not exist' (different from null)
- Bulk removal of all metadata is supported

Delete operations complete the CRUD lifecycle. Users need to be able
to remove metadata they no longer want without removing the file itself.


.. _example_set_get_test_22_1:

Setup has all keys
~~~~~~~~~~~~~~~~~~

Verify all keys are present before deletion tests

**Command:**

.. code-block:: console

   $ fae "delete.txt" get
   {
       "keep": "stays",
       "remove": "goes",
       "nested": {
           "keep": "stays",
           "remove": "goes"
       }
   }
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_22_1``.

