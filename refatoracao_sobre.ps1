$target2 = ".\sobre.html"
$content2 = Get-Content $target2 -Raw -Encoding UTF8

# Replace <html>
$content2 = $content2 -replace '(?i)<html>', '<html lang="pt-br">'

# Adicionar CSS no final do <style> (o mesmo usado em index.html)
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
        
        .sobre-hero-section { display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 40px; width: 100%; text-align: center; }
        .sobre-hero-section h1 { font-size: 72px; line-height: 1.2; margin: 0; }
        
        @media (max-width: 900px) {
            .main-header { flex-direction: column; padding: 20px; gap: 20px; }
            .main-nav ul { flex-wrap: wrap; justify-content: center; gap: 30px; }
            .sobre-hero-section h1 { font-size: 48px; }
        }
        @media (max-width: 480px) {
            .header-logo { font-size: 36px; }
            .main-nav a { font-size: 24px; }
            .main-nav ul { gap: 15px; }
            .sobre-hero-section h1 { font-size: 36px; }
            .ctartscen-d40ee016c332 { width: 100%; height: 350px; background-size: cover; background-position: center; }
        }
"@

$content2 = $content2 -replace '(?i)</style>', "`n$newCss`n    </style>"

# Substituir todo o HTML obsoleto por código semântico
$newBody = @"
<body>
    <!-- Cabeçalho Principal (Reuso da mesma estrutura para consistência) -->
    <header class="main-header">
        <a href="index.html" class="header-logo" aria-label="Logo João Pedro">João Pedro</a>
        <nav class="main-nav" aria-label="Menu principal">
            <ul>
                <li><a href="index.html">Início</a></li>
                <li><a href="sobre.html" aria-current="page">Sobre</a></li>
                <li><a href="#">Contato</a></li>
                <li><a href="#">Projetos</a></li>
            </ul>
        </nav>
    </header>

    <!-- Conteúdo Principal da página Sobre -->
    <main class="main-content">
        <section class="sobre-hero-section">
            <div style="width:156px; height:156px;" aria-hidden="true">
                <svg width="156" xmlns="http://www.w3.org/2000/svg" height="156" viewBox="1164 924 156 156">
                    <g style="fill:#000000">
                        <!-- Símbolo de Code </> existente na página sobre.html -->
                        <path d="M1268,1041L1307,1002L1268,963M1216,963L1177,1002L1216,1041" fill="none" style="stroke-width:10;stroke:#000000;stroke-opacity:1"></path>
                    </g>
                </svg>
            </div>
            
            <h1>Sobre</h1>

            <!-- Imagem de fundo exportada do Penpot reutilizando a classe que contém base64 -->
            <div class="ctartscen-d40ee016c332" role="img" aria-label="Foto de João Pedro ou arte de capa Sobre" style="border-radius: 8px;"></div>
        </section>
    </main>
</body>
"@

$content2 = $content2 -replace '(?si)<body>.*?</body>', $newBody

Set-Content -Path $target2 -Value $content2 -Encoding UTF8
