# Test 24.2: Pipe complex JSON to set
# Pipe nested JSON object via stdin

# Pipe complex JSON
echo '{"user": {"name": "Alice"...}}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_complex.txt" set

# Result: pass
# Complex piped JSON set correctly
