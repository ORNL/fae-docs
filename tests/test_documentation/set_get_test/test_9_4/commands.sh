# Test 9.4: Add to array in object
# Append element to array within object

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags[2]="verified"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"

# Result: pass
# JSON output matched expected
