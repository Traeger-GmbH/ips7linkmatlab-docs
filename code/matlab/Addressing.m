% Snippets of the page Addressing: specify the address of a data area as a PlcAddress or as text.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The snippets do not access a PLC.

% DOC
bit = PlcAddress(PlcOperand.DataBlock(100), PlcRawType.Bit, 1, 0);
disp(bit.Value);

inputBit = PlcAddress(PlcOperand.Input, PlcRawType.Bit, 1, 0);
disp(inputBit.Value);

fprintf('Data block %d, byte %d, bit %d\n', bit.OperandNumber, bit.ByteNumber, bit.BitNumber);

% connection.ReadBoolean(bit) and connection.ReadBoolean('DB100.DBX 1.0') read the same bit.
