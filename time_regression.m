function f = time_regression(pps, M, V,t,PF,PS)
w=size(PS,1); %ps row
a=size(PF,1);
c=a/2;   
   two_ini_center=[];   
part1=[];
part2=[];
part3=[];
part4=[];
part5=[];
part6=[];

population=[];
population1=[];
number=6;          
angel1=[];
VarMin=[0 0 0 0 0 0 0 0 0 0];          % 下限
VarMax= [1 2 2 2 2 2 2 2 2 2];          % 上限

%%%%%%%%%分区%%根据目标空间的角度对决策个体进行分区%%%%%%%%%%%%%%%%%%%%%
for i=1:a/2  
   pf=PF(2*i-1:2*i,:);   
   for k=1:pps     
       indi=pf(:,k);
       sida1=atan(indi(2)/indi(1))*180/pi;    
       angel1=[angel1 sida1];       
   end
end
max_angel=max(angel1);   
min_angel=min(angel1);    
angle=roundn((max_angel-min_angel)/number,-2)  ;       
angel1=reshape(angel1,pps,2)';    

for i1=1:a/2    
     indi1=[];
    indi2=[];
    indi3=[];
    indi4=[];
    indi5=[];
     indi6=[];
    initial_center1=zeros(6,10);
 
    for k1=1:pps     
        sida=angel1(i1,k1);
        if sida>=min_angel && sida<=min_angel+angle    % 分区
           indi6=[indi6 ;PS(k1,10*i1-9:10*i1)];    %% 存储决策变量
       elseif sida>min_angel+angle && sida<=min_angel+2*angle
           indi5=[indi5 ;PS(k1,10*i1-9:10*i1)];
       elseif sida>min_angel+2*angle && sida<=min_angel+3*angle
           indi4=[indi4  ;PS(k1,10*i1-9:10*i1)];
       elseif sida>min_angel+3*angle && sida<=min_angel+4*angle
           indi3=[indi3 ;PS(k1,10*i1-9:10*i1)];
       elseif sida>min_angel+4*angle &&  sida<=min_angel+5*angle
           indi2=[indi2 ;PS(k1,10*i1-9:10*i1)];
       elseif sida>min_angel+5*angle &&  sida<=max_angel
           indi1=[indi1 ;PS(k1,10*i1-9:10*i1)];    
            end
    end
   number1=numel(indi1)/10;     % 每个分区的个体数
   number2=numel(indi2)/10;
   number3=numel(indi3)/10;
   number4=numel(indi4)/10;
   number5=numel(indi5)/10;
   number6=numel(indi6)/10;
   %%%%%%%%%%%计算有个体区域的中心点%%%%%%%%%%%%
   if number1>0    % 1区有个体
              if number1==1
           initial_center1(1,:)=indi1;
       else
    initial_center1(1,:)=sum(indi1)/size(indi1,1);   
              end
   end
   
   if number2>0
          if number2==1
           initial_center1(2,:)=indi2;
       else
      initial_center1(2,:)=sum(indi2)/size(indi2,1);
          end
   end
   
   if number3>0
          if number3==1
           initial_center1(3,:)=indi3;
       else
      initial_center1(3,:)=sum(indi3)/size(indi3,1);
          end
   end
   if number4>0
          if number4==1
            initial_center1(4,:)=indi4;
       else
      initial_center1(4,:)=sum(indi4)/size(indi4,1);
          end
   end
   if number5>0
       if number5==1
           initial_center1(5,:)=indi5;
       else
      initial_center1(5,:)=sum(indi5)/size(indi5,1);
       end
   end
   
       if number6>0
       if number6==1
           initial_center1(6,:)=indi6;
       else
      initial_center1(6,:)=sum(indi6)/size(indi6,1);
       end
      end
    if i1==1
        last_time_center=initial_center1;
    else
        now_time_center=initial_center1;
    end
end                  

