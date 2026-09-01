function [ff1,ff2,ff3] = NSGA2(NN, Mm, VV,t,popp,cost,lamm,mm,pps,time,ini_time,batch)
tic;
%% 初始化
T=t;
N=NN;
V=VV;
lam=lamm;
VarMin=[0 0 0 0 0 0 0 0 0 0];          
VarMax= [1 2 2 2 2 2 2 2 2 2];          
step=[1,1,1,1,1,1,1,1,1,1];
len=(VarMax-VarMin)./step;
var=[VarMin;step;VarMax;round(len,0)];
if time<=2
Gmax=80;           %迭代次数
else
    Gmax=50;
end
nPop=N;    % 种群个体个数
pCrossover=0.8;                         % 交叉率
nCrossover=2*round(pCrossover*nPop/2);  % 子代个数
pMutation=0.05;                          % 变异率
nMutation=round(pMutation*nPop);        % 变异数量
mu=0.02;                    % 突变概率
sigma=0.1*(VarMax-VarMin);  % 突变步长
%% 问题定义
empty_individual.position=[];     
empty_individual.cost=[];        
empty_individual.Rank=[];
empty_individual.DominationSet=[];
empty_individual.DominatedCount=[];
empty_individual.CrowdingDistance=[];
pop=repmat(empty_individual,nPop,1);   % 复制
%%初始化种群    pop是一个字典
for i=1:nPop
    pop(i).position=popp(i,:);
    pop(i).cost=cost(i,:)';
end
% 非支配排序
[pop, F]=NonDominatedSorting(pop);
% 计算拥挤度
pop=CalcCrowdingDistance(pop,F);
% 对个体排序
[pop, F]=SortPopulation(pop);
%% NSGA-II 主循环
for it=1:Gmax
    %% DCMOP1
s=max(3.5-0.14*t,0.7+0.14*t);      %%% 连续-离散-连续
m=max(1.43-0.05*t,0.43+0.05*t);
w=2;
g=0;

% % DCMOP2
% s=max(2.5-0.05*t,1.5+0.05*t);       % 离散-连续-离散
% m=max(1.16-0.075*t,-0.43+0.075*t);
% w=2;
% g=0;

% %% DCMOP3
% s=min(2.1+0.14*t,4.9-0.14*t);       % 离散-连续-离散
% m=min(0.93+0.05*t,1.93-0.05*t);
% w=2;
% g=0;

% %% DCMOP4
% s=min(2+0.05*t,3-0.05*t);       % 连续-离散-连续
% m=min(0.41+0.075*t,1.91-0.075*t);
% w=2;
% g=0;

% %% DCMOP5
% s=max(3.5-0.14*t,0.7+0.14*t);       %连续-离散-连续
% m=max(1.43-0.05*t,0.43+0.05*t);
% w=6*sin(0.2*pi*(t+1));
% g=0;

% DCMOP6
% s=max(2.5-0.05*t,1.5+0.05*t);       % 离散-连续-离散
% m=max(1.16-0.075*t,-0.43+0.075*t);
% w=6*sin(0.2*pi*(t+1));
% g=0;

% %% DCMOP7
% s=min(2.1+0.14*t,4.9-0.14*t);       % 离散-连续-离散
% m=min(0.93+0.05*t,1.93-0.05*t);
% w=6*sin(0.2*pi*(t+1));
% g=0;

% %% DCMOP8
% s=min(2+0.05*t,3-0.05*t);       % 连续-离散-连续
% m=min(0.41+0.075*t,1.91-0.075*t);
% w=6*sin(0.2*pi*(t+1));
% g=0;

    ss=1;s1=1;ss1=1;
    population1=[];% 存储新生成的种群
     population3=[];popu1=[];
     nc_obc=[];
           random_number=1;%down_pop=[];%%% 向下引导个体数
      random_number1=0;
     generate_pop=[];
