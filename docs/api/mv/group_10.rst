.. _examples_mv_group_10:

Concurrent Operations
=====================

Tests race conditions where file operations and metadata operations happen
simultaneously.

DESIGN DECISIONS:

- The daemon must be resilient to race conditions
- If metadata is being written while a file is moved, no data should be lost
- The daemon should not crash or hang on race conditions
- Eventual consistency is acceptable - final state must be correct
- File locking should be minimal to avoid performance degradation

Race conditions are the hardest bugs to reproduce and fix. These tests
attempt to trigger timing-sensitive code paths.


.. _example_mv_test_10_1:

Race condition - file has metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

10.1 Race condition - file has metadata

**Command:**

.. code-block:: console

   $ fae repo_b/race.txt get
   (metadata present)
   10.1 Race condition - file has metadata


.. _example_mv_test_10_1b:

Race condition - source cleaned
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

10.1b Race condition - source cleaned

**Command:**

.. code-block:: console

   $ fae repo_a/race.txt get
   (no metadata)
   10.1b Race condition - source cleaned


.. _example_mv_test_10_2:

Daemon survives race condition
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Check the daemon is running

**Command:**

.. code-block:: console

   $ fae daemon status
   10.2 Daemon survives race condition

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_10_2``.

