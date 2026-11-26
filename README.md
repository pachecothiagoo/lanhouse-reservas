# LanHouse · Reservas

Microsserviço de **Reservas** do projeto LanHouse (Arquitetura de Software, Engenharia de Software, UNISATC).

Coordena o fluxo principal: agenda reservas, inicia e finaliza sessões. Consome Clientes, Computadores e Cobrança, com compensação em caso de falha.

- Requisitos atendidos: RF05, RF06, RF07, RF09, RF10
- Depende de: Clientes, Computadores, Cobranca
- Consumido por: (ponto de entrada da aplicação)
- Banco próprio: SQLite (`reservas.db`), criado com `EnsureCreated()` na inicialização
- Porta local: `5003`

## Endpoints

- `POST /api/reservas`
- `GET /api/reservas?clienteId=&status=`
- `GET /api/reservas/{id}`
- `POST /api/reservas/{id}/iniciar-sessao`
- `POST /api/reservas/{id}/finalizar`
- `POST /api/reservas/{id}/cancelar`

Também expõe `GET /health` e a documentação interativa (Scalar) em `/scalar`. Erros seguem o formato `{ "erro": "mensagem" }`.

## Configuração

| Variável de ambiente | Descrição |
|---|---|
| `Servicos__Clientes` | URL pública do serviço Clientes (padrão local: `http://localhost:5001`) |
| `Servicos__Computadores` | URL pública do serviço Computadores (padrão local: `http://localhost:5002`) |
| `Servicos__Cobranca` | URL pública do serviço Cobranca (padrão local: `http://localhost:5004`) |

Valores padrão para execução local estão em `Reservas/appsettings.json`.

## Executar localmente

Requisito: [.NET SDK 10](https://dotnet.microsoft.com/download).

```bash
cd Reservas
dotnet run --launch-profile http   # http://localhost:5003
```

## Executar com Docker

```bash
docker build -t lanhouse-reservas .
docker run --rm -p 5003:8080 lanhouse-reservas
```

## Publicação no Render

| Campo | Valor |
|---|---|
| Language | Docker |
| Dockerfile Path | `./Dockerfile` |
| Docker Build Context Directory | `./` |
| Instance Type | Free |

Publique primeiro os serviços sem dependências (Cobrança e Computadores), depois Clientes e por último Reservas.

## Os 4 repositórios do projeto

| Serviço | Repositório |
|---|---|
| Clientes | https://github.com/pachecothiagoo/lanhouse-clientes |
| Computadores | https://github.com/pachecothiagoo/lanhouse-computadores |
| Reservas | https://github.com/pachecothiagoo/lanhouse-reservas |
| Cobrança | https://github.com/pachecothiagoo/lanhouse-cobranca |

Documento de requisitos, diagramas e execução conjunta: https://github.com/pachecothiagoo/lanhouse
