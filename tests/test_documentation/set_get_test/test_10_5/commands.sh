# Test 10.5: Add new object to array
# Append new object to array

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[2]={"name": "Charlie", "age": 35}'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[2].name"

# Result: pass
# JSON output matched expected
