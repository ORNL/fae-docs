# Test 20.1: Get non-existent key
# Attempt to get a key that doesn't exist

# Execute command for information
fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "nonexistent" 2>&1

# Result: pass
# Info test - output: null
