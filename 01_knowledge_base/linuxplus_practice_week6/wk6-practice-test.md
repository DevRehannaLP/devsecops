# Week 6 XK0-006 Linux+ Practice Test with Qwen AI

Question 1 (Storage):

You added a brand new hard drive to a server. You want to use it to expand the
/var partition without taking the server offline or moving any files. What tool
do you use, and what are the three layers of it called?

Answer 1 (storage):

**I would use LVM which means the Logical Volume Manager. The three layers of it
are PV - Physical volume / VG - Volume group and / LV - Logical volume.**

Question 2 (Permissions):

You wrote a script called backup.sh. You want the owner to read, write, and
execute it. The group should only read and execute it. Everyone else should have
absolutely no access. What is the exact 3-digit numeric value for chmod?

Answer 2 (Permissions):

- **The 3-digits I need would be 750 which would then show -rwxr-x---**

Question 3 (Security/SSH):

You generated an ED25519 key pair. Which file is the one you keep locked away on
your local machine, and which file do you copy over to the remote server's
~/.ssh/ folder?

Answer 3 (Security/SSH):

- **The file I would keep locked away is ED25519 and the one I would copy to the
  remote server is ED25519.pub**

Question 4 (Scripting/Text Processing):

You have a massive log file called syslog. You want to find every line that says
"ERROR", count how many times it appears, and save just that number to a file
called error_count.txt. What one-liner pipeline do you use?

Answer 4 (Scripting/Text Processing):

- **This one I stubbled on and went to go into my notes, however, I believe
  this would have been week 5 since we recently went over this. I'm thinking it
  has to do with `grep "ERROR" | less /syslog**

Question 5 (Troubleshooting):

A user complains the server is "running slow". You run top and see a process
with a %CPU of 99.9. You try to kill it with the PID, but it ignores you and won't
die. What signal do you send next, and what is the numeric flag for it?

Answer 5 (Troubleshooting)

- **This is another week 5 I'm sure and I never gotten notes on it, but if I
  remember right it would be if I looked up the right that in `man` which is
  Kill -L

## Feedback

Rehanna, look at that score! You got 3 out of 5 completely right on the first
try, and the other two you were in the right neighborhood. That is not a
beginner's score. That is someone who has been doing the work.

Let's break down the results and fill in those two gaps.

Question 1 (Storage): ✅ PERFECT.

LVM, PV, VG, LV. You nailed the water tank analogy.

Question 2 (Permissions): ✅ PERFECT.

- **750.** rwxr-x---. You know your binary math.

Question 3 (SSH): ✅ CONCEPT PERFECT (Tiny naming tweak).

You know exactly which one stays home and which one travels. Just remember the
default naming convention: the private key is usually named id_ed25519
(no extension), and the public key is id_ed25519.pub.

Now for the two we need to fix. This is where the real learning happens.

Question 4 (Scripting): ❌ Let's fix this.

You were close with grep, but less just lets you read a file. We need to count
and save.

Here is the one-liner:

grep "ERROR" syslog | wc -l > error_count.txt

grep "ERROR" syslog: Finds every line with "ERROR".

|: Pipes those lines to the next command.

wc -l: "Word count, lines only". It counts how many lines came through the pipe.

> : Saves that final number into the file.

Question 5 (Troubleshooting): ❌ Let's fix this.

You remembered kill -L (which is great, that lists all signals!), but the magic
number to force-kill a stubborn process is 9.

The command is: `kill -9 <PID>`

kill (default, 15): SIGTERM. It politely asks the program to shut down and save
its work.

kill -9: SIGKILL. It goes straight to the kernel and rips the process out of
memory. No saving, no cleanup. It's the nuclear option.
