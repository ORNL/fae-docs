# Test 24.15: UTF-8 no match
# UTF-8 query with no matches

# Execute command expecting empty result
fae utf8_test_dir/*.txt find 'title=="不存在的标题"'

# Result: pass
# Correctly returned empty
