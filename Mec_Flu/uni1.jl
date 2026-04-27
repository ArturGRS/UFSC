function gases(P, m, T)

    V = ((m / 28) * 0.082 * T) / P
    D = cbrt(2 * (V / 1000) / 3.14)

end

println("Questão 1:")
println("As dimensões Externas são: ", gases(201, 5, 293) + 0.001, " m de diâmetro e ", 2 * gases(201, 5, 293) + 0.001, " m de comprimento")
println("\n ------------------------ \n")



println("Questão 2:")
println("sdasdas")
println("\n ------------------------ \n")
