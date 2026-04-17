#!/usr/bin/env bash

count_files() {
  echo $(find . -maxdepth 1 -type f | wc -l)
}

echo "How many files are in the current directory?"

files=$(count_files)
guess=-1

while [[ $guess -ne $files ]]
do
  read -p "Enter your guess: " guess

  if [[ $guess -lt $files ]]
  then
    echo "Your guess is too low."
  elif [[ $guess -gt $files ]]
  then
    echo "Your guess is too high."
  else
    echo "Congratulations! You guessed correctly."
  fi
done
