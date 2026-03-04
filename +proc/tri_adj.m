function [T2V, T2E, T2T] = tri_adj(M)

    % Triangle to vertex adjacency
    I = repmat((1:M.m)', 3, 1);
    J = M.TRIV(:);
    T2V = sparse(I, J, 1, M.m, M.n);

    % Triangle to edge adjacency
    E = [M.TRIV(:, [1, 2]);
         M.TRIV(:, [2, 3]);
         M.TRIV(:, [3, 1])];
    E = sort(E, 2);
    [uE, ~, iE] = unique(E, 'rows');
    T2E = sparse(I, iE, 1, M.m, size(uE, 1));

    % Triangle to triangle adjacency
    T2T = double((T2E * T2E') > 0) - speye(M.m, M.m);

end

