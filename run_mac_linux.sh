#!/usr/bin/env bash
# Starts the finished Career Prep Agent on a Mac or Linux. In a terminal:  bash run_mac_linux.sh
# First time: it makes .env (your name and keys), a private Python and installs the libraries.
set -e
cd "$(dirname "$0")"

if [ ! -f .env ]; then
  cp .env.example .env
  echo "A settings file called .env was made. Open it, put in your name and your two free keys,"
  echo "save it, and run this again.  Groq: https://console.groq.com/keys   Tavily: https://app.tavily.com"
  exit 0
fi

if [ ! -x .venv/bin/python ]; then
  echo "Making a private Python 3.12 for this app. This happens once."
  if command -v python3.12 >/dev/null 2>&1; then python3.12 -m venv .venv; else python3 -m venv .venv; fi
fi

echo "Checking the libraries. The first time this downloads about 300 MB and takes a few minutes."
.venv/bin/python -m pip install --disable-pip-version-check -q -r requirements.txt

.venv/bin/python check.py setup || { echo; echo "Fix what the check says above, then run this again."; exit 1; }

echo
echo "Starting the app. It opens in your browser. Ctrl+C stops it."
exec .venv/bin/python -m streamlit run app.py --server.showEmailPrompt false --browser.gatherUsageStats false
