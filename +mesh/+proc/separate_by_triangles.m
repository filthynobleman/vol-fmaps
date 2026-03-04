function Ms = separate_by_triangles(M, Partitioning)

    V = unique(Partitioning);

    Ms = cell(length(V), 1);
    for i = 1:length(V)
        v = V(i);

        Ms{i}.TIdx = find(Partitioning == v);
        Ms{i}.VIdx = unique(reshape(M.TRIV(Ms{i}.TIdx, :), 3 * length(Ms{i}.TIdx), 1));

        Ms{i}.VERT = M.VERT(Ms{i}.VIdx, :);
        Ms{i}.n = size(Ms{i}.VERT, 1);
        Ms{i}.TRIV = M.TRIV(Ms{i}.TIdx, :);
        Ms{i}.m = size(Ms{i}.TRIV, 1);
        p = zeros(M.n, 1);
        p(Ms{i}.VIdx) = 1:Ms{i}.n;
        Ms{i}.TRIV = p(Ms{i}.TRIV);
    end

end