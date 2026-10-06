A failing pip subprocess must be summarized without CalledProcessError.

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
