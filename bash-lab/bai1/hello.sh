#!/bin/bash
NAME="DevOps"

echo "Welcome to Bash scripting."
echo "Hello $NAME, I'm $USER and Home directory is $HOME"

DATE=$(date)
echo "Today is $DATE"

read -p "Enter your favorite programming language: " LANGUAGE
echo "Your favorite programming language is $LANGUAGE"
