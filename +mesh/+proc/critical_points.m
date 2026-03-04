function S = critical_points(M, Phi)

    % Get all unique directed edges
    E = [M.TRIV(:, [1, 2]);     % E1
         M.TRIV(:, [1, 3]);     % E2
         M.TRIV(:, [2, 3])];    % E3
    E = sort(E, 2);
    E = unique(E, "rows");
    E = [E; fliplr(E)];
    E = sortrows(E);

    % Count neighbors
    [NN, NNV] = groupcounts(E(:, 1));

    % Phi-relation on edge
    Phi12 = Phi(E(:, 1)) < Phi(E(:, 2));

    % Determine if local minimum
    NNMin = sparse(E(:, 1), ones(size(E, 1), 1), double(Phi12), M.n, 1);
    NNMin = full(NNMin);
    NNMin = NNMin == NN(NNV);

    % Determine if local maximum
    NNMax = sparse(E(:, 1), ones(size(E, 1), 1), 1 - double(Phi12), M.n, 1);
    NNMax = full(NNMax);
    NNMax = NNMax == NN(NNV);

    % Saddle
    TPhi = Phi(M.TRIV);
    TCond = false(size(M.TRIV));
    for i1 = 1:3
        i2 = mod(i1, 3) + 1;
        i3 = mod(i2, 3) + 1;
        TCond(:, i1) = TPhi(:, i1) < max(TPhi(:, [i2, i3]), [], 2);
        TCond(:, i1) = TCond(:, i1) & TPhi(:, i1) > min(TPhi(:, [i2, i3]), [], 2);
    end
    Saddle = full(sparse(M.TRIV(:), ones(3 * M.m, 1), double(TCond(:)), M.n, 1));

    % Or
    S = find(NNMin | NNMax | Saddle >= 4);

end

