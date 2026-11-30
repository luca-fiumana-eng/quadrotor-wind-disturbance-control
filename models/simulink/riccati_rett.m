function [ K ] = riccati_rett(phi,teta,psi,p,q,r,u,v,w)

al=45*pi/180;
M=1.307;
Ix=0.0216316;
Iy=0.0243731;
Iz=0.0397019;
D=0.335;
ix=(Iy-Iz)/Ix;
iy=(Iz-Ix)/Iy;
iz=(Ix-Iy)/Iz;

N=2000:1000:20000;
            
t=[0.156,0.343,0.601,0.930,1.341,1.851,2.433,3.073,3.77,4.528,5.406,6.425,7.502,8.607,9.905,11.295,12.8,14.259,16.53];
m=[0.162,0.354,0.608,0.913,1.281,1.793,2.262,2.851,3.499,4.21,5.027,5.98,7.001,8.071,9.344,10.688,12.299,13.95,16.398];

%converti unità di misura

Ti=t.*4.45;
Mi=m.*4.45*2.54/100;

T0=M*9.81/4;
no=interp1(Ti,N,T0);
om0=no*pi/30;
Ks=T0/(om0^2);
M0=interp1(N,Mi,no);
Kd=M0/(om0^2);

xu=cos(teta)*cos(psi);
xv=sin(phi)*sin(teta)*cos(psi)-cos(teta)*sin(psi);
xw=cos(phi)*sin(teta)*cos(psi)+sin(phi)*sin(psi);
xt=-u*sin(teta)*cos(psi)+v*sin(phi)*cos(teta)*cos(psi)+w*cos(phi)*cos(teta)*cos(psi);
xphi=(v*cos(phi)-w*sin(phi))*sin(teta)*cos(psi)+(v*sin(phi)+w*cos(phi))*sin(psi);
xpsi=-u*cos(teta)*sin(psi)-v*sin(phi)*sin(teta)*sin(psi)-v*cos(phi)*cos(psi)-w*cos(phi)*sin(teta)*sin(psi)+w*sin(phi)*cos(psi);
yu=cos(teta)*sin(psi);
yv=sin(phi)*sin(teta)*sin(psi)+cos(teta)*cos(psi);
yw=cos(phi)*sin(teta)*sin(psi)-sin(phi)*cos(psi);
yt=-u*sin(teta)*sin(psi)+v*sin(phi)*cos(teta)*sin(psi)+w*cos(phi)*cos(teta)*sin(psi);
yphi=v*cos(phi)*sin(teta)*sin(psi)-v*sin(phi)*cos(psi)-w*sin(phi)*sin(teta)*sin(psi)-w*cos(phi)*cos(psi);
ypsi=u*cos(teta)*cos(psi)+v*sin(phi)*sin(teta)*cos(psi)-v*cos(phi)*sin(psi)+w*cos(phi)*sin(teta)*cos(psi)+w*sin(phi)*sin(psi);
zu=-sin(teta);
zv=sin(phi)*cos(teta);
zw=cos(phi)*cos(teta);
zt=-u*cos(teta)-v*sin(phi)*sin(teta)-w*cos(phi)*sin(teta);
zphi=v*cos(phi)*cos(teta)-w*sin(phi)*cos(teta);


A=[0 0 0 1 sin(phi)*tan(teta) cos(phi)*tan(teta) 0 0 0 0 0 0;
   0 0 0 0 cos(phi) -sin(phi) 0 0 0 0 0 0;
   0 0 0 0 sin(phi)/cos(teta) cos(phi)/cos(teta) 0 0 0 0 0 0;
   0 0 0 0 ix*r ix*q 0 0 0 0 0 0;
   0 0 0 iy*r 0 iy*p 0 0 0 0 0 0;
   0 0 0 iz*q iz*p 0 0 0 0 0 0 0;
   0 -9.81*cos(teta) 0 0 -w v 0 r -q 0 0 0;
   9.81*cos(teta)*cos(phi) -9.81*sin(teta)*sin(phi) 0 w 0 -u -r 0 p 0 0 0;
   -9.81*cos(teta)*sin(phi) -9.81*sin(teta)*cos(phi) 0 -v u 0 q -p 0 0 0 0;
   xphi xt xpsi 0 0 0 xu xv xw 0 0 0;
   yphi yt ypsi 0 0 0 yu yv yw 0 0 0;
   zphi zt 0 0 0 0 zu zv zw 0 0 0];

B=[0 0 0 0;
   0 0 0 0;
   0 0 0 0;
   2*Ks*om0*D*sin(al)/Ix -2*Ks*om0*D*cos(al)/Ix -2*Ks*om0*D*sin(al)/Ix 2*Ks*om0*D*cos(al)/Ix;
   2*Ks*om0*D*cos(al)/Iy 2*Ks*om0*D*sin(al)/Iy -2*Ks*om0*D*cos(al)/Iy -2*Ks*om0*D*sin(al)/Iy;
   -2*Kd*om0/Iz 2*Kd*om0/Iz -2*Kd*om0/Iz 2*Kd*om0/Iz;
   0 0 0 0;
   0 0 0 0;
   -2*Ks*om0/M  -2*Ks*om0/M  -2*Ks*om0/M  -2*Ks*om0/M;
   0 0 0 0;
   0 0 0 0;
   0 0 0 0];

r=[100 0 0 0;
   0 100 0 0;
   0 0 100 0;
   0 0 0 100];

q=[1000 0 0 0 0 0 0 0 0 0 0 0;
   0 1000 0 0 0 0 0 0 0 0 0 0;
   0 0 1000 0 0 0 0 0 0 0 0 0;
   0 0 0 1 0 0 0 0 0 0 0 0;
   0 0 0 0 1 0 0 0 0 0 0 0;
   0 0 0 0 0 1 0 0 0 0 0 0;
   0 0 0 0 0 0 0.01 0 0 0 0 0;
   0 0 0 0 0 0 0 0.01 0 0 0 0;
   0 0 0 0 0 0 0 0 0.01 0 0 0;
   0 0 0 0 0 0 0 0 0 1000 0 0;
   0 0 0 0 0 0 0 0 0 0 1000 0;
   0 0 0 0 0 0 0 0 0 0 0 0.001];

Q=inv(q);
R=inv(r);
   
[K] = LQR(A,B,Q,R);

end

