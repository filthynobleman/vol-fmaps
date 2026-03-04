function [C, Pi, PhiS, PhiT] = zoomout_orthoprods(Src, Trg, SrcLM, TrgLM, Params, NEigsFM)

    C = build_funmap(Src, Trg, ...
                     Params.k_init, Params.k_init, ...
                     SrcLM, TrgLM, ...
                     NEigsFM, NEigsFM);

    Params.k_final = min(Params.k_final, size(Src.QPhi, 2));
    Params.k_final = min(Params.k_final, size(Trg.QPhi, 2));

    PhiS = Src.QPhi(:, 1:Params.k_final);
    PhiT = Trg.QPhi(:, 1:Params.k_final);


    Pi = flann_search(Src.QPhi(:, 1:Params.k_init)', ...
                      C' * Trg.QPhi(:, 1:Params.k_init)');
    [Pi, C] = zoomOut_refine(PhiT, PhiS, Pi, Params);

    if nargout == 2
        Pi = flann_search(PhiS', ...
                          C' * PhiT');
    end



end

