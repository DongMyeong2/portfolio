menu = {1: 'NEW', 2: 'OPEN', 3: 'SAVE', 4: 'QUIT'}

while True:
    x = int(input())

    if x == 4:
        print(menu[x])
        break
    
    if x not in menu.keys():
        print('AGAIN')
    else:
        print(menu[x])