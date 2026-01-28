# Test 26.1: Pipe through jq transformation
# Transform data with jq calculations

# jq transformation
echo '{...}' | jq '{sum: (.a + .b + .c)}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_chain.txt" set

# Result: pass
# jq sum calculation correct
