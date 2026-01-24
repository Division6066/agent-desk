#  AGENT TOOLS - Quick Start

##  JUST WANT TO RUN SOMETHING? 

**Double-click one of these files:**

| File | What it does |
|------|--------------|
| `launch-ufo.bat` | Windows automation (control apps!) |
| `launch-webui.bat` | Browser automation (opens http://127.0.0.1:7788) |
| `launch-interpreter.bat` | Chat-based coding assistant |

**Or run the menu:**
```powershell
C:\agents\launch.ps1
```

---

##  FIRST TIME? Add your API keys!

### 1 UFO (Windows automation)
Edit: `C:\agents\UFO\config\ufo\agents.yaml`

### 2 Web-UI (Browser automation)  
Edit: `C:\agents\web-ui\.env`

### 3 Open Interpreter
Just run it - it will ask for your key!

---

##  Want to delete everything?
```powershell
Remove-Item -Recurse -Force C:\agents
```

---

##  Folder Structure
```
C:\agents\
 launch.ps1               Menu launcher
 launch-ufo.bat           UFO one-click
 launch-webui.bat         Web-UI one-click  
 launch-interpreter.bat   Interpreter one-click
 UFO\                     Microsoft UFO
 web-ui\                  browser-use Web-UI
 open-interpreter\        Open Interpreter
```
