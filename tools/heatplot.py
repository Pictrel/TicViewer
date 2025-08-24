import numpy as np
import matplotlib.pyplot as plt

fig, ax = plt.subplots()

G = 60
intersection_matrix = (np.fromfunction(lambda x, y : (x/G)/(y/G)/10, (G, G)))

ax.matshow(intersection_matrix, cmap=plt.cm.Blues)

for i in range(G):
    for j in range(G):
        c = intersection_matrix[j,i]
        ax.text(i, j, str(round(c,2)), va='center', ha='center')

plt.show()
