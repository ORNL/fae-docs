A directory without a plugin.json must be refused without a traceback.

.. code-block:: console

   $ cd 'repo' && fae plugin install 'plugin_src/not-a-plugin'
   Exit code: 1
   ERROR Provided plugin directory path is not valid plugin_src/not-a-plugin, unable to locate plugin.json
   completed without a Python traceback
