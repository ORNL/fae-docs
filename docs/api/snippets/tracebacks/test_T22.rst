A missing manifest version must be returned as a concise configuration error.

.. code-block:: console

   $ cd 'state' && fae plugin install 'bad-manifest-plugin'
   Exit code: 1
   ERROR bad-manifest-plugin has a plugin.json that is missing or misusing a required field.
     2 validation errors for PluginSchema
   version
     Field required [type=missing, input_value={'name': 'bad'}, input_type=dict]
       For further information visit https://errors.pydantic.dev/2.13/v/missing
   provides
     Field required [type=missing, input_value={'name': 'bad'}, input_type=dict]
       For further information visit https://errors.pydantic.dev/2.13/v/missing
     A manifest needs at least a name and a version, and every file_rules extension must start with a dot.
   failed cleanly without a Python traceback
