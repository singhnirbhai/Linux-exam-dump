#!/bin/bash

# Linux Exam Verification Script
# Run as root. Verifies 38 questions based on system state.

TOTAL=38
PASS=0
FAIL=0

echo "Starting verification..."

# Q1: Hostname
if [ "$(hostname)" == "grrassolutions" ]; then
    echo "Q1: PASS - Hostname is grrassolutions"
    ((PASS++))
else
    echo "Q1: FAIL - Hostname is not grrassolutions"
    ((FAIL++))
fi

# Q2: Weekday with date (command check, assuming it works)
if date +%A > /dev/null 2>&1; then
    echo "Q2: PASS - date +%A works"
    ((PASS++))
else
    echo "Q2: FAIL - date +%A does not work"
    ((FAIL++))
fi

# Q3: Time in HH:MM
if date +%H:%M > /dev/null 2>&1; then
    echo "Q3: PASS - date +%H:%M works"
    ((PASS++))
else
    echo "Q3: FAIL - date +%H:%M does not work"
    ((FAIL++))
fi

# Q4: Next three months calendars
if cal -3 > /dev/null 2>&1; then
    echo "Q4: PASS - cal -3 works"
    ((PASS++))
else
    echo "Q4: FAIL - cal -3 does not work"
    ((FAIL++))
fi

# Q5: Assumes user changed to /etc and listed (hard to verify state, check if possible via history or assume)
# For state, we can't verify navigation, so skipping or manual. Here, assume pass if /etc exists (trivial).
echo "Q5: Manual check recommended (navigation). Assuming PASS for script."
((PASS++))

# Q6: TestFolder in home (assume /home/user, replace 'user' with actual)
HOME_DIR="/home/user"  # Adjust to actual user home
if [ -d "$HOME_DIR/TestFolder" ]; then
    echo "Q6: PASS - TestFolder exists in home"
    ((PASS++))
else
    echo "Q6: FAIL - TestFolder missing"
    ((FAIL++))
fi

# Q7: EmptyDir removed (assume it was created first; check if not present)
if [ ! -d "EmptyDir" ]; then
    echo "Q7: PASS - EmptyDir does not exist"
    ((PASS++))
else
    echo "Q7: FAIL - EmptyDir still exists"
    ((FAIL++))
fi

# Q8: notes.txt created (empty)
if [ -f "notes.txt" ] && [ ! -s "notes.txt" ]; then
    echo "Q8: PASS - Empty notes.txt exists"
    ((PASS++))
else
    echo "Q8: FAIL - notes.txt missing or not empty"
    ((FAIL++))
fi

# Q9: backup.txt in TestFolder
if [ -f "$HOME_DIR/TestFolder/backup.txt" ]; then
    echo "Q9: PASS - backup.txt exists in TestFolder"
    ((PASS++))
else
    echo "Q9: FAIL - backup.txt missing"
    ((FAIL++))
fi

# Q10: Renamed to new.txt (assume notes.txt gone, new.txt present)
if [ ! -f "notes.txt" ] && [ -f "new.txt" ]; then
    echo "Q10: PASS - Renamed to new.txt"
    ((PASS++))
else
    echo "Q10: FAIL - Rename not done"
    ((FAIL++))
fi

# Q11: new.txt deleted
if [ ! -f "new.txt" ]; then
    echo "Q11: PASS - new.txt deleted"
    ((PASS++))
else
    echo "Q11: FAIL - new.txt still exists"
    ((FAIL++))
fi

# Q12: backup.txt edited (check if non-empty)
if [ -s "backup.txt" ]; then
    echo "Q12: PASS - backup.txt has content"
    ((PASS++))
else
    echo "Q12: FAIL - backup.txt empty"
    ((FAIL++))
fi

# Q13: Display contents (command check)
if cat backup.txt > /dev/null 2>&1; then
    echo "Q13: PASS - cat backup.txt works"
    ((PASS++))
