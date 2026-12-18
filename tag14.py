S = ['Zu'] * 25; 
for w in range(25):
    for i in range(w,25,w+1):
        S[i] = 'Auf' if S[i] == 'Zu' else 'Zu'
print(S)
