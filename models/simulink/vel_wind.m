function [ vel ] = vel_wind( phi0,teta0,psi0,u0,v0,w0 )


dn=u0*cos(teta0)*cos(psi0)+v0*(sin(phi0)*sin(teta0)*cos(psi0)-cos(phi0)*sin(psi0))+w0*(sin(teta0)*cos(phi0)*cos(psi0)+sin(phi0)*sin(psi0));

de=u0*cos(teta0)*sin(psi0)+v0*(sin(phi0)*sin(teta0)*sin(psi0)-cos(phi0)*cos(psi0))+w0*(sin(teta0)*cos(phi0)*sin(psi0)+sin(phi0)*cos(psi0));

dd=-u0*sin(teta0)+v0*cos(teta0)*sin(phi0)+w0*cos(teta0)*cos(phi0);

vel=[dn,de,dd];

end

