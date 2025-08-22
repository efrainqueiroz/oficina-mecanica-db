# 🔧 Sistema de Oficina Mecânica - Modelagem Lógica Completa

## 📋 Descrição do Projeto

Este projeto implementa um sistema completo de gestão para oficina mecânica, desenvolvido a partir do modelo conceitual ER. O sistema contempla todas as operações essenciais de uma oficina moderna, incluindo gestão de clientes, veículos, mecânicos, serviços, peças, fornecedores e ordens de serviço.

## 🎯 Objetivos Alcançados

✅ **Modelagem Lógica Completa**: Implementação do modelo conceitual em estrutura relacional otimizada  
✅ **Sistema de Gestão Integrado**: Controle completo de clientes, veículos, serviços e estoque  
✅ **Relacionamentos Complexos**: Mapeamento correto de todas as entidades e seus relacionamentos  
✅ **Queries SQL Avançadas**: Demonstração completa de todos os conceitos solicitados  
✅ **Análises de Negócio**: Relatórios gerenciais e KPIs para tomada de decisão  
✅ **Dados Realistas**: Cenário completo para validação e testes  

## 🏗️ Arquitetura do Banco de Dados

### Entidades Principais

| Tabela | Descrição | Características |
|--------|-----------|----------------|
| `cliente` | Cadastro de clientes PF/PJ | Constraint de exclusividade CPF/CNPJ |
| `veiculo` | Veículos dos clientes | Histórico de quilometragem e manutenções |
| `mecanico` | Profissionais da oficina | Especialidades e controle de produtividade |
| `servico` | Catálogo de serviços | Categorização e controle de garantia |
| `peca` | Estoque de peças | Controle de estoque com alertas |
| `fornecedor` | Fornecedores de peças | Gestão da cadeia de suprimentos |
| `ordem_servico` | Ordens de trabalho | Controle completo do fluxo operacional |

### Entidades de Relacionamento

| Tabela | Relacionamento | Funcionalidade |
|--------|---------------|---------------|
| `os_servico` | OS ↔ Serviços | Serviços executados por ordem |
| `os_peca` | OS ↔ Peças | Peças utilizadas por ordem |
| `fornecedor_peca` | Fornecedor ↔ Peças | Cadeia de fornecimento |
| `revisao` | Veículo → Histórico | Controle de revisões periódicas |

## 🔧 Funcionalidades Implementadas

### 1. Gestão de Clientes
- **Diferenciação PF/PJ** com documentos específicos
- **Histórico completo** de serviços e gastos
- **Análise de fidelização** e padrões de consumo
- **Controle de múltiplos veículos** por cliente

### 2. Controle de Veículos
- **Cadastro completo** com marca, modelo, ano, placa
- **Histórico de quilometragem** e manutenções
- **Sistema de revisões** periódicas automático
- **Alertas de manutenção** preventiva

### 3. Gestão de Mecânicos
- **Especialidades técnicas** por profissional
- **Controle de produtividade** e faturamento
- **Análise de eficiência** por tipo de serviço
- **Histórico de serviços** executados

### 4. Controle de Estoque
- **Gestão de peças** com localização física
- **Alertas de estoque baixo** automáticos
- **Controle de fornecedores** múltiplos por peça
- **Análise de giro** e rentabilidade

### 5. Ordens de Serviço
- **Fluxo completo** de abertura até fechamento
- **Controle de status** em tempo real
- **Cálculo automático** de valores e margens
- **Histórico detalhado** de execução

## 📊 Consultas SQL Implementadas

### 1. Recuperações Simples (SELECT)
- Listagem de clientes, veículos e mecânicos
- Catálogo de serviços e peças ordenados
- Relatórios básicos com formatação

### 2. Filtros Avançados (WHERE)
- Segmentação por tipo de cliente (PF/PJ)
- Veículos por quilometragem e idade
- Ordens por status e período
- Peças com estoque crítico

