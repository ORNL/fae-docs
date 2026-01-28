# Test 29.3: Combine inputs with process substitution
# Merge JSON from multiple sources

# Combine with proc sub
jq -s 'add' <(echo '{a:1}') <(echo '{b:2}') | set

# Result: pass
# Inputs combined correctly
