function [pripadnost, Xk, Q] = p_kmeans(A, k)

[n, ~] = size(A);




[~, ~, V] = svds(A, k);

%tu ni ne moramo V(:,1:k), dovoljno samo V;
Xk = V;

%Radimo običan k-means, ali na retcima matrice Xk, transponiramo jer naša k
%means radi na stupcima
[~, pripadnost, ~] = k_sredine(Xk', k);
% Računamo kriterijsku funkciju 
Q = 0;
%lakše nam po retcima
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

end