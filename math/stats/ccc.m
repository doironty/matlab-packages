function [rhoc,rho,cb] = ccc(x,y,skipna)
arguments
    x
    y
    skipna = false
end

if skipna
    validInd = ~isnan(x) & ~isnan(y);
    x = x(validInd);
    y = y(validInd);
end

n = length(x);

muY  = mean(x);
muF  = mean(y);
varY = var(x,1);
varF = var(y,1);
sdY  = sqrt(varY);
sdF  = sqrt(varF);

covYF = sum((x - muY) .* (y - muF)) / n;
rho = covYF / (sdY * sdF);

nu  = (muY - muF) / sqrt(sdY * sdF);
eta = sdY / sdF;
cb  = (2) / (eta + 1/eta + nu^2);

rhoc = rho * cb;
end
