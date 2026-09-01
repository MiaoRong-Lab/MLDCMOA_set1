function p=tournamentsel(pop)

n=numel(pop);
s=randperm(n,2);     % 随机选择两个个体
p1=pop(s(1));
p2=pop(s(2));
if p1.Rank<p2.Rank
    p=p1;
elseif p1.Rank==p2.Rank
    if p1.CrowdingDistance>p2.CrowdingDistance
        p=p1;
    else
        p=p2;
    end
else
    p=p2;
end
end