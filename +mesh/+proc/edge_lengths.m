function E = edge_lengths(M, UniqueEdges)

    E = zeros(M.m, 3);
    for i1 = 1:3
        i2 = mod(i1, 3) + 1;
        i3 = mod(i2, 3) + 1;
        E12 = M.VERT(M.TRIV(:, i1), :) - M.VERT(M.TRIV(:, i2), :);
        E(:, i3) = vecnorm(E12, 2, 2);
    end

    if nargin < 2
        UniqueEdges = true;
    end

    if ~UniqueEdges
        return;
    end

    EE = [M.TRIV(:, [1, 2]);
          M.TRIV(:, [2, 3]);
          M.TRIV(:, [3, 1])];
    EE = sort(EE, 2);
    [~, I] = unique(EE, 'rows');

    E = E(I);

end

