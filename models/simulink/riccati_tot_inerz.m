function [ K ] = riccati_tot_inerz(phi,teta,psi,p,q,r,u,v,w,tao)


ro=1.225;
CdS=0.1;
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

j=phi+teta+psi+p+q+r+u+v+w;

if j==0;
    
    
A=[0 0 0 1 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 1 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 1 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 -9.81 0 0 0 0 0 0 0 0 0 0 0 0 0;
   9.81 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 1 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 1 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 1 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 1 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 1 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 1 0 0 0];



G=[0 0 0 0;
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
   0 0 0 0;
   0 0 0 0;
   0 0 0 0;
   0 0 0 0];



r=[1000 0 0 0;
   0 1000 0 0;
   0 0 1000 0;
   0 0 0 1000];


q=[100 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 100 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 100 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 100 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 100 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 100 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 100 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 100 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 100 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0.001 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0.001 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0.001 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0.001 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0.001 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0.001 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 100000000 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 100000000 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 100000000 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 100000000];



A11=[A,G;zeros(4,15),1/tao*eye(4,4)];


G1=[zeros(15,4);1/tao*eye(4,4)];

C1=eye(19);

R=inv(r);

A12=[0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 1/Ix 0 0;
     0 0 0 0 1/Iy 0;
     0 0 0 0 0 1/Iz;
     1/M 0 0 0 0 0;
     0 1/M 0 0 0 0;
     0 0 1/M 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0];

A22=zeros(6,6);

[~,S11] = LQR(A11,G1,C1'/q*C1,R);

S12=lyap(A11'-S11*G1/R*G1',A22,S11*A12);
 
K=r*[G1'*S11,G1'*S12];



else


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




A=[0 0 0 1 sin(phi)*tan(teta) cos(phi)*tan(teta) 0 0 0 0 0 0 0 0 0;
   0 0 0 0 cos(phi) -sin(phi) 0 0 0 0 0 0 0 0 0;
   0 0 0 0 sin(phi)/cos(teta) cos(phi)/cos(teta) 0 0 0 0 0 0 0 0 0;
   0 0 0 0 ix*r ix*q 0 0 0 0 0 0 0 0 0;
   0 0 0 iy*r 0 iy*p 0 0 0 0 0 0 0 0 0;
   0 0 0 iz*q iz*p 0 0 0 0 0 0 0 0 0 0;
   0 -9.81*cos(teta) 0 0 -w v 0 r -q 0 0 0 0 0 0;
   9.81*cos(teta)*cos(phi) -9.81*sin(teta)*sin(phi) 0 w 0 -u -r 0 p 0 0 0 0 0 0;
   -9.81*cos(teta)*sin(phi) -9.81*sin(teta)*cos(phi) 0 -v u 0 q -p 0 0 0 0 0 0 0;
   xphi xt xpsi 0 0 0 xu xv xw 0 0 0 0 0 0;
   yphi yt ypsi 0 0 0 yu yv yw 0 0 0 0 0 0;
   zphi zt 0 0 0 0 zu zv zw 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 1 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 1 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 1 0 0 0];




 a=0.5*CdS*ro;
 Fx=a*u^2/4;
 Fy=a*v^2/4;
 Fz=a*w^2/4;
 
 if Fx>Ti(1,19)
    Fx=Ti(1,19);
else if Fx<Ti(1,1)
     Fx=0;    
    else
    end
 end
 
 if Fy>Ti(1,19)
    Fy=Ti(1,19);
else if Fy<Ti(1,1)
     Fy=0;    
    else
    end
 end
 
 if Fz>Ti(1,19)
    Fz=Ti(1,19);
else if Fz<Ti(1,1)
     Fz=0;    
    else
    end
end
 
 if Fx==0
     om0x=0;
     Ksx=0;
 else
 nox=interp1(Ti,N,Fx);
om0x=nox*pi/30;
Ksx=Fx/(om0x^2);
 end
 if Fy==0
     om0y=0;
     Ksy=0;
 else
 noy=interp1(Ti,N,Fy);
om0y=noy*pi/30;
Ksy=Fy/(om0y^2);
 end
 if Fz==0
     om0z=0;
     Ksz=0;
 else
 noz=interp1(Ti,N,Fz);
om0z=noz*pi/30;
Ksz=Fz/(om0z^2);
 end
 
 
 
 
G=[0 0 0 0;
   0 0 0 0;
   0 0 0 0;
   2*Ks*om0*D*sin(al)/Ix -2*Ks*om0*D*cos(al)/Ix -2*Ks*om0*D*sin(al)/Ix 2*Ks*om0*D*cos(al)/Ix;
   2*Ks*om0*D*cos(al)/Iy 2*Ks*om0*D*sin(al)/Iy -2*Ks*om0*D*cos(al)/Iy -2*Ks*om0*D*sin(al)/Iy;
   -2*Kd*om0/Iz 2*Kd*om0/Iz -2*Kd*om0/Iz 2*Kd*om0/Iz;
   -2*Ksx*om0x/M -2*Ksx*om0x/M -2*Ksx*om0x/M -2*Ksx*om0x/M;
   -2*Ksy*om0y/M -2*Ksy*om0y/M -2*Ksy*om0y/M -2*Ksy*om0y/M;
   -2*Ks*om0/M-2*Ksz*om0z/M  -2*Ks*om0/M-2*Ksz*om0z/M  -2*Ks*om0/M-2*Ksz*om0z/M  -2*Ks*om0/M-2*Ksz*om0z/M;
   0 0 0 0;
   0 0 0 0;
   0 0 0 0;
   0 0 0 0;
   0 0 0 0;
   0 0 0 0];

r=[1 0 0 0;
   0 1 0 0;
   0 0 1 0;
   0 0 0 1];

q=[100 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 100 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 100 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 100 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 100 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 100 0 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 100 0 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 100 0 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 100 0 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0.001 0 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0.001 0 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0.001 0 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 100000000 0 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 100000000 0 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 100000000 0 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 100000000 0 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 100000000 0 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 100000000 0;
   0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 100000000];


A11=[A,G;zeros(4,15),1/tao*eye(4,4)];

G1=[zeros(15,4);1/tao*eye(4,4)];

C1=eye(19);

R=inv(r);

A12=[0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 1/Ix 0 0;
     0 0 0 0 1/Iy 0;
     0 0 0 0 0 1/Iz;
     1/M 0 0 0 0 0;
     0 1/M 0 0 0 0;
     0 0 1/M 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0];

 A22=zeros(6,6);

[~,S11] = LQR(A11,G1,C1'/q*C1,R);

S12=lyap(A11'-S11*G1/R*G1',A22,S11*A12);
 
k=r*[G1'*S11,G1'*S12];

K=[k(:,1:12),zeros(4,3),k(:,13:22)];

end

