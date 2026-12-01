% Snippets of the page Monitor the connection state: receive the events of the connection.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets read MB 0 only.
device = SimaticDevice(IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();

% DOC
connectedListener = addlistener(connection, 'Connected', ...
    @(source, eventData) fprintf('Connected, state %s\n', char(source.State)));

% DOC
names = {'Opening', 'Opened', 'Connecting', 'Connected', ...
    'Disconnected', 'Faulted', 'Closing', 'Closed'};
listeners = cell(size(names));

for index = 1:numel(names)
    listeners{index} = addlistener(connection, names{index}, @printEvent);
end

connection.Open();
connection.ReadByte('MB 0');
connection.Close();

% DOC
delete(connectedListener);
cellfun(@delete, listeners);

% DOC
function printEvent(source, eventData)
fprintf('%s, state %s\n', eventData.EventName, char(source.State));
end
