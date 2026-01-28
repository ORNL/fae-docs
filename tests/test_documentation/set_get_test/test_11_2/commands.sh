# Test 11.2: Access deeply nested value
# Navigate through complex nested structure

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].name"

# Result: pass
# JSON output matched expected
