num = int(input())

for _ in range(num):
    first_word, second_word = input().split()

    if sorted(first_word) == sorted(second_word):
        print(f"{first_word} & {second_word} are anagrams.")
    else:
        print(f"{first_word} & {second_word} are NOT anagrams.")