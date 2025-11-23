plain_text=input('plain text: ','s');
key_matrix=input('key matrix: ','s');

key_matrix = upper(key_matrix);
key_matrix = key_matrix(isstrprop(key_matrix, 'alpha'));
numerical_text = double(key_matrix) - 65;
numerical_text = reshape(numerical_text, 2, []);
numerical_text=transpose(numerical_text);

encrypted_text = hill_cipher_encrypt(plain_text, numerical_text);
disp(['Encrypted text: ', encrypted_text]);

decrypted_text = hill_cipher_decrypt(encrypted_text, numerical_text);
disp(['Decrypted text: ', decrypted_text]);