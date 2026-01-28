# Test 31.3: Batch set from file
# Load metadata from JSON file

# Batch load
cat batch.json | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_batch.txt" set

# Result: pass
# Batch load successful
