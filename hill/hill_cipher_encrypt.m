function encrypted_text = hill_cipher_encrypt(plain_text, key_matrix)
    plain_text = upper(plain_text);
    
    plain_text = plain_text(isstrprop(plain_text, 'alpha'));
    
    [m, n] = size(key_matrix);
    
    numerical_text = double(plain_text) - 65;
    
    if mod(length(numerical_text), m) ~= 0
        numerical_text = [numerical_text, zeros(1, m - mod(length(numerical_text), m))];
    end
    
    numerical_text = reshape(numerical_text, m, []);
    
    encrypted_blocks = mod(key_matrix * numerical_text, 26);
    
    encrypted_text = char(encrypted_blocks + 65);
    
    encrypted_text = reshape(encrypted_text, 1, []);
end