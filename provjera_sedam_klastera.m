
load('podaci_20news.mat');

kategorije = unique(labels);

ind1 = find(labels == kategorije(4));
ind2 = find(labels == kategorije(9));
ind3 = find(labels == kategorije(11));
ind4 = find(labels == kategorije(12));
ind5 = find(labels == kategorije(16));
ind6 = find(labels == kategorije(19));
ind7 = find(labels == kategorije(20));

kategorije(4)
kategorije(9)
kategorije(11)
kategorije(12)
kategorije(16)
kategorije(19)
kategorije(20)

k = 7;
N = 50;

acc1 = zeros(100,1);
acc2 = zeros(100,1);
acc3 = zeros(100,1);

q1 = zeros(100,1);
q2 = zeros(100,1);
q3 = zeros(100,1);

DG = zeros(100,1);
Q_stvarno = zeros(100,1);

stvarne_oznake = repelem((1:k)', N);

for i = 1:100

    nums1 = ind1(randperm(length(ind1), N));
    nums2 = ind2(randperm(length(ind2), N));
    nums3 = ind3(randperm(length(ind3), N));
    nums4 = ind4(randperm(length(ind4), N));
    nums5 = ind5(randperm(length(ind5), N));
    nums6 = ind6(randperm(length(ind6), N));
    nums7 = ind7(randperm(length(ind7), N));

    A_exp = A(:, [nums1; nums2; nums3; nums4;nums5; nums6; nums7]);

    [centroidi1, pripadnost1, Q1] = k_sredine(A_exp, k);
    [pripadnost2, Xk2, Q2] = p_kmeans(A_exp, k);
    [pripadnost3, Xk3, Rhat3, pivoti3, Q3] = p_qr(A_exp, k);

    pripadnost3 = pripadnost3';

    acc1(i) = tocnost_klasteriranja(pripadnost1, stvarne_oznake);
    acc2(i) = tocnost_klasteriranja(pripadnost2, stvarne_oznake);
    acc3(i) = tocnost_klasteriranja(pripadnost3, stvarne_oznake);

    q1(i) = Q1;
    q2(i) = Q2;
    q3(i) = Q3;

    s = svds(A_exp, k);
    DG(i) = norm(A_exp, 'fro')^2 - sum(s.^2);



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

