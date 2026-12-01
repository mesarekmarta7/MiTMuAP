load('sirovi_podaci.mat');

% Uklanjamo zaglavlje-adresa pošiljatelja
texts = regexprep(texts, '(?s)^.*?\r?\n\r?\n', '');

% rastavljamo tekst na riječi
documents = tokenizedDocument(texts);
documents = lower(documents);

%uzimamo zajedničku osnovu riječi
documents = normalizeWords(documents, 'Style', 'stem');

%matrica frekvencija riječi u dokumentima
bag = bagOfWords(documents);
B = bag.Counts;

% TF-IDF ponderiranje - ideja je dodijeliti veliku težinu riječima koje se često pojavljuju u određenom dokumentu, ali se rijetko pojavljuju u ostalim dokumentima.
T = tfidf(bag);

% uklanjanje riječi koje se ponavljaju manje od 5 puta
keep = sum(B, 1) >= 5;
T = T(:, keep);
words = bag.Vocabulary(keep);

% Transponiranje
A = T';

% Normalizacija stupaca
norms = sqrt(sum(A.^2, 1));

valid = norms > 0;
A = A(:, valid);
labels = labels(valid);
norms = norms(valid);

n = size(A, 2);

A = A * spdiags(1 ./ norms(:), 0, n, n);

% Spremanje matrice
save('podaci_20news.mat','A' ,'labels', 'words', '-v7.3');

