Error Handling
==============

Every command reports a concise error when it fails, never a Python
traceback. Error messages and exit codes are described with each command,
and the shared codes in :ref:`exit-codes`. The examples at the end come from
the regression tests that hold FAE to this: each shows a command that is
expected to fail, and what it says instead.

.. _examples_tracebacks:

Examples
--------

Examples generated from the ``tracebacks`` test suite.

.. toctree::
   :maxdepth: 2

   group_1
   group_2
   group_3
   group_4
   group_5