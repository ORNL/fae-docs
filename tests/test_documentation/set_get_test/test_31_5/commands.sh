# Test 31.5: Conditional update via pipe
# Update value only if condition is met

# Conditional update
get | jq 'if count < threshold then count+1' | set

# Result: pass
# Conditional update worked
