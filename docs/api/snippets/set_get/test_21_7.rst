.. code-block:: console

   $ fae f set 'code=00123' 2>&1; echo "exit=$?"
   ERROR Unparseable metadata expression: '00123'
   ❌ Failed to parse value for key 'code': 00123
      Ensure it is valid JSON. Examples:
        foo.bar="hello"
        my.list=["apple", "banana"]
   Details: Unparseable metadata expression: '00123'
   exit=1
