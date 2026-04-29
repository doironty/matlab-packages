function Y = gramSchmidt(X,innerProdFunc,normFunc)
% GRAMSCHMIDT Orthonormalize a set of vectors using the Gram–Schmidt 
% process.
%
%   Y = GRAMSCHMIDT(X) returns an orthonormal basis Y whose columns span
%   the same subspace as the columns of X, using the standard inner
%   product and Euclidean norm.
%
%   Y = GRAMSCHMIDT(X,INNERPRODFUNC) uses the custom inner product function
%   INNERPRODFUNC, defined as INNERPRODFUNC(x,y).
%
%   Y = GRAMSCHMIDT(X,INNERPRODFUNC,NORMFUNC) uses the custom norm function
%   NORMFUNC, defined as NORMFUNC(x).
%
%   INPUTS:
%       X              - Matrix whose columns are linearly independent
%                        vectors to be orthonormalized
%       innerProdFunc  - (Optional) Function handle for inner product
%                        (default: @(x,y) y'*x)
%       normFunc       - (Optional) Function handle for norm
%                        (default: @(x) sqrt(innerProdFunc(x,x)))
%
%   OUTPUT:
%       Y              - Matrix whose columns form an orthonormal basis
%                        with respect to the specified inner product
%
%   EXAMPLES:
%       % Example 1: Standard Euclidean inner product
%       X = [1 1; 0 1; -1 0];
%       Y = gramSchmidt(X);
%       Y'*Y   % should be approximately identity
%
%       % Example 2: Custom inner product with weighting matrix W
%       W = diag([1 2 3]);
%       ip = @(x,y) y' * W * x;
%       nrm = @(x) sqrt(ip(x,x));
%       Y = gramSchmidt(X,ip,nrm);
%
%       % Example 3: Symbolic vectors
%       syms a b c d
%       X = [a b; c d];
%       Y = gramSchmidt(X);
%
%   NOTES:
%       - Supports numeric and symbolic inputs.
%       - Throws an error if the resulting vectors are not orthonormal.
%       - Uses classical Gram–Schmidt (not modified).
%
%   AUTHOR:
%       Tyler Doiron
arguments
    X
    % Use the standard dot product if no inner product function is
    % provided
    innerProdFunc = @(x,y) y' * x
    % Use the standard norm if no norm function is provided
    normFunc = @(x) innerProdFunc(x,x)^(1 / 2)
end

% Defaults
k = size(X,2);
Y = cell(1,k);

% Gram-Schmidt process
Y{1} = X(:,1) / normFunc(X(:,1));
for ii = 2:k
    Y{ii} = X(:,ii);
    Y{ii} = Y{ii} - projectToSubspace( ...
        Y{ii},horzcat(Y{1:(ii - 1)}), ...
        innerProdFunc);
    Y{ii} = Y{ii} / normFunc(Y{ii});
end
Y = horzcat(Y{:});

% Post-processing
if isa(Y,'sym')
    Y = simplify(Y,'Steps',100);
end

% Verify
if ~isOrthonormal(Y,innerProdFunc)
    ME = MException('gramSchmidt',['The Gram-Schmidt procedure did ' ...
        '        not produce an orthonormal set.']);
    throw(ME);
end
end
