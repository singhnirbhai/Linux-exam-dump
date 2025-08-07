#!/bin/bash

# History Check Script
# Assumes history file in /home/user/.bash_history; adjust path.

HISTORY_FILE="/home/user/.bash_history"  # Adjust
TOTAL=38
MATCH=0

# List of expected commands (partial matches)
COMMANDS=(
    "hostnamectl set-hostname grrassolutions"  # Q1
    "date +%A"  # Q2
    "date +%H:%M"  # Q3
    "cal -3"  # Q4
    "cd /etc"  # Q5
    "mkdir ~/TestFolder"  # Q6
    "rmdir EmptyDir"  # Q7
    "touch notes.txt"  # Q8
    "cp notes.txt ~/TestFolder/backup.txt"  # Q9
    "mv notes.txt new.txt"  # Q10
    "rm new.txt"  # Q11
    "nano backup.txt|vi backup.txt"  # Q12 (approx)
    "cat backup.txt"  # Q13
    "ls -la"  # Q14
    "head -n 10 /etc/passwd"  # Q15
    "mkdir /admin/common"  # Q16 (assume)
    "for i in {1..20}; do mkdir file\$i.txt; done"  # Q17 (approx)
    "ln /tmp/original.txt /tmp/hardcopy.txt"  # Q18
    "ln -s original.txt softcopy.txt"  # Q19
    "ln -s /etc/passwd ~/passwd_link"  # Q20
    "useradd -m student1"  # Q21
    "groupadd projectgroup"  # Q22
    "usermod -g projectgroup student1"  # Q23
    "userdel -r student2"  # Q24
    "chown student1:projectgroup report.txt"  # Q25
    "passwd -l inactiveuser"  # Q26
    "usermod -d /home/newhome student1"  # Q27
    "chmod 744 grras.txt"  # Q28
    "chmod g+x shared"  # Q29
    "chmod u+s /usr/sbin/useradd"  # Q30
    "chmod +t /tmp"  # Q31 (assume dir)
    "chmod g+s Documents"  # Q32
    "setfacl -m u:student1:rw Videos"  # Q33
    "umask 027"  # Q34
    "umask 077"  # Q35 (in file)
    # Q36 theoretical, skip
    "chage -d 2027-01-01 student1"  # Q37
    "chage -M 90 student1"  # Q38
)

for i in "${!COMMANDS[@]}"; do
    if grep -q "${COMMANDS[$i]}" "$HISTORY_FILE"; then
        echo "Q$((i+1)): PASS - Command found in history"
        ((MATCH++))
    else
        echo "Q$((i+1)): FAIL - Command not found"
    fi
done

# Adjust total for skipped
ADJUSTED_TOTAL=37  # Skipped Q36
PERCENT=$(( (MATCH * 100) / ADJUSTED_TOTAL ))
echo "History check complete."
echo "MATCHES: $MATCH | SCORE: $PERCENT% PASS"

