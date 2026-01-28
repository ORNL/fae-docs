# Test 25.4: Pipe get array to jq
# Pipe array from get through jq to access element

# Pipe array to jq
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "tags" | jq -r '.[1]'

# Result: pass
# Array element accessed via jq
