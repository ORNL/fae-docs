Both files, and their metadata, are left as they were

.. code-block:: console

   $ fae new.csv mv results.csv; echo "exit=$?"
   ERROR results.csv already exists. Nothing was moved; use -f to overwrite it (its metadata is replaced too, if new.csv has any).
   exit=1
