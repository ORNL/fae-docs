# Test 16.6: Nested array no match
# Query on nested array with no matches

# Execute command expecting empty result
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[].level>10'

# Result: pass
# Correctly returned empty
