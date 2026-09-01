
function f = IGD(pf,t,pps)
true_pf= true_pof(t);  %%%%%% 真实的pof
pf_number=size(true_pf,2) ;      %% 真实pf的个数
sum_distance=0;
for i=1:pps
    y1=pf(:,i);           %% 每个获得的前沿个体
    distance=[];
    for i1=1:pf_number
        y2=true_pf(:,i1);
        dis=sqrt((y1(1)-y2(1))^2+(y1(2)-y2(2))^2);
        distance=[distance dis];
    end
    sum_distance= sum_distance+min(distance);
end
IGD=sum_distance/pf_number;
f=IGD;
end
    