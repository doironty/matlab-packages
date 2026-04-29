function fcnResult = isOrthonormal(X,innerProdFunc)
% ISORTHONORMAL Check if a set of vectors is orthonormal with respect to a 
% given inner product.
%
%   fcnResult = ISORTHONORMAL(X) returns true if the columns of X form an
%   orthonormal set under the standard Euclidean inner product, false 
%   otherwise.
%
%   fcnResult = ISORTHONORMAL(X,INNERPRODFUNC) uses a custom inner product
%   function INNERPRODFUNC, defined as INNERPRODFUNC(x,y).
%
%   INPUTS:
%       X              - Matrix whose columns are vectors to check
%       innerProdFunc  - (Optional) Function handle for inner product
%                        (default: @(x,y) y'*x)
%
%   OUTPUT:
%       fcnResult      - Logical true/false indicating whether X is 
%                        orthonormal
%
%   EXAMPLES:
%       % Example 1: Standard Euclidean orthonormality
%       X = eye(3);
%       isOrthonormal(X)   % returns true
%
%       % Example 2: Non-orthonormal vectors
%       X = [1 1; 0 1];
%       isOrthonormal(X)   % returns false
%
%       % Example 3: Custom inner product
%       W = diag([2 1]);
%       ip = @(x,y) y' * W * x;
%       X = [1;0];
%       isOrthonormal(X,ip)   % returns true
%
%   NOTES:
%       - Supports numeric and symbolic inputs.
%       - Compares the Gram matrix with the identity matrix to determine 
%         orthonormality.
%
%   AUTHOR:
%       Tyler Doiron
arguments
    X
    % Use the standard dot product if no inner product function is
    % provided
    innerProdFunc = @(x,y) y' * x
end

% Defaults
k = size(X,2);

% Build Gram matrix
G = zeros(k);
if isa(G,'sym')
    G = sym(G);
end

for ii = 1:k
    for jj = 1:k
        G(ii,jj) = innerProdFunc(X(:,ii),X(:,jj));
    end
end

% Check orthonormality
if isa(G,'sym')
    fcnResult = isequal(G,eye(k,'sym'));
else
    fcnResult = norm(G - eye(k)) < 1e-12;
end
end
