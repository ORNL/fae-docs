# Test 20.4: Array out of bounds
# Access array index beyond array length

# Execute command for information
fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "arr[100]" 2>&1

# Result: pass
# Info test - output: null
