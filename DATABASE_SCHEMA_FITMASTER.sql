-- ============================================================
-- FITMASTER PRO - SCRIPTS SQL COMPLETOS
-- Database: PostgreSQL 13+
-- ============================================================

-- ============================================================
-- 1. TABELA DE USUÁRIOS
-- ============================================================
CREATE TABLE IF NOT EXISTS usuarios (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(100) UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    data_nascimento DATE,
    sexo CHAR(1),
    altura_cm DECIMAL(5,2),
    peso_kg DECIMAL(5,2),
    telefone VARCHAR(20),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultimo_login TIMESTAMP,
    ativo BOOLEAN DEFAULT TRUE,
    tipo_usuario ENUM('aluno', 'profissional', 'admin'),
    
    -- Informações de Saúde
    patologias_ids UUID[],
    restricoes_gerais TEXT,
    alergias TEXT,
    medicacoes_em_uso TEXT,
    
    -- Preferências
    nivel_experiencia ENUM('iniciante', 'intermediario', 'avancado') DEFAULT 'iniciante',
    objetivo_principal VARCHAR(50),
    disponibilidade_dias_semana INT DEFAULT 3,
    
    CONSTRAINT email_valido CHECK (email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}$')
);

CREATE INDEX idx_usuarios_email ON usuarios(email);
CREATE INDEX idx_usuarios_tipo ON usuarios(tipo_usuario);

