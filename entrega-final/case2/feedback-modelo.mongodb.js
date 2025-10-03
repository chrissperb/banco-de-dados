

// Comando para criar a coleção 'feedbacks' sem regras de validação
db.createCollection("feedbacks");

// Exemplo de documento para inserir na coleção 'feedbacks'
db.feedbacks.insertOne({
    "usuario": {
        "id": "u123",
        "nome": "Maria",
        "email": "maria@email.com"
    },
    "avaliacao": 4,
    "comentario": "Muito bom, mas poderia carregar mais rápido.",
    "plataforma": "Android",
    "versao_app": "1.2.5",
    "data": ISODate('2025-06-27T10:00:00Z'),
    "localizacao": {
        "pais": "Brasil",
        "cidade": "São Paulo"
    }
});