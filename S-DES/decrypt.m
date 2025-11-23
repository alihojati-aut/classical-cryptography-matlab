cipherText = '00111010';
key = '1010101010';

P10 = [3 5 2 7 4 10 1 9 8 6];
P8 = [6 3 7 4 8 5 10 9];

key = key(P10);

left = circshift(key(1:5), -1);
right = circshift(key(6:10), -1);

K1 = [left right];
K1 = K1(P8);
disp(['K1: ', K1]);

left = circshift(left, -2);
right = circshift(right, -2);

K2 = [left right];
K2 = K2(P8);
disp(['K2: ', K2]);

IP = [2 6 3 1 4 8 5 7];
IP_inverse = [4 1 3 5 7 2 8 6];
permutedText = cipherText(IP);

left = permutedText(1:4);
right = permutedText(5:8);
    
[left, right] = fk(left, right, K2);
[left, right] = deal(right, left);
[left, right] = fk(left, right, K1);

preOutput = [left right];
plainText = preOutput(IP_inverse);
disp(['Plain Text: ', plainText]);

function [left, right] = fk(left, right, key)
    EP = [4 1 2 3 2 3 4 1];
    expandedRight = right(EP);
    xorOutput = bitxor(bin2dec(expandedRight), bin2dec(key));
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
    left = dec2bin(bitxor(bin2dec(left), bin2dec(p4Output)), 4);
end
