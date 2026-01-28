# Test 11.3: Set deeply nested value
# Modify value deep within nested structure

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" set 'company.departments[0].employees[1].level=6'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].level"

# Result: pass
# JSON output matched expected
