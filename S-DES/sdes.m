plainText = '00101000';
key = '1100011110';
P10 = [3 5 2 7 4 10 1 9 8 6];
P8 = [6 3 7 4 8 5 10 9];

key = key(P10);

left = circshift(key(1:5), -1);
right = circshift(key(6:10), -1);
K1 = [left right];
K1 = K1(P8);
disp(['k1: ',K1]);

left = circshift(left, -2);
right = circshift(right, -2);
K2 = [left right];
K2 = K2(P8);
disp(['k2: ',K2]);

IP = [2 6 3 1 4 8 5 7];
IP_inverse = [4 1 3 5 7 2 8 6];
permutedText = plainText(IP);

left = permutedText(1:4);
right = permutedText(5:8);

EP = [4 1 2 3 2 3 4 1];
expandedRight = right(EP);
xorOutput = bitxor(bin2dec(expandedRight), bin2dec(K1));
xorOutput = dec2bin(xorOutput, 8);

leftHalf = xorOutput(1:4);
rightHalf = xorOutput(5:8);

S0 = [ ...
    [1 0 3 2];
    [3 2 1 0];
    [0 2 1 3];
    [3 1 3 2] ...
];
S1 = [ ...
    [0 1 2 3];
    [2 0 1 3];
    [3 0 1 0];
    [2 1 0 3] ...
];

row = bin2dec([leftHalf(1) leftHalf(4)]) + 1;
col = bin2dec([leftHalf(2) leftHalf(3)]) + 1;
s0Output = dec2bin(S0(row, col), 2);

row = bin2dec([rightHalf(1) rightHalf(4)]) + 1;
col = bin2dec([rightHalf(2) rightHalf(3)]) + 1;
s1Output = dec2bin(S1(row, col), 2);

sboxOutput = [s0Output s1Output];

P4 = [2 4 3 1];
p4Output = sboxOutput(P4);
left = bitxor(bin2dec(left), bin2dec(p4Output));
left = dec2bin(left, 4);

temp = left;
left = right;
right = temp;

expandedRight = right(EP);
xorOutput = bitxor(bin2dec(expandedRight), bin2dec(K2));
xorOutput = dec2bin(xorOutput, 8);

leftHalf = xorOutput(1:4);
rightHalf = xorOutput(5:8);

row = bin2dec([leftHalf(1) leftHalf(4)]) + 1;
col = bin2dec([leftHalf(2) leftHalf(3)]) + 1;
s0Output = dec2bin(S0(row, col), 2);

row = bin2dec([rightHalf(1) rightHalf(4)]) + 1;
col = bin2dec([rightHalf(2) rightHalf(3)]) + 1;
s1Output = dec2bin(S1(row, col), 2);

sboxOutput = [s0Output s1Output];
p4Output = sboxOutput(P4);
left = bitxor(bin2dec(left), bin2dec(p4Output));
left = dec2bin(left, 4);

preOutput = [left right];
cipherText = preOutput(IP_inverse);

disp(['Cipher Text: ', cipherText]);
