# Test 15.7: Index out of bounds
# Index beyond array length returns no matches

# Execute command expecting empty result
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[10].age>0'

# Result: pass
# Correctly returned empty
