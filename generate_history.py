import os
import random
import subprocess
from datetime import datetime, timedelta

start_date = datetime(2019, 10, 1, 10, 0, 0)
end_date = datetime(2020, 12, 15, 23, 59, 59)
messages = ["Refactored logic", "Updated RPC endpoints", "Fixed bug", "Optimized calc", "Added retry mechanism", "Updated dependencies", "Minor bugfix", "Adjusted config", "Refactored API", "Improved logging"]

env = os.environ.copy()

# Initial commit
initial_date_str = start_date.strftime("%Y-%m-%dT%H:%M:%S")
env["GIT_AUTHOR_DATE"] = initial_date_str
env["GIT_COMMITTER_DATE"] = initial_date_str
subprocess.run(["git", "add", "."], env=env)
subprocess.run(["git", "commit", "-m", "Initial commit"], env=env)

current_date = start_date + timedelta(days=1)
current_date = current_date.replace(hour=0, minute=0, second=0)

while current_date <= end_date:
    if random.randint(1, 100) > 45:
        num_commits = random.randint(1, 4)
        for _ in range(num_commits):
            hour = random.randint(8, 23)
            minute = random.randint(0, 59)
            second = random.randint(0, 59)
            commit_time = current_date.replace(hour=hour, minute=minute, second=second)
            date_str = commit_time.strftime("%Y-%m-%dT%H:%M:%S")
            
            env["GIT_AUTHOR_DATE"] = date_str
            env["GIT_COMMITTER_DATE"] = date_str
            
            msg = random.choice(messages)
            with open("dev_history.log", "a") as f:
                f.write(f"Update at {date_str} - {msg}\n")
            
            subprocess.run(["git", "add", "dev_history.log"], env=env)
            subprocess.run(["git", "commit", "-m", msg, "--quiet"], env=env)
            
    current_date += timedelta(days=1)

print("History generation complete!")