function [centroidi, pripadnost, Q] = k_sredine(A, k)
A=A';
[n, m] = size(A);

%nasumično biramo početne centroide
indeksi = randperm(n, k);
centroidi = A(indeksi, :);

pripadnost = zeros(n, 1);

while true

    stara_pripadnost = pripadnost;

  normeA=full(sum(A.^2,2));
  normeC=sum(centroidi.^2,2)';
  udaljenosti=normeA+normeC-2*(A*centroidi');
  [~,pripadnost]=min(udaljenosti,[],2);

    % postavljamo uvjet zaustavljanja
    if isequal(pripadnost, stara_pripadnost)
        break;
    end

    % računamo nove centroide
    for j = 1:k
        clanovi = A(pripadnost == j, :);

        if ~isempty(clanovi)
            centroidi(j,:) = mean(clanovi, 1);
        else
            %ako imamo prazan klaster, nasumično biramo centroid;
            centroidi(j,:) = A(randi(n), :);
        end
    end

end

% računamo kriterijsku funkciju
Q = 0;

for i = 1:n
    Q = Q + norm(A(i,:) - centroidi(pripadnost(i),:))^2;
end
centroidi=centroidi';
pripadnost=pripadnost';
end