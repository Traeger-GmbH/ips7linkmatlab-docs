% Snippets of the page Long-running connections: connect at startup, repeat an access after a break.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets read DB10.DBD 20 once per second for one minute.
device = SimaticDevice(IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();

% DOC
connection.Open();
connection.Connect();

while connection.State ~= PlcDeviceConnectionState.Connected
    fprintf('PLC not reachable, state %s\n', char(connection.State));
    pause(5);
    connection.Connect();
end

% DOC
for cycle = 1:60
    try
        temperature = connection.ReadReal('DB10.DBD 20');
    catch
        % The first access after a connection break fails, the next one connects again.
        try
            temperature = connection.ReadReal('DB10.DBD 20');
        catch ex
            fprintf('Access failed: %s\n', ex.message);
            temperature = NaN;
        end
    end

    fprintf('Temperature: %.1f C\n', temperature);
    pause(1);
end

connection.Close();
