.. code-block:: console

   $ stat -c '%a %G' .
   2775 <group>

.. code-block:: console

   $ fae init

.. code-block:: console

   $ fae share status
   Share policy
       declared     shared with <group>
       modes        directories 2775, files 0664
       effective    everyone (in sync)
       tree         conforms
       exposed      none