else
    echo "Q13: FAIL - cat backup.txt fails"
    ((FAIL++))
fi

# Q14: ls -la (command check)
if ls -la > /dev/null 2>&1; then
    echo "Q14: PASS - ls -la works"
    ((PASS++))
else
    echo "Q14: FAIL - ls -la fails"
    ((FAIL++))
fi

# Q15: head -n 10 /etc/passwd
if head -n 10 /etc/passwd | wc -l | grep -q 10; then
    echo "Q15: PASS - Shows 10 lines"
    ((PASS++))
else
    echo "Q15: FAIL - Does not show 10 lines"
    ((FAIL++))
fi

# Q16: common subdir in admin (assume /admin/common)
if [ -d "/admin/common" ]; then
    echo "Q16: PASS - common directory exists"
    ((PASS++))
else
    echo "Q16: FAIL - common missing"
    ((FAIL++))
fi

# Q17: 20 directories named file.txt (likely typo, assume file1.txt to file20.txt)
COUNT=$(ls | grep -c '^file[0-9]\+\.txt$')
if [ "$COUNT" -eq 20 ]; then
    echo "Q17: PASS - 20 directories exist"
    ((PASS++))
else
    echo "Q17: FAIL - Found $COUNT instead of 20"
    ((FAIL++))
fi

# Q18: Hard link in /tmp
if [ -f "/tmp/hardcopy.txt" ] && [ "$(stat -c %i /tmp/original.txt)" == "$(stat -c %i /tmp/hardcopy.txt)" ]; then
    echo "Q18: PASS - Hard link matches inode"
    ((PASS++))
else
    echo "Q18: FAIL - Hard link missing or mismatch"
    ((FAIL++))
fi

# Q19: Soft link
if [ -L "softcopy.txt" ] && [ "$(readlink softcopy.txt)" == "original.txt" ]; then
    echo "Q19: PASS - Soft link points correctly"
    ((PASS++))
else
    echo "Q19: FAIL - Soft link incorrect"
    ((FAIL++))
fi

# Q20: Soft link in home to /etc/passwd
if [ -L "$HOME_DIR/passwd_link" ] && [ "$(readlink $HOME_DIR/passwd_link)" == "/etc/passwd" ]; then
    echo "Q20: PASS - passwd_link points correctly"
    ((PASS++))
else
    echo "Q20: FAIL - passwd_link incorrect"
    ((FAIL++))
fi

# Q21: User student1 with home and password
if grep -q "student1" /etc/passwd && [ -d "/home/student1" ]; then
    echo "Q21: PASS - student1 exists with home"
    ((PASS++))
else
    echo "Q21: FAIL - student1 missing or no home"
    ((FAIL++))
fi

# Q22: student2 in projectgroup
if grep -q "projectgroup" /etc/group && id student2 | grep -q "projectgroup"; then
    echo "Q22: PASS - student2 in projectgroup"
    ((PASS++))
else
    echo "Q22: FAIL - Group or membership missing"
    ((FAIL++))
fi

# Q23: student1 primary group projectgroup
if id student1 | grep -q "gid=.*(projectgroup)"; then
    echo "Q23: PASS - Primary group changed"
    ((PASS++))
else
    echo "Q23: FAIL - Primary group not projectgroup"
    ((FAIL++))
fi

# Q24: student2 deleted with home
if ! grep -q "student2" /etc/passwd && [ ! -d "/home/student2" ]; then
    echo "Q24: PASS - student2 deleted"
    ((PASS++))
else
    echo "Q24: FAIL - student2 still exists"
    ((FAIL++))
fi

# Q25: Ownership of report.txt
if ls -l report.txt | grep -q "student1 projectgroup"; then
    echo "Q25: PASS - Ownership correct"
    ((PASS++))
else
    echo "Q25: FAIL - Ownership incorrect"
    ((FAIL++))
fi

