#bin/bash

choices=("Rock" "Paper" "Scissors")


echo 'Welcome to...'
sleep 1
echo 'Rock'
sleep 1
echo 'Paper'
sleep 1
echo 'Scissors'
sleep 1
echo 'Get ready!'

player_score=0
computer_score=0
tie_score=0

while true; do

    echo 'Select:'
    printf "%s\n" '[r]ock' '[p]aper' '[s]cissors' '[q]uit'
    read -r -p 'Your choice: ' player_input

    player_input=${player_input,,}

    case $player_input in
        r | rock)
            player_index=0
            ;;
        p | paper)
            player_index=1
            ;;
        s | scissors)
            player_index=2
            ;; 
        q | q)
            break
            ;;
        *)
            echo "Not a valid choice. Enter r, p, s, or q."
            continue
            ;;
    esac

    computer_index=$((RANDOM % 3))

    printf 'Your Choice: %s\n' "${choices[player_index]}"
    printf 'My Choice: %s\n' "${choices[computer_index]}"

    # Player Wins
    if (( (player_index == 0 && computer_index == 2) || \
        (player_index == 1 && computer_index == 0) || \
        (player_index == 2 && computer_index == 1) )); then
        echo 'You win!'
        player_score=$(( player_score + 1 ))
    # Tie
    elif ((player_index == computer_index)); then
        echo 'Tie!'
        tie_score=$(( tie_score + 1 ))
    # Computer Wins
    else
        echo 'I Win!'
        computer_score=$(( computer_score + 1 ))
    fi
done

echo "Game is finished!"

printf "Player Score: %s\nComputer Score: %s\nTies: %s\n" \
    "$player_score" "$computer_score" "$tie_score"

if [[ player_score -gt computer_score ]]; then
    echo "Dangit you won!"
elif [[ computer_score -gt player_score ]]; then
    echo "I win haha! play again?"
else
    echo "Tie! Lets try again!"
fi