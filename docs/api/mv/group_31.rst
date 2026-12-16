.. _examples_mv_group_31:

A Daemon for Another State Directory
====================================

Tests what happens when FAE\_GLOBAL\_STATE\_ROOT names one state directory and
a daemon is already running for another.

DESIGN DECISIONS:

- One user runs one daemon on a machine, so no second one is started
- A metadata command warns, says why, and carries on without a daemon
- fae daemon start is refused with the same explanation (exit 1), also when
  this state directory has never had a daemon

- fae daemon restart replaces the other daemon


.. _example_mv_test_31_1:

A metadata command warns and carries on
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

A daemon is running for another state directory; the metadata is stored all the same

**Set metadata:**

.. code-block:: console

   $ fae data.csv set 'run=1'; echo "exit=$?"
   WARNING unable to ensure fae daemon is running: a fae daemon is already running against a different global state directory:
     pid 12345: <other-state>/.fae-global
   Set FAE_GLOBAL_STATE_ROOT=<other-state> to use that daemon, or run `fae daemon restart` to replace it -- repositories registered under <other-state>/.fae-global will no longer be watched after the replacement.
   exit=0

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_1``.


.. _example_mv_test_31_2:

fae daemon start is refused
~~~~~~~~~~~~~~~~~~~~~~~~~~~

The message names the daemon that is running and its state directory

**Command:**

.. code-block:: console

   $ fae daemon start; echo "exit=$?"
   ERROR a fae daemon is already running against a different global state directory:
     pid 12345: <other-state>/.fae-global
   Set FAE_GLOBAL_STATE_ROOT=<other-state> to use that daemon, or run `fae daemon restart` to replace it -- repositories registered under <other-state>/.fae-global will no longer be watched after the replacement.
   exit=1

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_2``.


.. _example_mv_test_31_3:

fae daemon restart replaces the other daemon
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The other daemon is stopped, and one is started for this state directory

**Command:**

.. code-block:: console

   $ fae daemon restart; echo "exit=$?"
   WARNING stopping fae daemon (pid 12345) serving state root <other-state>/.fae-global; repositories registered there are no longer watched.
   Daemon started (v4.0.0).
   exit=0

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_3``.


.. _example_mv_test_31_4:

Stop the other daemon, then start this one
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Name the other state directory to stop its daemon

**Command:**

.. code-block:: console

   $ FAE_GLOBAL_STATE_ROOT=<other-state> fae daemon stop
   Daemon stopped.

**Command:**

.. code-block:: console

   $ fae daemon start; echo "exit=$?"
   Daemon started (v4.0.0).
   exit=0

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_4``.

