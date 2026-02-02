Merge JSON from multiple sources

.. code-block:: bash

   $ jq -s 'add' <(echo '{a:1}') <(echo '{b:2}') | set
   Inputs combined correctly
