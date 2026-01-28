Installation
============

Requirements
------------

* Python 3.12 or later
* POSIX-compliant filesystem

Installation from PyPI
----------------------

.. code-block:: bash

   pip install fae

Installation from Source
------------------------

This is not the recommended approach. 

.. code-block:: bash

   git clone https://github.com/ORNL/fae.git
   cd fae
   bazel build :fae
   python3 -m pip install ./bazel-bin/fae-<version number>-py3-none-any.whl

Verify Installation
-------------------

.. code-block:: bash

   fae version

