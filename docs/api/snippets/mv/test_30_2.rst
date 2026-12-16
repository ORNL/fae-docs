Each file keeps its own name and its own metadata

.. code-block:: console

   $ fae a.h5 set 'run=1'

.. code-block:: console

   $ fae b.h5 set 'run=2'

.. code-block:: console

   $ mkdir archive

.. code-block:: console

   $ fae a.h5 b.h5 mv archive/

.. code-block:: console

   $ fae archive/a.h5 get run
   1

.. code-block:: console

   $ fae archive/b.h5 get run
   2
