The metadata is at the new name, and nothing is left at the old one

.. code-block:: console

   $ fae input.nw set 'method="dft"'

.. code-block:: console

   $ fae input.nw mv input_v2.nw; echo "exit=$?"
   exit=0

.. code-block:: console

   $ fae input_v2.nw get
   {
       "method": "dft"
   }

.. code-block:: console

   $ fae input.nw get; echo "exit=$?"
   exit=3
