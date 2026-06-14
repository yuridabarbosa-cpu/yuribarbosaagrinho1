document.addEventListener('DOMContentLoaded', () => {
    
    // ==========================================================================
    // 1. DATA OBJECTS (CARROSSEL & ACORDEÃO)
    // ==========================================================================
    const diarioDados = [
        {
            data: "14 Junho, 2026",
            titulo: "Manejo Orgânico da Estação",
            descricao: "Implementamos hoje o novo sistema de rotação biológica de culturas, fortalecendo os nutrientes naturais do solo sem químicos.",
            imagem: "https://images.unsplash.com/photo-1464226184884-fa280b87c399?auto=format&fit=crop&q=80&w=600"
        },
        {
            data: "08 Junho, 2026",
            titulo: "Início da Colheita de Inverno",
            descricao: "Nossas primeiras colheitas frescas da temporada começaram. Produtos 100% rastreáveis prontos para distribuição imediata.",
            imagem: "https://images.unsplash.com/photo-1550989460-0adf9ea622e2?auto=format&fit=crop&q=80&w=600"
        },
        {
            data: "28 Maio, 2026",
            titulo: "Monitoramento de Polinizadores",
            descricao: "Registramos um aumento de 35% na presença de abelhas polinizadoras nativas após a expansão dos nossos corredores ecológicos.",
            imagem: "https://images.unsplash.com/photo-1473081556163-2a17de81fc97?auto=format&fit=crop&q=80&w=600"
        }
    ];

    const faqDados = [
        {
            pergunta: "Como funciona a rastreabilidade dos produtos?",
            resposta: "Cada lote distribuído possui um código de identificação exclusivo. Ao ser escaneado, ele exibe a data exata da colheita, o talhão onde foi cultivado e os testes biológicos de solo associados."
        },
        {
            pergunta: "Vocês utilizam algum tipo de pesticida?",
            resposta: "Utilizamos exclusivamente defensivos biológicos e manejo integrado de pragas (MIP). Defendemos o equilíbrio natural por meio de plantas companheiras e polinizadores benéficos, abolindo compostos químicos nocivos."
        },
        {
            pergunta: "Como restaurantes ou distribuidores podem fazer parcerias?",
            resposta: "Basta preencher o formulário em nossa seção de contato escolhendo a opção de Parceria de Distribuição. Nossa equipe de logística estruturada entrará em contato para definir cronogramas de entrega programada do campo direto para o seu estabelecimento."
        }
    ];

    // ==========================================================================
    // 2. RENDERIZAÇÃO COMPONENTES DINÂMICOS
    // ==========================================================================
    const carrosselTrilho = document.getElementById('carousel-track');
    if (carrosselTrilho) {
        diarioDados.forEach(item => {
            const slide = document.createElement('div');
            slide.classList.add('carousel-slide');
            slide.innerHTML = `
                <div class="slide-img-wrapper">
                    <img src="${item.imagem}" alt="${item.titulo}">
                </div>
                <div class="slide-body">
                    <span class="slide-meta"><i class="fa-regular fa-calendar"></i> ${item.data}</span>
                    <h4>${item.titulo}</h4>
                    <p>${item.descricao}</p>
                </div>
            `;
            carrosselTrilho.appendChild(slide);
        });
    }

    const acordeaoFaq = document.getElementById('faq-accordion');
    if (acordeaoFaq) {
        faqDados.forEach((item, indice) => {
            const itemAcordeao = document.createElement('div');
            itemAcordeao.classList.add('accordion-item');
            itemAcordeao.innerHTML = `
                <button class="accordion-header" aria-expanded="false" aria-controls="faq-answer-${indice}">
                    <span>${item.pergunta}</span>
                    <span class="accordion-icon"><i class="fa-solid fa-chevron-down"></i></span>
                </button>
                <div id="faq-answer-${indice}" class="accordion-content">
                    <div class="accordion-content-inner">
                        <p>${item.resposta}</p>
                    </div>
                </div>
            `;
            acordeaoFaq.appendChild(itemAcordeao);
        });
    }

    // ==========================================================================
    // 3. LÓGICA DO CARROSSEL FLUIDO
    // ==========================================================================
    const btnAnterior = document.getElementById('prev-slide');
    const btnProximo = document.getElementById('next-slide');
    let indiceSlideAtual = 0;

    function obterSlidesVisiveis() {
        if (window.innerWidth <= 768) return 1;
        if (window.innerWidth <= 1024) return 2;
        return 3;
    }

    function atualizarCarrossel() {
        if (!carrosselTrilho) return;
        const slides = document.querySelectorAll('.carousel-slide');
        const numSlidesVisiveis = obterSlidesVisiveis();
        const maxIndice = slides.length - numSlidesVisiveis;
        
        if (indiceSlideAtual > maxIndice) indiceSlideAtual = maxIndice;
        if (indiceSlideAtual < 0) indiceSlideAtual = 0;

        const larguraSlide = slides[0].getBoundingClientRect().width;
        const espacamento = 32; // Corresponde ao gap do CSS
        const deslocamento = indiceSlideAtual * (larguraSlide + espacamento);
        carrosselTrilho.style.transform = `translateX(-${deslocamento}px)`;
    }

    if (btnProximo && btnAnterior) {
        btnProximo.addEventListener('click', () => {
            const slides = document.querySelectorAll('.carousel-slide');
            if (indiceSlideAtual < slides.length - obterSlidesVisiveis()) {
                indiceSlideAtual++;
                atualizarCarrossel();
            }
        });

        btnAnterior.addEventListener('click', () => {
            if (indiceSlideAtual > 0) {
                indiceSlideAtual--;
                atualizarCarrossel();
            }
        });

        window.addEventListener('resize', atualizarCarrossel);
    }

    // ==========================================================================
    // 4. LÓGICA DO ACORDEÃO (FAQ)
    // ==========================================================================
    const botoesAcordeao = document.querySelectorAll('.accordion-header');
    botoesAcordeao.forEach(botao => {
        botao.addEventListener('click', () => {
            const itemPai = botao.parentElement;
            const conteudo = itemPai.querySelector('.accordion-content');
            const estaAtivo = itemPai.classList.contains('active');

            // Fecha todos os itens abertos
            document.querySelectorAll('.accordion-item').forEach(item => {
                item.classList.remove('active');
                item.querySelector('.accordion-content').style.maxHeight = null;
                item.querySelector('.accordion-header').setAttribute('aria-expanded', 'false');
            });

            if (!estaAtivo) {
                itemPai.classList.add('active');
                conteudo.style.maxHeight = conteudo.scrollHeight + "px";
                botao.setAttribute('aria-expanded', 'true');
            }
        });
    });

    // ==========================================================================
    // 5. ACESSIBILIDADE: TAMANHO DA FONTE E ALTO CONTRASTE
    // ==========================================================================
    let tamanhoFonteAtual = 16;
    const btnAumentarFonte = document.getElementById('btn-font-increase');
    const btnDiminuirFonte = document.getElementById('btn-font-decrease');
    const btnContraste = document.getElementById('btn-contrast');

    if (btnAumentarFonte && btnDiminuirFonte) {
        btnAumentarFonte.addEventListener('click', () => {
            if (tamanhoFonteAtual < 24) {
                tamanhoFonteAtual += 2;
                document.documentElement.style.fontSize = `${tamanhoFonteAtual}px`;
                atualizarCarrossel(); // Recalcula posições do carrossel caso quebre o layout
            }
        });

        btnDiminuirFonte.addEventListener('click', () => {
            if (tamanhoFonteAtual > 12) {
                tamanhoFonteAtual -= 2;
                document.documentElement.style.fontSize = `${tamanhoFonteAtual}px`;
                atualizarCarrossel();
            }
        });
    }

    if (btnContraste) {
        btnContraste.addEventListener('click', () => {
            document.body.classList.toggle('high-contrast');
        });
    }

    // ==========================================================================
    // 6. NAVEGAÇÃO ATIVA NO SCROLL E SUBMISSÃO DE FORMULÁRIO
    // ==========================================================================
    const secoes = document.querySelectorAll('section[id]');
    const linksNavegacao = document.querySelectorAll('.nav-link');

    window.addEventListener('scroll', () => {
        let posicaoScrollAtual = window.pageYOffset + 120;

        secoes.forEach(secao => {
            const topoSecao = secao.offsetTop;
            const alturaSecao = secao.offsetHeight;
            const idSecao = secao.getAttribute('id');

            if (posicaoScrollAtual >= topoSecao && posicaoScrollAtual < topoSecao + alturaSecao) {
                linksNavegacao.forEach(link => {
                    link.classList.remove('active');
                    if (link.getAttribute('href') === `#${idSecao}`) {
                        link.classList.add('active');
                    }
                });
            }
        });
    });

    const formContato = document.getElementById('form-contato');
    if (formContato) {
        formContato.addEventListener('submit', (e) => {
            e.preventDefault();
            alert('Obrigado pelo contato! Nossa equipe de especialistas do campo responderá sua mensagem em até 24 horas úteis.');
            formContato.reset();
        });
    }
});