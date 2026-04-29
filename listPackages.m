function packages = listPackages()
    root = fileparts(mfilename('fullpath'));
    packages = strsplit(genpath(root), pathsep)';
    packages = erase(packages,root);
    packages = replace(packages,filesep,'.');
    packages = strip(packages,'.');
    packages = packages(~cellfun(@isempty, packages));
end
