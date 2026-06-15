let currentRole = 'student';
function switchTab(role, el) {
    currentRole = role;
    document.querySelectorAll('.login-tab').forEach(function(t) { t.classList.remove('active'); });
    el.classList.add('active');
    hideMsg();
}
function doLogin() {
    var username = document.getElementById('username').value.trim();
    var password = document.getElementById('password').value.trim();
    var remember = document.getElementById('remember').checked;
    if (!username || !password) { showMsg('请输入账号和密码', 'danger'); return; }
    showMsg('正在登录...', 'info');
    fetch('/api/auth/login', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ username: username, password: password, role: currentRole === 'student' ? 'STUDENT' : 'ADMIN' })
    }).then(function(resp) { return resp.json(); }).then(function(result) {
        if (result.success) {
            localStorage.setItem('huawei_token', result.data.token);
            localStorage.setItem('huawei_user', JSON.stringify({ id: result.data.userId, name: result.data.name, role: result.data.role }));
            if (remember) { localStorage.setItem('huawei_remembered', JSON.stringify({ username: username, role: currentRole })); }
            else { localStorage.removeItem('huawei_remembered'); }
            showMsg('登录成功', 'success');
            setTimeout(function() {
                window.location.href = currentRole === 'student' ? 'student/dashboard.html' : 'admin/dashboard.html';
            }, 500);
        } else {
            showMsg(result.message || '登录失败', 'danger');
        }
    }).catch(function(err) {
        showMsg('网络错误，请检查后端服务', 'danger');
        console.error('Login error:', err);
    });
}
function showMsg(text, type) {
    var msg = document.getElementById('loginMsg');
    if (!msg) return;
    msg.style.display = 'block';
    msg.className = 'alert mt-3 alert-' + type;
    var icon = type === 'success' ? 'bi-check-circle-fill' : type === 'danger' ? 'bi-exclamation-triangle-fill' : 'bi-info-circle-fill';
    msg.innerHTML = '<i class="bi ' + icon + ' me-2"></i>' + text;
}
function hideMsg() {
    var msg = document.getElementById('loginMsg');
    if (msg) msg.style.display = 'none';
}
document.addEventListener('DOMContentLoaded', function() {
    var saved = localStorage.getItem('huawei_remembered');
    if (saved) {
        try {
            var d = JSON.parse(saved);
            document.getElementById('username').value = d.username;
            document.getElementById('remember').checked = true;
            currentRole = d.role || 'student';
        } catch(e) {}
    }
});