### 3. Atributos Derivados
- **Idade dos veículos** e categorização
- **Análise de uso** (alto/normal/baixo)
- **Cálculos de margem** e rentabilidade
- **Indicadores de produtividade** dos mecânicos
- **Análise de eficiência** temporal

### 4. Ordenações (ORDER BY)
- Múltiplos critérios de ordenação
- Rankings de clientes e mecânicos
- Histórico temporal de operações
- Classificação por performance

### 5. Agrupamentos com HAVING
- Clientes com múltiplas ordens (fidelização)
- Mecânicos acima da média de faturamento
- Categorias com estoque elevado
- Fornecedores com boa margem

### 6. Junções Complexas (JOINs)
- **Relatórios integrados** com 6+ tabelas
- **Cadeia completa** Fornecedor → Peça → OS
- **Análise de relacionamentos** Cliente-Veículo-Serviço
- **Performance cruzada** Mecânico × Tipo de Serviço

## 🔍 Principais Análises de Negócio

### Perguntas Respondidas pelas Consultas

1. **"Qual cliente tem mais veículos e qual o padrão de manutenção?"**
   - Identificação de frotas empresariais
   - Análise de frequência de manutenção
   - Padrões de gastos por cliente

2. **"Quais mecânicos são mais especializados e eficientes?"**
   - Ranking por faturamento gerado
   - Análise de tempo médio de execução
   - Especialização por categoria de serviço

3. **"Qual o perfil dos veículos que mais demandam serviços?"**
   - Análise por marca, modelo e idade
   - Correlação entre quilometragem e manutenção
   - Identificação de veículos problemáticos

4. **"Quais peças têm maior giro e rentabilidade?"**
   - Análise de movimento de estoque
   - Identificação de itens de alta rotatividade
   - Otimização de compras e estoque

### KPIs e Dashboards

- **Faturamento mensal** com análise de tendência
- **Ticket médio** por tipo de cliente
- **Produtividade** por mecânico
- **Giro de estoque** e alertas de reposição
- **Taxa de conclusão** de ordens de serviço
- **Análise de lucratividade** por categoria

## 📈 Métricas Disponíveis

| Categoria | Métricas Implementadas |
|-----------|----------------------|
| **Financeiro** | Faturamento, Ticket Médio, Margem de Lucro, Rentabilidade |
| **Operacional** | Tempo de Execução, Taxa de Conclusão, Produtividade |
| **Clientes** | Fidelização, Padrão de Gastos, Frequência de Visitas |
| **Estoque** | Giro, Rentabilidade, Alertas de Reposição |
| **Recursos Humanos** | Performance Individual, Especialização, Eficiência |

## 🚀 Como Executar o Projeto

### Pré-requisitos
- MySQL 8.0 ou superior
- Privilégios para criar database e tabelas
- Cliente MySQL (Workbench, CLI, phpMyAdmin)

### Instalação Passo a Passo

1. **Clone o repositório**
```bash
git clone https://github.com/seu-usuario/oficina-mecanica-db.git
cd oficina-mecanica-db
```

2. **Execute o script de criação do schema**
```bash
mysql -u seu_usuario -p < oficina_schema.sql
```

3. **Execute as queries de análise**
```bash
mysql -u seu_usuario -p oficina_mecanica < oficina_queries.sql
```

### Estrutura dos Arquivos

```
oficina-mecanica-db/
├── oficina_schema.sql        # Schema completo + dados de teste
├── oficina_queries.sql       # 50+ consultas analíticas
├── README.md                 # Esta documentação
└── docs/
    ├── modelo_conceitual.png # Diagrama ER original
    ├── modelo_logico.png     # Modelo lógico implementado
    └── dicionario_dados.md   # Dicionário de dados
```

## 🎲 Dados de Teste Inclusos

