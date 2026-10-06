.. _examples_tracebacks_group_5:

Foreground Daemon Traceback Regressions
=======================================

The installed fae-daemon command must fail with concise diagnostics when its
state cannot be initialized. It must not expose asyncio or daemon internals.


.. _example_tracebacks_test_T36:

Daemon log/state path failure
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Foreground daemon startup must translate global/log path OSError failures.

**Command:**

.. code-block:: console

   $ FAE_GLOBAL_STATE_ROOT='daemon-parent-file' fae-daemon
   Exit code: 1
   ERROR fae's state directory cannot be created:
     daemon-parent-file/.fae-global
     Not a directory
     This location comes from FAE_GLOBAL_STATE_ROOT, or
     from your home directory when that is unset. It has
     to be a directory fae can create inside.
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T36``.


.. _example_tracebacks_test_T37:

Daemon registry missing
~~~~~~~~~~~~~~~~~~~~~~~

Foreground daemon startup must report a missing registry without traceback.

**Command:**

.. code-block:: console

   $ FAE_GLOBAL_STATE_ROOT='daemon-missing-registry' fae-daemon
   Exit code: 1
   fae-daemon: not starting: a fae daemon is already running against a different global state directory:
     pid 2822255: ~/.fae-global
   Set FAE_GLOBAL_STATE_ROOT=~ to use that daemon, or run `fae daemon restart` to replace it -- repositories registered under ~/.fae-global will no longer be watched after the replacement.
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T37``.


.. _example_tracebacks_test_T38:

Daemon initialization state failure
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Malformed registry entries must be contained by the foreground daemon boundary.

**Command:**

.. code-block:: console

   $ FAE_GLOBAL_STATE_ROOT='daemon-bad-registry-entry' fae-daemon
   Exit code: 1
   fae-daemon: not starting: a fae daemon is already running against a different global state directory:
     pid 2822255: ~/.fae-global
   Set FAE_GLOBAL_STATE_ROOT=~ to use that daemon, or run `fae daemon restart` to replace it -- repositories registered under ~/.fae-global will no longer be watched after the replacement.
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T38``.

