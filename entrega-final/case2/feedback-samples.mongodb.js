// Conecta-se ao banco de dados desejado (se não existir, será criado na primeira inserção)
use('feedbacks');

// O comando insertMany permite inserir múltiplos documentos em uma única operação
db.feedbacks.insertMany([
  // Documento 1: Completo, com todos os campos
  {
    "usuario": {
      "id": "u123",
      "nome": "Maria Silva",
      "email": "maria.s@email.com"
    },
    "avaliacao": 5,
    "comentario": "Adorei a nova funcionalidade de relatórios! Muito útil.",
    "plataforma": "iOS",
    "versao_app": "2.1.0",
    "data": new Date("2025-10-01T14:30:00Z"),
    "localizacao": {
      "pais": "Brasil",
      "cidade": "Rio de Janeiro"
    }
  },

  // Documento 2: Sem o campo 'localizacao'
  {
    "usuario": {
      "id": "u456",
      "nome": "João Costa",
      "email": "joao.costa@email.com"
    },
    "avaliacao": 4,
    "comentario": "O app está bom, mas consome muita bateria.",
    "plataforma": "Android",
    "versao_app": "1.8.2",
    "data": new Date("2025-10-01T18:00:00Z")
  },

  // Documento 3: Sem o campo 'comentario', apenas a nota
  {
    "usuario": {
      "id": "u789",
      "nome": "Ana Pereira",
      "email": "ana.p@email.com"
    },
    "avaliacao": 2,
    "plataforma": "iOS",
    "versao_app": "2.0.5", // Versão mais antiga
    "data": new Date("2025-10-02T09:15:00Z"),
    "localizacao": {
      "pais": "Portugal",
      "cidade": "Lisboa"
    }
  },

  // Documento 4: Usuário anônimo e sem localização
  {
    "usuario": {
      "id": "anonimo_xyz",
      "nome": "Usuário Anônimo"
    }, // Sem email
    "avaliacao": 5,
    "comentario": "Melhor app que já usei!",
    "plataforma": "Android",
    "versao_app": "1.8.3",
    "data": new Date("2025-10-02T11:00:00Z")
  },

  // Documento 5: Sem comentário e com um campo extra 'tags'
  {
    "usuario": {
      "id": "u101",
      "nome": "Carlos Dias",
      "email": "carlos.dias@email.com"
    },
    "avaliacao": 3,
    "plataforma": "Web", // Plataforma diferente
    "versao_app": "3.0.1",
    "data": new Date("2025-10-02T12:45:00Z"),
    "localizacao": {
      "pais": "Brasil",
      "cidade": "Belo Horizonte"
    },
    "tags": ["performance", "UI"] // Campo novo que não existe nos outros documentos
  }
]);