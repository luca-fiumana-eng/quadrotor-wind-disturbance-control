clc

%%%%%%%%%% parametri del sistema e tempi di campionamento  %%%%%%%%%%%%%%%%

T0=0.01;       %tempo di campionamento del sistema
t0=T0*2;       %tempo di campionamento del ZOH
tgps=0.2;      %tempo di campionamento GPS

%%%%%%%%%%%%%%%%%%%%%%%%%%% parametri fisici %%%%%%%%%%%%%%%%%%%%%%%%%%%%%

M=1.307;
d=0.335;
tao=0.05;

%%%%%%%%%%%%%%%% C.I. dei disturbi dovuti al vento %%%%%%%%%%%%%%%%%%%%%%%

%velocità lineari e tempi

Wn=0;
We=5;
Wd=0;
Twn=1;
Twe=1;
Twd=1;

% velocità rotazionali e tempi

Wroll=0;
Wpitch=0;
Wyaw=0;
Twr=4;
Twp=0;
Twy=4;

%%%%%%%%%%%%%%%%%%%%%%%%%%% calcolo drag  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

ro=1.225;
CdS=0.1;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% trim %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%481.7
p0t=0;
q0t=0;
r0t=0;
dn0t=10;
de0t=0;
dd0t=0;
phi0t=atan(0.5*ro*CdS*de0t^2/(M*9.81));
teta0t=-atan(0.5*ro*CdS*dn0t^2/(M*9.81));
psi0t=0;
n0t=0;
e0t=0;
d0t=0;
DCMt=[cos(teta0t)*cos(psi0t) cos(teta0t)*sin(psi0t) -sin(teta0t);
     sin(teta0t)*sin(phi0t)*cos(psi0t)-cos(phi0t)*sin(psi0t) sin(teta0t)*sin(phi0t)*sin(psi0t)+cos(phi0t)*cos(psi0t) sin(phi0t)*cos(teta0t);
     sin(teta0t)*cos(phi0t)*cos(psi0t)+sin(phi0t)*sin(psi0t) sin(teta0t)*cos(phi0t)*sin(psi0t)-sin(phi0t)*cos(psi0t) cos(phi0t)*cos(teta0t)];
 
 VETnedt=[dn0t de0t dd0t]';
 
 VETuvwt=DCMt*VETnedt;
 
 u0t=VETuvwt(1,1);
 v0t=VETuvwt(2,1);
 w0t=VETuvwt(3,1);
 ni0=0;
 ei0=0;
 di0=0;

%%%%%%%%%%%%%%%%%%%%%%%%%%% C.I. assetto  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

p0=0;
q0=0;
r0=0;
dn0=10;
de0=0;
dd0=0;
phi0=atan(0.5*ro*CdS*de0^2/(M*9.81));
teta0=-atan(0.5*ro*CdS*dn0^2/(M*9.81));
psi0=0;
n0=0;
e0=0;
d0=0;
DCM=[cos(teta0)*cos(psi0) cos(teta0)*sin(psi0) -sin(teta0);
     sin(teta0)*sin(phi0)*cos(psi0)-cos(phi0)*sin(psi0) sin(teta0)*sin(phi0)*sin(psi0)+cos(phi0)*cos(psi0) sin(phi0)*cos(teta0);
     sin(teta0)*cos(phi0)*cos(psi0)+sin(phi0)*sin(psi0) sin(teta0)*cos(phi0)*sin(psi0)-sin(phi0)*cos(psi0) cos(phi0)*cos(teta0)];
 
 VETned=[dn0 de0 dd0]';
 
 VETuvw=DCM*VETned;
 
 u0=VETuvw(1,1);
 v0=VETuvw(2,1);
 w0=VETuvw(3,1);

 


