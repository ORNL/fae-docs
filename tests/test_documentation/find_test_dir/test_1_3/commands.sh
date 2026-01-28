# Test 1.3: String equality no match
# Search for non-existent name returns empty result

# Execute command expecting empty result
fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="nonexistent"'

# Result: pass
# Correctly returned empty
