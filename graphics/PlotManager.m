classdef PlotManager < matlab.mixin.SetGet
    properties (Constant)
    end

    properties
    end

    properties (SetAccess = private)
        fig
        ax
        cb
        isel
        opts
    end

    properties (Access = private)
        lineStyles = {'-','--',':','-.'}
    end

    methods
        function obj = PlotManager(varargin)
            for arg = varargin
                if ishandle(arg{:}) && strcmp(arg{:}.Type,'figure')
                    obj.fig = arg{:};
                    obj.ax = flip(findall(obj.fig,'Type','axes'))';
                    if ~isempty(obj.ax)
                        obj.isel = 1;
                    end
                end
            end
        end

        function [fig,ax] = createFigure(obj,varargin)
            [fig,ax] = obj.getFigureHelper(varargin{:});
        end

        function setOptions(obj,varargin)
            obj.parseArgs(varargin{:});
        end

        function selectAxis(obj,isel)
            axes(obj.ax(isel));
            obj.isel = isel;
        end

        function p = plot(obj,varargin)
            if numel(varargin) == 1 && isa(varargin{1},'wptree')
                plot(varargin{1});
                tmpObj = findall(0,'Type','Figure');
                tmpObj = tmpObj(1);

                cla(obj.ax(obj.isel));
                copyobj(get(tmpObj.Children(end),'Children'),obj.ax(obj.isel));
                obj.ax(obj.isel).XTickLabel = tmpObj.Children(end).XTickLabel;
                obj.ax(obj.isel).YTickLabel = tmpObj.Children(end).YTickLabel;
                obj.ax(obj.isel).XColor = 'none';
                obj.ax(obj.isel).YColor = 'none';
                obj.ax(obj.isel).YDir = 'reverse';
                delete(tmpObj);
                p = obj.ax(obj.isel).Children;
            else
                p = plot(obj.ax(obj.isel),varargin{:});
            end
        end

        function p = stem(obj,varargin)
            p = stem(obj.ax(obj.isel),varargin{:});
        end

        function p = scatter(obj,varargin)
            p = scatter(obj.ax(obj.isel),varargin{:});
        end

        function im = imagesc(obj,varargin)
            im = imagesc(obj.ax(obj.isel),varargin{:});
        end

        function yl = yline(obj,varargin)
            yl = yline(obj.ax(obj.isel),varargin{:});
        end

        function wpspectrum(obj,varargin)
            tmpObj = figure;
            wpspectrum(varargin{:});
            delete(findall(tmpObj,'Type','Text'));
            delete(findall(tmpObj,'Type','Line'));

            cla(obj.ax(obj.isel));
            copyobj(get(tmpObj.Children,'Children'),obj.ax(obj.isel));
            obj.ax(obj.isel).XLim = tmpObj.Children.XLim;
            obj.ax(obj.isel).YLim = tmpObj.Children.YLim;
            obj.ax(obj.isel).XTick = [];
            obj.ax(obj.isel).YTick = [];
            obj.ax(obj.isel).XTickLabel = [];
            obj.ax(obj.isel).YTickLabel = [];
            obj.ax(obj.isel).Colormap = tmpObj.Children.Colormap;
            obj.ax(obj.isel).YDir = 'reverse';
            delete(tmpObj);
        end

        function xlim(obj,varargin)
            lim = varargin{1};
            if lim(1) == lim(2)
                lim(1) = lim(1) - 1;
                lim(2) = lim(2) + 1;
            end
            varargin{1} = lim;
            xlim(obj.ax(obj.isel),varargin{:});
        end

        function ylim(obj,varargin)
            ylim(obj.ax(obj.isel),varargin{:});
        end

        function yyaxis(obj,varargin)
            yyaxis(obj.ax(obj.isel),varargin{:})
        end

        function xticks(obj,varargin)
            xticks(obj.ax(obj.isel),varargin{:})
        end

        function yticks(obj,varargin)
            yticks(obj.ax(obj.isel),varargin{:})
        end

        function xticklabels(obj,varargin)
            xticklabels(obj.ax(obj.isel),varargin{:})
        end

        function yticklabels(obj,varargin)
            yticklabels(obj.ax(obj.isel),varargin{:})
        end

        function t = xlabel(obj,varargin)
            t = xlabel(obj.ax(obj.isel),varargin{:});
        end

        function t = ylabel(obj,varargin)
            t = ylabel(obj.ax(obj.isel),varargin{:});
        end

        function t = title(obj,varargin)
            t = title(obj.ax(obj.isel),varargin{:});
        end

        function an = annotation(obj,varargin)
            an = annotation(obj.fig,varargin{:});
        end

        function sgt = sgtitle(obj,varargin)            
            knownArgs = {'HorizontalAlignment'};
    
            p = inputParser;      
            addParameter(p,'HorizontalAlignment',[]);
        
            args = {};
            remaining = {};
            ii = 1;
            while ii <= numel(varargin)
                if ischar(varargin{ii}) || isstring(varargin{ii})
                    name = char(varargin{ii});
                    idx = find(strcmpi(name,knownArgs),1);
                    if ~isempty(idx) && ii + 1 <= numel(varargin)
                        args{end + 1} = varargin{ii}; %#ok<AGROW>
                        args{end + 1} = varargin{ii + 1}; %#ok<AGROW>
                        ii = ii + 2;
                        continue;
                    end
                end
                remaining{end + 1} = varargin{ii}; %#ok<AGROW>
                ii = ii + 1;
            end
        
            parse(p,args{:});
            results = p.Results;
            
            sgt = sgtitle(obj.fig,remaining{:});
            if ~isempty(results.HorizontalAlignment)
                sgt.HorizontalAlignment = results.HorizontalAlignment;
            end
        end

        function cb = colorbar(obj,varargin)
            knownArgs = {'Label'};
    
            p = inputParser;      
            addParameter(p,'Label',[]);
        
            args = {};
            remaining = {};
            ii = 1;
            while ii <= numel(varargin)
                if ischar(varargin{ii}) || isstring(varargin{ii})
                    name = char(varargin{ii});
                    idx = find(strcmpi(name,knownArgs),1);
                    if ~isempty(idx) && ii + 1 <= numel(varargin)
                        args{end + 1} = varargin{ii}; %#ok<AGROW>
                        args{end + 1} = varargin{ii + 1}; %#ok<AGROW>
                        ii = ii + 2;
                        continue;
                    end
                end
                remaining{end + 1} = varargin{ii}; %#ok<AGROW>
                ii = ii + 1;
            end
        
            parse(p,args{:});
            results = p.Results;
            
            cb = colorbar(obj.ax(obj.isel),remaining{:});
            if ~isempty(results.Label)
                cb.Label.String = results.Label;
            end

            obj.cb = cb;
        end

        function clim(obj,varargin)
            clim(obj.ax(obj.isel),varargin{:});
        end

        function cbticks(obj,ticks)
            obj.cb.Ticks = ticks;
        end

        function cbticklabels(obj,labels)
            obj.cb.TickLabels = labels;
        end

        function cmap = colormap(obj,varargin)
            cmap = colormap(obj.ax(obj.isel),varargin{:});
        end

        function lgd = legend(obj,varargin)
            lgd = legend(obj.ax(obj.isel),varargin{:});
        end

        function pbaspect(obj,varargin)
            pbaspect(obj.ax(obj.isel),varargin{:});
        end

        function set(obj,varargin)
            set(obj.ax(obj.isel),varargin{:});
        end

        function format(obj,varargin)
            obj.formatFigureHelper(varargin{:});
        end

        function save(obj,varargin)            
            exportgraphics(obj.fig,varargin{:},'Padding',10);

            filepath = varargin{1};
            [path,name,~] = fileparts(filepath);
            filepath = fullfile(path,sprintf('%s.fig',name));
            saveas(obj.fig,filepath);
        end
    end

    methods (Access = private)
        function parseArgs(obj,varargin)
            p = inputParser;
            
            addOptional(p,'size',[]);
            addOptional(p,'hold','off');
            addOptional(p,'grid','off');
            addOptional(p,'box','off');
            addOptional(p,'font','CMU Sans Serif');
            addOptional(p,'fontsize',16);

            parse(p,varargin{:});
            obj.opts = p.Results;
        end
        
        function [fig,ax] = getFigureHelper(obj,varargin)
            obj.parseArgs(varargin{:});
            sz = obj.opts.size;
            
            fig = figure;
            fig.Color = 'w';

            if isempty(sz)
                ax = axes;
                ax.Color = 'w';
            else
                ax = gobjects([1,prod(sz)]);

                tiledlayout(sz(1),sz(2),'TileSpacing','compact','Padding','compact');
                for ii = 1:sz(1)
                    for jj = 1:sz(2)
                        ind = sub2ind([sz(2),sz(1)],jj,ii);
                        ax(ind) = nexttile(ind);
                    end
                end
            end

            for gobj = ax
                hold(gobj,obj.opts.hold);
                grid(gobj,obj.opts.grid);
                box(gobj,obj.opts.box);
            end

            obj.fig = fig;
            obj.ax = ax;
            obj.isel = 1;
        end

        function formatFigureHelper(obj,varargin)            
            % Parse arguments
            p = inputParser;
            
            addOptional(p,'ydirection',[]);
            addOptional(p,'pbaspect',[]);
            addOptional(p,'ignoreLineStyles',false);

            parse(p,varargin{:});
            options = p.Results;

            % Iterator
            tiledChartLayoutObj = findall(obj.fig,'Type','TiledLayout');
            if isempty(tiledChartLayoutObj) || isempty(tiledChartLayoutObj.Children)
                iterator = obj.fig.Children';
            else
                iterator = obj.fig.Children.Children';

                gobj = obj.fig.Children.Title;
                gobj.Interpreter = 'tex';
                gobj.Color = 'k';
                gobj.FontName = obj.opts.font;
                gobj.FontSize = 20;
                gobj.String = strcat('\it\rm',gobj.String);
            end
            
            % Format        
            obj.fig.Color = 'w';
            for gobj = iterator
                if strcmp(gobj.Type,'subplottext')
                    gobj.Interpreter = 'tex';
                    gobj.Color = 'k';
                    gobj.FontName = obj.opts.font;
                    gobj.FontSize = 20;
                    gobj.String = strcat('\it\rm',gobj.String);
                end

                if strcmp(gobj.Type,'colorbar')
                    gobj.FontName = obj.opts.font;
                    gobj.FontSize = 12;
                    gobj.Color = 'k';
                    gobj.Label.Interpreter = 'tex';
                    gobj.Label.String = strcat('\it\rm',gobj.Label.String);
                end
                
                if strcmp(gobj.Type,'axes')
                    if isempty(gobj.Children)
                        gobj.Visible = 'off';
                        continue;
                    end

                    if strcmp(gobj.YAxisLocation,'right')
                        obj.formatAxis(gobj,options);
                        yyaxis(gobj,'left');
                    end
                    obj.formatAxis(gobj,options);
                end
        
                if strcmp(gobj.Type,'legend')
                    gobj.FontName = obj.opts.font;
                    gobj.FontSize = 16;
                    gobj.Color = 'w';
                    gobj.TextColor = 'k';
                    gobj.Interpreter = 'tex';
                    for ii = 1:numel(gobj.String)
                        gobj.String{ii} = strcat('\it\rm',gobj.String{ii});
                    end
                end
            end
        end

        function formatAxis(obj,ax,options)
            ax.Children = flip(ax.Children);
            for ii = 1:numel(ax.Children)
                if strcmp(ax.Children(ii).Type,'line')
                    ax.Children(ii).Color = 'k';
                    if ~options.ignoreLineStyles
                        ax.Children(ii).LineStyle = obj.lineStyles{mod(ii - 1,4) + 1};
                        ax.Children(ii).LineWidth = 0.8;
                        if ii > 4
                            N = numel(ax.Children(ii).XData);
                            ax.Children(ii).Marker = 'o';
                            ax.Children(ii).MarkerIndices = 1:floor(N / 10):N;
                        end
                    end
                end

                if strcmp(ax.Children(ii).Type,'text')
                    ax.Children(ii).FontName = obj.opts.font;
                    ax.Children(ii).Color = 'k';
                    ax.Children(ii).Interpreter = 'tex';
                    ax.Children(ii).String = strcat('\it\rm',ax.Children(ii).String);
                end
            end
            ax.Children = flip(ax.Children);
            
            ax.FontName = obj.opts.font;
            ax.FontSize = 16;
            ax.TickLabelInterpreter = 'tex';
            ax.LineWidth = 0.8;
            ax.Box = obj.opts.box;
            ax.TickDir = 'in';
            ax.XMinorTick = 'off';
            ax.YMinorTick = 'off';
            ax.ZMinorTick = 'off';
            ax.Color = 'w';
            if ~strcmp(ax.XColor,'none')
                ax.XColor = 'k';
            end
            if ~strcmp(ax.YColor,'none')
                ax.YColor = 'k';
            end
            if ~strcmp(ax.ZColor,'none')
                ax.ZColor = 'k';
            end
            ax.XLabel.FontName = obj.opts.font;
            ax.YLabel.FontName = obj.opts.font;
            ax.ZLabel.FontName = obj.opts.font;
            if ~isempty(ax.XLabel.String)
                ax.XLabel.String = strcat('\it\rm',ax.XLabel.String);
            end
            if ~isempty(ax.YLabel.String)
                ax.YLabel.String = strcat('\it\rm',ax.YLabel.String);
            end
            if ~isempty(ax.ZLabel.String)
                ax.ZLabel.String = strcat('\it\rm',ax.ZLabel.String);
            end
            ax.XLabel.Interpreter = 'tex';
            ax.YLabel.Interpreter = 'tex';
            ax.ZLabel.Interpreter = 'tex';
            
            if isa(ax.XTickLabel,'char')
                labels = cell(size(ax.XTickLabel,1),1);
                for ii = 1:size(ax.XTickLabel,1)
                    labels{ii} = strcat('\it\rm',ax.XTickLabel(ii,:));
                end
                ax.XTickLabel = labels;
            else
                if ~all(cellfun(@(x) isempty(x),ax.XTickLabel))
                    for ii = 1:numel(ax.XTickLabel)
                        ax.XTickLabel{ii} = strcat('\it\rm',ax.XTickLabel{ii});
                    end
                end
            end
            if isa(ax.YTickLabel,'char')
                labels = cell(size(ax.YTickLabel,1),1);
                for ii = 1:size(ax.YTickLabel,1)
                    labels{ii} = strcat('\it\rm',ax.YTickLabel(ii,:));
                end
                ax.YTickLabel = labels;
            else
                if ~all(cellfun(@(x) isempty(x),ax.YTickLabel))
                    for ii = 1:numel(ax.YTickLabel)
                        ax.YTickLabel{ii} = strcat('\it\rm',ax.YTickLabel{ii});
                    end
                end
            end
            
            ax.Title.Interpreter = 'tex';
            ax.Title.Color = 'k';
            ax.Title.FontName = obj.opts.font;
            ax.Title.FontSize = 20;
            ax.Title.FontWeight = 'bold';
            ax.Title.String = strcat('\it\rm',ax.Title.String);

            if ~isempty(options.ydirection)
                axis(ax,options.ydirection);
            end
            if ~isempty(options.pbaspect)
                pbaspect(ax,options.pbaspect);
            end
        end
    end
end
