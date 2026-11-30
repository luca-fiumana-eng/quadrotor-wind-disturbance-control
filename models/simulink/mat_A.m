function [ A ] = mat_A(phi,teta,psi,p,q,r,u,v,w)

Ix=0.0216316;
Iy=0.0243731;
Iz=0.0397019;
D=0.335;
ix=(Iy-Iz)/Ix;
iy=(Iz-Ix)/Iy;
iz=(Ix-Iy)/Iz;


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