%     fr=feasibility_ratio(N,[pop.position],T);      %% 可行比
    % 交叉
    popc=repmat(empty_individual,nCrossover/2,2);
    for k=1:nCrossover/2
        p1=tournamentsel(pop);   
        p2=tournamentsel(pop);
        if p1.position==p2.position              
            p2=tournamentsel(pop);
        end
        % 交叉
        [popc(k,1).position, popc(k,2).position]=Crossover(p1.position,p2.position,V,VarMin,VarMax) ;% 交叉

  
    end
     popc=popc(:);
    % 变异
    popm=repmat(empty_individual,nMutation,1);
    for kk=1:nMutation
        i=randi([1 nPop]) ;   
        p=pop(i);          
        popm(kk).position=Mutate(p.position,mu,var,V,VarMin,VarMax);

    end
    
    
        if mod(it,5)==0
    for random_number2=1:1000
        parent_num=randi([1 N]);         %%%随机选择一个父代
        random_var=[pop(parent_num).position];
        %%%%%%%%%%%%%%计算父代目标值%%%%%%
        
        g=0;
for i=2:10
    g=g+(random_var(i)-(1-0.9*sin(0.2*pi*t)))^2;
end
random_var_f1=(1+g)*(random_var(1)+0.05*sin(w*pi*random_var(1)));
random_var_f2=(1+g)*(s-random_var(1)+0.05*sin(w*pi*random_var(1)));
 noise=-1+2*rand(1,V);
 
               
                  generate_var=random_var+noise; 
                  for j=1:V  
                         if(generate_var(j)>VarMax(j))
               generate_var(j)=VarMax(j) ;      %+r1*(off_1(j)-x_max(j));
           elseif(generate_var(j)<VarMin(j))
               generate_var(j)=VarMin(j);%+0.1*(generate_var(j)-VarMin(j));
%                %+r1*(off_1(j)-x_min(j));
                          end
                  end
        g=0;
for i=2:10
    g=g+(generate_var(i)-(1-0.9*sin(0.2*pi*t)))^2;
end                  
generate_var_f1=(1+g)*(generate_var(1)+0.05*sin(w*pi*generate_var(1)));
generate_var_f2=(1+g)*(s-generate_var(1)+0.05*sin(w*pi*generate_var(1)));
  if generate_var_f2<random_var_f2
           
                   generate_pop=[generate_pop;generate_var];
 end
    end
    if size(generate_pop,1)>0
        down_pop=repmat(empty_individual, size(generate_pop,1),1);
        for k4=1:size(generate_pop,1)
            down_pop(k4).position=generate_pop(k4,:);
        end
        % 合并
    pop=[pop;popc;popm;down_pop];      
    else
        pop=[pop;popc;popm];
    end
        else
             pop=[pop;popc;popm];
        end
       

 
  
  if it>1
      if size(F1,1)>1
                sigma=0.15;
             parent_num=1;       
    down_pop2=[];  
    while random_number<=5     
       random_var1=[pop(random_number).position]; 
        random_var=[pop(random_number).position];       
      
        g=0;
for i=2:10
    g=g+(random_var(i)-(1-0.9*sin(0.2*pi*t)))^2;
end    
        
random_var_f1=(1+g)*(random_var(1)+0.05*sin(w*pi*random_var(1)));
random_var_f2=(1+g)*(s-random_var(1)+0.05*sin(w*pi*random_var(1)));
%%%%%%%%%%%%%%对原始解进行改进%%%%%%%%%
         for j=1:V
         flag1=0;
         index=0;
         y=random_var;
         while(index<2)
             
             if index==0
                 y(j)=random_var(j)+sigma;
             else
                 y(j)=random_var(j)-sigma;
             end
             
          g=0;
for i=2:10
    g=g+(y(i)-(1-0.9*sin(0.2*pi*t)))^2;
end               
    
y_f1=(1+g)*(y(1)+0.05*sin(w*pi*y(1)));
y_f2=(1+g)*(s-y(1)+0.05*sin(w*pi*y(1))); 
if y(j)>=VarMin(j) && y(j)<=VarMax(j)  
                     
                 %if y_f2<random_var_f2    
                  if (all([y_f1;y_f2]<=[random_var_f1;random_var_f2]) && any([y_f1;y_f2]<[random_var_f1;random_var_f2]))   
                     random_var=y;
                     random_var_f1=y_f1;     
                      random_var_f2=y_f2;     
                      
                     flag1=1;
                 else
                      index=index+1;
                 end
else 
     index=index+1;
end
                       
         end
         end
           
          
if random_var-random_var1==0   
    
                         down_pop2=down_pop2;   
else
         down_pop2=[ down_pop2;random_var];  
end
         random_number= random_number+1;   
                     
    end
    
    
