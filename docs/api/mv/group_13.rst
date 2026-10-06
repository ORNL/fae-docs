.. _examples_mv_group_13:

Metadata Cleanup Verification
=============================

Explicitly verifies that source repositories are properly cleaned after moves.

DESIGN DECISIONS:

- After a move completes, the source repo must have no trace of the metadata
- Cleanup must be atomic with the transfer - no window for stale data
- The .fae folder in the source should not retain orphaned entries
- Cleanup should happen even if the destination write succeeds but source
  would fail (transactional semantics)

Stale metadata in source repos would cause confusion and waste storage.
This test group specifically validates the cleanup behavior.


.. _example_mv_test_13_1:

Source repo metadata cleaned up
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

13.1 Source repo metadata cleaned up

**Command:**

.. code-block:: console

   $ fae repo_a/cleanup_test.txt get
   (no metadata)
   13.1 Source repo metadata cleaned up


.. _example_mv_test_13_2:

Destination repo has metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

13.2 Destination repo has metadata

**Command:**

.. code-block:: console

   $ fae repo_b/cleanup_test.txt get
   (metadata present)
   13.2 Destination repo has metadata

