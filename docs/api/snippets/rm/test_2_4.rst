.. code-block:: console

   $ fae nested.txt set '.empty.child="value"'

.. code-block:: console

   $ fae nested.txt rm '.empty.child'

.. code-block:: console

   $ fae nested.txt get
   {
       "empty": {}
   }
