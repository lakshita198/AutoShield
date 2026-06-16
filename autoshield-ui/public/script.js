function showUserMgmt() {
    document.getElementById('userMgmt').classList.remove('hidden');
    document.getElementById('reportSection').classList.add('hidden');
}

function showReports() {
    document.getElementById('reportSection').classList.remove('hidden');
    document.getElementById('userMgmt').classList.add('hidden');
}

// Add user
function addUser() {
    const formData = new FormData();
    formData.append("module", "user_group");
    formData.append("action", "add_user");
    formData.append("username", document.getElementById('username').value);
    formData.append("group", document.getElementById('group').value);
    formData.append("password", document.getElementById('password').value);

    fetch("/cgi-bin/run_module.py", { method: "POST", body: formData })
    .then(res => res.text())
    .then(data => document.getElementById('output').innerText = data);
}

// Delete user
function deleteUser() {
    const formData = new FormData();
    formData.append("module", "user_group");
    formData.append("action", "delete_user");
    formData.append("username", document.getElementById('delUsername').value);

    fetch("/cgi-bin/run_module.py", { method: "POST", body: formData })
    .then(res => res.text())
    .then(data => document.getElementById('output').innerText = data);
}

// Other modules
function runModule(moduleName) {
    const formData = new FormData();
    formData.append("module", moduleName);

    fetch("/cgi-bin/run_module.py", { method: "POST", body: formData })
    .then(res => res.text())
    .then(data => document.getElementById('output').innerText = data);
}

// Generate report
function generateReport() {
    const formData = new FormData();
    formData.append("module", "audit");
    formData.append("action", "generate_report");

    fetch("/cgi-bin/run_module.py", { method: "POST", body: formData })
    .then(res => res.text())
    .then(data => document.getElementById('reportOutput').innerText = data);
}

