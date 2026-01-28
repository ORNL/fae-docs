# Test 25.1: Pipe get to jq
# Pipe get output through jq for processing

# Pipe get to jq
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | jq -r '.name'

# Result: pass
# jq processed get output correctly
