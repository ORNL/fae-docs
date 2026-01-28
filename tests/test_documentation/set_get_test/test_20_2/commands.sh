# Test 20.2: Invalid JSON syntax
# Attempt to set invalid JSON

# Execute command for information
fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" set 'invalid json {{{{' 2>&1

# Result: pass
# Info test - output: Unrecognized assignment syntax, missing ':' or '=' followed by value in invalid json {{{{