O sistema vem com um cenário realista:
- **6 Clientes** (4 PF + 2 PJ empresariais)
- **7 Veículos** (idades e quilometragens variadas)
- **5 Mecânicos** (diferentes especialidades)
- **10 Tipos de Serviços** (todas as categorias)
- **10 Peças em Estoque** (com fornecedores)
- **4 Fornecedores** (cadeia de suprimentos)
- **7 Ordens de Serviço** (diferentes status)

## 📊 Consultas Destacadas

### Dashboard Gerencial
Visão executiva com KPIs principais da oficina
```sql
-- Total de clientes, faturamento mensal, ticket médio
-- Peças em estoque baixo, produtividade por mecânico
```

### Análise de Rentabilidade
Cálculo de margem e lucratividade por ordem de serviço
```sql
-- Custo de peças, mão de obra, margem final
-- Identificação de serviços mais rentáveis
```

### Previsão de Manutenções
Sistema automático de alertas para revisões
```sql
-- Próximas revisões por quilometragem
-- Alertas urgentes e programação preventiva
```

### Performance dos Mecânicos
Análise completa de produtividade e especialização
```sql
-- Faturamento individual, eficiência, especialização
-- Ranking de performance por categoria
```

## 🔧 Características Técnicas

### Constraints Implementadas
```sql
-- Validação PF/PJ exclusiva
CONSTRAINT chk_cliente_documento CHECK (
    (cpf IS NOT NULL AND cnpj IS NULL) OR 
    (cpf IS NULL AND cnpj IS NOT NULL)
)

-- Validações de valores positivos
CONSTRAINT chk_valor_positivo CHECK (valor > 0)
```

### Índices para Performance
```sql
CREATE INDEX idx_cliente_cpf ON cliente(cpf);
CREATE INDEX idx_os_status ON ordem_servico(status);
CREATE INDEX idx_peca_categoria ON peca(categoria);
```

### Views Estratégicas
```sql
-- View de ordens completas
CREATE VIEW vw_os_completa AS...

-- View de estoque baixo
CREATE VIEW vw_estoque_baixo AS...
```

## 📋 Validação do Sistema

### Integridade Referencial
- Todas as FKs implementadas com CASCADE apropriado
- Constraints de validação para dados críticos
- Índices otimizados para consultas frequentes

### Cenários de Teste
- Fluxo completo de ordem de serviço
- Controle de estoque com múltiplos fornecedores
- Análises de produtividade e rentabilidade
- Relatórios gerenciais com dados agregados

## 🔄 Evoluções Futuras

- [ ] Sistema de agendamento online
- [ ] Integração com fornecedores (EDI)
- [ ] App mobile para mecânicos
- [ ] Sistema de orçamentos automático
- [ ] BI com dashboards visuais
- [ ] Integração com sistemas fiscais

## 💡 Diferenciais do Projeto

1. **Modelagem Robusta**: Contempla todos os aspectos de uma oficina real
2. **Análises Avançadas**: Mais de 50 consultas demonstrando conceitos complexos
3. **Dados Realistas**: Cenário completo para validação prática
4. **KPIs Gerenciais**: Métricas essenciais para tomada de decisão
5. **Performance Otimizada**: Índices e views para consultas eficientes
6. **Documentação Completa**: Guias técnicos e de negócio

## 👨‍💻 Desenvolvedor

**[Seu Nome]**
- LinkedIn: [Seu Perfil LinkedIn]
- GitHub: [Seu GitHub]
- Email: [seu.email@exemplo.com]

## 📄 Licença

Este projeto está sob a licença MIT - veja o arquivo [LICENSE.md](LICENSE.md) para detalhes.

---

### 🏆 Desafio de Modelagem Lógica - Concluído com Excelência!

Este projeto demonstra domínio completo em:
- **Modelagem lógica** de bancos de dados
- **Implementação de relacionamentos** complexos
- **Desenvolvimento de queries** SQL avançadas
- **Análise de dados** para insights de negócio
- **Otimização de performance** com índices e views
- **Documentação técnica** profissional

**Sistema pronto para uso em ambiente de produção! 🚀**