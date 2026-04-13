$target = "c:\Users\moryu\Downloads\Portfólio\index.html"
$content = Get-Content $target -Raw -Encoding UTF8

# Replace <html>
$content = $content -replace '(?i)<html>', '<html lang="pt-br">'

# CSS Adicional Responsivo e Semântico
$newCss = @"
        /* CSS Responsivo Adicionado (Acessibilidade + Semântica) */
        body { margin: 0; font-family: 'sourcesanspro', sans-serif; background: #FFFFFFFF; color: #000; display: flex; flex-direction: column; align-items: center; width: 100%; min-height: 100vh; overflow-x: hidden; }
        
        .main-header { background: #000000; width: 100%; display: flex; justify-content: space-between; align-items: center; padding: 20px 60px; box-sizing: border-box; }
        .header-logo { color: #fff; font-size: 50px; text-decoration: none; font-weight: 400; }
        .main-nav ul { list-style: none; display: flex; gap: 70px; margin: 0; padding: 0; }
        .main-nav a { color: #fff; font-size: 40px; text-decoration: none; transition: opacity 0.3s; }
        .main-nav a:hover { opacity: 0.8; }
        .main-nav a:focus { outline: 2px solid #fff; outline-offset: 4px; }
        
        .main-content { width: 100%; max-width: 1440px; padding: 50px 20px; box-sizing: border-box; display: flex; flex-direction: column; gap: 60px; }
        .hero-section { display: flex; flex-wrap: wrap; align-items: flex-start; justify-content: space-around; gap: 40px; width: 100%; }
        .hero-intro { display: flex; flex-direction: column; gap: 20px; font-size: 72px; line-height: 1.2; }
        .hero-title-group { display: flex; flex-direction: column; gap: 20px; }
        
        @media (max-width: 900px) {
            .main-header { flex-direction: column; padding: 20px; gap: 20px; }
            .main-nav ul { flex-wrap: wrap; justify-content: center; gap: 30px; }
            .hero-intro, .hero-title-group { font-size: 48px; text-align: center; }
            .hero-section { flex-direction: column; align-items: center; }
        }
        @media (max-width: 480px) {
            .header-logo { font-size: 36px; }
            .main-nav a { font-size: 24px; }
            .main-nav ul { gap: 15px; }
            .hero-intro, .hero-title-group { font-size: 36px; }
            .ctartscen-d3fb3abf5415 { width: 100%; height: 350px; }
        }
"@

$content = $content -replace '(?i)</style>', "`n$newCss`n    </style>"

# HTML Semântico
$newBody = @"
<body>
    <!-- Cabeçalho Principal Responsivo -->
    <header class="main-header">
        <a href="index.html" class="header-logo" aria-label="Logo João Pedro">João Pedro</a>
        <nav class="main-nav" aria-label="Menu principal">
            <ul>
                <li><a href="index.html">Início</a></li>
                <li><a href="sobre.html">Sobre</a></li>
                <li><a href="#">Contato</a></li>
                <li><a href="#">Projetos</a></li>
            </ul>
        </nav>
    </header>

    <!-- Conteúdo Principal -->
    <main class="main-content">
        <!-- Seção Hero (Apresentação Inicial) -->
        <section class="hero-section">
            <div class="hero-intro">
                <div style="width:130px; height:130px;">
                    <svg width="130" height="130" viewBox="781 1399.5 130 130" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                        <g style="fill:#000000">
                            <path d="M797.25,1448.25L846,1410.333251953125L894.75,1448.25L894.75,1507.8333740234375C894.75,1513.8165283203125,889.8997802734375,1518.666748046875,883.9166259765625,1518.666748046875L808.0833740234375,1518.666748046875C802.1002197265625,1518.666748046875,797.25,1513.8165283203125,797.25,1507.8333740234375Z" fill="none" stroke="#000000" stroke-width="20"></path>
                        </g>
                    </svg>
                </div>
                <h1>Oi tudo bom<br>Aaaa</h1>
            </div>

            <div class="hero-title-group">
                <h2>Olá eu sou o João</h2>
                <div class="ctartscen-d3fb3abf5415" role="img" aria-label="Imagem abstrata colorida do João"></div>
            </div>
        </section>
    </main>
</body>
"@

$content = $content -replace '(?si)<body>.*?</body>', $newBody

Set-Content -Path $target -Value $content -Encoding UTF8
