using ModelingToolkit, DifferentialEquations, Plots

# 1. Definimos as variáveis e parâmetros do sistema
@parameters t k = 10.0 c = 1.0 m = 1.0  # tempo, mola, amortecimento, massa
@variables x(t) = 1.0 v(t) = 0.0      # posição inicial = 1, velocidade inicial = 0
D = Differential(t)               # operador de derivada

# 2. As equações que regem o sistema (F = m*a)
# m*x'' + c*x' + k*x = 0  => decomposto em duas de 1ª ordem:
eqs = [
    D(x) ~ v,
    D(v) ~ (-c * v - k * x) / m
]

# 3. Criamos o sistema e simplificamos as equações automaticamente
@named sys = ODESystem(eqs, t)
sim_sys = structural_simplify(sys)

# 4. Definimos o tempo de simulação (0 a 20 segundos) e resolvemos
prob = ODEProblem(sim_sys, [], (0.0, 20.0))
sol = solve(prob, Tsit5()) # Tsit5 é um solver tipo o ode45 do Matlab

# 5. Plotar o resultado
plot(sol, idxs=[x, v], title="Simulação Massa-Mola-Amortecedor",
    xlabel="Tempo (s)", ylabel="Amplitude", labels=["Posição" "Velocidade"])