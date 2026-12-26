function layers = make_superlattice(a,R,d1,d2,nslab,nb,op)
%MAKE_SUPERLATTICE  Unit cell of two overlaid 1D gratings (dual-period lattice).
%   Grating 1: period a, slab width d1.  Grating 2: period a*R/(R-1), width d2.
%   Both start at x = 0 and share the supercell length R*a (R integer >= 2).
%   op = 'or'  : slab where either grating has a slab (merged lattice, LCOR)
%        'and' : slab where both have a slab           (LCAN)
%        'xor' : slab where exactly one has a slab     (LCXO)
%        'first': grating 1 only (ordinary photonic crystal)
%   layers = [thickness, index], one row per layer.
S = R-1; a2 = a*R/S; L = R*a;
s1 = (0:R-1)*a; s2 = (0:S-1)*a2;
x = uniquetol([0 s1 s1+d1 s2 s2+d2 L],1e-10); x = x(x <= L*(1+1e-12));
xm = 0.5*(x(1:end-1)+x(2:end));
in1 = mod(xm,a) < d1; in2 = mod(xm,a2) < d2;
switch lower(op)
    case 'or',    s = in1 | in2;
    case 'and',   s = in1 & in2;
    case 'xor',   s = xor(in1,in2);
    case 'first', s = in1;
    otherwise, error('unknown op');
end
layers = [diff(x)' nb*ones(numel(xm),1)]; layers(s,2) = nslab;
end
