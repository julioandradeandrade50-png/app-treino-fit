import React, { useState } from 'react';
import { Volume2, MessageCircle, Settings, Home, Users, TrendingUp, Menu, X, AlertCircle } from 'lucide-react';

export default function FitMasterPro() {
  const [currentPage, setCurrentPage] = useState('home');
  const [studentName, setStudentName] = useState('João Silva');
  const [trainerName, setTrainerName] = useState('Prof. Carlos');
  const [selectedExercise, setSelectedExercise] = useState(null);
  const [sidebarOpen, setSidebarOpen] = useState(false);
  const [accessibility, setAccessibility] = useState({ audioON: true, textON: true, highContrast: false });

  // Banco de dados de exercícios
  const exercises = [
    {
      id: 1,
      name: 'Supino Reto',
      muscleGroup: 'Peito',
      difficulty: 'Intermediário',
      videoDescription: '🎥 Técnica: Deite-se no banco. Pegue a barra com as mãos afastadas na largura dos ombros.',
      seriesDefault: 4,
      repsDefault: '8-10',
      weightTip: 'Comece com 70% do seu 1RM (Repetição Máxima)',
      restrictions: 'Cuidado com ombros. Não recomendado para lesões de manguito rotador.',
      pathologies: ['Lesão de ombro', 'Tendinite', 'Artrose']
    },
    {
      id: 2,
      name: 'Agachamento Livre',
      muscleGroup: 'Pernas',
      difficulty: 'Intermediário',
      videoDescription: '🎥 Técnica: Pés afastados na largura dos ombros. Desça como se fosse sentar até 90 graus.',
      seriesDefault: 4,
      repsDefault: '10-12',
      weightTip: 'Comece com 60% do seu 1RM',
      restrictions: 'Articulações do joelho. Não recomendado para problemas de joelho severos.',
      pathologies: ['Osteoartrite de joelho', 'Lesão de menisco', 'Tendinite patelar']
    },
    {
      id: 3,
      name: 'Rosca Direta (Barra)',
      muscleGroup: 'Braço',
      difficulty: 'Iniciante',
      videoDescription: '🎥 Técnica: Em pé, levante a barra até a altura do ombro mantendo cotovelos fixos.',
      seriesDefault: 3,
      repsDefault: '10-12',
      weightTip: 'Comece com 50% do seu 1RM',
      restrictions: 'Cotovelo. Cuidado com tendinite',
      pathologies: ['Epicondilite', 'Bursite', 'Tendinite de cotovelo']
    },
    {
      id: 4,
      name: 'Leg Press',
      muscleGroup: 'Pernas',
      difficulty: 'Iniciante',
      videoDescription: '🎥 Técnica: Sentado, pés apoiados. Estenda as pernas sem travar completamente os joelhos.',
      seriesDefault: 4,
      repsDefault: '10-15',
      weightTip: 'Máquina segura - comece com 80% do seu 1RM',
      restrictions: 'Joelhos, coluna lombar',
      pathologies: ['Problema lombar', 'Hernias discais', 'Osteoartrite']
    }
  ];

  // Banco de patologias
  const pathologies = [
    {
      name: 'Hérnia de Disco',
      affectedAreas: ['Coluna Lombar', 'Coluna Cervical'],
      restrictions: ['Agachamentos profundos', 'Supino declinado', 'Flexão de tronco'],
      recommendedExercises: ['Leg Press', 'Puxada frontal', 'Exercícios isométricos'],
      severity: 'Alta'
    },
    {
      name: 'Artrose de Joelho',
      affectedAreas: ['Joelho'],
      restrictions: ['Agachamento profundo', 'Corrida', 'Impactos'],
      recommendedExercises: ['Leg Press', 'Cadeira extensora', 'Piscina'],
      severity: 'Média'
    },
    {
      name: 'Tendinite de Ombro',
      affectedAreas: ['Ombro'],
      restrictions: ['Supino', 'Desenvolvimento', 'Rosca Inversa'],
      recommendedExercises: ['Exercícios de mobilidade', 'Puxada frontal leve'],
      severity: 'Média'
    },
    {
      name: 'Diabetes Tipo 2',
      affectedAreas: ['Sistêmico'],
      restrictions: ['Exercícios muito intensos sem acompanhamento médico'],
      recommendedExercises: ['Caminhada', 'Musculação moderada', 'Aeróbico'],
      severity: 'Alta'
    }
  ];

  const trainingMethods = [
    { name: 'Série Tradicional', description: 'Série x Repetições com descanso fixo' },
    { name: 'Drop Set', description: 'Reduz peso e continua série até falha' },
    { name: 'Supersérie', description: 'Dois exercícios consecutivos sem descanso' },
    { name: 'Treino em Circuito', description: 'Exercícios consecutivos com pausa ao final' },
    { name: 'Pirâmide', description: 'Aumenta peso e diminui repetições progressivamente' }
  ];

  // Funções de acessibilidade
  const speakText = (text) => {
    if (accessibility.audioON && 'speechSynthesis' in window) {
      const utterance = new SpeechSynthesisUtterance(text);
      utterance.lang = 'pt-BR';
      window.speechSynthesis.cancel();
      window.speechSynthesis.speak(utterance);
    }
  };

  // Componente: Home
  const HomePage = () => (
    <div className="space-y-6">
      {/* Card Principal */}
      <div className="bg-gradient-to-r from-orange-500 to-orange-600 rounded-lg p-6 text-white shadow-lg">
        <h1 className="text-3xl font-bold mb-2">Bem-vindo, {studentName}!</h1>
        <p className="text-orange-100">Vamos começar seu treino de hoje 💪</p>
        {trainerName && (
          <p className="text-sm text-orange-100 mt-2">Profissional: {trainerName}</p>
        )}
      </div>

      {/* Atalhos Rápidos */}
      <div className="grid grid-cols-2 gap-4">
        <div 
          onClick={() => {
            speakText('Ir para lista de exercícios');
            setCurrentPage('exercises');
          }}
          className="bg-gray-800 rounded-lg p-4 cursor-pointer hover:bg-orange-500 transition text-white"
        >
          <TrendingUp className="w-8 h-8 mb-2" />
          <p className="font-bold">Exercícios</p>
          <p className="text-xs text-gray-300">Ver treinos</p>
        </div>

        <div 
          onClick={() => {
            speakText('Ir para patologias');
            setCurrentPage('pathologies');
          }}
          className="bg-gray-800 rounded-lg p-4 cursor-pointer hover:bg-orange-500 transition text-white"
        >
          <AlertCircle className="w-8 h-8 mb-2" />
          <p className="font-bold">Patologias</p>
          <p className="text-xs text-gray-300">Restrições</p>
        </div>

        <div 
          onClick={() => {
            speakText('Ir para métodos de treinamento');
            setCurrentPage('methods');
          }}
          className="bg-gray-800 rounded-lg p-4 cursor-pointer hover:bg-orange-500 transition text-white"
        >
          <Users className="w-8 h-8 mb-2" />
          <p className="font-bold">Métodos</p>
          <p className="text-xs text-gray-300">Técnicas avançadas</p>
        </div>

        <div 
          onClick={() => {
            speakText('Ir para minhas configurações');
            setCurrentPage('settings');
          }}
          className="bg-gray-800 rounded-lg p-4 cursor-pointer hover:bg-orange-500 transition text-white"
        >
          <Settings className="w-8 h-8 mb-2" />
          <p className="font-bold">Ajustes</p>
          <p className="text-xs text-gray-300">Preferências</p>
        </div>
      </div>

      {/* Dica do Dia */}
      <div className="bg-gray-900 border-l-4 border-orange-500 p-4 rounded text-white">
        <p className="font-bold text-orange-500 mb-1">💡 Dica do IA Coach:</p>
        <p className="text-sm">
          "Antes de qualquer treino, sempre execute 5-10 minutos de aquecimento. Isso aumenta a circulação sanguínea e reduz risco de lesões!"
        </p>
      </div>
    </div>
  );

  // Componente: Exercícios
  const ExercisesPage = () => (
    <div className="space-y-4">
      <h2 className="text-2xl font-bold text-white mb-4">Banco de Exercícios</h2>
      {exercises.map((exercise) => (
        <div
          key={exercise.id}
          onClick={() => {
            setSelectedExercise(exercise);
            speakText(`Selecionado: ${exercise.name}`);
          }}
          className="bg-gray-800 p-4 rounded-lg cursor-pointer hover:bg-orange-500 transition text-white"
        >
          <div className="flex justify-between items-start">
            <div>
              <h3 className="font-bold text-lg">{exercise.name}</h3>
              <p className="text-sm text-gray-300">Grupo: {exercise.muscleGroup}</p>
              <p className="text-xs text-orange-400">Dificuldade: {exercise.difficulty}</p>
            </div>
            <span className="text-xs bg-orange-600 px-2 py-1 rounded">{exercise.seriesDefault}x{exercise.repsDefault}</span>
          </div>
        </div>
      ))}

      {selectedExercise && (
        <div className="bg-gray-900 p-6 rounded-lg border-2 border-orange-500 text-white mt-6">
          <h3 className="text-xl font-bold mb-4">{selectedExercise.name} - Detalhes</h3>
          
          <div className="space-y-4">
            <div>
              <p className="font-bold text-orange-500 mb-2">📹 Demonstração Visual:</p>
              <p className="text-sm bg-gray-800 p-3 rounded">{selectedExercise.videoDescription}</p>
              <button 
                onClick={() => speakText(selectedExercise.videoDescription)}
                className="mt-2 bg-orange-600 px-3 py-1 rounded text-sm flex items-center gap-2 hover:bg-orange-700"
              >
                <Volume2 className="w-4 h-4" /> Ouvir descrição
              </button>
            </div>

            <div className="grid grid-cols-2 gap-4">
              <div className="bg-gray-800 p-3 rounded">
                <p className="font-bold text-orange-500">Séries:</p>
                <p className="text-lg">{selectedExercise.seriesDefault}</p>
              </div>
              <div className="bg-gray-800 p-3 rounded">
                <p className="font-bold text-orange-500">Repetições:</p>
                <p className="text-lg">{selectedExercise.repsDefault}</p>
              </div>
            </div>

            <div className="bg-blue-900 p-3 rounded">
              <p className="font-bold text-blue-300 mb-1">⚖️ Cálculo de Carga:</p>
              <p className="text-sm">{selectedExercise.weightTip}</p>
              <p className="text-xs text-blue-200 mt-2">Fórmula: Seu peso máximo × porcentagem</p>
            </div>

            <div className="bg-red-900 p-3 rounded">
              <p className="font-bold text-red-300 mb-1">⚠️ Restrições:</p>
              <p className="text-sm">{selectedExercise.restrictions}</p>
              <p className="text-xs text-red-200 mt-2">Patologias incompatíveis: {selectedExercise.pathologies.join(', ')}</p>
            </div>
          </div>
        </div>
      )}
    </div>
  );

  // Componente: Patologias
  const PathologiesPage = () => (
    <div className="space-y-4">
      <h2 className="text-2xl font-bold text-white mb-4">Patologias & Restrições</h2>
      {pathologies.map((pathology, idx) => (
        <div key={idx} className="bg-gray-800 p-4 rounded-lg text-white">
          <div className="flex items-center justify-between mb-2">
            <h3 className="font-bold text-lg">{pathology.name}</h3>
            <span className={`text-xs px-3 py-1 rounded font-bold ${
              pathology.severity === 'Alta' ? 'bg-red-600' : 'bg-yellow-600'
            }`}>
              {pathology.severity}
            </span>
          </div>
          
          <div className="space-y-2 text-sm">
            <div>
              <p className="font-bold text-orange-400">Áreas afetadas:</p>
              <p className="text-gray-300">{pathology.affectedAreas.join(', ')}</p>
            </div>
            <div>
              <p className="font-bold text-orange-400">❌ Exercícios a evitar:</p>
              <p className="text-gray-300">{pathology.restrictions.join(', ')}</p>
            </div>
            <div>
              <p className="font-bold text-orange-400">✅ Recomendados:</p>
              <p className="text-gray-300">{pathology.recommendedExercises.join(', ')}</p>
            </div>
          </div>
          
          <button 
            onClick={() => speakText(`Patologia: ${pathology.name}. Áreas afetadas: ${pathology.affectedAreas.join(', ')}`)}
            className="mt-3 bg-orange-600 px-3 py-1 rounded text-xs flex items-center gap-2 hover:bg-orange-700"
          >
            <Volume2 className="w-4 h-4" /> Ouvir detalhes
          </button>
        </div>
      ))}
    </div>
  );

  // Componente: Métodos
  const MethodsPage = () => (
    <div className="space-y-4">
      <h2 className="text-2xl font-bold text-white mb-4">Métodos de Treinamento</h2>
      {trainingMethods.map((method, idx) => (
        <div key={idx} className="bg-gradient-to-r from-gray-800 to-gray-900 p-4 rounded-lg text-white border-l-4 border-orange-500">
          <h3 className="font-bold text-lg">{method.name}</h3>
          <p className="text-sm text-gray-300 mt-1">{method.description}</p>
          <button 
            onClick={() => speakText(method.description)}
            className="mt-2 bg-orange-600 px-3 py-1 rounded text-xs flex items-center gap-2 hover:bg-orange-700"
          >
            <Volume2 className="w-4 h-4" /> Ouvir explicação
          </button>
        </div>
      ))}
    </div>
  );

  // Componente: Configurações
  const SettingsPage = () => (
    <div className="space-y-4">
      <h2 className="text-2xl font-bold text-white mb-4">⚙️ Configurações</h2>
      
      <div className="bg-gray-800 p-4 rounded-lg text-white space-y-4">
        <div>
          <label className="block font-bold mb-2">Nome do Aluno:</label>
          <input 
            type="text" 
            value={studentName}
            onChange={(e) => setStudentName(e.target.value)}
            className="w-full bg-gray-700 p-2 rounded text-white"
          />
        </div>

        <div>
          <label className="block font-bold mb-2">Profissional de Educação Física (opcional):</label>
          <input 
            type="text" 
            value={trainerName}
            onChange={(e) => setTrainerName(e.target.value)}
            className="w-full bg-gray-700 p-2 rounded text-white"
          />
        </div>

        <div className="border-t border-gray-700 pt-4 mt-4">
          <h3 className="font-bold mb-3">🎵 Acessibilidade</h3>
          
          <div className="space-y-3">
            <label className="flex items-center gap-3 cursor-pointer">
              <input 
                type="checkbox"
                checked={accessibility.audioON}
                onChange={(e) => setAccessibility({...accessibility, audioON: e.target.checked})}
                className="w-4 h-4"
              />
              <span>Áudio (Texto para Fala)</span>
            </label>

            <label className="flex items-center gap-3 cursor-pointer">
              <input 
                type="checkbox"
                checked={accessibility.textON}
                onChange={(e) => setAccessibility({...accessibility, textON: e.target.checked})}
                className="w-4 h-4"
              />
              <span>Aumentar tamanho do texto</span>
            </label>

            <label className="flex items-center gap-3 cursor-pointer">
              <input 
                type="checkbox"
                checked={accessibility.highContrast}
                onChange={(e) => setAccessibility({...accessibility, highContrast: e.target.checked})}
                className="w-4 h-4"
              />
              <span>Alto contraste</span>
            </label>
          </div>
        </div>
      </div>

      <div className="bg-orange-900 border border-orange-600 p-4 rounded-lg text-white">
        <p className="font-bold text-orange-300 mb-2">ℹ️ Sobre FitMaster Pro</p>
        <p className="text-sm text-orange-100">Versão: 1.0 Beta</p>
        <p className="text-sm text-orange-100">Desenvolvido com IA e dados científicos de fontes renomadas</p>
      </div>
    </div>
  );

  return (
    <div className="min-h-screen bg-gray-950 text-white overflow-hidden">
      {/* Header */}
      <header className="bg-gray-900 border-b-2 border-orange-500 p-4 sticky top-0 z-50">
        <div className="max-w-6xl mx-auto flex justify-between items-center">
          <div className="flex items-center gap-3">
            <button 
              onClick={() => setSidebarOpen(!sidebarOpen)}
              className="lg:hidden bg-orange-600 p-2 rounded hover:bg-orange-700"
            >
              {sidebarOpen ? <X /> : <Menu />}
            </button>
            <h1 className="text-2xl font-bold">🏋️ FitMaster Pro</h1>
          </div>
          <div className="flex gap-2">
            <button 
              onClick={() => speakText('Menu aberto')}
              className="bg-orange-600 p-2 rounded hover:bg-orange-700"
            >
              <Volume2 className="w-6 h-6" />
            </button>
          </div>
        </div>
      </header>

      {/* Main Container */}
      <div className="flex h-screen bg-gray-950">
        {/* Sidebar - Desktop */}
        <nav className="hidden lg:block w-64 bg-gray-900 border-r-2 border-orange-500 p-4 overflow-y-auto">
          <div className="space-y-3">
            <button 
              onClick={() => setCurrentPage('home')}
              className={`w-full text-left px-4 py-2 rounded transition ${
                currentPage === 'home' ? 'bg-orange-600' : 'hover:bg-gray-800'
              }`}
            >
              <Home className="inline mr-2 w-5 h-5" /> Início
            </button>
            <button 
              onClick={() => setCurrentPage('exercises')}
              className={`w-full text-left px-4 py-2 rounded transition ${
                currentPage === 'exercises' ? 'bg-orange-600' : 'hover:bg-gray-800'
              }`}
            >
              <TrendingUp className="inline mr-2 w-5 h-5" /> Exercícios
            </button>
            <button 
              onClick={() => setCurrentPage('pathologies')}
              className={`w-full text-left px-4 py-2 rounded transition ${
                currentPage === 'pathologies' ? 'bg-orange-600' : 'hover:bg-gray-800'
              }`}
            >
              <AlertCircle className="inline mr-2 w-5 h-5" /> Patologias
            </button>
            <button 
              onClick={() => setCurrentPage('methods')}
              className={`w-full text-left px-4 py-2 rounded transition ${
                currentPage === 'methods' ? 'bg-orange-600' : 'hover:bg-gray-800'
              }`}
            >
              <Users className="inline mr-2 w-5 h-5" /> Métodos
            </button>
            <button 
              onClick={() => setCurrentPage('settings')}
              className={`w-full text-left px-4 py-2 rounded transition ${
                currentPage === 'settings' ? 'bg-orange-600' : 'hover:bg-gray-800'
              }`}
            >
              <Settings className="inline mr-2 w-5 h-5" /> Ajustes
            </button>
          </div>
        </nav>

        {/* Sidebar Mobile */}
        {sidebarOpen && (
          <nav className="lg:hidden w-full bg-gray-900 border-b-2 border-orange-500 p-4 absolute top-16 left-0 right-0 z-40">
            <div className="space-y-2">
              <button 
                onClick={() => { setCurrentPage('home'); setSidebarOpen(false); }}
                className={`w-full text-left px-4 py-2 rounded transition ${
                  currentPage === 'home' ? 'bg-orange-600' : 'hover:bg-gray-800'
                }`}
              >
                <Home className="inline mr-2 w-5 h-5" /> Início
              </button>
              <button 
                onClick={() => { setCurrentPage('exercises'); setSidebarOpen(false); }}
                className={`w-full text-left px-4 py-2 rounded transition ${
                  currentPage === 'exercises' ? 'bg-orange-600' : 'hover:bg-gray-800'
                }`}
              >
                <TrendingUp className="inline mr-2 w-5 h-5" /> Exercícios
              </button>
              <button 
                onClick={() => { setCurrentPage('pathologies'); setSidebarOpen(false); }}
                className={`w-full text-left px-4 py-2 rounded transition ${
                  currentPage === 'pathologies' ? 'bg-orange-600' : 'hover:bg-gray-800'
                }`}
              >
                <AlertCircle className="inline mr-2 w-5 h-5" /> Patologias
              </button>
            </div>
          </nav>
        )}

        {/* Content Area */}
        <main className="flex-1 overflow-y-auto p-4 lg:p-6">
          <div className="max-w-4xl">
            {currentPage === 'home' && <HomePage />}
            {currentPage === 'exercises' && <ExercisesPage />}
            {currentPage === 'pathologies' && <PathologiesPage />}
            {currentPage === 'methods' && <MethodsPage />}
            {currentPage === 'settings' && <SettingsPage />}
          </div>
        </main>
      </div>
    </div>
  );
}