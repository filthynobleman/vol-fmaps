function M = mean_curvature_flow(M, k, t)

    if nargin < 3
        t = 1e-3;
    end
    
%     B = zeros(M.m, 3);
%     for j = 1:3
%         B = B + M.VERT(M.TRIV(:, j), :);
%     end
%     B = B ./ 3;
%     A = mesh.proc.tri_areas(M);
% 
%     C = sum(B .* A, 1) ./ sum(A);
% 
%     M = mesh.transform.translate(M, -C);
%     M = mesh.transform.scale(M, 1 ./ sqrt(sum(A)));

    if ~isfield(M, 'S') || ~isfield(M, 'A')
        [M.S, ~, M.A] = mesh.proc.FEM_higher(M, 1);
    end


    t = t * mean(mesh.proc.edge_lengths(M, true), "all")^2;

    for i = 1:k
        s = norm(max(M.VERT) - min(M.VERT));
        M = mesh.transform.scale(M, 1 / s);
        c = 0.5 * (max(M.VERT) + min(M.VERT));
        M = mesh.transform.translate(M, -c);

        U = (M.A + t * M.S) \ (M.A * M.VERT);
        Res = sum(vecnorm(U - M.VERT, 2, 2));
        M.VERT = U;
        M = rmfield(M, {'X', 'Y', 'Z'});
        fprintf("Residual: %.3f\n", Res);

        M = recompute_mass(M);

%         B = zeros(M.m, 3);
%         for j = 1:3
%             B = B + M.VERT(M.TRIV(:, j), :);
%         end
%         B = B ./ 3;
%         A = mesh.proc.tri_areas(M);
% 
%         C = sum(B .* A, 1) ./ sum(A);
% 
%         M = mesh.transform.translate(M, -C);
%         M = mesh.transform.scale(M, 1 ./ sqrt(sum(A)));
    end

end

function M = recompute_mass(M)
    A = repmat(mesh.proc.tri_areas(M), 3, 1) ./ 3;
    I = M.TRIV(:);
    M.A = sparse(I, I, A, M.n, M.n);
end