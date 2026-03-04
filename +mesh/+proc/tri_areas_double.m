function A = tri_areas_double(M)

    E12 = M.VERT(M.TRIV(:, 1), :) - M.VERT(M.TRIV(:, 2), :);
    E13 = M.VERT(M.TRIV(:, 1), :) - M.VERT(M.TRIV(:, 3), :);

    A = vecnorm(cross(E12, E13), 2, 2);

end

