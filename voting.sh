#!/bin/bash
# Mini Voting System (with history log and bar chart)

DB_DIR="./data"
CANDIDATES="$DB_DIR/candidates.txt"
VOTERS="$DB_DIR/voters.txt"
VOTES="$DB_DIR/votes.txt"
LOG="$DB_DIR/history.log"
ADMIN_PASS="admin123"

mkdir -p "$DB_DIR"
touch "$VOTERS" "$VOTES" "$LOG"
if [ ! -s "$CANDIDATES" ]; then
    printf "Alice\nBob\nCharlie\n" > "$CANDIDATES"
fi

log_event() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" >> "$LOG"
}

register_voter() {
    read -p "Enter new Voter ID (letters/numbers only): " id
    if [[ ! "$id" =~ ^[A-Za-z0-9]+$ ]]; then
        echo "Invalid ID."; return
    fi
    if grep -q "^$id:" "$VOTERS"; then
        echo "This Voter ID is already registered."; return
    fi
    read -p "Enter your name: " name
    name=${name//:/}
    echo "$id:$name:no" >> "$VOTERS"
    logevent "REGISTERED  | Voter ID: $id | Name: $name"
    echo "Registration successful."
}

castvote() {
    read -p "Enter your Voter ID: " id
    if [[ ! "$id" =~ ^[A-Za-z0-9]+$ ]]; then
