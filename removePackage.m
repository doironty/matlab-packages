function removePackage(varargin)
    root = fileparts(mfilename('fullpath'));

    if isempty(varargin)
        pathDepend = strsplit(genpath(root),pathsep)';
        pathDepend(strcmp(pathDepend,root)) = [];
        rmpath(pathDepend{:});
        return;
    end

    for arg = varargin
        if ~contains(listPackages,arg)
            warning('Invalid Package: %s',arg{:});
            continue;
        end
        filePath = fullfile(root,replace(arg{:},'.',filesep));
        pathDepend = strsplit(genpath(filePath),pathsep)';
        rmpath(pathDepend{:});
    end
end
