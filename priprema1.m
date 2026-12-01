folder = '20_newsgroups';
%tražimo sve dokumente, tj informacije o njima
files = dir(fullfile(folder, '**', '*'));
%želimo samo dokumente, ne mape
files = files(~[files.isdir]);

n = numel(files);

texts = strings(n, 1);
labels = strings(n, 1);

for i = 1:n
 %učitavamo dokumente po grupama
    filename = fullfile(files(i).folder, files(i).name);

    texts(i) = string(fileread(filename));

    [~, category, ext] = fileparts(files(i).folder);
    %spremamo imena
    labels(i) = string(category) + string(ext);

end

save('sirovi_podaci.mat', 'texts', 'labels');

