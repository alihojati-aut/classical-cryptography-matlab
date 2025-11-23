function decrypted_text = hill_cipher_decrypt(encrypted_text, key_matrix)
    modBase = 26;
    [rows, cols] = size(key_matrix);
    if rows ~= cols
        error('Matrix must be square');
    end
    detkey_matrix = mod(det(key_matrix), modBase);
    invDetkey_matrix = -1;
    for k = 1:modBase
        if mod(detkey_matrix * k, modBase) == 1
            invDetkey_matrix = k;
            break;
        end
    end
    if invDetkey_matrix == -1
        error('Matrix is singular and not invertible in this modulus');
    end
    adjkey_matrix = zeros(size(key_matrix));
    for i = 1:rows
        for j = 1:cols
            subMatrix = key_matrix;
            subMatrix(i, :) = [];
            subMatrix(:, j) = [];
            adjkey_matrix(j, i) = (-1)^(i+j) * det(subMatrix);
        end
    end
    key_matrix = mod(invDetkey_matrix * adjkey_matrix, modBase);
    %disp('معکوس ماتریس بر مبنای 26:');
    %disp(invkey_matrix);
    [m, n] = size(key_matrix);
    numerical_text = double(encrypted_text) - 65;
    numerical_text = reshape(numerical_text, m, []);
    decrypted_blocks = mod(key_matrix * numerical_text, 26);
    decrypted_text = char(decrypted_blocks + 65);
    decrypted_text = reshape(decrypted_text, 1, []);
end