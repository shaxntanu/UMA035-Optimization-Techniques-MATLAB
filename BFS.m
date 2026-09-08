clear all

% parameters

A = [- 1 1 1 0;
    1 1 0 1]

B = [1;
    2]

 C = [1 2 0 0]
 
 n = size (A,2)
 m = size (A,1)

 if n>=m
     ncm =  nchoosek(n,m)
     pair = nchoosek(1:n,m)
     disp ('sahi hai')
sol = [];
for i = 1:ncm
    y = zeros (n,1)
    x = A (:, pair(i,:))\B
    
    % to check feasibility conditions
    
    if all (x ~= 0 & x~= inf & x~=-inf)
        y (pair (i,:)) = x
        sol = [sol y]
    end
end
else
    error ('ncm nahi hai')
 end
 
 % to find optimal solution
 Z = C*sol
 [Zmax,Zindex] = max(Z)
 bfs_sol = sol(:,Zindex)
 optimal_value=[bfs_sol',Zmax]
 optimal_sol = array2table(optimal_value)
