function [C, Pi] = zoomout(Src, Trg, SrcLM, TrgLM, Params, NEigsFM)

    C = build_funmap(Src, Trg, ...
                     Params.k_init, Params.k_init, ...
                     SrcLM, TrgLM, ...
                     NEigsFM, NEigsFM);

    Pi = flann_search(Src.Phi(:, 1:Params.k_init)', ...
                      C' * Trg.Phi(:, 1:Params.k_init)');
    [Pi, C] = zoomOut_refine(Trg.Phi, Src.Phi, Pi, Params);

    if nargout == 2
        Pi = flann_search(Src.Phi(:, 1:Params.k_final)', ...
                          C' * Trg.Phi(:, 1:Params.k_final)');
    end



end