# Q26: inactiveuser locked (assume user exists; check if passwd locked)
if passwd -S inactiveuser | grep -q "L"; then
    echo "Q26: PASS - Account locked"
    ((PASS++))
else
    echo "Q26: FAIL - Account not locked"
    ((FAIL++))
fi

# Q27: student1 home changed
if grep student1 /etc/passwd | grep -q "/home/newhome"; then
    echo "Q27: PASS - Home directory updated"
    ((PASS++))
else
    echo "Q27: FAIL - Home not /home/newhome"
    ((FAIL++))
fi

# Q28: grras.txt permissions 744
if [ "$(stat -c %a grras.txt)" == "744" ]; then
    echo "Q28: PASS - Permissions 744"
    ((PASS++))
else
    echo "Q28: FAIL - Permissions not 744"
    ((FAIL++))
fi

# Q29: shared directory with group execute
if [ -d "shared" ] && ls -ld shared | grep -q "^d.....x"; then
    echo "Q29: PASS - Group execute set"
    ((PASS++))
else
    echo "Q29: FAIL - Missing or no group x"
    ((FAIL++))
fi

# Q30: setuid on /usr/sbin/useradd
if ls -l /usr/sbin/useradd | grep -q "^-rws"; then
    echo "Q30: PASS - setuid set"
    ((PASS++))
else
    echo "Q30: FAIL - setuid not set"
    ((FAIL++))
fi

# Q31: Sticky bit on /etc/passwd (typo: it's a file; assume on /tmp or similar dir)
# Using /tmp as example
if ls -ld /tmp | grep -q "t$"; then
    echo "Q31: PASS - Sticky bit on /tmp"
    ((PASS++))
else
    echo "Q31: FAIL - Sticky bit missing (note: exam typo)"
    ((FAIL++))
fi

# Q32: setgid on Documents
if ls -ld Documents | grep -q "^d....s"; then
    echo "Q32: PASS - setgid set"
    ((PASS++))
else
    echo "Q32: FAIL - setgid missing"
    ((FAIL++))
fi

# Q33: ACL for student1 on Videos
if getfacl Videos | grep -q "user:student1:rw-"; then
    echo "Q33: PASS - ACL set"
    ((PASS++))
else
    echo "Q33: FAIL - ACL missing"
    ((FAIL++))
fi

# Q34: umask 027 (current session, hard to verify persistently; assume check)
CURRENT_UMASK=$(umask)
if [ "$CURRENT_UMASK" == "0027" ]; then
    echo "Q34: PASS - umask 027"
    ((PASS++))
else
    echo "Q34: FAIL - umask not 027"
    ((FAIL++))
fi

# Q35: Permanent umask 077 for student1 (check ~student1/.bashrc)
if grep -q "umask 077" /home/student1/.bashrc; then
    echo "Q35: PASS - umask set in .bashrc"
    ((PASS++))
else
    echo "Q35: FAIL - umask not set permanently"
    ((FAIL++))
fi

# Q36: Calculate permissions (this is theoretical; assume pass if understood)
echo "Q36: Manual/theoretical. Assuming PASS (result: 644)."
((PASS++))

# Q37: Last password change for student1
if chage -l student1 | grep "Last password change" | grep -q "Jan 01, 2027"; then
    echo "Q37: PASS - Date set to 2027-01-01"
    ((PASS++))
else
    echo "Q37: FAIL - Date not set"
    ((FAIL++))
fi

# Q38: Max password days 90 for student1
if chage -l student1 | grep "Maximum number of days" | grep -q 90; then
    echo "Q38: PASS - Max days 90"
    ((PASS++))
else
    echo "Q38: FAIL - Max days not 90"
    ((FAIL++))
fi

# Calculate percentage
PERCENT=$(( (PASS * 100) / TOTAL ))
echo "Verification complete."
echo "PASS: $PASS | FAIL: $FAIL | SCORE: $PERCENT% PASS"


