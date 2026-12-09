function count_nucleotides(strand::AbstractString)
    counts = Dict('A' => 0,'T' => 0,'G' => 0,'C' => 0)

    for nucleotide in collect(strand)
        existing = get(counts, nucleotide) do
            error("Invalid nucleotide: " * string(nucleotide))
        end
        counts[nucleotide] = existing + 1
    end

    counts
end