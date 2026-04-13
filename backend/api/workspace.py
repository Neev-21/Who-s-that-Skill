from fastapi import APIRouter, HTTPException
import webview
import shutil
import os
from pydantic import BaseModel

router = APIRouter()

class ScaffoldRequest(BaseModel):
    destination_path: str

@router.get("/select")
async def select_workspace():
    # Attempt to get the active PyWebView window
    window = webview.active_window()
    if not window:
        raise HTTPException(status_code=500, detail="PyWebView window not active.")

    # OS-Native hook via Webview's dialog API 
    selected_dirs = window.create_file_dialog(webview.FOLDER_DIALOG)
    
    if selected_dirs and len(selected_dirs) > 0:
        return {"status": "success", "path": selected_dirs[0]}
    
    return {"status": "cancelled", "path": None}


@router.post("/scaffold")
async def scaffold_workspace(request: ScaffoldRequest):
    # Determine the absolute path to our template logic locally
    base_dir = os.path.dirname(os.path.dirname(__file__))
    template_dir = os.path.join(base_dir, "template")

    if not os.path.exists(template_dir):
        raise HTTPException(status_code=500, detail="Internal template missing.")

    dest = request.destination_path
    
    if not os.path.exists(dest):
        raise HTTPException(status_code=400, detail="Destination path does not exist.")
    
    try:
        # If the actual gemini workspace doesn't exist, build it
        dest_template_root = os.path.join(dest, ".gemini_workspace")
        if not os.path.exists(dest_template_root):
            # Using dirs_exist_ok makes it clean and resilient 
            shutil.copytree(template_dir, dest_template_root, dirs_exist_ok=True)
            return {"status": "success", "message": f"Successfully initialized workspace at {dest_template_root}"}
        else:
            return {"status": "warning", "message": "Workspace already exists at destination."}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
