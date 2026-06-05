$path = "d:\projop96\css\style.css"
$text = [IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

$regex = '(?s)(    height: 100vh;\r?\n):root \{.*?(?=\r?\n\.user-info span#user-display-name \{)'

$correctBlock = @"
    position: sticky;
    top: 0;
}
.sidebar .brand, .sidebar .nav-links li, .sidebar .user-info span#user-display-name, .sidebar .user-info small#user-role {
    color: #000000 !important;
}
.sidebar .nav-links li:hover {
    background: #f8fafc;
    color: #000000 !important;
}
.sidebar .nav-links li.active {
    background: #ffffff;
    color: #000000 !important;
    box-shadow: none;
}

.brand {
    font-size: 1.6rem;
    font-weight: 700;
    color: var(--primary-color);
    margin-bottom: 2.5rem;
    display: flex;
    align-items: center;
    gap: 0.8rem;
    letter-spacing: -0.5px;
}

.nav-links {
    list-style: none;
    flex-grow: 1;
    overflow-y: auto;
    margin-bottom: 1.5rem;
    padding-right: 5px;
}

.nav-links::-webkit-scrollbar {
    width: 4px;
}

.nav-links::-webkit-scrollbar-thumb {
    background: rgba(255, 255, 255, 0.1);
    border-radius: 10px;
}

.sidebar-scroll-hint {
    display: flex;
    justify-content: center;
    padding: 0.5rem;
    color: var(--primary-color);
    cursor: pointer;
    animation: bounce 2s infinite;
    margin-bottom: 1rem;
    transition: var(--transition);
}

.sidebar-scroll-hint:hover {
    color: #000000;
    transform: scale(1.2);
}

@keyframes bounce {
    0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
    40% {transform: translateY(-5px);}
    60% {transform: translateY(-3px);}
}

.nav-links li {
    padding: 1rem 1.2rem;
    margin-bottom: 0.6rem;
    border-radius: 12px;
    border: 1px solid #000000;
    background: #ffffff;
    cursor: pointer;
    transition: var(--transition);
    display: flex;
    align-items: center;
    gap: 1.2rem;
    color: #000000;
    font-weight: 600;
    font-size: 0.95rem;
}

.nav-links li:hover {
    background: #f8fafc;
    color: #000000 !important;
    transform: translateX(4px);
}

.nav-links li.active {
    background: #ffffff;
    color: #000000 !important;
    font-weight: 600;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
}

.nav-links li i {
    font-size: 1.2rem;
    width: 20px;
    text-align: center;
}

.user-profile {
    padding-top: 1.5rem;
    margin-top: auto;
    border-top: 1px solid var(--glass-border);
    background: #ffffff;
    border-radius: 16px;
    display: flex;
    flex-direction: column;
    gap: 0.8rem;
}

.user-info {
    display: flex;
    flex-direction: column;
    gap: 0.3rem;
}
"@

$newText = $text -replace $regex, "`$1$correctBlock"
[IO.File]::WriteAllText($path, $newText, [System.Text.Encoding]::UTF8)
Write-Output "Done"
