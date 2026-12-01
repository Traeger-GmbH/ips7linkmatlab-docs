% Snippets of the page Read and write values: write single values, arrays, strings, dates and times.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets use an open connection in the variable connection. They write to the PLC.
device = SimaticDevice(IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
connection.Open();

% DOC
connection.WriteInt16('DB1.DBW 0', int16(1200));

% DOC
connection.WriteInt16('DB1.DBW 0', int16([1200 1250 1300]));

% DOC
connection.WriteString('DB1.DBB 10', 'Machine 1');

% DOC
connection.WriteDate('DB1.DBW 40', datetime(2026, 12, 31));
connection.WriteTime('DB1.DBD 42', hours(1) + minutes(30));

connection.Close();
