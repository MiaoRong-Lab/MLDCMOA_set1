function [pop, F]=NonDominatedSorting(pop)
 %% 非支配排序
nPop=numel(pop);      % 种群个体个数         pop是种群
for i=1:nPop
    pop(i).DominationSet=[];    %每个个体的支配集
    pop(i).DominatedCount=0;        % 被支配次数
end
F{1}=[];   % 接收不同层级的下标
for i=1:nPop
    for j=i+1:nPop
        p=pop(i);
        q=pop(j);
         if Dominates(p,q)    % p支配q成立
            p.DominationSet=[p.DominationSet j];%p的支配集就加上q的下标
            q.DominatedCount=q.DominatedCount+1;  % q的被支配次数加1

         elseif  Dominates(q,p)              %q支配p
              q.DominationSet=[q.DominationSet i];
              p.DominatedCount=p.DominatedCount+1;
         end
          pop(i)=p;
        pop(j)=q;
    end
       if pop(i).DominatedCount==0
        F{1}=[F{1} i];
        pop(i).Rank=1;
       end
end
k=1;
while true
    Q=[];  
    for i=F{k}
        p=pop(i);
        for j=p.DominationSet
            q=pop(j);
            q.DominatedCount=q.DominatedCount-1;
            if q.DominatedCount==0
                Q=[Q j];
                q.Rank=k+1;
            end
            pop(j)=q;
        end
    end
    if isempty(Q)
        break;
    end
    F{k+1}=Q;
    k=k+1;
end
end
  
    
   