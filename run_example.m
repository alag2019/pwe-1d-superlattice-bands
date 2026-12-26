% Bands and transmission of a dual-period (merged) lattice with R = 10.
clear; close all;
a = 1; R = 10; layers = make_superlattice(a,R,0.2*a,0.2*a,2.4,1.0,'or');
L = R*a; k = pi/L*linspace(-1,1,41);
w = bands_pwe_1d(layers,k,18);
f = linspace(0.001,0.62,1500);
T = transmission_1d(layers,5,2*pi*f/a);
x = [0; cumsum(layers(:,1))];
figure('Color','w','Position',[100 100 950 380]);
subplot(1,3,1); stairs(x,[layers(:,2);layers(end,2)],'LineWidth',1.2); ylim([0.8 2.6]);
xlabel('x/a'); ylabel('index'); title('supercell');
subplot(1,3,2); plot(k*L/pi,w*a/2/pi,'b','LineWidth',1.5); ylim([0 0.62]); grid on;
xlabel('k (\pi/L)'); ylabel('\omega a/2\pic'); title('bands');
subplot(1,3,3); plot(T,f,'Color',[0 .5 0]); ylim([0 0.62]); xlim([0 1]); grid on;
xlabel('transmission, 5 supercells');
saveas(gcf,'example.png');
