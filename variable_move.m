function f = variable_move(n,pop, M, V,t,q)   
%% DCMOP1
s=max(3.5-0.14*t,0.7+0.14*t);       %%%连续-离散-连续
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
c=0;cc=0;ss=1;
feasible_solution=[];
feasible_solution_cost=[];
generate_solution=[];
non_variable=[];
new_population=[];
VarMin=[0 0 0 0 0 0 0 0 0 0];          % 下限
VarMax= [1 2 2 2 2 2 2 2 2 2];          % 上限
infeasible_solution=[];
for i=1:n              %% 预测后的可行解个数
    x=pop(i,:);
g=0;
for i1=2:10
    g=g+(x(i1)-(1-0.9*sin(0.2*pi*t)))^2;
end
F1=(1+g)*(x(1)+0.05*sin(w*pi*x(1)));
F2=(1+g)*(s-x(1)+0.05*sin(w*pi*x(1)));
c11=sin(-pi/16)*(F2-1)+cos(-pi/16)*F1;
c1=max(0,0.2*abs(sin(pi*c11)).^0.5-cos(-pi/4)*(F2-1)+sin(-pi/4)*F1+m);
c2=max(0,F1+F2-6);
c3=max(0,m-6);
if c1+c2+c3==0
    c=c+1;
    feasible_solution=[feasible_solution;x];     
    feasible_solution_cost=[ feasible_solution_cost [F1;F2]];    
else
     infeasible_solution=[infeasible_solution;pop(i,:)];        
end
end

if c<50 && c>0   
    infeasible_solution=[];    
    for i3=1:n-c        
        c4=randi([1 c]);
        feasible_variable=feasible_solution(c4,:);    
        noise= 0.01*rand(1,10);
        variable=feasible_variable+noise;

          for j1=1:V
               if(variable(j1)>VarMax(j1))
                    variable(j1)=VarMax(j1);
             % indivadual(j)=0.5*(indivadual(j)+VarMax(j));
               elseif(variable(j1)<VarMin(j1))
              variable(j1)=VarMin(j1);
               %+r1*(off_1(j)-x_min(j));
               end
          end
          

 g=0;
for i2=2:10
    g=g+(variable(i2)-(1-0.9*sin(0.2*pi*t)))^2;
end
F1=(1+g)*(variable(1)+0.05*sin(w*pi*variable(1)));
F2=(1+g)*(s-variable(1)+0.05*sin(w*pi*variable(1)));
c11=sin(-pi/16)*(F2-1)+cos(-pi/16)*F1;
c1=max(0,0.2*abs(sin(pi*c11)).^0.5-cos(-pi/4)*(F2-1)+sin(-pi/4)*F1+m);
c2=max(0,F1+F2-6);
c3=max(0,m-6);
if c1+c2+c3==0
    feasible_solution=[feasible_solution;variable];     
else
    infeasible_solution=[infeasible_solution;variable];
end
    end
     new_population=[new_population; feasible_solution];
     generate_solution=[generate_solution;initialize_variables(50, 2, 10, [0 0 0 0 0 0 0 0 0 0], [1 2 2 2 2 2 2 2 2 2],t)];
    infeasible_solution=[infeasible_solution;generate_solution];
    for i6=1:size( infeasible_solution,1)
        x3= infeasible_solution(i6,:);
         number1=randi([1 size(feasible_solution,1)]);
         obj_var=feasible_solution(number1,:);
         new_variable=x3+rand*(obj_var-x3);      
           for jj=1:V
               if(new_variable(jj)>VarMax(jj))
                    new_variable(jj)=VarMax(jj);
             % indivadual(j)=0.5*(indivadual(j)+VarMax(j));
               elseif(new_variable(jj)<VarMin(jj))
              new_variable(jj)=VarMin(jj);
               %+r1*(off_1(j)-x_min(j));
               end
           end
          new_population=[new_population; new_variable];
    end
           
           

     

    
elseif c==0       
    generate_solution=[generate_solution;initialize_variables(50, 2, 10, [0 0 0 0 0 0 0 0 0 0], [1 2 2 2 2 2 2 2 2 2],t)];
    for i7=1:size(generate_solution,1)  
        x4=generate_solution(i7,:);

 g=0;
