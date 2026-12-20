a, b = input().split()
int_a, int_b = int(a), int(b)

result = 0

for i in range(int_a, int_b+1):
    result += i

print(result)