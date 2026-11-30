function [om0]=omega0_rett(Ft0)

N=2000:1000:20000;
            
t=[0.156,0.343,0.601,0.930,1.341,1.851,2.433,3.073,3.77,4.528,5.406,6.425,7.502,8.607,9.905,11.295,12.8,14.259,16.53];

%converti unità di misura

Ti=t.*4.45;

Ft0i=Ft0/4;

if Ft0i>Ti(1,19)
    om0=20000*pi/30*[1;1;1;1];
    
else if Ft0i<Ti(1,1)
     om0=2000*pi/30*[1;1;1;1];
     
    else
    no=interp1(Ti,N,Ft0i);
    om0=no*pi/30*[1;1;1;1];
    end
end
end
    
    

