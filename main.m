clc;
clear;
close all;
N=200;M=2;V=10;pps=100;
G=1000;
frequency=20; %时间变化频率
severity=21; %每次时间变化强度/
environment_t=0;
t=1;
i=1;
time=0;

 d=struct();     % 存储目标值
 p=struct();     % 存储最优解
 PF=[];
 PS=[];

 m1=0:0.25:20; % 使用的时间序列
t_end=length(m1);   %% 使用的时刻个数

OP_solution=cell(t_end,1); %用于存放每个环境下对应的optimalsolution，决策变量
OP_solution_pf=cell(t_end,1);
PF_true=cell(t_end,1);        %真实的pf
time1=cell(t_end,1);     % 静态优化使用的时间
time2=cell(t_end,1);      % 从初始化种群到静态优化结束时间
IGD1=cell(t_end,1);%pop对应的IGD
IGD2=cell(t_end,1);%optimalsolution对应的IGD
HV=cell(t_end,1);
SP=cell(t_end,1);

max_batch=20;  % 批次
OP_solution_set=cell(max_batch,1); %用于存放每个批量
OP_solution_pf_set=cell(max_batch,1);
PF_true_set=cell(max_batch,1);        %真实的pf
time1_set=cell(max_batch,1);     % 静态优化使用的时间
time2_set=cell(max_batch,1);      % 从初始化种群到静态优化结束时间
IGD1_set=cell(max_batch,1);%pop对应的IGD
IGD2_set=cell(max_batch,1);%optimalsolution对应的IGD
HV_set=cell(max_batch,1);
SP_set=cell(max_batch,1);

 for batch=1:20
    time=0;

for m=0:0.25:20
     s=1;
      variable_list=[];

T=m;
    time=time+1
    if time<=2     % 前2代随机初始化
              tic ;%tic2
    t2=clock;
    pop=initialize_variables(N, 2, 10, [0 0 0 0 0 0 0 0 0 0], [1 2 2 2 2 2 2 2 2 2],T);  %初始种群
          pop_pf= initialize_pf(N, M, V,pop,T);
       IGD_measure1= IGD(pop_pf,T,pps);    %% 初始种群的IGD值

    lam=C_NC(N, 2, 10,T,pop);    %  迭代后的lambda值
    cost=evaluate_objective(N,2,10,T,pop,lam);   % 转化为无约束问题的目标值
         ini_time=toc;
   [F1,nsga_time,all_time]=NSGA2(N, 2, 10,T,pop,cost,lam,m,pps,time, ini_time,batch); % nsga输出结果
        %%%%%%%%%%IGD%%%%%%%%%%%%%%%%%
       PF1=[F1.cost];
            IGD_measure2= IGD(PF1,T,pps) ;          %% ps的IGD值
          HV_measure=hypeIndicatorSampled(PF1');

          if size(PF1,2)==1
              SP_measure=[];
          else
                   SP_measure=spp(PF1',M);
          end

    PF=[PF;[F1.cost]];     %将100个ps的函数值存储起来
    ps=[F1.position];
    for variable_number=1:pps
        variable=ps(s:s+9);
            variable_list=[ variable_list;variable];      
            s=s+10;
     end
    PS=[PS variable_list];   
    if size(PS,2)>20          
           PF(1:2,:)=[];          
        PS(:,1:10)=[];
    end
    

    
    else
                      tic ;%tic2
    t2=clock;
           pop2= time_regression(pps, M, V,T,PF,PS);      % 分区时间序列获得的一部分解
           pop=variable_move(size(pop2,1),pop2, M, V,T,15); 
                   pop_pf= initialize_pf(N, M, V,pop,T);
       IGD_measure1= IGD(pop_pf,T,pps);    %% 初始种群的IGD值

           
            lam=C_NC(N, 2, 10,T,pop);    %  迭代后的lambda值
    cost=evaluate_objective(N,2,10,T,pop,lam);   % 转化为无约束问题的目标值
       ini_time=toc;
  [F1,nsga_time,all_time]=NSGA2(N, 2, 10,T,pop,cost,lam,m,pps,time, ini_time,batch); % nsga输出结果
      %%%%%%%%%%IGD%%%%%%%%%%%%%%%%%
       PF1=[F1.cost];
            IGD_measure2= IGD(PF1,T,pps) ;          %% ps的IGD值
          HV_measure=hypeIndicatorSampled(PF1');

          if size(PF1,2)==1
              SP_measure=[];
          else
                   SP_measure=spp(PF1',M);
          end

    PF=[PF;[F1.cost]];     %将历代nsga输出种群存储起来
     ps=[F1.position];
    for variable_number1=1:pps
        variable=ps(s:s+9);
            variable_list=[ variable_list;variable];      
            s=s+10;
     end
    PS=[PS variable_list];   
    if size(PS,2)>20          
           PF(1:2,:)=[];          
        PS(:,1:10)=[];
    end
    end
                     pof= true_pof(T);             % 真实的pof
    
    PF_true{time}=pof;
    OP_solution{time}=variable_list;
    OP_solution_pf{time}=PF1;   %保存pareto前沿
        time1{time}=nsga_time;
    time2{time}=all_time;
     IGD1{time}=IGD_measure1;  %% 保存数据,初始种群
       IGD2{time}=IGD_measure2;  %% 保存数据，ps
          HV{time}=HV_measure';  %% 保存数据
             SP{time}=SP_measure;  %% 保存数据

    
end

PF_true_set{batch}=PF_true;
OP_solution_set{batch}= OP_solution;
OP_solution_pf_set{batch}=OP_solution_pf;
  time1_set{batch}=time1;
  time2_set{batch}=time2;
  IGD1_set{batch}=IGD1;
  IGD2_set{batch}=IGD2;
  HV_set{batch}=HV;
  SP_set{batch}=SP;

 end
 
 

 
 
 