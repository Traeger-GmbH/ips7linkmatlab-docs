% Snippets of the page Read and write values: read and write many values in one call.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets use an open connection in the variable connection. The second one writes.
device = SimaticDevice(IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
connection.Open();

% DOC
speed = PlcInt16('DB1.DBW 0');
temperature = PlcReal('DB1.DBD 2');
name = PlcString('DB1.DBB 10', 20);

values = connection.ReadValues({speed, temperature, name});
fprintf('Speed: %d, temperature: %.1f, name: %s\n', values{1}, values{2}, values{3});
fprintf('Temperature: %.1f\n', temperature.Value);

% DOC
connection.WriteValues({ ...
    PlcInt16('DB1.DBW 0', 1200), ...
    PlcReal('DB1.DBD 2', 21.5), ...
    PlcString('DB1.DBB 10', 'Machine 1', 20)});

connection.Close();
