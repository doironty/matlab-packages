function [Y,F] = fft2(varargin)
% FFT2 Compute single-sided amplitude or power spectrum with frequency axis.
%
%   Y = FFT2(X,...) returns the two-sided discrete Fourier transform of
%   signal X, equivalent to MATLAB's built-in FFT function. Additional
%   inputs are passed directly to FFT.
%
%   [Y,F] = FFT2(X,'SamplingFrequency',FS) returns the single-sided
%   amplitude spectrum of X and the corresponding frequency vector F (Hz).
%
%   [Y,F] = FFT2(X,'SamplingFrequency',FS,'SpectrumType',TYPE) returns the
%   specified single-sided spectrum, where TYPE is:
%       'Amplitude'  - Single-sided amplitude spectrum (default scaling)
%       'Power'      - Single-sided power spectral density estimate
%
%   INPUTS:
%       X                  - Input signal vector
%       SamplingFrequency  - Sampling frequency FS in Hz (required for
%                            two-output syntax)
%       SpectrumType       - (Optional) 'Amplitude' or 'Power'
%                            (default: 'Amplitude')
%
%   OUTPUTS:
%       Y  - If one output: two-sided complex FFT of X
%            If two outputs: single-sided amplitude or power spectrum
%       F  - Frequency vector in Hz corresponding to Y (one-sided)
%
%   NOTES:
%       - When called with one output, FFT2 behaves exactly like FFT.
%       - When called with two outputs, a one-sided spectrum is returned.
%       - Non-DC and non-Nyquist components are doubled to preserve
%         signal energy in the single-sided representation.
%       - SamplingFrequency must be specified when requesting F.
%
%   EXAMPLES:
%       % Example 1: Standard FFT behavior
%       x = randn(1024,1);
%       Y = fft2(x);
%
%       % Example 2: Single-sided amplitude spectrum
%       fs = 1000;
%       t = (0:999)/fs;
%       x = sin(2*pi*50*t);
%       [Y,F] = fft2(x,'SamplingFrequency',fs);
%       plot(F,Y), xlabel('Frequency (Hz)'), ylabel('Amplitude')
%
%       % Example 3: Single-sided power spectrum
%       [Y,F] = fft2(x,'SamplingFrequency',fs,'SpectrumType','Power');
%
%   AUTHOR:
%       Tyler Doiron
switch nargout
    case 1
        Y = fft(varargin{:});
    case 2
        [results,varargin] = parseArguments(varargin{:});
        fs = results.SamplingFrequency;
        spectrumType = results.SpectrumType;
        oneSided = results.OneSided;

        Y = fft(varargin{:});      % Two-sided spectrum
        L = length(varargin{1});   % Signal length
        fld2 = floor(L / 2);       % Save this calculation for easy use
        switch lower(spectrumType) % Normalized two-sided spectrum
            case 'amplitude'
                P2 = abs(Y / L);           
            case 'power'
                P2 = (1 / (fs * L)) * abs(Y).^2;
            otherwise
                ME = MException('fft',['Invalid value for ' ...
                    '            ''spectrumType'' parameter.']);
                throw(ME);
        end
        
        if ~oneSided % Centered two-sided spectrum
            Y = fftshift(P2);
            F = fs * ((-floor(L / 2)):(ceil(L / 2) - 1)) / L;
        else % One-sided spectrum
            Y = P2(1:(fld2 + 1));
            Y(2:(end - 1)) = 2 * Y(2:(end - 1));
            F = fs * (0:fld2) / L;
        end
end
end

function [results,remaining] = parseArguments(varargin)
    knownArgs = {'SamplingFrequency','SpectrumType','OneSided'};
    
    p = inputParser;      
    addParameter(p,'SamplingFrequency',[]);
    addParameter(p,'SpectrumType','Amplitude')
    addParameter(p,'OneSided',false)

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
    if isempty(results.SamplingFrequency)
        ME = MException('fft',['You must provide the ''SamplingFrequency'' ' ...
            'parameter.']);
        throw(ME);
    end
end
