ciphertext = input('ciphertext: ','s');
key = input('key: ','s');

ciphertext = upper(strrep(ciphertext, ' ', ''));
key = upper(key);

alphabet = 'ABCDEFGHIKLMNOPQRSTUVWXYZ'; % حذف حرف 'J'
key_square = '';
%تولید جدول با استفاده از کلید
for i = 1:length(key)
    if ~contains(key_square, key(i)) && key(i) ~= 'J'
        key_square = [key_square, key(i)];
    end
end
%ادامه جدول
for i = 1:length(alphabet)
    if ~contains(key_square, alphabet(i))
        key_square = [key_square, alphabet(i)];
    end
end

key_square = reshape(key_square, [5, 5]);
key_square=transpose(key_square);

plaintext = '';
i = 1;
while i <= length(ciphertext)
    pair = ciphertext(i:i + 1);

    [row1, col1] = find(key_square == pair(1));
    [row2, col2] = find(key_square == pair(2));
    
    if row1 == row2
        % در یک سطر
        plaintext = [plaintext, key_square(row1, mod(col1 - 2, 5) + 1), key_square(row2, mod(col2 - 2, 5) + 1)];
    elseif col1 == col2
        % در یک ستون
        plaintext = [plaintext, key_square(mod(row1 - 2, 5) + 1, col1), key_square(mod(row2 - 2, 5) + 1, col2)];
    else
        % مستطیل
        plaintext = [plaintext, key_square(row1, col2), key_square(row2, col1)];
    end
    
    i = i + 2;
end
disp(['Plaintext: ', plaintext]);
