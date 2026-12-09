.. code-block:: console

   $ FAE_FIND_CACHE=0 fae './*' get '.arr'
   [
       {
           "arr.txt": [
               5,
               6
           ]
       }
   ]

.. code-block:: console

   $ fae './*' get '.arr'; echo "exit=$?"
   [
       {
           "arr.txt": [
               5,
               6
           ]
       }
   ]
   exit=0
