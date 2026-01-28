# Test 11.4: Access nested array
# Retrieve array from within nested structure

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees"

# Result: pass
# JSON output matched expected
