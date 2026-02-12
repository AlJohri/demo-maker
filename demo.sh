#!/usr/bin/env bash

########################
# demo-magic example
########################

. "$(dirname "$0")/demo-magic/demo-magic.sh"

TYPE_SPEED=40
DEMO_PROMPT="${GREEN}➜ ${CYAN}\W ${COLOR_RESET}"

clear

# print and execute a command
pe "echo 'Hello, World!'"

# print and execute with pipes
pe "ls -la | head -5"

# print a command but don't execute it
p "echo 'This is just printed, not executed'"

# wait for user to press enter
wait

# execute a command without printing it
cmd "echo 'This ran silently in the background'"

# show the result of a silent command
pe "uname -s"

# simulate typing a comment
pe "# This is a comment to explain the next step"

# demonstrate command substitution
pe "echo \"Today is \$(date +%Y-%m-%d)\""

# demonstrate multi-step workflow
pe "mkdir -p /tmp/demo-magic-test"
pe "echo 'demo-magic is awesome' > /tmp/demo-magic-test/hello.txt"
pe "cat /tmp/demo-magic-test/hello.txt"
pe "rm -rf /tmp/demo-magic-test"
