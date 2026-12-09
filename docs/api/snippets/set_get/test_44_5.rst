.. code-block:: console

   $ FAE_FIND_CACHE=0 fae './*' get '.items[1].name'
   [
       {
           "arr.txt": "b"
       }
   ]

.. code-block:: console

   $ fae './*' get '.items[1].name'; echo "exit=$?"
   [
       {
           "arr.txt": "b"
       }
   ]
   exit=0