if length(find(all(last_time_center==0,2)))<number-1 && length(find(all(now_time_center==0,2)))<number-1
for i=1:2    
    if i==1
        initial_center=last_time_center;
    else
        initial_center=now_time_center;
    end
   %%%%%%%%%%%%%%%%%%%%%% 向没有个体的区域插值虚拟中心点%%%%%%
   index=[1 2 3 4 5 6];
   index1=find(all(initial_center==0,2));  
    for in=0:numel(index1)-1
   index(index1(numel(index1)-in))=[];   
    end
        
   if initial_center(1,:)==0     
        rm =  index(randperm(numel( index),2));
        rm = sort(rm);        
        center_1=initial_center(rm(1),:)-( initial_center(rm(1),:)- initial_center(rm(2),:))/(rm(1)-rm(2))*(rm(1)-1);
         part1=[center_1 ;part1 ];
   else
       part1=[initial_center(1,:);part1];
   end
   
        if initial_center(2,:)==0     
        rm =  index(randperm(numel( index),2));
        rm = sort(rm);          
        center_2= initial_center(rm(1),:)-( initial_center(rm(1),:)- initial_center(rm(2),:))/(rm(1)-rm(2))*(rm(1)-2);
         part2=[center_2 ;part2 ];
            else
       part2=[initial_center(2,:);part2];
        end
        
      if initial_center(3,:)==0     
        rm =  index(randperm(numel( index),2));
        rm = sort(rm);          
        center_3=initial_center(rm(1),:)-( initial_center(rm(1),:)- initial_center(rm(2),:))/(rm(1)-rm(2))*(rm(1)-3);
         part3=[center_3 ;part2 ];
            else
       part3=[initial_center(3,:);part3];
      end
      
          if initial_center(4,:)==0     
        rm =  index(randperm(numel( index),2));
        rm = sort(rm);          
        center_4=initial_center(rm(1),:)-( initial_center(rm(1),:)- initial_center(rm(2),:))/(rm(1)-rm(2))*(rm(1)-4);
         part4=[center_4 ;part4 ];
            else
       part4=[initial_center(4,:);part4];
          end
         
        if initial_center(5,:)==0     
        rm =  index(randperm(numel( index),2));
        rm = sort(rm);          
        center_5= initial_center(rm(1),:)-( initial_center(rm(1),:)- initial_center(rm(2),:))/(rm(1)-rm(2))*(rm(1)-5);
         part5=[center_5 ;part5 ];
            else
       part5=[initial_center(5,:);part5];
        end
        
       if initial_center(6,:)==0     
        rm =  index(randperm(numel( index),2));
        rm = sort(rm);          
        center_6= initial_center(rm(1),:)-( initial_center(rm(1),:)- initial_center(rm(2),:))/(rm(1)-rm(2))*(rm(1)-6);
         part6=[center_6 ;part6 ];
            else
       part6=[initial_center(6,:);part6];
        end
end

else        
    if  length(find(all(last_time_center==0,2)))==number-1  
        label=find(any(last_time_center~=0,2));   
        label1=find(any(now_time_center~=0,2));   
        a=find(label1==label);
        label1(a)=[];     
         part_vector=last_time_center(label)-now_time_center(label);  % 方向向量 
         for i=1:numel(label1)
              noise=-1+2*rand(1,V);
             last_time_center(label1(i),:)=now_time_center(label1(i))+part_vector+0.1*noise;   
         end
    else          
          label=find(any(now_time_center~=0,2));   
        label1=find(any(last_time_center~=0,2));   
        a=find(label1==label);
        label1(a)=[];     
         part_vector=now_time_center(label)-last_time_center(label);  % 方向向量 
         for i=1:numel(label1)
              noise=-1+2*rand(1,V);
             now_time_center(label1(i),:)=last_time_center(label1(i))+part_vector+0.1*noise;   
         end
    end


 if  length(find(all(last_time_center==0,2)))==0
 part1=[last_time_center(1,:)];
 part2=[last_time_center(2,:)];
 part3=[last_time_center(3,:)];
 part4=[last_time_center(4,:)];
 part5=[last_time_center(5,:)];
  part6=[last_time_center(6,:)];
 else  

        initial_center=last_time_center;

   index=[1 2 3 4 5 6];
   index1=find(all(initial_center==0,2));  
    for in=0:numel(index1)-1
   index(index1(numel(index1)-in))=[];   
    end
    for k=1:numel(index1)
             rm =  index(randperm(numel( index),2));
        rm = sort(rm);         
        initial_center(index1(k),:)=initial_center(rm(1),:)-( initial_center(rm(1),:)- initial_center(rm(2),:))/(rm(1)-rm(2))*(rm(1)-1);
    end
    part1=[initial_center(1,:)];
 part2=[ initial_center(2,:)];
 part3=[ initial_center(3,:)];
 part4=[ initial_center(4,:)];
 part5=[ initial_center(5,:)]; 
  part6=[ initial_center(6,:)]; 
 end
 
  if  length(find(all(now_time_center==0,2)))==0
 part1=[now_time_center(1,:);part1];
 part2=[now_time_center(2,:);part1];
 part3=[now_time_center(3,:);part1];
 part4=[now_time_center(4,:);part1];
 part5=[now_time_center(5,:);part1];
