x, y = input().split()
f_x, f_y = float(x), float(y)

if f_x >= 4.0 and f_y >= 4.0:
    print("A grade")
elif f_x >= 3.0 and f_y >= 3.0:
    print("B grade")
else:
    print("F grade")