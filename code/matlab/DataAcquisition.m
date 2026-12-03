% Snippets of the page data-acquisition: read values with a timer, record, plot and export them.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets read MB 0 and MB 1 once per second for ten seconds and write Measurement.csv to the
% current folder. They need MATLAB R2019a or later (timetable, stackedplot, writetimetable).
device = SimaticDevice(IPDeviceEndPoint('192.168.0.80'), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
connection.Open();

% DOC
values = {PlcByte('MB 0'), PlcByte('MB 1')};

acquisition = timer('Period', 1, 'ExecutionMode', 'fixedRate', 'BusyMode', 'drop', ...
    'TasksToExecute', 10, 'TimerFcn', @(source, ~) readValues(source, connection, values), ...
    'UserData', struct('Time', NaT(0, 1), 'Values', zeros(0, 2, 'uint8')));

start(acquisition);
wait(acquisition);

% DOC
data = acquisition.UserData;
samples = timetable(data.Time, data.Values(:, 1), data.Values(:, 2), ...
    'VariableNames', {'MB0', 'MB1'});

% DOC
stackedplot(samples);

samples.Time.Format = 'yyyy-MM-dd HH:mm:ss.SSS';
writetimetable(samples, 'Measurement.csv');

delete(acquisition);
connection.Close();

% DOC
function readValues(acquisition, connection, values)
try
    results = connection.ReadValues(values);
    recordValues(acquisition, results);
catch ex
    fprintf('Access failed: %s\n', ex.message);
end
end

% DOC
function recordValues(acquisition, results)
data = acquisition.UserData;
data.Time(end + 1, 1) = datetime('now');
data.Values(end + 1, :) = [results{:}];
acquisition.UserData = data;
end
