% Snippets of the page Getting started: connect to the PLC, read a value and close the connection.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.

% DOC
device = SimaticDevice( ...
    IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S7300_400);

connection = device.CreateConnection();
connection.Open();

temperature = connection.ReadReal('DB10.DBD 20');
fprintf('Current temperature is %.1f C\n', temperature);

connection.Close();

% DOC
connection = [];

try
    device = SimaticDevice( ...
        IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S7300_400);

    connection = device.CreateConnection();
    connection.Open();

    temperature = connection.ReadReal('DB10.DBD 20');
    fprintf('Current temperature is %.1f C\n', temperature);

    connection.Close();
catch ex
    if isa(ex, 'NET.NetException')
        fprintf('Error: %s\n', char(ex.ExceptionObject.Message));
    else
        fprintf('Error: %s\n', ex.message);
    end

    if ~isempty(connection)
        connection.Close();
    end
end
