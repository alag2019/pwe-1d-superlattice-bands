function h = bloch_trace(layers,w)
%BLOCH_TRACE  Half trace of the unit-cell transfer matrix at w = omega/c.
%   Exact dispersion: cos(k*L) = h.  |h| > 1 means a photonic band gap.
h = zeros(size(w));
for i = 1:numel(w)
    M = eye(2);
    for j = 1:size(layers,1)
        n = layers(j,2); p = w(i)*n*layers(j,1);
        M = M*[cos(p) 1i*sin(p)/n; 1i*n*sin(p) cos(p)];
    end
    h(i) = real(trace(M))/2;
end
end
