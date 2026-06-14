<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Do Campo à Mesa | Agro Sustentável e Transparência</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Montserrat:wght@700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <div class="accessibility-bar" role="complementary" aria-label="Ferramentas de Acessibilidade">
        <div class="container accessibility-container">
            <span class="accessibility-text">Acessibilidade:</span>
            <div class="accessibility-buttons">
                <button id="btn-font-decrease" aria-label="Diminuir tamanho do texto">A-</button>
                <button id="btn-font-increase" aria-label="Aumentar tamanho do texto">A+</button>
                <button id="btn-contrast" aria-label="Alternar alto contraste"><i class="fa-solid fa-circle-half-stroke"></i> Alto Contraste</button>
            </div>
        </div>
    </div>

    <header class="main-header">
        <div class="container header-container">
            <a href="#home" class="logo" aria-label="Do Campo à Mesa Home">
                <i class="fa-solid fa-seedling"></i> <span>Do Campo à Mesa</span>
            </a>
            <nav class="main-nav" aria-label="Navegação Principal">
                <ul class="nav-list">
                    <li><a href="#home" class="nav-link active">Início</a></li>
                    <li><a href="#jornada" class="nav-link">Nossa Jornada</a></li>
                    <li><a href="#diario" class="nav-link">Diário de Cultivo</a></li>
                    <li><a href="#contato" class="nav-link">Fale Conosco</a></li>
                </ul>
            </nav>
            <a href="#contato" class="cta-button header-cta">Faça uma Parceria</a>
        </div>
    </header>

    <main>
        <section id="home" class="hero-section" aria-label="Início">
            <div class="container hero-container">
                <div class="hero-content">
                    <span class="badge">Agricultura Consciente e Transparente</span>
                    <h1>Da nossa terra para a sua mesa: cultivando um amanhã mais verde.</h1>
                    <p>Conectamos você à verdadeira origem do seu alimento. Conheça o processo de cultivo focado na regeneração do solo, na biodiversidade e no respeito absoluto à natureza.</p>
                    <div class="hero-actions">
                        <a href="#jornada" class="cta-button">Conheça Nossa História</a>
                        <a href="#diario" class="cta-button button-secondary">Ver Diário de Cultivo</a>
                    </div>
                </div>
                <div class="hero-image-wrapper">
                    <img src="https://images.unsplash.com/photo-1593113598332-cd288d649433?auto=format&fit=crop&q=80&w=800" alt="Mãos de um agricultor segurando terra fértil com pequenos brotos verdes" class="hero-img">
                </div>
            </div>
        </section>

        <section class="pillars-section" aria-label="Nossos Pilares">
            <div class="container">
                <div class="grid-pillars">
                    <div class="pillar-card">
                        <div class="pillar-icon"><i class="fa-solid fa-location-dot"></i></div>
                        <h3>Origem Garantida</h3>
                        <p>Rastreabilidade total desde a semente até a entrega. Saiba exatamente quem cultivou seu alimento e o lote de origem de forma clara e 100% transparente.</p>
                    </div>
                    <div class="pillar-card">
                        <div class="pillar-icon"><i class="fa-solid fa-mound"></i></div>
                        <h3>Cuidado com o Solo</h3>
                        <p>Práticas de agricultura regenerativa que enriquecem a terra. Não usamos defensivos químicos agressivos, mantendo o ecossistema do solo vivo e saudável.</p>
                    </div>
                    <div class="pillar-card">
                        <div class="pillar-icon"><i class="fa-solid fa-clover"></i></div>
                        <h3>Respeito à Biodiversidade</h3>
                        <p>Produzimos em harmonia com a fauna e a flora locais. Nossas fazendas mantêm corredores ecológicos que preservam a vida silvestre e polinizadores.</p>
                    </div>
                </div>
            </div>
        </section>

        <section id="jornada" class="jornada-section" aria-label="Nossa Jornada">
            <div class="container jornada-container">
                <div class="jornada-image-wrapper">
                    <img src="https://images.unsplash.com/photo-1500937386664-56d1dfef3854?auto=format&fit=crop&q=80&w=800" alt="Família de produtores sorrindo em um campo de cultivo sustentável ao pôr do sol" class="jornada-img">
                </div>
                <div class="jornada-content">
                    <span class="section-title-badge">Quem Somos</span>
                    <h2>Alimentos puros gerados por mãos que respeitam o ecossistema</h2>
                    <p>Nossa história nasceu do desejo de reconectar as famílias urbanas à realidade do campo consciente. Longe dos processos industriais massivos, escolhemos o caminho da paciência, do manejo biológico e da rotação de culturas.</p>
                    <p>Cada trabalhador em nossa fazenda compartilha do compromisso de proteger o equilíbrio natural. O resultado dessa dedicação chega à sua mesa na forma de frescor, sabor autêntico e a certeza de que a terra continuará fértil para as próximas gerações.</p>
                </div>
            </div>
        </section>

        <section id="diario" class="diario-section" aria-label="Diário de Cultivo">
            <div class="container">
                <div class="section-header-center">
                    <span class="section-title-badge">Atualizações da Fazenda</span>
                    <h2>Diário de Cultivo</h2>
                    <p>Acompanhe o dia a dia, as épocas de colheita e o manejo prático de nossa produção sustentável.</p>
                </div>
                
                <div class="carousel-container">
                    <div class="carousel-track" id="carousel-track">
                        </div>
                    <div class="carousel-controls">
                        <button class="carousel-control-btn" id="prev-slide" aria-label="Slide anterior"><i class="fa-solid fa-chevron-left"></i></button>
                        <button class="carousel-control-btn" id="next-slide" aria-label="Próximo slide"><i class="fa-solid fa-chevron-right"></i></button>
                    </div>
                </div>
            </div>
        </section>

        <section class="faq-section" aria-label="Dúvidas Frequentes">
            <div class="container faq-container">
                <div class="section-header-center">
                    <span class="section-title-badge">Transparência Total</span>
                    <h2>Perguntas Frequentes</h2>
                    <p>Esclarecemos suas dúvidas sobre nossos métodos de produção e distribuição.</p>
                </div>
                <div class="accordion-wrapper" id="faq-accordion">
                    </div>
            </div>
        </section>

        <section id="contato" class="contato-section" aria-label="Fale Conosco">
            <div class="container contato-container">
                <div class="contato-info">
                    <h2>Vamos cultivar essa parceria?</h2>
                    <p>Seja você um consumidor consciente querendo saber mais, um chef de cozinha buscando ingredientes puros ou um distribuidor focado em sustentabilidade, estamos prontos para conversar.</p>
                    
                    <div class="contato-channels">
                        <div class="channel-item">
                            <i class="fa-solid fa-envelope"></i>
                            <div>
                                <h4>E-mail Direto</h4>
                                <p>contato@docampoamesa.com.br</p>
                            </div>
                        </div>
                        <div class="channel-item">
                            <i class="fa-solid fa-phone"></i>
                            <div>
                                <h4>Telefone / WhatsApp</h4>
                                <p>(11) 99876-5432</p>
                            </div>
                        </div>
                    </div>

                    <div class="social-links">
                        <h4>Siga nossa rotina no campo:</h4>
                        <div class="social-icons">
                            <a href="#" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a>
                            <a href="#" aria-label="YouTube"><i class="fa-brands fa-youtube"></i></a>
                            <a href="#" aria-label="LinkedIn"><i class="fa-brands fa-linkedin"></i></a>
                        </div>
                    </div>
                </div>

                <div class="contato-form-wrapper">
                    <form class="contato-form" id="form-contato">
                        <div class="form-group">
                            <label for="name">Seu Nome</label>
                            <input type="text" id="name" placeholder="Ex: Maria Silva" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Seu E-mail</label>
                            <input type="email" id="email" placeholder="Ex: maria@email.com" required>
                        </div>
                        <div class="form-group">
                            <label for="interest">Assunto de Interesse</label>
                            <select id="interest" required>
                                <option value="" disabled selected>Selecione uma opção</option>
                                <option value="consumidor">Consumidor Final / Dúvidas</option>
                                <option value="parceria">Parceria de Distribuição</option>
                                <option value="visita">Agendar Visita à Fazenda</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="message">Mensagem</label>
                            <textarea id="message" rows="5" placeholder="Como podemos ajudar você?" required></textarea>
                        </div>
                        <button type="submit" class="cta-button button-block">Enviar Mensagem</button>
                    </form>
                </div>
            </div>
        </section>
    </main>

    <footer class="main-footer">
        <div class="container footer-bottom">
            <p>&copy; 2026 Do Campo à Mesa - Agro Sustentável. Todos os direitos reservados.</p>
            <p>Cultivando alimentos com transparência, rastreabilidade e respeito à biodiversidade.</p>
        </div>
    </footer>

    <script src="script.js"></script>
</body>
</html>