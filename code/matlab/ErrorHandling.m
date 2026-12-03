% Snippets of the page Handle errors: catch errors of the toolbox and tell their causes apart.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets use an open connection in the variable connection. They do not access the PLC:
% the address of the first one does not fit the data type, the second one only shows the pattern.
device = SimaticDevice(IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
connection.Open();

% DOC
try
    connection.ReadInt16('DB1.DBD 0');
catch ex
    if isa(ex, 'NET.NetException')
        fprintf('%s: %s\n', class(ex.ExceptionObject), char(ex.ExceptionObject.Message));
    else
        fprintf('Error of the toolbox: %s\n', ex.message);
    end
end

% DOC
try
    connection.ReadInt16('DB1.DBD 0');
catch ex
    if ~isa(ex, 'NET.NetException')
        rethrow(ex);
    elseif isa(ex.ExceptionObject, 'System.ComponentModel.LicenseException')
        disp('The license is not valid, see SimaticMatLabToolbox.');
    elseif isa(ex.ExceptionObject, 'System.ArgumentException')
        fprintf('Invalid argument: %s\n', char(ex.ExceptionObject.Message));
    elseif isa(ex.ExceptionObject, 'IPS7Lnk.Advanced.PlcException')
        fprintf('Access to the PLC failed (%s): %s\n', char(ex.ExceptionObject.Code), ...
            char(ex.ExceptionObject.Message));
    else
        rethrow(ex);
    end
end

connection.Close();
