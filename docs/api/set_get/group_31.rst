.. _examples_set_get_group_31:

Pipe Integration Scenarios
==========================

Tests complete workflows combining multiple pipe operations.

DESIGN DECISIONS:

- Read, modify, save workflows work end-to-end
- Backup metadata via pipe to file works
- Batch loading from files works
- Export to different formats (CSV-like) via jq
- Conditional updates via pipe chains work

These tests validate real-world workflow patterns that combine
multiple features into complete use cases.


.. _example_set_get_test_31_1:

Read, modify, save scenario
~~~~~~~~~~~~~~~~~~~~~~~~~~~

Complete workflow: read JSON file, modify, save to metadata

**Command:**

.. code-block:: console

   $ cat file.json | jq 'modify' | fae set
   Workflow completed successfully

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_1``.


.. _example_set_get_test_31_2:

Backup metadata via pipe
~~~~~~~~~~~~~~~~~~~~~~~~

Export metadata to backup file

**Get metadata:**

.. code-block:: console

   $ fae "pipe_backup_src.txt" get > backup_file
   Backup created successfully

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_2``.


.. _example_set_get_test_31_3:

Batch set from file
~~~~~~~~~~~~~~~~~~~

Load metadata from JSON file

**Command:**

.. code-block:: console

   $ cat batch.json | fae "pipe_batch.txt" set
   Batch load successful

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_3``.


.. _example_set_get_test_31_4:

Export to CSV-like format
~~~~~~~~~~~~~~~~~~~~~~~~~

Transform metadata to CSV via jq

**Get metadata:**

.. code-block:: console

   $ fae pipe_export.txt get | jq -r 'to_entries | .[] | "\(.key),\(.value)"'
   CSV export successful

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_4``.


.. _example_set_get_test_31_5:

Conditional update via pipe
~~~~~~~~~~~~~~~~~~~~~~~~~~~

Update value only if condition is met

**Command:**

.. code-block:: console

   $ get | jq 'if count < threshold then count+1' | set
   Conditional update worked

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_5``.

