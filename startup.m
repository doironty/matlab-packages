% --- Environment Variables ---
D = loadenv('startup.env');
setenv(D);

% --- Dependencies ---
pathDepend = {
    getenv('MATLAB_PACKAGES')};
addpath(pathDepend{:});
