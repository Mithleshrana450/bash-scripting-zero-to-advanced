# Lesson 1: Introduction to Bash Scripting

## 1. Topic
Introduction to Bash Scripting: shell kya hai, script kaise banti hai aur kaise chalti hai.

## 2. Learning Objectives
Is lesson ke baad aap:
- Shell, terminal aur Bash ka difference samajh paoge
- Pehli `.sh` script likh paoge
- `chmod +x` se script executable bana paoge
- Script ko 3 tareeke se run kar paoge
- `#!/bin/bash` (shebang) ka matlab jaanoge

## 3. Concept Explanation
- **Terminal**: woh window jahan aap type karte ho.
- **Shell**: woh program jo aapki commands samajhta hai aur OS ko deta hai.
- **Bash**: ek popular shell (Bourne Again SHell). Kali Linux mein Bash ya Zsh hota hai, aur scripts hum Bash mein likhenge.
- **Bash script**: ek text file jisme commands line by line likhi hoti hain. Bash unhe upar se neeche ek-ek karke chalata hai.

Script ka fayda: jo kaam aap baar-baar terminal mein type karte ho, woh ek baar likh kar automate ho jata hai.

## 4. Bash Syntax
```bash
#!/bin/bash          # shebang: batata hai ki script Bash se chalegi
# yeh comment hai    # '#' ke baad ka text ignore hota hai
echo "text"          # screen par text print karta hai
$(command)           # command ka output text ki tarah use karo
```

## 5. Practical Commands
```bash
echo $SHELL          # aapka default shell
bash --version       # Bash ka version
cat /etc/shells      # system par available shells
which bash           # bash ka path
pwd                  # current folder
ls -l                # files aur permissions
```

## 6. Complete Source Code
File: [`hello-world.sh`](hello-world.sh)

```bash
#!/bin/bash
# Script      : hello-world.sh
# Description : First Bash script
# Usage       : ./hello-world.sh

if [ -z "${BASH_VERSION:-}" ]; then
    echo "Error: please run this script with bash" >&2
    exit 1
fi

echo "Hello, World!"
echo "Welcome to Bash Scripting - Zero to Advanced"
echo "User : $(whoami)"
echo "Date : $(date)"
echo "Bash : ${BASH_VERSION}"
```

## 7. Line-by-Line Explanation
| Line | Matlab |
|------|--------|
| `#!/bin/bash` | Shebang. Kernel ko batata hai ki file `/bin/bash` se chalani hai. Hamesha pehli line honi chahiye. |
| `# Script ...` | Comments. Sirf insaano ke padhne ke liye, Bash inhe skip karta hai. |
| `if [ -z "${BASH_VERSION:-}" ]; then` | Check: agar `BASH_VERSION` khali hai, matlab script Bash se nahi chal rahi. (`if` ko hum Phase 2 mein detail mein padhenge.) |
| `echo "Error..." >&2` | Error message ko error stream (stderr) par bhejta hai. |
| `exit 1` | Script ko band karta hai. `1` ka matlab error, `0` ka matlab success. |
| `fi` | `if` block ka end. |
| `echo "Hello, World!"` | Text print karta hai. |
| `$(whoami)` | `whoami` command chala kar uska output text mein daal deta hai (command substitution). |
| `$(date)` | Current date aur time. |
| `${BASH_VERSION}` | Bash ka built-in variable jisme version hota hai. |

## 8. Expected Terminal Output
Aapke output mein user, date aur version alag ho sakte hain.
```text
Hello, World!
Welcome to Bash Scripting - Zero to Advanced
User : kali
Date : Fri Dec 18 12:40:00 IST 2026
Bash : 5.2.37(1)-release
```

## 9. How to Run
```bash
cd ~/bash-scripting-zero-to-advanced/01-bash-fundamentals

# Tareeka 1: bash ko directly file do (executable permission ki zarurat nahi)
bash hello-world.sh

# Tareeka 2: executable banao, phir chalao
chmod +x hello-world.sh
./hello-world.sh

# Tareeka 3: full path se
~/bash-scripting-zero-to-advanced/01-bash-fundamentals/hello-world.sh
```

ShellCheck se check karna mat bhoolna:
```bash
shellcheck hello-world.sh
```
Agar kuch print na ho, to koi issue nahi mila.

## 10. Real-World Applications
- Server par daily backup aur cleanup automate karna
- Security tools ko ek saath chalana (scan, log check, report)
- Login attempts aur system health monitor karna
- Naye system ka setup ek command mein karna

## 11. Common Errors and Solutions
| Error | Wajah | Solution |
|-------|-------|----------|
| `Permission denied` | Script executable nahi hai | `chmod +x hello-world.sh` |
| `command not found` (jab `hello-world.sh` likha) | Current folder PATH mein nahi hota | `./hello-world.sh` likho (`./` zaroori hai) |
| `bad interpreter: No such file or directory` | Shebang galat ya Windows line endings | Shebang check karo; `dos2unix hello-world.sh` chalao |
| `syntax error near unexpected token` | Quotes ya `fi` miss ho gaya | Code ko dhyan se compare karo |
| Output mein `$(whoami)` hi print ho raha hai | Single quotes `' '` use kiye | Double quotes `" "` use karo |

## 12. Practical Assignment
`01-bash-fundamentals/` mein `my-first-script.sh` banao jo yeh print kare:
1. Aapka naam
2. Aapka course (BCA Cybersecurity)
3. Current date aur time
4. Current folder (`pwd` ka output)
5. Aapka username

Rules: shebang lagao, upar comments mein description aur usage likho, `chmod +x` karo, ShellCheck chalao, aur terminal output ka screenshot `screenshots/lesson-01-output.png` mein save karo.

## 13. Key Takeaways
- Script = commands ki text file
- Pehli line `#!/bin/bash` honi chahiye
- `chmod +x` se executable banti hai, `./script.sh` se chalti hai
- `echo` se print hota hai, `$(command)` se command ka output milta hai
- Har script ko ShellCheck se check karo
