from itertools import permutations

c = [1,2,3,4,5,6,7,8,9,0]

evens = [2,4,6,8]
odds = [1,3,7,9]

def check_solved():
    for i in range(0,len(c)):
        print("i:", i)
        num = 0
        factor = 1
        for j in range(i, -1, -1):
            num += c[j] * factor
            factor *= 10
        print("num:", num)
        if num % (i+1) != 0:
            return False
    return True
    
while True:
    # Extract elements to permute (all except indices 4 and 9)
    indices_to_permute = [i for i in range(len(c)) if i not in [4, 9]]
    elements_to_permute = [c[i] for i in indices_to_permute]

    for perm in permutations(elements_to_permute):
        # Assign permuted values back to c
        for i, perm_idx in enumerate(indices_to_permute):
            c[perm_idx] = perm[i]

        print(c)
        if check_solved():
            print("Gelöst!")
            break
    break
    








