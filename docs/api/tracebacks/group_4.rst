.. _examples_tracebacks_group_4:

Runtime Boundary Traceback Regressions
======================================

Filesystem, working-directory, completion, setup, and import failures must be
contained by the command-line boundary.


.. _example_tracebacks_test_T29:

Invalid global-state parent
~~~~~~~~~~~~~~~~~~~~~~~~~~~

Non-permission OSError subclasses must not escape setup.

**Command:**

.. code-block:: console

   $ FAE_GLOBAL_STATE_ROOT='global-parent-file' fae setup
   Exit code: 1
   ERROR fae's state directory cannot be created:
     global-parent-file/.fae-global
     Not a directory
     This location comes from FAE_GLOBAL_STATE_ROOT, or
     from your home directory when that is unset. It has
     to be a directory fae can create inside.
     Setting this up is what `fae setup` does, so there is
     nothing else to try until the location is usable.
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T29``.


.. _example_tracebacks_test_T30:

Repository scan race
~~~~~~~~~~~~~~~~~~~~

A disappearing directory during status must be reported without FileNotFoundError.

**Command:**

.. code-block:: console

   $ cd 'scan-race' && PYTHONPATH='scandir-injection' FAE_TEST_SCANDIR_TARGET='scan-race' fae status
   Exit code: 1
   ERROR The repository directory disappeared while it was being scanned:
     scan-race
   Repository
       scan-race
   Sharing
       declared   private
       effective  you only           in sync
   Daemon Service Health (<host>)
       [33mSTOPPED[0m
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T30``.


.. _example_tracebacks_test_T32:

Deleted current working directory
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Repository lookup from an unlinked cwd must not expose os.getcwd failure.

**Command:**

.. code-block:: console

   $ d=$(mktemp -d 'deleted-cwd-parent/cwd.XXXXXX') && cd "$d" && rmdir "$d" && fae status
   Exit code: 1
   ERROR The current working directory no longer exists.
     No such file or directory
     Something deleted the directory this shell is in.
     `cd` somewhere that exists and run the command again.
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T32``.


.. _example_tracebacks_test_T33:

Malformed argcomplete environment
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Completion parser selection must reject an invalid COMP\_POINT without traceback.

**Command:**

.. code-block:: console

   $ _ARGCOMPLETE=1 COMP_LINE='fae ' COMP_POINT=not-an-integer fae
   Exit code: 0
   status 
   cache 
   share 
   subrepo 
   init 
   setup 
   plugin 
   version 
   daemon 
   mapping 
   --help 
   --recursive 
   -h 
   -r 
   docs/
   run_all_tests.sh 
   test_01_action_tracebacks.sh 
   test_02_persisted_state_tracebacks.sh 
   test_03_plugin_tracebacks.sh 
   test_04_runtime_tracebacks.sh 
   test_05_daemon_tracebacks.sh 
   test_common.sh 
   traceback_test/
   completed without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T33``.


.. _example_tracebacks_test_T34:

Missing argcomplete registration executable
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Setup must report an unavailable register-python-argcomplete without RuntimeError.

**Command:**

.. code-block:: console

   $ PATH='setup-path' FAE_GLOBAL_STATE_ROOT='setup-root' fae setup
   Exit code: 1
   ERROR Daemon exited with code 1 before becoming healthy.
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T34``.


.. _example_tracebacks_test_T35:

Missing import dependency
~~~~~~~~~~~~~~~~~~~~~~~~~

The installed entry point must not dump an import traceback.

**Command:**

.. code-block:: console

   $ PYTHONPATH='import-block' fae version
   Exit code: 1
   ERROR fae cannot start: a module it needs is missing (No module named jq (injected)).
     Reinstall fae into this Python environment.
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T35``.

