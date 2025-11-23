plaintext = input('plaintext: ','s');
key = input('key: ','s');

% حذف فاصله‌ها و تبدیل به حروف بزرگ
plaintext = upper(strrep(plaintext, ' ', ''));
key = upper(key);

alphabet = 'ABCDEFGHIKLMNOPQRSTUVWXYZ'; % حذف حرف 'J'
key_square = '';

% اضافه کردن کلید به ماتریس
for i = 1:length(key)
    if ~contains(key_square, key(i)) && key(i) ~= 'J'
        key_square = [key_square, key(i)];
    end
end

% اضافه کردن حروف باقی‌مانده الفبا به ماتریس
for i = 1:length(alphabet)
    if ~contains(key_square, alphabet(i))
        key_square = [key_square, alphabet(i)];
    end
end

% تبدیل به ماتریس
key_square = reshape(key_square, [5, 5]);
key_square=transpose(key_square);

prepared_text = '';
i = 1;
while i <= length(plaintext)
    if i == length(plaintext)
        prepared_text = [prepared_text, plaintext(i), 'X'];
        i = i + 1;
    elseif plaintext(i) == plaintext(i + 1)
        prepared_text = [prepared_text, plaintext(i), 'X'];
        i = i + 1;
    else
        prepared_text = [prepared_text, plaintext(i:i + 1)];
        i = i + 2;
    end
end

ciphertext = '';
i = 1;
while i <= length(prepared_text)
    pair = prepared_text(i:i + 1);

    [row1, col1] = find(key_square == pair(1));
    [row2, col2] = find(key_square == pair(2));
    
    if row1 == row2
        % در یک سطر
        ciphertext = [ciphertext, key_square(row1, mod(col1, 5) + 1), key_square(row2, mod(col2, 5) + 1)];
    elseif col1 == col2
        % در یک ستون
        ciphertext = [ciphertext, key_square(mod(row1, 5) + 1, col1), key_square(mod(row2, 5) + 1, col2)];
    else
        % مستطیل
        ciphertext = [ciphertext, key_square(row1, col2), key_square(row2, col1)];
    end
    
    i = i + 2;
end

disp(['Ciphertext: ', ciphertext]);
