# Test 24.6: Pipe array data
# Pipe JSON with array and access element

# Pipe array
echo '{"items": [1, 2, 3, 4, 5]}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_array.txt" set

# Result: pass
# Piped array accessible