part6=[now_time_center(6,:);part1];
 else   

        initial_center=now_time_center;
   index=[1 2 3 4 5 6];
   index1=find(all(initial_center==0,2));  
    for in=0:numel(index1)-1
   index(index1(numel(index1)-in))=[];   
    end
    for k=1:numel(index1)
             rm =  index(randperm(numel( index),2));
        rm = sort(rm);          
        initial_center(index1(k),:)=initial_center(rm(1),:)-( initial_center(rm(1),:)- initial_center(rm(2),:))/(rm(1)-rm(2))*(rm(1)-1);
    end
    part1=[initial_center(1,:);part1];
 part2=[ initial_center(2,:);part2];
 part3=[ initial_center(3,:);part3];
 part4=[ initial_center(4,:);part4];
 part5=[ initial_center(5,:);part5]; 
  part6=[ initial_center(6,:);part6]; 
  end
end
vector1=part1(1,:)-part1(2,:);          
part1=[[part1(1,:)+vector1];part1];     

vector2=part2(1,:)-part2(2,:);          
part2=[[part2(1,:)+vector2];part2];

vector3=part3(1,:)-part3(2,:);          
part3=[[part3(1,:)+vector3];part3];

vector4=part4(1,:)-part4(2,:);          
part4=[[part4(1,:)+vector4];part4];

vector5=part5(1,:)-part5(2,:);          
part5=[[part5(1,:)+vector5];part5];

vector6=part6(1,:)-part6(2,:);          
part6=[[part6(1,:)+vector6];part6];

    for b1=1:15      
        u=2*rand(1)-1;
        population=[population; part1(1,:)+u*vector1+u*(part1(2,:)-part2(2,:))] ; 
    end
    
     for b2=1:15      
        u=2*rand(1)-1;
        population=[population; part2(1,:)+u*vector2+u*((part1(2,:)-part2(2,:))+(part2(2,:)-part3(2,:)))]  ;
    end
    
     for b3=1:15      
        u=2*rand(1)-1;
        population=[population; part3(1,:)+u*vector3+u*((part2(2,:)-part3(2,:))+(part3(2,:)-part4(2,:)))] ; 
    end

for b4=1:10      
        u=2*rand(1)-1;
        population=[population; part4(1,:)+u*vector4+u*((part3(2,:)-part4(2,:))+(part4(2,:)-part5(2,:)))] ;
    end

for b5=1:10    
        u=2*rand(1)-1;
        population=[population; part5(1,:)+u*vector5+u*((part4(2,:)-part5(2,:))+(part5(2,:)-part6(2,:)))] ; 
end

for b6=1:10    
        u=2*rand(1)-1;
        population=[population; part6(1,:)+u*vector6+u*(part5(2,:)-part6(2,:))] ; 
end
    %%%%%%%%%%%%%%%%%%%增加收敛性%%%%%%%%%%%%%%%%
    for b11=1:15
        median=(part1(2,:)-part1(3,:)).^2;
        d1=sqrt(sum(median(:)));      
        population=[population;part1(1,:)+sqrt(d1)*randn(1)*vector1];
    end
    
    for b22=1:15
        median=(part2(2,:)-part2(3,:)).^2;
        d2=sqrt(sum(median(:)));        
        population=[population;part2(1,:)+sqrt(d2)*randn(1)*vector2];
    end

    for b33=1:15
        median=(part3(2,:)-part3(3,:)).^2;
        d3=sqrt(sum(median(:)));        
        population=[population;part3(1,:)+sqrt(d3)*randn(1)*vector3];
    end

    for b44=1:10
        median=(part4(2,:)-part4(3,:)).^2;
        d4=sqrt(sum(median(:)));     
        population=[population; part4(1,:)+sqrt(d4)*randn(1)*vector4];
    end
    
    for b55=1:10
        median=(part5(2,:)-part5(3,:)).^2;
        d5=sqrt(sum(median(:)));        
        population=[population; part5(1,:)+sqrt(d5)*randn(1)*vector5];
    end
    
    for b66=1:10
        median=(part6(2,:)-part6(3,:)).^2;
        d6=sqrt(sum(median(:)));        
        population=[population; part6(1,:)+sqrt(d6)*randn(1)*vector6];
    end   
    
    
    
    for numm=1:size(population,1)
        indivadual=population(numm,:);
        for j=1:V
               if(indivadual(j)>VarMax(j))
                    indivadual(j)=VarMax(j);
             % indivadual(j)=0.5*(indivadual(j)+VarMax(j));
               elseif(indivadual(j)<VarMin(j))
              indivadual(j)=VarMin(j);
               %+r1*(off_1(j)-x_min(j));
               end
        end
        population1=[population1;indivadual];
    end
    f=population1 ;
end

    
    

    
    


