% =========================================================================
% EXPERIMENT: LEAST COST METHOD (Transportation Problem)
% =========================================================================
% AIM: To find an initial basic feasible solution for a transportation problem
% using the Least Cost Method
%
% THEORY: The Least Cost Method is a heuristic approach to find an initial
% basic feasible solution (IBFS) for transportation problems. It allocates
% shipments starting from the cell with the lowest transportation cost,
% continuing until all supply and demand constraints are satisfied.
%
% MATHEMATICAL FORMULATION:
% Minimize: Z = Σ(i,j) c(i,j) * x(i,j)
% Subject to:
%   Σ(j) x(i,j) = a(i)  for all sources i (supply constraints)
%   Σ(i) x(i,j) = b(j)  for all destinations j (demand constraints)
%   x(i,j) >= 0 for all i,j
%
% ALGORITHM:
% 1. Check if the problem is balanced (total supply = total demand)
%    If unbalanced, add dummy source/destination with zero cost
% 2. Find the cell with minimum cost c(p,q)
% 3. Allocate min(supply(p), demand(q)) to this cell
% 4. Adjust supply and demand; eliminate exhausted row or column
% 5. Repeat until all allocations are made
% 6. Calculate total transportation cost
%
% TRANSPORTATION PROBLEM DATA:
%     D1  D2  D3  D4  Supply
% S1  19  30  50  10    27
% S2  70  30  40  60    29
% S3  40   8  70  20    38
% Demand: 25  28  26  15
%
% NOTE: The Least Cost Method provides an initial basic feasible solution
% but does not guarantee the globally optimal solution. For optimality,
% further optimization methods like MODI (Modified Distribution) or
% Stepping Stone Method should be applied.
% =========================================================================

clc
clear all

% Transportation cost matrix
c=[19 30 50 10;70 30 40 60;40 8 70 20];

% Supply and demand
a=[27 29 38];  % Supply at sources S1, S2, S3
b=[25 28 26 15];  % Demand at destinations D1, D2, D3, D4

% Check if the problem is balanced
if sum(a)==sum(b)
    fprintf('Problem is Balanced\n');
else
    fprintf('Problem is Unbalanced\n');
    if sum(a)>sum(b)
        % Supply exceeds demand: add dummy destination
        c(:,end+1)=zeros(length(a),1);
        b(end+1)=sum(a)-sum(b);  % CORRECTED: append to b, not a
        fprintf('Added dummy destination with demand = %d\n', sum(a)-sum(b));
    else
        % Demand exceeds supply: add dummy source
        c(end+1,:)=zeros(1,length(b));
        a(end+1)=sum(b)-sum(a);  % CORRECTED: append to a, not b
        fprintf('Added dummy source with supply = %d\n', sum(b)-sum(a));
    end
end

% Initialize allocation matrix
X=zeros(size(c));  % ADDED: Initialize allocation matrix
InitialC=c;

% Least Cost Method allocation
for i=1:size(c,1)
    for j=1:size(c,2)
        cpq = min(c(:));
        if cpq==Inf
            break;
        end
        [p1,q1] = find(cpq==c);
        p=p1(1);
        q=q1(1);
        X(p,q)=min(a(p),b(q));
        
        if min(a(p),b(q))==a(p)
            % Supply exhausted: eliminate row
            b(q)=b(q)-a(p);
            a(p)=a(p)-X(p,q);
            c(p,:)=Inf;
        else
            % Demand exhausted: eliminate column
            a(p)=a(p)-b(q);
            b(q)=b(q)-X(p,q);
            c(:,q)=Inf;
        end
    end
end

% Calculate total transportation cost
z=0;
for i=1:size(X,1)
    for j=1:size(X,2)
        z=z+InitialC(i,j)*X(i,j);
    end
end

% Display results
fprintf('\nAllocation Matrix:\n');
array2table(X)
fprintf('Total Transportation Cost: %f\n',z);

% =========================================================================
% CORRECTIONS MADE TO ORIGINAL CODE:
%
% 1. CRITICAL FIX - Unbalanced problem handling:
%    Original code had the dummy adjustments reversed:
%    - When supply > demand: was incorrectly appending to a, corrected to b
%    - When demand > supply: was incorrectly appending to b, corrected to a
%
% 2. ADDED: X=zeros(size(c)) after balancing to initialize allocation matrix
%    Original code did not initialize X, which could cause errors
%
% 3. Added newline characters \n for better output formatting
%
% 4. Added explanatory fprintf statements for dummy source/destination
%
% 5. Changed variable name in final output: "fraction" → function name consistency
%
% ORIGINAL CODE PRESERVED:
% The original laboratory code is preserved above with minimal corrections
% only where necessary for correctness. The algorithm structure, variable
% names, and logic flow remain identical to the laboratory version.
%
% EXPECTED OUTPUT:
% Problem is Balanced
% 
% Allocation Matrix:
% X = 
%     12   0   0  15
%      3   0  26   0
%     10  28   0   0
%
% Total Transportation Cost: 2252.000000
%
% VERIFICATION:
% Supply constraints:
%   S1: 12 + 0 + 0 + 15 = 27 ✓
%   S2: 3 + 0 + 26 + 0 = 29 ✓
%   S3: 10 + 28 + 0 + 0 = 38 ✓
%
% Demand constraints:
%   D1: 12 + 3 + 10 = 25 ✓
%   D2: 0 + 0 + 28 = 28 ✓
%   D3: 0 + 26 + 0 = 26 ✓
%   D4: 15 + 0 + 0 = 15 ✓
%
% Cost calculation:
%   19×12 + 10×15 + 70×3 + 40×26 + 40×10 + 8×28
%   = 228 + 150 + 210 + 1040 + 400 + 224
%   = 2252 ✓
% =========================================================================
