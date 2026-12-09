.. code-block:: console

   $ fae nested.txt set 'a.b=1'

.. code-block:: console

   $ fae nested.txt rm a.b 2>&1

.. code-block:: console

   $ fae nested.txt get
   {
       "a": {}
   }
