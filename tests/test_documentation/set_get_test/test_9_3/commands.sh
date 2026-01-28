# Test 9.3: Set array element in object
# Modify specific element of array within object

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[1]="inactive"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags[1]"

# Result: pass
# JSON output matched expected
