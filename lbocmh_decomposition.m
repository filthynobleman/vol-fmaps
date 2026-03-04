function M = lbocmh_decomposition(M, BSize)
%LBO_DECOMPOSITION Summary of this function goes here
%   Detailed explanation goes here

    M = lbo_decomposition(M, BSize);

    for i = 1:3
        a = M.Phi' * (M.A * M.VERT(:, i));
        b = M.VERT(:, i) - M.Phi * a;
        nb = sqrt(b' * (M.A * b));
        if nb >= 1e-6
            b = b ./ nb;
            M.Phi = [M.Phi, b];
        end
    end

end

