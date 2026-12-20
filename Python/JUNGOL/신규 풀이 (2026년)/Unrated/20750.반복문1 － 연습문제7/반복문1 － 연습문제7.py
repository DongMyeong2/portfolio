menu = {1: "ADD", 2: "DELETE", 3: "SEARCH", 4: "PRINT", 5:"EXIT"}

while True:
    x = int(input())

    if x == 5:
        print(menu[x])
        break
    elif x not in menu.keys():
        print("ERROR")
    else:
        print(menu[x])