-- ============================================================
-- 2. TABELA DE PROFISSIONAIS DE EDUCAÇÃO FÍSICA
-- ============================================================
CREATE TABLE IF NOT EXISTS profissionais (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL UNIQUE REFERENCES usuarios(id),
    cref_numero VARCHAR(50) UNIQUE NOT NULL,
    formacao TEXT,
    especializacoes VARCHAR(100)[],
    bio TEXT,
    foto_url VARCHAR(500),
    
    -- Disponibilidade
    horario_inicio TIME,
    horario_fim TIME,
    dias_atendimento VARCHAR(10)[],
    
    -- Financeiro
    valor_sessao_individual DECIMAL(10,2),
    valor_avaliacao DECIMAL(10,2),
    
    -- Avaliações
    nota_media DECIMAL(3,2),
    numero_avaliacoes INT DEFAULT 0,
    
    -- Dados Profissionais
    usuarios_vinculados_count INT DEFAULT 0,
    ativo BOOLEAN DEFAULT TRUE,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_profissionais_cref ON profissionais(cref_numero);

-- ============================================================
-- 3. TABELA DE VINCULAÇÃO USUÁRIO-PROFISSIONAL
-- ============================================================
CREATE TABLE IF NOT EXISTS vinculacao_usuario_profissional (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    profissional_id UUID NOT NULL REFERENCES profissionais(id),
    data_vinculacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_fim TIMESTAMP,
    observacoes TEXT,
    ativo BOOLEAN DEFAULT TRUE,
    
    UNIQUE(usuario_id, profissional_id)
);

-- ============================================================
-- 4. TABELA DE PATOLOGIAS
-- ============================================================
CREATE TABLE IF NOT EXISTS patologias (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(200) NOT NULL UNIQUE,
    descricao_clinica TEXT NOT NULL,
    sinonimos VARCHAR(200)[],
    
    -- Informações Anatômicas
    area_afetada_primaria VARCHAR(100),
    areas_afetadas_secundarias VARCHAR(100)[],
    
    -- Sintomas
    sintomas_principais VARCHAR(100)[],
    sintomas_secundarios VARCHAR(100)[],
    
    -- Classificação Médica
    codigo_icd10 VARCHAR(10),
    codigo_icd11 VARCHAR(10),
    severidade ENUM('baixa', 'media', 'alta', 'critica') DEFAULT 'media',
    
    -- Restrições de Exercício
    exercicios_proibidos_ids UUID[],
    exercicios_recomendados_ids UUID[],
    descricao_restricoes TEXT,
    
    -- Recomendações
    recomendacao_medica TEXT,
    necessario_acompanhamento_profissional BOOLEAN DEFAULT FALSE,
    especialidade_requerida VARCHAR(100),
    
    -- Fontes Científicas
    fontes_estudo TEXT[],
    
    -- Mídia
    imagem_anatomia_url VARCHAR(500),
    video_explicativo_url VARCHAR(500),
    
    -- Metadados
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    revisado_por_medico BOOLEAN DEFAULT FALSE
);

CREATE INDEX idx_patologias_icd10 ON patologias(codigo_icd10);
CREATE INDEX idx_patologias_severidade ON patologias(severidade);

-- ============================================================
-- 5. TABELA DE EXERCÍCIOS
-- ============================================================
CREATE TABLE IF NOT EXISTS exercicios (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(150) NOT NULL UNIQUE,
    descricao_portuguesa TEXT,
    descricao_inglesa TEXT,
    descricao_espanhola TEXT,
    
    -- Classificação Muscular
    grupo_muscular_primario VARCHAR(50) NOT NULL,
    grupos_musculares_secundarios VARCHAR(50)[],
    
    -- Dificuldade e Experiência
    nivel_dificuldade ENUM('iniciante', 'intermediario', 'avancado') DEFAULT 'intermediario',
    experiencia_minima_meses INT DEFAULT 0,
    
    -- Equipamento
    equipamentos_necessarios VARCHAR(100)[],
    equipamentos_alternativos VARCHAR(100)[],
    requer_espacao_minimo BOOLEAN DEFAULT FALSE,
    
    -- Técnica de Execução
    descricao_tecnica_detalhada TEXT NOT NULL,
    passos_execucao TEXT[],
    erros_comuns TEXT[],
    dicas_seguranca TEXT,
    tempo_execucao_segundos INT,
    
    -- Prescrição Padrão
    series_recomendadas INT DEFAULT 3,
    repeticoes_minimas INT DEFAULT 8,
    repeticoes_maximas INT DEFAULT 12,
    tempo_descanso_minimo INT DEFAULT 60,
    tempo_descanso_maximo INT DEFAULT 90,
    tempo_sob_tensao_segundos INT,
    
    -- Cálculo de Carga
    permite_carga_livre BOOLEAN DEFAULT TRUE,
    calculo_carga_formula VARCHAR(100),
    percentual_1rm_iniciante DECIMAL(3,2),
    percentual_1rm_intermediario DECIMAL(3,2),
    percentual_1rm_avancado DECIMAL(3,2),
    
    -- Restrições e Incompatibilidades
    patologias_incompativeis_ids UUID[],
    restricoes_fisicas TEXT[],
    restricoes_articulares VARCHAR(100)[],
    
    -- Alternativas e Variações
    exercicios_alternativos_ids UUID[],
    variações VARCHAR(200)[],
    
    -- Mídia e Recursos
    video_demonstracao_url VARCHAR(500),
    video_com_libras_url VARCHAR(500),
    imagem_anatomia_url VARCHAR(500),
    
    -- Metadados Científicos
    fontes_estudo TEXT[],
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    validado_profissional BOOLEAN DEFAULT FALSE,
    
    CONSTRAINT repeticoes_validas CHECK (repeticoes_minimas < repeticoes_maximas)
);

CREATE INDEX idx_exercicios_grupo_muscular ON exercicios(grupo_muscular_primario);
CREATE INDEX idx_exercicios_dificuldade ON exercicios(nivel_dificuldade);

-- ============================================================
-- 6. TABELA DE MÉTODOS DE TREINAMENTO
-- ============================================================
CREATE TABLE IF NOT EXISTS metodos_treinamento (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao_detalhada TEXT NOT NULL,
    descricao_curta VARCHAR(300),
    
    -- Técnica
    estrutura_tecnica TEXT,
    numero_series_recomendado INT,
    volume_total_recomendado INT, -- por músculo/semana
    frequencia_ideal_semana DECIMAL(2,1),
    duracao_sessao_minutos INT,
    
    -- Classificação
    nivel_experiencia ENUM('iniciante', 'intermediario', 'avancado'),
    tipo_meta ENUM('forca', 'hipertrofia', 'resistencia', 'emagrecimento', 'funcional')[],
    
    -- Compatibilidade
    indicado_para VARCHAR(100)[],
    contraindicado_para VARCHAR(100)[],
    
    -- Progressão
    sugestao_progressao TEXT,
    tempo_minimo_aplicacao_semanas INT,
    tempo_maximo_aplicacao_semanas INT,
    
    -- Referências Científicas
    fontes_estudo TEXT[],
    ano_desenvolvimento INT,
    autor_original VARCHAR(200),
    
    -- Exemplos e Recursos
    exemplo_programa_json JSONB,
    video_explicacao_url VARCHAR(500),
    
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- 7. TABELA DE TREINOS (Planos Pessoais)
-- ============================================================
CREATE TABLE IF NOT EXISTS treinos (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    profissional_id UUID REFERENCES profissionais(id),
    
    -- Identificação
    nome_treino VARCHAR(150) NOT NULL,
    descricao TEXT,
    
    -- Período
    data_inicio DATE NOT NULL,
    data_fim DATE,
    semanas_total INT,
    
    -- Estrutura
    dias_por_semana INT NOT NULL,
    dias_semana VARCHAR(20)[] NOT NULL,
    duracao_estimada_minutos INT,
    
    -- Objetivo e Método
    objetivo_principal ENUM('forca', 'hipertrofia', 'resistencia', 'emagrecimento', 'reabilitacao'),
    metodo_treinamento_id UUID REFERENCES metodos_treinamento(id),
    
    -- Estrutura do Treino (JSON para flexibilidade)
    -- Estrutura: {
    --   "dia_A": [{"exercicio_id": "...", "series": 4, "reps": "8-10", "carga": "70%"}],
    --   "dia_B": [...],
    --   ...
    -- }
    estrutura_treino JSONB NOT NULL,
    
    -- Notas
    notas_do_profissional TEXT,
    observacoes_especiais TEXT,
    
    -- Histórico
    versao INT DEFAULT 1,
    historico_alteracoes JSONB[],
    
    -- Status
    ativo BOOLEAN DEFAULT TRUE,
    publicado BOOLEAN DEFAULT FALSE,
    
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_treinos_usuario ON treinos(usuario_id);
CREATE INDEX idx_treinos_profissional ON treinos(profissional_id);

-- ============================================================
-- 8. TABELA DE HISTÓRICO DE TREINOS (Registro de Execução)
-- ============================================================
CREATE TABLE IF NOT EXISTS historico_treinos (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    treino_id UUID REFERENCES treinos(id),
    
    -- Data e Hora
    data_execucao DATE NOT NULL,
    hora_inicio TIME,
    hora_fim TIME,
    duracao_minutos INT,
    
    -- Exercícios Executados
    -- Estrutura: [{
    --   "exercicio_id": "...",
    --   "nome": "Supino",
    --   "series_realizadas": [
    --     {"reps": 10, "carga": 80, "tempo_descansó": 65},
    --     {"reps": 9, "carga": 85, "tempo_descanso": 75}
    --   ],
    --   "tempo_total_segundos": 240,
    --   "nota": "Ótima execução"
    -- }]
    exercicios_realizados JSONB[] NOT NULL,
    
    -- Avaliação Subjetiva
    intensidade_percebida ENUM('leve', 'moderada', 'intensa', 'maxima'),
    energia_inicial ENUM('muito_baixa', 'baixa', 'normal', 'alta', 'muito_alta'),
    energia_final ENUM('muito_baixa', 'baixa', 'normal', 'alta', 'muito_alta'),
    disposicao DECIMAL(1,0), -- 1-10
    humor DECIMAL(1,0), -- 1-10
    qualidade_sono_noite_anterior DECIMAL(1,0), -- 1-10
    
    -- Observações
    observacoes_gerais TEXT,
    lesoes_ou_desconfortos TEXT,
    feedback_ao_profissional TEXT,
    
    -- Dados de Saúde
    frequencia_cardiaca_repouso INT,
    frequencia_cardiaca_maxima INT,
    pressao_arterial VARCHAR(20),
    
    -- Sincronização
    sincronizado_em TIMESTAMP,
    
    data_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_historico_usuario ON historico_treinos(usuario_id);
CREATE INDEX idx_historico_data ON historico_treinos(data_execucao);

-- ============================================================
-- 9. TABELA DE AVALIAÇÕES FÍSICAS
-- ============================================================
CREATE TABLE IF NOT EXISTS avaliacoes_fisicas (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    profissional_id UUID REFERENCES profissionais(id),
    
    -- Data
    data_avaliacao DATE NOT NULL,
    
    -- Medidas Antropométricas
    peso_kg DECIMAL(5,2),
    altura_cm DECIMAL(5,2),
    imc DECIMAL(4,2),
    percentual_gordura_corporal DECIMAL(5,2),
    
    -- Medidas de Circunferências
    cintura_cm DECIMAL(5,2),
    quadril_cm DECIMAL(5,2),
    peitoral_cm DECIMAL(5,2),
    braco_cm DECIMAL(5,2),
    antebraco_cm DECIMAL(5,2),
    coxa_cm DECIMAL(5,2),
    panturrilha_cm DECIMAL(5,2),
    
    -- Testes de Força
    teste_1rm_supino_kg DECIMAL(5,2),
    teste_1rm_agachamento_kg DECIMAL(5,2),
    teste_1rm_rosca_kg DECIMAL(5,2),
    
    -- Testes Funcionais
    teste_flexoes_repeticoes INT,
    teste_abdominal_repeticoes INT,
    teste_flexibilidade_cm DECIMAL(5,2),
    teste_resistencia_cardiaca_metros INT,
    
    -- Observações
    observacoes_profissional TEXT,
    recomendacoes TEXT,
    
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_avaliacoes_usuario ON avaliacoes_fisicas(usuario_id);

-- ============================================================
-- 10. TABELA DE ALERTAS E RESTRIÇÕES PERSONALIZADAS
-- ============================================================
CREATE TABLE IF NOT EXISTS alertas_restricoes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    patologia_id UUID REFERENCES patologias(id),
    exercicio_id UUID REFERENCES exercicios(id),
    
    -- Tipo de Alerta
    tipo ENUM('proibido', 'cuidado', 'recomendado', 'obrigatorio_supervisao') DEFAULT 'cuidado',
    severidade ENUM('info', 'aviso', 'critico') DEFAULT 'info',
    
    -- Mensagem
    titulo VARCHAR(150) NOT NULL,
    mensagem_detalhada TEXT NOT NULL,
    motivo_tecnico TEXT,
    
    -- Recomendação
    exercicio_alternativo_recomendado_id UUID REFERENCES exercicios(id),
    modificacoes_necessarias TEXT,
    
    -- Status
    ativo BOOLEAN DEFAULT TRUE,
    lido BOOLEAN DEFAULT FALSE,
    data_leitura TIMESTAMP,
    
    -- Metadados
    criado_por_sistema BOOLEAN DEFAULT TRUE,
    criado_por_profissional_id UUID,
    
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_expiracao TIMESTAMP
);

CREATE INDEX idx_alertas_usuario ON alertas_restricoes(usuario_id);

-- ============================================================
-- 11. TABELA DE PROGRESSÃO DE TREINO
-- ============================================================
CREATE TABLE IF NOT EXISTS progressao_treino (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    exercicio_id UUID NOT NULL REFERENCES exercicios(id),
    
    -- Histórico de Cargas
    -- Estrutura: [
    --   {"data": "2024-01-01", "carga_kg": 50, "reps": 10, "series": 3},
    --   {"data": "2024-01-08", "carga_kg": 52, "reps": 10, "series": 3},
    -- ]
    historico_cargas JSONB[],
    
    -- Estatísticas
    carga_minima_registrada DECIMAL(6,2),
    carga_maxima_registrada DECIMAL(6,2),
    carga_media_ultimas_4_semanas DECIMAL(6,2),
    
    -- Melhorias
    aumento_percentual_3_meses DECIMAL(5,2),
    aumento_percentual_6_meses DECIMAL(5,2),
    
    -- Recomendações
    proximo_aumento_sugerido DECIMAL(6,2),
    data_proximo_aumento_estimada DATE,
    
    ultima_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- 12. TABELA DE FEEDBACK E AVALIAÇÕES
-- ============================================================
CREATE TABLE IF NOT EXISTS feedbacks_usuario (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    profissional_id UUID REFERENCES profissionais(id),
    
    -- Feedback
    nota_geral DECIMAL(3,2),
    comentario TEXT,
    
    -- Aspectos Avaliados
    nota_atendimento DECIMAL(3,2),
    nota_conhecimento DECIMAL(3,2),
    nota_paciencia DECIMAL(3,2),
    nota_resultados DECIMAL(3,2),
    
    -- Dados
    data_feedback TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- 13. TABELA DE NOTIFICAÇÕES
-- ============================================================
CREATE TABLE IF NOT EXISTS notificacoes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    
    -- Conteúdo
    tipo ENUM('alerta_seguranca', 'lembretes_treino', 'progresso', 'mensagem_profissional', 'sistema'),
    titulo VARCHAR(150) NOT NULL,
    mensagem TEXT NOT NULL,
    acao_url VARCHAR(500),
    
    -- Status
    lida BOOLEAN DEFAULT FALSE,
    data_leitura TIMESTAMP,
    
    -- Metadados
    prioridade ENUM('baixa', 'normal', 'alta', 'critica') DEFAULT 'normal',
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_expiracao TIMESTAMP
);

-- ============================================================
-- 14. TABELA DE CONVERSAS COM IA
-- ============================================================
CREATE TABLE IF NOT EXISTS conversas_ia (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    
    -- Contexto
    topico VARCHAR(100),
    objetivo VARCHAR(200),
    
    -- Mensagens
    -- Estrutura: [
    --   {"role": "usuario", "conteudo": "...", "timestamp": "..."},
    --   {"role": "assistente", "conteudo": "...", "timestamp": "..."}
    -- ]
    historico_mensagens JSONB[] NOT NULL,
    
    -- Recomendações Geradas
    recomendacoes_ia JSONB,
    
    -- Status
    ativa BOOLEAN DEFAULT TRUE,
    
    data_inicio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_conclusao TIMESTAMP
);

-- ============================================================
-- VIEWS ÚTEIS
-- ============================================================

-- View: Usuários com suas patologias
CREATE OR REPLACE VIEW v_usuarios_patologias AS
SELECT 
    u.id,
    u.nome,
    u.email,
    p.nome AS patologia,
    p.severidade
FROM usuarios u
LEFT JOIN patologias p ON p.id = ANY(u.patologias_ids)
WHERE u.ativo = TRUE;

-- View: Exercícios recomendados por patologia
CREATE OR REPLACE VIEW v_exercicios_por_patologia AS
SELECT 
    p.nome AS patologia,
    e.nome AS exercicio,
    e.nivel_dificuldade
FROM patologias p
LEFT JOIN exercicios e ON e.id = ANY(p.exercicios_recomendados_ids)
WHERE p.severidade != 'critica';

-- View: Progressão mensal do usuário
CREATE OR REPLACE VIEW v_progressao_usuarios AS
SELECT 
    u.id,
    u.nome,
    COUNT(DISTINCT h.data_execucao) AS treinos_realizados_mes,
    AVG(h.duracao_minutos) AS duracao_media_minutos,
    MAX(h.data_execucao) AS ultimo_treino
FROM usuarios u
LEFT JOIN historico_treinos h ON h.usuario_id = u.id
    AND h.data_execucao >= CURRENT_DATE - INTERVAL '30 days'
WHERE u.ativo = TRUE
GROUP BY u.id, u.nome;

-- ============================================================
-- INSERÇÃO DE DADOS DE EXEMPLO
-- ============================================================

-- Inserir Patologias Comuns
INSERT INTO patologias (nome, descricao_clinica, codigo_icd10, severidade, necessario_acompanhamento_profissional)
VALUES 
    ('Hérnia de Disco Intervertebral', 'Protrusão do núcleo pulposo através do anel fibroso da coluna vertebral', 'M51', 'alta', TRUE),
    ('Artrose de Joelho', 'Degeneração da cartilagem articular do joelho', 'M17', 'media', FALSE),
    ('Tendinite do Manguito Rotador', 'Inflamação dos tendões do ombro', 'M75', 'media', TRUE),
    ('Diabetes Mellitus Tipo 2', 'Desordem metabólica caracterizada por hiperglicemia crônica', 'E11', 'alta', TRUE),
    ('Hipertensão Arterial', 'Pressão arterial sistematicamente elevada', 'I10', 'media', TRUE),
    ('Osteoporose', 'Diminuição da densidade mineral óssea', 'M81', 'media', FALSE),
    ('Lesão de Menisco', 'Ruptura do menisco do joelho', 'S83', 'media', TRUE),
    ('Epicondilite Lateral', 'Inflamação dos tendões no cotovelo', 'M06', 'baixa', FALSE),
    ('Síndrome do Impacto Subacromial', 'Compressão dos tendões do ombro', 'M75.4', 'media', TRUE),
    ('Cifose Torácica Excessiva', 'Curvatura aumentada da coluna torácica', 'M40.0', 'media', FALSE);

-- Inserir Exercícios Básicos
INSERT INTO exercicios (
    nome, 
    grupo_muscular_primario, 
    nivel_dificuldade,
    descricao_tecnica_detalhada,
    dicas_seguranca,
    series_recomendadas,
    repeticoes_minimas,
    repeticoes_maximas,
    percentual_1rm_iniciante,
    percentual_1rm_intermediario,
    percentual_1rm_avancado
)
VALUES 
    ('Supino Reto',
     'Peito',
     'intermediario',
     'Deite-se no banco inclinado a 0 graus. Pegue a barra com as mãos afastadas na largura dos ombros. Abaixe a barra até tocar o peitoral. Empurre até voltar à posição inicial.',
     'Mantenha sempre controle da barra. Não pule a barra no final da repetição. Não arqueia a coluna excessivamente.',
     4,
     8,
     10,
     0.60,
     0.75,
     0.85),
     
    ('Agachamento Livre',
     'Pernas',
     'intermediario',
     'Em pé, pés afastados na largura dos ombros. Barra apoiada nas costas. Desça flexionando joelhos e quadril até 90 graus. Suba voltando à posição inicial mantendo o tronco ereto.',
     'Mantenha os joelhos apontando para fora. Não deixe os joelhos caírem para dentro. Evite descidas muito profundas se iniciante.',
     4,
     8,
     12,
     0.50,
     0.70,
     0.85),
     
    ('Rosca Direta (Barra)',
     'Braço',
     'iniciante',
     'Em pé, barra na altura da cintura com cotovelos fixos ao corpo. Levante a barra até a altura do ombro. Abaixe controladamente até a posição inicial.',
     'Não balanço o corpo. Cotovelos devem permanecer fixos e próximos ao tronco o tempo todo. Controle a descida da barra.',
     3,
     10,
     12,
     0.40,
     0.60,
     0.75),
     
    ('Leg Press',
     'Pernas',
     'iniciante',
     'Sentado na máquina, pés apoiados na plataforma na largura dos ombros. Empurre a plataforma estendendo as pernas sem bloquear completamente os joelhos. Retorne controladamente.',
     'Não estenda completamente os joelhos no final do movimento. Pés devem ficar apoiados completamente na plataforma. Joelhos não devem passar da linha dos pés.',
     4,
     10,
     15,
     0.80,
     0.90,
     1.00),
     
    ('Puxada Frontal',
     'Costas',
     'intermediario',
     'Sentado na máquina de puxada. Barra acima da cabeça. Puxe a barra até abaixo do queixo. Retorne controladamente até a posição inicial com os braços estendidos.',
     'Não deixe os cotovelos saírem muito para os lados. Mantenha a postura ereta. Não balance o corpo.',
     4,
     8,
     12,
     0.50,
     0.65,
     0.80);

-- ============================================================
-- FIM DOS SCRIPTS SQL
-- ============================================================
