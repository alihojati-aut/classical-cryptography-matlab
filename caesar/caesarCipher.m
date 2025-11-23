function ciphertext = caesarCipher(plaintext, shift)
    plaintext = upper(plaintext);
    ciphertext = '';
    for i = 1:length(plaintext)
        char1 = plaintext(i);
        if isletter(char1)
            shifted_char = char(mod(double(char1) - double('A') + shift, 26) + double('A'));
            ciphertext = [ciphertext shifted_char];
        end
    end
end