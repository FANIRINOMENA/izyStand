{extends file='page.tpl'}

{block name='page_content'}
<div class="izystand-hero">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <h1 class="hero-title">Le stand en bois intelligent</h1>
                <p class="hero-subtitle">Pensé pour simplifier vos événements</p>
                <p class="hero-description">
                    Dans un contexte où la mobilité, la simplicité d’usage et l’écoresponsabilité sont devenues essentielles, 
                    IZY STAND s’impose comme une solution innovante et durable. Conçu aussi bien pour les professionnels 
                    que pour les particuliers, ce stand en bois allie fonctionnalité, design et robustesse, 
                    tout en offrant une grande liberté d’utilisation.
                </p>
                
                <div class="navigation-menu">
                    <a href="#presentation" class="nav-btn">PRESENTATION</a>
                    <a href="#stands" class="nav-btn">STANDS</a>
                    <a href="#commander" class="nav-btn">COMMANDER</a>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="izystand-features">
    <div class="container">
        <div class="row">
            <div class="col-md-4 feature-item">
                <div class="feature-icon">
                    <img src="{$urls.img_url}izystand/compact-icon.png" alt="Compact">
                </div>
                <h3>COMPACT</h3>
                <p>Design compact pour une mobilité optimale</p>
            </div>
            <div class="col-md-4 feature-item">
                <div class="feature-icon">
                    <img src="{$urls.img_url}izystand/facile-icon.png" alt="Facile">
                </div>
                <h3>FACILE</h3>
                <p>Simplicité d'utilisation garantie</p>
            </div>
            <div class="col-md-4 feature-item">
                <div class="feature-icon">
                    <img src="{$urls.img_url}izystand/rapide-icon.png" alt="Rapide">
                </div>
                <h3>RAPIDE</h3>
                <p>Montage en quelques minutes</p>
            </div>
        </div>
    </div>
</div>

<section id="presentation" class="presentation-section">
    <div class="container">
        <h2>PRÉSENTATION</h2>
        {include file='module:izystand/views/templates/hook/displayHome.tpl'}
    </div>
</section>

<section id="galerie" class="gallery-section">
    <div class="container">
        <h2>GALERIE PHOTOS</h2>
        <div class="row gallery-grid">
            {for $i=1 to 3}
            <div class="col-md-4 gallery-item">
                <img src="{$urls.img_url}izystand/gallery{$i}.jpg" alt="IZY STAND Gallery {$i}">
            </div>
            {/for}
        </div>
    </div>
</section>

<section id="video" class="video-section">
    <div class="container">
        <h2>VIDÉO MONTAGE</h2>
        <div class="video-container">
            <video controls poster="{$urls.img_url}izystand/video-poster.jpg">
                <source src="{$urls.base_url}upload/izystand_assets/montage-video.mp4" type="video/mp4">
                Votre navigateur ne supporte pas la lecture de vidéos.
            </video>
        </div>
    </div>
</section>
{/block}