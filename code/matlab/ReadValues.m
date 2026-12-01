% Snippets of the page Read and write values: read single values, arrays, strings, dates and times.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets use an open connection in the variable connection.
device = SimaticDevice(IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
connection.Open();

% DOC
speed = connection.ReadInt16('DB1.DBW 0');
fprintf('Speed: %d\n', speed);

% DOC
speeds = connection.ReadInt16('DB1.DBW 0', 3);
disp(speeds);

% DOC
name = connection.ReadString('DB1.DBB 10', 20);
fprintf('Name: %s\n', name);

% DOC
deliveryDate = connection.ReadDate('DB1.DBW 40');
disp(datetime(deliveryDate, 'ConvertFrom', 'datenum'));

runtime = connection.ReadTime('DB1.DBD 42');
disp(days(runtime));

connection.Close();
