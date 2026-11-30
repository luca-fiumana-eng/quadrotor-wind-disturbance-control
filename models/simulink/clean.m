function [ U ] = clean( u )

n=size(u);
U=zeros(n(1),n(2));

for i=1:n(1)
    for j=1:n(2)
        if u(i,j)>10^-5 || u(i,j)<-10^-5
        U(i,j)=u(i,j);
        else
       U(i,j)=0;
        end
    end

end

