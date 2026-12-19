x, y = input().split()
num_x, num_y = int(x), int(y)

if num_x >= 3 and num_y >= 3:
    print("High")
elif num_x >= 3 or num_y >= 3:
    print("Mid")
elif num_x < 3 and num_y < 3:
    print("Low")