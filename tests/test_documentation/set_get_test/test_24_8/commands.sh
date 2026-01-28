# Test 24.8: Pipe key=value format
# Pipe simple key=value assignment

# Pipe key=value
echo 'piped_key="piped_value"' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_keyvalue.txt" set

# Result: pass
# key=value pipe worked
