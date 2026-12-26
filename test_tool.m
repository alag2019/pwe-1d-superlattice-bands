% 1) bands must satisfy the exact transfer-matrix dispersion cos(kL) = trace/2
for op = {'or','and','xor','first'}
    lay = make_superlattice(1,5,0.2,0.2,2.4,1,op{1});
    assert(abs(sum(lay(:,1))-5) < 1e-9,'cell length');
    k = pi/5*[0.13 0.5 0.87]; w = bands_pwe_1d(lay,k,8,120);
    for i = 1:3
        err = max(abs(bloch_trace(lay,w(:,i))-cos(5*k(i))));
        assert(err < 2e-3,'dispersion %s: %g',op{1},err);
    end
end
% 2) uniform medium: w = |k+G|/n
w = bands_pwe_1d([1 2],0.3,3,20); assert(max(abs(w'-sort([0.3 2*pi-0.3 2*pi+0.3])/2)) < 1e-9);
% 3) 'or' fill fraction equals direct union
lay = make_superlattice(1,10,0.2,0.2,2,1,'or'); x = ((1:2e5)-0.5)/2e4;
u = mean(mod(x,1) < 0.2 | mod(x,10/9) < 0.2);
assert(abs(u-sum(lay(lay(:,2)==2,1))/10) < 1e-3,'union');
% 4) transmission is small inside a gap (|trace/2| > 1) and T <= 1
lay = make_superlattice(1,2,0.3,0.3,3,1,'first'); f = linspace(0.01,0.6,600)*2*pi;
h = bloch_trace(lay,f); T = transmission_1d(lay,8,f);
assert(all(T < 1+1e-9) && max(T(abs(h) > 2)) < 1e-2,'gap transmission');
disp('PASS pwe-1d-superlattice-bands');
