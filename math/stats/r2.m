function r = r2(y,f,skipna)
arguments
    y
    f
    skipna = false
end

if skipna
    validInd = ~isnan(y) & ~isnan(f);
    y = y(validInd);
    f = f(validInd);
end

e = y - f;
yBar = mean(y);

ssRes = sum(e.^2);
ssTot = sum((y - yBar).^2);

r = 1 - (ssRes / (ssTot + eps));
end