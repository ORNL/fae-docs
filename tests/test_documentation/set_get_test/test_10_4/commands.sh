# Test 10.4: Set property of object in array
# Modify property of object at specific array index

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[1].age=26'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[1].age"

# Result: pass
# JSON output matched expected
