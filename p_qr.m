function [pripadnost, Xk, Rhat, pivoti, Q] = p_qr(A, k)

[~, n] = size(A);


%isto tražimo matricu svojstvenih vektora od ATa-to su desni singularni
%vektori
[~, ~, V] = svds(A, k);
Xk = V;
%radimo qr faktorizaciju s pivotiranjem
[~, R, p] = qr(Xk', 'vector');

% p je vektor permutacije stupaca
% Prvih k stupaca su odabrani reprezentanti
pivoti = p(1:k);

% 3. Dijelimo R na R11 i R12
R11 = R(:, 1:k);
R12 = R(:, k+1:end);



% 4. Racunamo koeficijente
% Koristimo \ umjesto inv(R11)*R12
if rcond(R11) < 1e-12
    error('R11 je numericki singularna.');
end

C = [eye(k), R11 \ R12];

% 5. Vracamo stupce u izvorni redoslijed
Rhat = zeros(k, n);
Rhat(:, p) = C;

% 6. Dodjela klastera prema najvecem
% apsolutnom koeficijentu
[~, pripadnost] = max(abs(Rhat), [], 1);

pripadnost=pripadnost';

Q = 0;
A=A';


for j = 1:k
    clanovi = A(pripadnost == j, :);

    if ~isempty(clanovi)
        centar = mean(clanovi, 1);

        for i = 1:size(clanovi, 1)
            Q = Q + norm(clanovi(i,:) - centar)^2;
        end
    end
end
pripadnost=pripadnost';
end