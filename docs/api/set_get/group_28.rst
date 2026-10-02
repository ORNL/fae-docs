.. _examples_set_get_group_28:

Pipe Error Handling
===================

Tests error conditions when using pipes.

DESIGN DECISIONS:

- Invalid JSON piped to set produces clear error messages
- Empty input is handled gracefully
- Piping to invalid paths fails cleanly
- Piping from files with no metadata returns empty/null
- Errors don't corrupt existing data

Error handling in pipes is critical because failures may be silent.
The system should fail safely and informatively.


.. _example_set_get_test_28_1:

Pipe invalid JSON
~~~~~~~~~~~~~~~~~

Attempt to pipe invalid JSON to set

**Set metadata:**

.. code-block:: console

   $ echo 'not valid json {{{' | fae "pipe_errors.txt" set 2>&1
   Unrecognized assignment syntax, missing ':' or '=' followed by value in not valid json {{{
   Info test - output: Unrecognized assignment syntax, missing ':' or '=' followed by value in not valid json {{{

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_28_1``.


.. _example_set_get_test_28_2:

Pipe empty input
~~~~~~~~~~~~~~~~

Pipe empty string to set (should handle gracefully)

**Set metadata:**

.. code-block:: console

   $ echo '' | fae "pipe_empty_input.txt" set 2>/dev/null; fae "pipe_empty_input.txt" get "existing" 2>/dev/null
   Metadata arguments are missing.
   fae /home/brownjs/software/open/fae_all/fae_test_suite/tests/set_get/set_get_test/pipe_empty_input.txt set <metadata_args>
   "data"
   Info test - output: Metadata arguments are missing.
   fae /home/brownjs/software/open/fae_all/fae_test_suite/tests/set_get/set_get_test/pipe_empty_input.txt set <metadata_args>
   "data"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_28_2``.


.. _example_set_get_test_28_3:

Pipe to invalid path
~~~~~~~~~~~~~~~~~~~~

Attempt to pipe to non-existent path

**Set metadata:**

.. code-block:: console

   $ echo '{"test": 1}' | fae "/nonexistent/path/file.txt" set 2>&1
   File is not in a fae repo /nonexistent/path/file.txt
   Info test - output: File is not in a fae repo /nonexistent/path/file.txt

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_28_3``.


.. _example_set_get_test_28_4:

Pipe get from empty metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Pipe output from file with no metadata

**Get metadata:**

.. code-block:: console

   $ fae "pipe_no_meta.txt" get 2>&1 | cat
   Info test - output:

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_28_4``.

