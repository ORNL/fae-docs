Foreground daemon startup must translate global/log path OSError failures.

.. code-block:: console

   $ FAE_GLOBAL_STATE_ROOT='daemon-parent-file' fae-daemon; echo "exit=$?"
   ERROR fae's state directory cannot be created:
     daemon-parent-file/.fae-global
     Not a directory
     This location comes from FAE_GLOBAL_STATE_ROOT, or
     from your home directory when that is unset. It has
     to be a directory fae can create inside.
   exit=1
