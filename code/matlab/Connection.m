% Snippets of the page Connect to the PLC: device, endpoint, connection, timeouts and state.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets read MB 0 only.

% DOC
device = SimaticDevice(IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S71500);
fprintf('Device type: %s\n', char(device.Type));

% DOC
endPoint = IPDeviceEndPoint('192.168.0.80', 0, 2);
device = SimaticDevice(endPoint, SimaticDeviceType.S7300_400);

fprintf('Rack %d, slot %d\n', device.EndPoint.Rack, device.EndPoint.Slot);

% DOC
device.ChannelType = SimaticChannelType.OperationPanel;

% DOC
connection = device.CreateConnection();
connection.Open();

value = connection.ReadByte('MB 0');
fprintf('MB 0 = %d\n', value);

connection.Close();

% DOC
sameConnection = device.CreateConnection(false);
disp(sameConnection == connection);

% DOC
connection.ConnectTimeout = 5000;
connection.ReceiveTimeout = 5000;
connection.TransmitTimeout = 5000;

% DOC
connection.UseBreakDetection = true;
connection.BreakDetectionTimeout = 10000;

% DOC
connection.Open();
fprintf('State: %s\n', char(connection.State));

connection.ReadByte('MB 0');

if connection.State == PlcDeviceConnectionState.Connected
    disp('Connected');
end

connection.Close();
