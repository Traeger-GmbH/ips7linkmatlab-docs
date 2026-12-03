% Snippets of the page Set up the license: set the license key and query the license in use.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets do not access a PLC. Without a valid license key, the toolbox runs as an
% evaluation.

% DOC
SimaticMatLabToolbox.LicenseKey('<insert your license code here>');

% DOC
fprintf('Evaluation: %d\n', SimaticMatLabToolbox.IsEvaluation());
fprintf('Expired: %d\n', SimaticMatLabToolbox.IsExpired());
fprintf('Expiry date: %s\n', char(SimaticMatLabToolbox.ExpiryDate()));
fprintf('Support expired: %d\n', SimaticMatLabToolbox.IsSupportExpired());
fprintf('Support expiry date: %s\n', char(SimaticMatLabToolbox.SupportExpiryDate()));

% DOC
if SimaticMatLabToolbox.IsEvaluation() || SimaticMatLabToolbox.IsExpired()
    error('The license of the TLX-S LINK MATLAB Toolbox is not valid.');
end
