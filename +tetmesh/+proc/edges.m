function E = edges(M)
%EDGES Summary of this function goes here
%   Detailed explanation goes here

    E = [M.TETS(:, [1 2]);
         M.TETS(:, [1 3]);
         M.TETS(:, [1 4]);
         M.TETS(:, [2 3]);
         M.TETS(:, [2 4]);
         M.TETS(:, [3 4])];

    E = sort(E, 2);
    E = unique(E, "rows");

end

