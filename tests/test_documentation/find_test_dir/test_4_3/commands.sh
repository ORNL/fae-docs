# Test 4.3: Array contains no match
# Search for value not in any array returns empty

# Execute command expecting empty result
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="sour"'

# Result: pass
# Correctly returned empty
