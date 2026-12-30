positive_cnt = 0
negative_cnt = 0

while True:
    n = int(input())

    if n == 0:
        break
    elif n > 0:
        positive_cnt += 1
    else:
        negative_cnt += 1

print(positive_cnt)
print(negative_cnt)