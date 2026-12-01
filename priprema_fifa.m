
T = readtable('players_22.csv');

% Odabir varijabli

nazivi = string(T.Properties.VariableNames);

varijable = nazivi(startsWith(nazivi,["attacking_", "skill_", "movement_","power_", "mentality_", "defending_","goalkeeping_"]));
varijable = varijable(varijable ~= "goalkeeping_speed");

X = table2array(T(:, varijable));

% Odabir glavne pozicije igraca

pozicije = string(T.player_positions);
pozicije = extractBefore(pozicije + ",", ",");
pozicije = strtrim(pozicije);

% Stvarne oznake klastera

labels = zeros(height(T), 1);

labels(pozicije == "GK") = 1;

labels(ismember(pozicije, ["CB","RB","LB","RWB","LWB"])) = 2;

labels(ismember(pozicije, ["CM","CDM","CAM"])) = 3;

labels(ismember(pozicije, ["RW","LW","RM","LM"])) = 4;

labels(ismember(pozicije,["ST","CF","RF","LF"])) = 5;


% Formiranje matrice A

valid = all(isfinite(X), 2) & labels > 0;

X = X(valid, :);
labels = labels(valid);

pozicije = pozicije(valid);
A = X';



save('podaci_fifa.mat', 'A', 'labels', 'pozicije', 'varijable');