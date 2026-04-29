function cmap = plasma(n)
    keyColors = [
        0.050383,0.029803,0.527975;
        0.296243,0.007575,0.633545;
        0.524196,0.013000,0.658097;
        0.738015,0.143659,0.538572;
        0.904281,0.359229,0.354860;
        0.993248,0.611524,0.141509;
        0.940015,0.975158,0.131326;
    ];
    xKey = linspace(0,1,size(keyColors,1));
    xOut = linspace(0,1,n);
    cmap = zeros(n,3);
    for ii = 1:3
        cmap(:,ii) = interp1(xKey,keyColors(:,ii),xOut,'pchip');
    end
    cmap = max(0,min(1,cmap));
end
