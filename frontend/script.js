const btnSelect = document.getElementById('btn-select');
const pathInput = document.getElementById('path-input');
const btnScaffold = document.getElementById('btn-scaffold');
const statusPanel = document.getElementById('status-panel');
const statusText = document.getElementById('status-text');

let selectedPath = null;

// Select workspace directory via OS native UI
btnSelect.addEventListener('click', async () => {
    btnSelect.disabled = true;
    btnSelect.textContent = 'Opening...';
    
    try {
        const response = await fetch('/api/workspace/select');
        const data = await response.json();
        
        if (data.status === 'success' && data.path) {
            selectedPath = data.path;
            pathInput.value = selectedPath;
            btnScaffold.disabled = false;
        } else {
            console.log('Dialog cancelled or failed');
        }
    } catch (err) {
        console.error('Failed to trigger select dialog:', err);
    } finally {
        btnSelect.disabled = false;
        btnSelect.textContent = 'Browse';
    }
});

// Post action to scaffold logic locally
btnScaffold.addEventListener('click', async () => {
    if (!selectedPath) return;

    btnScaffold.disabled = true;
    btnScaffold.innerHTML = '<span style="opacity:0.7">Initializing...</span>';
    
    statusPanel.classList.remove('hidden', 'success');
    statusPanel.querySelector('.status-indicator').style.backgroundColor = 'var(--accent)';
    statusText.textContent = "Scaffolding Gemini template structure...";

    try {
        const payload = { destination_path: selectedPath };
        const response = await fetch('/api/workspace/scaffold', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(payload)
        });
        
        const data = await response.json();
        
        if (response.ok) {
            statusPanel.classList.add('success');
            statusText.textContent = data.message || "Template properly deployed.";
            btnScaffold.innerHTML = 'Template Initialized ✓';
        } else {
            statusText.textContent = `Error: ${data.detail || 'Internal server error'}`;
            btnScaffold.innerHTML = 'Try Again';
            btnScaffold.disabled = false;
        }
    } catch (err) {
        console.error('Scaffolding Error:', err);
        statusText.textContent = 'Failed to connect to backend context manager.';
        btnScaffold.disabled = false;
        btnScaffold.innerHTML = 'Initialize Template Structure';
    }
});
