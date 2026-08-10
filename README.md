# Gerador de QR Code

> Widget TOTVS Fluig para gerar e baixar QR Codes em PNG a partir de URLs ou conteúdos informados pelo usuário.

## Sobre o projeto

Este repositório contém o widget **Gerador QR**, desenvolvido para o portal TOTVS Fluig. A interface recebe um texto ou URL, gera o QR Code diretamente no navegador e disponibiliza o resultado para download em formato PNG.

A geração é feita no front-end utilizando a biblioteca `qrcodejs`, sem necessidade de dataset ou processo BPM.

## Funcionalidades identificadas

- campo para informar URL ou conteúdo textual;
- validação para impedir geração com campo vazio;
- geração instantânea de QR Code;
- tamanho fixo de 200 × 200 px na implementação atual;
- nível de correção de erro `H`;
- cores de primeiro plano e fundo definidas pelo widget;
- pré-visualização do QR Code na própria interface;
- estado vazio antes da geração;
- botão para baixar o QR Code como PNG;
- mensagens de aviso e erro utilizando FLUIGC Toast;
- tratamento de falha quando a biblioteca de QR Code não está disponível.

## Fluxo

```text
URL ou conteúdo
      ↓
Validação
      ↓
QRCode.js
      ↓
Canvas no navegador
      ↓
Pré-visualização
      ↓
Download PNG
```

## TOTVS Fluig

| Informação | Valor |
|---|---|
| Plataforma | TOTVS Fluig |
| Tipo | Widget |
| Código do widget | `geradorQR` |
| Context root | `/geradorQR` |
| Repositório | `leticiazooe/GeradorQRCode` |

## Tecnologias e recursos

- TOTVS Fluig
- SuperWidget
- FreeMarker (`.ftl`)
- Fluig Style Guide / FLUIGC
- JavaScript
- jQuery
- QRCode.js
- Canvas / Data URL para download da imagem

## Interface

<img width="1832" height="895" alt="Interface do Gerador de QR Code" src="https://github.com/user-attachments/assets/47c19447-05a6-4c5b-aadb-fe7a1fff0f60" />

## Estrutura típica

```text
GeradorQRCode/
├── WEB-INF/
│   └── classes/
│       ├── application.info
│       ├── view.ftl
│       └── edit.ftl
├── resources/
│   ├── js/
│   │   └── geradorQR.js
│   └── css/
└── README.md
```

## Dependência externa

A versão atual carrega `qrcodejs` por CDN. Portanto, a geração depende da disponibilidade desse recurso externo no navegador.

Para ambientes corporativos com política de rede restrita, uma evolução recomendada é empacotar a biblioteca junto ao próprio widget e versionar a dependência localmente.

## Privacidade e segurança

O conteúdo informado é processado no navegador pela biblioteca de QR Code. O widget não utiliza dataset para enviar esse valor a um backend.

Ainda assim:

- evite gerar QR Codes com senhas, tokens ou segredos;
- valide o destino antes de distribuir um QR Code;
- conteúdo malicioso ou URLs perigosas continuam perigosos quando acessados por quem escaneia o código;
- em ambientes controlados, considere validar esquemas de URL permitidos quando o uso for exclusivamente para links.

## Manutenção

Antes de publicar alterações:

1. valide o carregamento da biblioteca QRCode.js;
2. teste geração com texto e URLs;
3. confirme o download do PNG nos navegadores suportados;
4. teste o widget em mais de uma instância na mesma página;
5. valide compatibilidade com o Fluig Style Guide utilizado no ambiente.

## Autoria

Desenvolvido por **Letícia Vitória**.

GitHub: **@leticiazooe**
