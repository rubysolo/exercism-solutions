function to_rna(dna::AbstractString)
    mapping = Dict(
        'A' => 'U',
        'C' => 'G',
        'G' => 'C',
        'T' => 'A',
    )

    transform = c -> get(mapping, c) do
        error("Invalid nucleotide")
    end

    join(map(transform, collect(dna)), "")
end