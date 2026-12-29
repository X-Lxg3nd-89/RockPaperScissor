
evaluate() {
    rng=$((RANDOM%3+1))
    case $rng in
        1) opponent="rock" ;;
        2) opponent="paper" ;;
        3) opponent="scissor" ;;
    esac
    case $1 in
        rock*)
            if [[ "$opponent" == "rock" ]]; then
                score=$score #nothing
            elif [[ "$opponent" == "paper" ]]; then
                oppscore+=1
            elif [[ "$opponent" == "scissor" ]]; then
                score+=1
            fi ;;
        paper*)
            if [[ "$opponent" == "rock" ]]; then
                score+=1
            elif [[ "$opponent" == "paper" ]]; then
                score=$score #nothing
            elif [[ "$opponent" == "scissor" ]]; then
                oppscore+=1
            fi ;;
        *ss*)
            if [[ "$opponent" == "rock" ]]; then
                oppscore+=1
            elif [[ "$opponent" == "paper" ]]; then
                score+=1
            elif [[ "$opponent" == "scissor" ]]; then
                score=$score #nothing
            fi ;;
    esac
}

typewrite() {
    for (( i=0 ; i<${#1}; i++ )); do
        var=${1:i:1}
        echo -n "$var"
        sleep ${2:-0.05}
    done
}

while true ; do
    echo
    read -e -p "> " input
    evaluate $input
    if [[ $input == "rock" || $input == "paper" || $input == "scissor" ]]; then
        typewrite "Opponent picked $opponent!"
    else
        typewrite "Invalid Command"
    fi
    sleep 0.5
    clear
done
