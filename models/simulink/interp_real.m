function y = interp_real( om )
%funzione per estrapolare T e M dalla velocità angolare per la pala 10x4.7
%SF

N=2000:1000:20000;
            
t=[0.156,0.343,0.601,0.930,1.341,1.851,2.433,3.073,3.77,4.528,5.406,6.425,7.502,8.607,9.905,11.295,12.8,14.259,16.53];
m=[0.162,0.354,0.608,0.913,1.281,1.793,2.262,2.851,3.499,4.21,5.027,5.98,7.001,8.071,9.344,10.688,12.299,13.95,16.398];

%converti unità di misura

Ti=t.*4.45;
Mi=m.*4.45*2.54/100;

n=om*30/pi;

if n>20000
    T=Ti(1,19);
    M=Mi(1,19);
    y = [ T,M ];
    
else if n<2000
      T=Ti(1,1);
      M=Mi(1,1);
      y = [ T,M ];
    else
   T=interp1(N,Ti,n);
   M=interp1(N,Mi,n);
   y = [ T,M ];
    end
end
end
    
    