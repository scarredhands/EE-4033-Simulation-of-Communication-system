function play_snakes_and_ladders()
% --- Game Setup ---
% Rule 1 & 4: Two players, both starting from 0.
positions = [0, 0]; 

% Rule 6: Track if players have rolled their initial '6' to start moving.
has_started = [false, false]; 

% Define Snakes and Ladders [start_square, end_square]
ladders = [4 14; 9 31; 20 38; 28 84; 40 59; 51 67; 63 81; 71 91];
snakes = [17 7; 54 34; 62 19; 64 60; 87 24; 93 73; 95 75; 99 78];

player_turn = 1;
fprintf('=== Starting Snakes and Ladders ===\n');

% Rule 2 & 3: Game loops until a player reaches exactly state 100.
while all(positions < 100) 
    % Roll a standard 6-sided die
    roll = randi([1, 6]);
    fprintf('Player %d rolls a %d. ', player_turn, roll);

    % Rule 6: The scores start adding only when a player scores a 6.
    if ~has_started(player_turn)
        if roll == 6
            has_started(player_turn) = true;
            positions(player_turn) = 6; % Enters the board at 6
            fprintf('Player %d has entered the board at square 6! ', player_turn);
        else
            fprintf('Player %d needs a 6 to start moving. ', player_turn);
        end
    else
        % Rule 5: Add the outcome to the current state.
        new_pos = positions(player_turn) + roll;

        % Ensure players don't overshoot 100 (must land exactly on 100 to win)
        if new_pos <= 100
            positions(player_turn) = new_pos;
            fprintf('Moves to square %d. ', positions(player_turn));

            % Check if the player landed on a ladder
            ladder_idx = find(ladders(:,1) == positions(player_turn), 1);
            if ~isempty(ladder_idx)
                positions(player_turn) = ladders(ladder_idx, 2);
                fprintf('Climbed a ladder to %d! ', positions(player_turn));
            end

            % Check if the player landed on a snake
            snake_idx = find(snakes(:,1) == positions(player_turn), 1);
            if ~isempty(snake_idx)
                positions(player_turn) = snakes(snake_idx, 2);
                fprintf('Slid down a snake to %d! ', positions(player_turn));
            end
        else
            fprintf('Overshot 100! Stays at square %d. ', positions(player_turn));
        end
    end

    % Rule 3: Check for win condition
    if positions(player_turn) == 100
        fprintf('\n\n*** Player %d wins the game! ***\n', player_turn);
        break;
    end

    % Rule 7: Rolling a six leads to a second chance.
    if roll == 6
        fprintf('\nPlayer %d gets another turn!\n', player_turn);
        % 'player_turn' remains the same
    else
        fprintf('\n');
        % Switch turns: if 1, becomes 2. If 2, becomes 1.
        player_turn = 3 - player_turn; 
    end

    % Short pause for readability in the console
    pause(0.5); 
end
end