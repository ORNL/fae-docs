Installation
============

Requirements
------------

* Python 3.12 or later
* POSIX-compliant filesystem
* BASH Shell
* Linux OS

Installation from PyPI
----------------------

.. code-block:: console

   $ pip install fae

Installation from Source
------------------------

This is not the recommended approach. 

.. code-block:: console

   $ git clone https://github.com/ORNL/fae.git
   $ cd fae
   $ bazel build :fae
   $ python3 -m pip install ./bazel-bin/fae-<version number>-py3-none-any.whl

Verify Installation
-------------------

.. code-block:: console

   $ fae version

