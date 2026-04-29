function includePackage(varargin)
    root = fileparts(mfilename('fullpath'));
    for arg = varargin
        if ~contains(listPackages,arg)
            warning('Invalid Package: %s',arg{:});
            continue;
        end
        filePath = fullfile(root,replace(arg{:},'.',filesep));
        pathDepend = strsplit(genpath(filePath), pathsep)';
        addpath(pathDepend{:});
    end
end
