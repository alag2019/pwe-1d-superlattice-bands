function T = transmission_1d(layers,Np,w)
%TRANSMISSION_1D  Normal-incidence transmission of Np unit cells in air, w = omega/c.
T = zeros(size(w));
for i = 1:numel(w)
    M = eye(2);
    for j = 1:size(layers,1)
        n = layers(j,2); p = w(i)*n*layers(j,1);
        M = M*[cos(p) 1i*sin(p)/n; 1i*n*sin(p) cos(p)];
    end
    M = M^Np; T(i) = 4/abs(M(1,1)+M(1,2)+M(2,1)+M(2,2))^2;
end
end
