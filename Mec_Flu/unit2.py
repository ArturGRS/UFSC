
import numpy as np
import matplotlib.pyplot as plt

# Parâmetros
u_max =0.1 # Velocidade máxima (m/s)
h =0.25*0.001 # Distância entre as placas (m)

# Geração dos valores de y
y = np.linspace(-h/2, h/2, 100) # 100 pontos entre -h/2 e h/2

# Cálculo da velocidade u para cada valor de y
u = u_max * (1 - (2*y/h)**2)

# Plotagem do gráfico
plt.figure(figsize=(10, 6)) # Ajusta o tamanho da figura
plt.plot(u, y, label='Perfil de Velocidade')
plt.xlabel('Velocidade u (m/s)')
plt.ylabel('Posição y (m)')
plt.title('Perfil de Velocidade do Escoamento Laminar entre Placas Paralelas')
plt.grid(True) # Adiciona um grid para facilitar a visualização
plt.legend()
plt.show()