# Test 17.4: Name binding no single match
# Returns empty when no single element satisfies both conditions

# Execute command expecting empty result
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>40 and people[x].department=="Engineering"'

# Result: pass
# Correctly returned empty
