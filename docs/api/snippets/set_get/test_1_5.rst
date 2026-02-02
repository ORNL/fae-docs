Set and retrieve a string containing escaped quotes

.. code-block:: bash

   $ fae "basic_strings.txt" set 'quoted="she said \"hello\""'

.. code-block:: bash

   $ fae "basic_strings.txt" get "quoted"
   "she said \"hello\""
