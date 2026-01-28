# Test 24.10: Pipe empty object
# Pipe empty JSON object

# Pipe empty object
echo '{}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty.txt" set

# Result: pass
# Empty object piped correctly
