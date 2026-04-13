import webview
import threading
import uvicorn
import time
from backend.app import app

def start_api_server():
    # Run the Uvicorn application on localhost port 8000
    uvicorn.run(app, host="127.0.0.1", port=8000, log_level="info")

if __name__ == '__main__':
    # We must run the backend in a daemon thread so it shuts down when the GUI closes.
    t = threading.Thread(target=start_api_server)
    t.daemon = True
    t.start()

    # Wait briefly to let the uvicorn server boot up
    time.sleep(1)

    # Initialize PyWebView pointing directly to our local FastAPI server
    window = webview.create_window(
        'Gemini CLI Wrapper',
        'http://127.0.0.1:8000/',
        width=1000,
        height=750,
        frameless=False, # Use standard framing for Phase 1
        background_color='#0f0f13'
    )
    
    # Launch blocking GUI loop
    webview.start()
