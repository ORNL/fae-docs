.. _examples_tracebacks_group_3:

Plugin Traceback Regressions
============================

Plugin environment, network, and copy failures must be translated at the CLI
boundary rather than exposing subprocess, Requests, or shutil tracebacks.


.. _example_tracebacks_test_T26:

Plugin dependency installation failure
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

A failing pip subprocess must be summarized without CalledProcessError.

**Command:**

.. code-block:: console

   $ cd 'plugins' && fae plugin install 'requirements-plugin'
   Exit code: 1
   WARNING: Requirement '/definitely/missing-package.whl' looks like a filename, but the file does not exist
   ERROR: missing-package.whl is not a valid wheel filename.
   ERROR Installing the dependencies for bad_requirements failed (pip exited 1).
     requirements: plugins/.fae/plugins/ingest/bad_requirements/requirements.txt
     The plugin is installed but its environment is not usable; pip's own output above says why.
     Fix the cause, then run 'fae plugin install' to rebuild it.
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T26``.


.. _example_tracebacks_test_T27:

Plugin download connection failure
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

A Requests failure after server discovery must be translated to a CLI error.

**Command:**

.. code-block:: console

   $ cd 'plugins' && fae plugin install 'http://127.0.0.1:35539/plugin.zip'
   Exit code: 1
   ERROR Failed to connect to the URL: ('Connection aborted.', RemoteDisconnected('Remote end closed connection without response'))
     source: http://127.0.0.1:35539/plugin.zip
     Nothing was installed. The server accepted the connection and then dropped it, so this may be worth retrying.
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T27``.


.. _example_tracebacks_test_T28:

Plugin package copy failure
~~~~~~~~~~~~~~~~~~~~~~~~~~~

A special file in a plugin package must not leak shutil.SpecialFileError.

**Command:**

.. code-block:: console

   $ cd 'plugins' && fae plugin install 'special-file-plugin'
   Exit code: 1
   ERROR special_file could not be copied into the repository; nothing was installed.
     special-file-plugin/not-copyable.sock: [Errno 6] No such device or address: 'special-file-plugin/not-copyable.sock'
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T28``.


.. _example_tracebacks_test_T28a:

The plugin package holds a special file
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Precondition for T28: without the socket the copy cannot fail

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_T28a``.

