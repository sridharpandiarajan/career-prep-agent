# The finished Career Prep Agent: trainers and mentors only

This folder is the whole project, finished: what every student's repo becomes by 4:17 PM on
Saturday 19 December. **Don't share it with students** before or during the workshop. It holds the
answer to every module.

**Read first:** `Code_Walkthrough_for_Mentors.pdf`. It covers every file and block in plain
words, what to say in class, and the questions students ask.

## Tonight (Friday): set it up and test it, 30 minutes

1. Install **Python 3.12** from python.org. On Windows, tick **"Add python.exe to PATH"**.
2. Make your own free keys: Groq at https://console.groq.com/keys and Tavily at https://app.tavily.com.
   Use your own keys, never a student's.
3. **Windows:** double-click `run_windows.bat`. **Mac or Linux:** run `bash run_mac_linux.sh` in a terminal.
   - The first time, it creates `.env` and opens it. Put in your name and both keys, save, and run it again.
   - It then makes a private Python (`.venv`) and installs the libraries. That's about 300 MB, a few
     minutes, once.
   - It runs the setup check, then opens the app in your browser.
4. In the app, upload `sample/sample_resume.pdf`, type **Freshworks** and **Software Engineer**, and click
   **Run my agent**. The first run downloads ChromaDB's 80 MB model, so do it tonight, not on the
   projector.
5. Check every module the way students will, in a terminal in this folder:
   `.venv\Scripts\python check.py all` (Mac: `.venv/bin/python check.py all`). It should end with
   "5 of 5 pass".

## On the day

| When | What to do with this folder |
|---|---|
| 12:30 | Start it (double-click) and do one warm-up run. Leave the browser tab open. |
| 2:00 (slide 5) | **Live demo:** ask a student for their dream company, upload the sample resume, run it, and narrate each step as it ticks. |
| 2:30 to 4:10 (the modules) | **Type-along:** the presenter walks through each module file on the projector, zoomed in (Ctrl + = three times), explains the code that's given and types each TODO live; the room types the same in place of the `...` in their own file. Each module file here is what the student's file becomes once every TODO is done: type from it. Never show `.env`. If a student's module stays red, compare their file with the same file here, line by line. |
| 4:10 (slides 35–40) | Read `graph.py` together: it is given, so nobody types it. Then everyone runs `python check.py all` and opens the app. |
| 4:30 | MCP demo: see `bonus/mcp_server.py` and section 12 of the trainer guide. |

- **If a live run fails on the projector, don't debug it there.** The sample report is already on the
  screen, so tell the story with it and move on.
- Each visit allows 3 runs. Reload the page for 3 more.
- **Free AI limit: 100 requests a day per model, per Groq account.** One full run uses 4 or 5. Don't
  rehearse on the morning with the key you will demo with. If the app says "today's free AI requests …
  are used up", put `GROQ_MODEL=openai/gpt-oss-20b` in `.env` (it has its own 100) and restart it.
- **Zoho gives "Zoho Creator", "Zoho CRM", "Deluge".** The web is full of "Zoho developer" jobs at other
  firms, and the AI lists what the pages say. It's not a bug, and the Sources tab shows why. For a clean
  demo use Freshworks · Software Engineer.

## If Windows says a library is blocked

Many new Windows 11 laptops have **Smart App Control** switched on. On 18 and 19 December it blocked three
libraries in this stack. All three are fixed in the code: see section 9 of the walkthrough. The fix was
tested on a laptop with Smart App Control on.

If a laptop still shows "Windows is blocking a library", run the project in **GitHub Codespaces**
from a GitHub repo instead. That gives VS Code and Python in the browser. The steps are in the
student repo's WORKSHOP.md, under "If Windows blocks a library".

## What's in this folder

| File | What it is |
|---|---|
| `reader.py`, `researcher.py`, `matcher.py`, `planner.py` | The four modules, finished. `_build/make_starters.py` makes the student files from these: the same files with a few blocks taken out as TODOs (16 in all, about 55 lines), which students type along with the presenter |
| `graph.py` | The agent's wiring: given to students, and read together |
| `app.py`, `logo.png` | The Streamlit app (given to students) and its logo |
| `check.py` | The checker (given): `python check.py setup`, `reader` … `graph`, or `all` |
| `requirements.txt` | Every library at the exact version tested on Python 3.12 |
| `.env.example` | Copy it to `.env`, then add your name and keys. `.env` never goes to GitHub |
| `run_windows.bat`, `run_mac_linux.sh` | One-click start: setup, check, then the app |
| `sample/` | The made-up resume (Priya Sharma, who scores 54) and the app's sample report |
| `bonus/` | The agent as an MCP tool for Claude Desktop |
| `.devcontainer/` | Lets GitHub Codespaces run the project in a browser |
| `Code_Walkthrough_for_Mentors.pdf` | The code explained, file by file |

## What was tested, 18 December 2026

- **Windows 11 laptop with Smart App Control on:**
  - `run_windows.bat` built its Python and installed everything, and the setup check loaded every
    library and reached Groq.
  - Every module check and the whole agent passed.
  - The app ran a full report in a browser.
- **Linux (Python 3.12):** the same checks and the app, and also `run_mac_linux.sh`.

- **With real Groq and Tavily keys (Windows):** `check.py all` passes 5 of 5 (the whole agent in about
  35 seconds) on `gpt-oss-120b` and on `gpt-oss-20b`, and the app gives a full report with no error box.
  This found a real bug, now fixed: without `method="json_schema", strict=True` the AI sometimes answered
  in plain text and Groq stopped with error 400 `tool_use_failed`.
