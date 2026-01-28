# Test 10.1: Array of objects
# Set and retrieve an array of objects

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people=[{"name": "Alice", "age": 30}, {"name": "Bob", "age": 25}]'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people"

# Result: pass
# JSON output matched expected