for i1=2:10
    g=g+(x4(i1)-(1-0.9*sin(0.2*pi*t)))^2;
end
F1=(1+g)*(x4(1)+0.05*sin(w*pi*x4(1)));
F2=(1+g)*(s-x4(1)+0.05*sin(w*pi*x4(1)));
c11=sin(-pi/16)*(F2-1)+cos(-pi/16)*F1;
c1=max(0,0.2*abs(sin(pi*c11)).^0.5-cos(-pi/4)*(F2-1)+sin(-pi/4)*F1+m);
c2=max(0,F1+F2-6);
c3=max(0,m-6);
if c1+c2+c3==0
    feasible_solution=[feasible_solution;x4];
    new_population=[new_population; x4];
else
    infeasible_solution=[infeasible_solution;x4];
end
    end
    
 for i6=1:size( infeasible_solution,1)    %% 移动不可行解向可行解靠近
        x3= infeasible_solution(i6,:);
         number1=randi([1 size(feasible_solution,1)]);
         obj_var=feasible_solution(number1,:);
         new_variable=x3+rand*(obj_var-x3);      
           for jj=1:V
               if(new_variable(jj)>VarMax(jj))
                    new_variable(jj)=VarMax(jj);
             % indivadual(j)=0.5*(indivadual(j)+VarMax(j));
               elseif(new_variable(jj)<VarMin(jj))
              new_variable(jj)=VarMin(jj);
               %+r1*(off_1(j)-x_min(j));
               end
           end
  
    new_population=[new_population; new_variable];
 end
   
    
elseif c>=50    
    new_population=[new_population; feasible_solution];  
    empty.cost=[];    
    empty.position=[];
 empty.Rank=[];
 feasible_pop=repmat(empty,size(feasible_solution_cost,2),1);   
  for i22=1:size(feasible_solution_cost,2)
    feasible_pop(i22).cost=feasible_solution_cost(:,i22);
     feasible_pop(i22).position=feasible_solution(i22,:);
 end
  [feasible_pop, F]=NonDominatedSorting(feasible_pop);        
  rank1=[feasible_pop(F{1}).position];rank2=[feasible_pop(F{2}).position];
  variable=[rank1 rank2];
  for i4=1:numel(variable)/10
       individual=variable(ss:ss+9);
           non_variable=[ non_variable;individual];    
            ss=ss+10;
  end
     
      generate_solution=[generate_solution;initialize_variables(50, 2, 10, [0 0 0 0 0 0 0 0 0 0], [1 2 2 2 2 2 2 2 2 2],t)];
       infeasible_solution=[ infeasible_solution;generate_solution];  
       for  i5=1:size(infeasible_solution,1)
           x1=infeasible_solution(i5,:);    
           number=randi([1 size(non_variable,1)]);
            object_variable=non_variable(number,:);
            new_variable=x1+rand*(object_variable-x1);
             for j1=1:V
               if(new_variable(j1)>VarMax(j1))
                    new_variable(j1)=VarMax(j1);
             % indivadual(j)=0.5*(indivadual(j)+VarMax(j));
               elseif(new_variable(j1)<VarMin(j1))
              new_variable(j1)=VarMin(j1);
               %+r1*(off_1(j)-x_min(j));
               end
            end
            new_population=[new_population; new_variable];
       end
    %pop=[pop;pop1];
end

% 
for i=1:200              
    x=new_population(i,:);

 g=0;
for ii=2:10
    g=g+(x(ii)-(1-0.9*sin(0.2*pi*t)))^2;
end
F1=(1+g)*(x(1)+0.05*sin(w*pi*x(1)));
F2=(1+g)*(s-x(1)+0.05*sin(w*pi*x(1)));
c11=sin(-pi/16)*(F2-1)+cos(-pi/16)*F1;
c1=max(0,0.2*abs(sin(pi*c11)).^0.5-cos(-pi/4)*(F2-1)+sin(-pi/4)*F1+m);
c2=max(0,F1+F2-6);
c3=max(0,m-6);
if c1+c2+c3==0
    cc=cc+1;
end
end
f=new_population;
end

 
    
