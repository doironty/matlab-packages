function Y = projectToSubspace(X,S,innerProdFunc)
% PROJECTTOSUBSPACE Project vectors onto a subspace using a specified inner
% product.
%
%   Y = PROJECTTOSUBSPACE(X,S) projects the columns of X onto the subspace
%   spanned by the columns of S, using the standard Euclidean inner
%   product.
%
%   Y = PROJECTTOSUBSPACE(X,S,INNERPRODFUNC) uses a custom inner product
%   function INNERPRODFUNC, defined as INNERPRODFUNC(x,y).
%
%   INPUTS:
%       X              - Matrix whose columns are vectors to be projected
%       S              - Matrix whose columns span the target subspace
%       innerProdFunc  - (Optional) Function handle for inner product
%                        (default: @(x,y) y'*x)
%
%   OUTPUT:
%       Y              - Matrix whose columns are the projections of X
%                        onto the subspace spanned by S
%
%   EXAMPLES:
%       % Example 1: Standard Euclidean projection
%       X = [1 2; 3 4];
%       S = [1 0; 0 1];
%       Y = projectToSubspace(X,S);
%
%       % Example 2: Custom weighted inner product
%       W = diag([2 1]);
%       ip = @(x,y) y' * W * x;
%       X = [1; 1];
%       S = [1; 0];
%       Y = projectToSubspace(X,S,ip);
%
%       % Example 3: Symbolic vectors
%       syms a b
%       X = [a; b];
%       S = [1; 0];
%       Y = projectToSubspace(X,S);
%
%   NOTES:
%       - Supports numeric and symbolic inputs.
%       - Projects each column of X independently onto the subspace spanned
%         by the columns of S.
%
%   AUTHOR:
%       Tyler Doiron
arguments
    X
    S
    % Use the standard dot product if no inner product function is
    % provided
    innerProdFunc = @(x,y) y' * x
end

% Defaults
k = size(X,2);

% Project
Y = cell(1,k);
for ii = 1:k
    Y{ii} = 0;
    for jj = 1:size(S,2)
        Y{ii} = Y{ii} + innerProdFunc(X(:,ii),S(:,jj)) * S(:,jj);
    end
end
Y = horzcat(Y{:});

% Post-processing
if isa(Y,'sym')
    Y = simplify(Y,'Steps',100);
end
end
