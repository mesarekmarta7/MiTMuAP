
load azip
load dzip

A = double(azip);
labels = dzip(:);

clear azip dzip

k = 10;

acc1 = zeros(100,1);
acc2 = zeros(100,1);
acc3 = zeros(100,1);

q1 = zeros(100,1);
q2 = zeros(100,1);
q3 = zeros(100,1);

stvarne_oznake = labels + 1;

% Donja granica

s = svds(A, k);
DG = norm(A, 'fro')^2 - sum(s.^2);



for i = 1:100

    [centroidi1, pripadnost1, Q1] = k_sredine(A, k);
    [pripadnost2, Xk2, Q2] = p_kmeans(A, k);
    [pripadnost3, Xk3, Rhat3, pivoti3, Q3] = p_qr(A, k);

    pripadnost3 = pripadnost3';

    acc1(i) = tocnost_klasteriranja(pripadnost1, stvarne_oznake);
    acc2(i) = tocnost_klasteriranja(pripadnost2, stvarne_oznake);
    acc3(i) = tocnost_klasteriranja(pripadnost3, stvarne_oznake);

    q1(i) = Q1;
    q2(i) = Q2;
    q3(i) = Q3;

end

% Srednje vrijednosti tocnosti
fprintf("Prosječne vrijednosti točnosti klasteriranja za k_sredine\n");
mean(acc1)
fprintf("za p_kmeans\n");
mean(acc2)
fprintf("za p_qr\n");
mean(acc3)

% Standardne devijacije tocnosti
fprintf("Standardne devijacije točnosti klasteriranja za k_sredine");
std(acc1)
("za p_kmeans\n");
std(acc2)
fprintf("za p_qr\n");
std(acc3)

% Srednje vrijednosti funkcije cilja
fprintf("Srednja vrijednost funkcije cilja za k_means:\n");
mean(q1)
("za p_kmeans\n");
mean(q2)
fprintf("za p_qr\n");
mean(q3)

% Standardne devijacije funkcije cilja
fprintf("Standardna devijacija funkcije cilja za k_means:\n");
std(q1)
("za p_kmeans\n");
std(q2)
fprintf("za p_qr\n");
std(q3)

fprintf("Prosječna vrijednost i standardna devijacija donje granice funkcije cilja:\n");
mean(DG)
std(DG)

