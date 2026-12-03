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

% Two devices for the same PLC; for several PLCs, list their addresses.
addresses = {'192.168.0.80', '192.168.0.80'};

% DOC
devices = cell(size(addresses));
connections = cell(size(addresses));

for i = 1:numel(addresses)
    devices{i} = SimaticDevice(IPDeviceEndPoint(addresses{i}), SimaticDeviceType.S7300_400);
    connections{i} = devices{i}.CreateConnection();
    connections{i}.Open();

    value = connections{i}.ReadByte('MB 0');
    fprintf('PLC %d: MB 0 = %d\n', i, value);
end

for i = 1:numel(connections)
    connections{i}.Close();
end

fprintf('MB 0 = %d\n', readFlagByte('192.168.0.80'));

% DOC
function value = readFlagByte(address)
device = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
closeConnection = onCleanup(@() connection.Close());

connection.Open();
value = connection.ReadByte('MB 0');
end