down_pop1=repmat(empty_individual,size(down_pop2,1),1);   
for i=1:size(down_pop2,1)
    down_pop1(i).position=down_pop2(i,:);
end
      % 合并
    pop=[pop;down_pop1];      
      end
  end


     population=[pop.position];
     for k4=1:size(pop,1)
            individual=population(ss:ss+9);
            population1=[ population1;individual];        
            ss=ss+10;
     end
          lam=C_NC(size(population1,1), 2, 10,T,population1);   
          cost=evaluate_objective(size(population1,1),2,10,T,population1,lam);   
          for i3=1:size(population1,1)
               pop(i3).cost=[];
    pop(i3).cost=cost(i3,:)';
          end
    [pop, F]=NonDominatedSorting(pop);
    pop=CalcCrowdingDistance(pop,F);
    pop=SortPopulation(pop);
    % 防止溢出
    pop=pop(1:nPop);         
      
      popu=[pop.position];
     for k5=1:size(pop,1)
            individual=popu(ss1:ss1+9);
            popu1=[ popu1;individual];      
            ss1=ss1+10;
     end
          lam=C_NC(size(popu1,1), 2, 10,T,popu1)   
          cost=evaluate_objective(size(popu1,1),2,10,T,popu1,lam); 
          for i4=1:size(popu1,1)
              pop(i4).cost=[];
    pop(i4).cost=cost(i4,:)';
          end
    % 非支配排序
    [pop, F]=NonDominatedSorting(pop);
    % 计算拥挤度
    pop=CalcCrowdingDistance(pop,F);
    % 种群排序
    [pop, ~]=SortPopulation(pop);
    
    % 计算当前种群的可行非支配解
%     population2=[pop.position];
     
     for k1=1:200
            individual= popu1(k1,:);
             g=0;
              for ii=2:10
                      g=g+( individual(ii)-(1-0.9*sin(0.2*pi*T)))^2;
              end
                  f1=(1+g)*( individual(1)+0.05*sin(w*pi* individual(1)));
                  f2=(1+g)*(s- individual(1)+0.05*sin(w*pi* individual(1)));
                  c11=sin(-pi/16)*(f2-1)+cos(-pi/16)*f1;
                  c1=max(0,0.2*abs(sin(pi*c11))^0.5-cos(-pi/4)*(f2-1)+sin(-pi/4)*f1+m);
                  c2=max(0,f1+f2-6);
                  c3=max(0,m-6);
                        if c1+c2+c3==0
                        
                          population3=[ population3;individual];      
                             nc_obc=[nc_obc [f1;f2]];                 
                        end

     end
             pop_nc=repmat(empty_individual,size(population3,1),1);
   for i1=1:size(population3,1)
   pop_nc(i1).position=population3(i1,:);
   pop_nc(i1).cost= nc_obc(:,i1);
   end
   % 非支配排序
[ pop_nc, F]=NonDominatedSorting( pop_nc);
% 计算拥挤度
pop_nc=CalcCrowdingDistance(pop_nc,F);
% 对个体排序
[pop_nc, F]=SortPopulation(pop_nc);
         F1=pop_nc(F{1}); 
       

%     %结果显示
    disp(['Iteration ' num2str(it) ': Number of F1 Members = ' num2str(numel(F1))]);
end  
nsga_time=toc;
all_time=nsga_time+ini_time;
%save time nsga_time;
               disp(['静态优化时间：',num2str(nsga_time),'总时间：',num2str(all_time)]);

pof= true_pof(T);          
F2=pop_nc(1:pps);
  cost=[F2.cost];
    y1=cost(1,:);
    y2=cost(2,:);
    f1=pof(1,:);
    f2=pof(2,:);
    
              if time==1 
        figure;
              end
          sz=5;
  scatter(f1+0.5*T,f2+0.5*T,sz,'r')
    hold on
    sz=10;
    %figure(1);
    scatter(y1+0.5*T,y2+0.5*T,sz,'*b')
    hold on
    xlabel('f1+0.5*t')
    ylabel('f2+0.5*t')
    title('pof')
    pause(1);
if time==81
           saveas(gcf,['C:\Users\PC\Desktop\DCMOP_code_5_2\DCMOP2_tribe6_fre5_batch_picture\DCMOP1\',num2str(batch),'.jpg']);
end
    ff1=F2;
         ff2=nsga_time;
     ff3=all_time;

end
    
    


    
        
        
        
        
