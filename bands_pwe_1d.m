function w = bands_pwe_1d(layers,k,nbands,N)
%BANDS_PWE_1D  Plane-wave-expansion bands of a 1D periodic multilayer.
%   layers  [thickness, real index] of one unit cell
%   k       Bloch wavenumbers; nbands bands returned; plane waves -N..N
%   w       omega/c (same units as k), size nbands x numel(k)
%   Solves (k+G)^2 E = (w/c)^2 eps(G-G') E with exact Fourier coefficients.
if nargin < 4, N = max(40,4*nbands); end
L = sum(layers(:,1)); x = [0; cumsum(layers(:,1))]; e = layers(:,2).^2;
m = -2*N:2*N; g = 2*pi/L*m; F = zeros(size(m));
for j = 1:numel(e)
    d = layers(j,1); xc = 0.5*(x(j)+x(j+1)); y = g*d/2; s = ones(size(y));
    s(y~=0) = sin(y(y~=0))./y(y~=0);
    F = F + e(j)*d/L*s.*exp(-1i*g*xc);
end
[p,q] = ndgrid(-N:N); E = reshape(F(p-q+2*N+1),size(p)); E = (E+E')/2;
C = chol(E); iC = inv(C);
w = zeros(nbands,numel(k));
for i = 1:numel(k)
    M = iC'*diag((k(i)+2*pi/L*(-N:N)).^2)*iC;
    v = sort(real(eig((M+M')/2))); w(:,i) = sqrt(max(v(1:nbands),0));
end
end
