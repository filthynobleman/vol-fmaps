function VD = graph_voronoi(G, P)

    VD = ones(G.numnodes, 1);
    D = distances(G, P(1));
    for i = 2:length(P)
        DD = distances(G, P(i));
        VD(DD < D) = i;
        D = min(D, DD);
    end

end

