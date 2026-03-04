function M = orthoprods(M, k, n)
%ORTHOPRODS Summary of this function goes here
%   Detailed explanation goes here

    if n == 1
        M.QPhi = M.Phi;
        return;
    end

    % Compute eigenproducs and orthogonalization
    PolyPhi = eigprods(M, k - 1, n, false);
    Norms = sqrt(sum(PolyPhi .* (M.A * PolyPhi)));
    PolyPhi = PolyPhi ./ Norms;
    [M.QPhi, ~] = qr(sqrt(M.A) * PolyPhi, 0);
    M.QPhi = sqrt(M.A) \ M.QPhi;

    % Ensure eigenbasis has same signs
    Signs = sign(sum(M.QPhi(:, 1:k) .* (M.A * PolyPhi(:, 1:k))));
    Signs = sparse(1:k, 1:k, Signs, k, k, k);
    M.QPhi(:, 1:k) = M.QPhi(:, 1:k) * Signs;


end

