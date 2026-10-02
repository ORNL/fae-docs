.. _examples_set_get_group_25:

Piping Output from Get
======================

Tests piping the output of 'get' to other commands.

DESIGN DECISIONS:

- Get output is valid JSON that can be piped to jq
- Output works with grep, sed, awk, and other text tools
- Output can be redirected to files
- Output can be piped to another fae set command (copy metadata)
- Output is machine-readable by default

This enables the full Unix pipeline pattern: fae <file> get | jq | fae <file> set.


.. _example_set_get_test_25_1:

Pipe get to jq
~~~~~~~~~~~~~~

Pipe get output through jq for processing

**Get metadata:**

.. code-block:: console

   $ fae "pipe_output.txt" get | jq -r '.name'
   jq processed get output correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_1``.


.. _example_set_get_test_25_2:

Pipe get to grep
~~~~~~~~~~~~~~~~

Pipe get output through grep for searching

**Get metadata:**

.. code-block:: console

   $ fae "pipe_output.txt" get | grep -o '"name"'
   grep found pattern in get output

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_2``.


.. _example_set_get_test_25_3:

Pipe get to wc
~~~~~~~~~~~~~~

Pipe get output through wc for counting

**Get metadata:**

.. code-block:: console

   $ fae "pipe_output.txt" get "long_text" | tr -d '"' | wc -c
   wc counted characters correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_3``.


.. _example_set_get_test_25_4:

Pipe get array to jq
~~~~~~~~~~~~~~~~~~~~

Pipe array from get through jq to access element

**Get metadata:**

.. code-block:: console

   $ fae "pipe_output.txt" get "tags" | jq -r '.[1]'
   Array element accessed via jq

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_4``.


.. _example_set_get_test_25_5:

Pipe get to file
~~~~~~~~~~~~~~~~

Redirect get output to a file

**Get metadata:**

.. code-block:: console

   $ fae "pipe_output.txt" get > output_file
   Output redirected to file successfully

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_5``.


.. _example_set_get_test_25_6:

Pipe get to sed
~~~~~~~~~~~~~~~

Transform get output with sed

**Get metadata:**

.. code-block:: console

   $ fae "pipe_output.txt" get "name" | sed 's/test/modified/'
   sed transformation worked

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_6``.


.. _example_set_get_test_25_7:

Pipe get to awk
~~~~~~~~~~~~~~~

Process get numeric output with awk

**Get metadata:**

.. code-block:: console

   $ fae "pipe_output.txt" get "number" | awk '{print $1 * 2}'
   awk calculation correct

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_7``.


.. _example_set_get_test_25_8:

Chain get to another set
~~~~~~~~~~~~~~~~~~~~~~~~

Copy metadata from one file to another via pipe

**Get metadata:**

.. code-block:: console

   $ fae "pipe_output.txt" get | fae "pipe_chain_dest.txt" set
   Metadata copied via pipe

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_8``.

