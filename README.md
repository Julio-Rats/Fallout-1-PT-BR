<div align="center">

<img src=".github/img/banner.png" alt="Fallout 1 em português: diálogos, menus, Pip-Boy e finais, nas versões 1.0, 1.1 e 1.2" width="100%">

**Tradução de fã do *Fallout 1* para o português do Brasil**

![Versões 1.0, 1.1 e 1.2](https://img.shields.io/badge/vers%C3%B5es-1.0%20%7C%201.1%20%7C%201.2-f2c744?style=flat-square)
![Fallout Fixt 0.81alpha](https://img.shields.io/badge/Fallout%20Fixt-0.81alpha-e07b39?style=flat-square)
![Diálogos: 621 arquivos](https://img.shields.io/badge/di%C3%A1logos-621%20arquivos-3fb950?style=flat-square)
![Licença CC BY-NC-SA 4.0](https://img.shields.io/badge/licen%C3%A7a-CC%20BY--NC--SA%204.0-1f6feb?style=flat-square)

[O que está traduzido](#-o-que-está-traduzido) •
[Como instalar](#-como-instalar) •
[Fallout Fixt](#-fallout-fixt) •
[Problemas comuns](#-problemas-comuns) •
[Como ajudar](#-como-ajudar)

</div>

---

> *"Olha, sei que deve ser difícil. Mas contamos com você. E o nosso tempo está acabando. Por favor! Continue tentando!"*
>
> **O Supervisor**, Vault 13

O chip de água quebrou, a Vault 13 tem poucos meses de vida e alguém precisa sair para o deserto. Agora dá para viver essa história inteira em português, com acentos e com o humor do original.

## 📟 O que está traduzido

<img src=".github/img/menu.png" alt="Menu inicial do jogo com os botões em português" width="360" align="right">

- **Diálogos:** os 621 arquivos de conversa do jogo.
- **Telas:** menus, ficha, perícias, traços, benefícios, itens e mensagens de combate.
- **Pip-Boy:** holodiscos, missões e registros.
- **Vídeos e finais:** legendas e narrações.
- **Extras:** personagens prontos, citações e créditos.

São mais de 35 mil trechos de texto. As vozes continuam em inglês, com legendas em português.

<br clear="right">

### Uma amostra

| Quem fala | Inglês | Português |
|---|---|---|
| **Harold** | Didn't. Got killed. *[Laughing cough]* Love that joke. | Não sobrevivi. Me mataram. *[Ri e tosse]* Adoro essa piada. |
| **Tycho** | They treat beer here like it's a potted plant. | Eles tratam a cerveja daqui como se fosse planta de vaso. |
| **Loxley** | Sightseeing? The ambiance? My handsome face? | Turismo? O ambiente? O meu belo rosto? |

## 🚀 Como instalar

Você precisa ter o *Fallout 1* em inglês instalado. Este projeto traz só os textos, não o jogo.

1. **Baixe** o ZIP da versão do seu jogo na [página de downloads](https://github.com/Julio-Rats/Fallout-1-PT-BR/releases). Cada um já vem completo, então baixe só um:

| Seu jogo | Arquivo |
|---|---|
| Versão 1.0 | [`fallout1-ptbr-para-v1.0.zip`](https://github.com/Julio-Rats/Fallout-1-PT-BR/releases/tag/ptbr-v1.0) |
| Versão 1.1 | [`fallout1-ptbr-para-v1.1.zip`](https://github.com/Julio-Rats/Fallout-1-PT-BR/releases/tag/ptbr-v1.1) |
| Versão 1.2 | [`fallout1-ptbr-para-v1.2.zip`](https://github.com/Julio-Rats/Fallout-1-PT-BR/releases/tag/ptbr-v1.2) |

Joga com o mod *Fallout Fixt*? O arquivo é outro: veja a seção [Fallout Fixt](#-fallout-fixt).

2. **Faça uma cópia** da pasta `data` do seu jogo, por segurança.
3. **Extraia** o ZIP dentro da pasta do *Fallout*, onde fica o `master.dat`, e aceite juntar e substituir.

No fim, os textos ficam assim:

```text
Fallout/
├── falloutw.exe
├── master.dat
├── critter.dat
└── data/
    └── TEXT/
        └── ENGLISH/      ← a tradução fica aqui, o nome não muda
            ├── CUTS/
            ├── DIALOG/
            └── GAME/
```

> [!TIP]
> Ligue as **legendas** nas preferências do jogo para ler também as falas dos vídeos.

> [!NOTE]
> O ZIP não mexe no seu `fallout.cfg`. O que está na pasta `BASE v1.0` do repositório é só um exemplo.

## 🧰 Fallout Fixt

O [*Fallout Fixt*](https://github.com/Sduibek/fixtsrc), de Sduibek, é um mod que corrige defeitos do jogo e restaura conteúdo cortado. Ele muda e cria muitos textos, por isso tem um pacote próprio, feito para a versão **0.81alpha**.

A tradução aproveita o que é igual ao jogo original e acrescenta mais de 4 mil trechos traduzidos só para o Fixt.

1. **Instale** o *Fallout Fixt* 0.81alpha em inglês.
2. **Baixe** o [`fallout1-ptbr-para-fixt-0.81alpha.zip`](https://github.com/Julio-Rats/Fallout-1-PT-BR/releases/tag/ptbr-fixt-0.81alpha).
3. **Faça uma cópia** da pasta `DATA` que fica dentro da pasta `Fallout Fixt`.
4. **Extraia** o ZIP dentro da pasta `Fallout Fixt`, onde fica a pasta `DATA`, e aceite juntar e substituir.

> [!IMPORTANT]
> Não misture este ZIP com os das versões 1.0, 1.1 e 1.2.

> [!NOTE]
> A pasta `OPCIONAIS` do ZIP traz as outras versões de quatro arquivos que o instalador do Fixt deixa escolher. O `LEIA-ME-PTBR.txt` explica como usar.

## 🔧 Problemas comuns

<details>
<summary><b>O jogo continua em inglês</b></summary>
<br>

Confira se os arquivos estão em `data\TEXT\ENGLISH`, e não em `data\DATA\TEXT\ENGLISH`. Depois abra o `fallout.cfg` e veja se `master_patches` aponta para a pasta `data` do jogo.

</details>

<details>
<summary><b>O jogo não abre e diz "Not enough free hard disk space"</b></summary>
<br>

É um defeito antigo do jogo, não falta de espaço: ele erra a conta do espaço livre em discos grandes. Abra o `fallout.cfg` e troque a linha `free_space=20480` por:

```text
free_space=0
```

Se o erro continuar, veja o próximo item.

</details>

<details>
<summary><b>Mudei o <code>fallout.cfg</code> e nada aconteceu</b></summary>
<br>

Se o jogo está em `C:\Program Files`, o Windows pode estar usando outra cópia do arquivo, em:

```text
%LOCALAPPDATA%\VirtualStore\Program Files\Fallout
```

Edite essa cópia ou instale o jogo fora de `Program Files`.

</details>

<details>
<summary><b>Um texto passou do espaço da tela</b></summary>
<br>

Abra uma [issue](https://github.com/Julio-Rats/Fallout-1-PT-BR/issues) dizendo em qual tela foi e, se puder, mande uma imagem.

</details>

## 🤝 Como ajudar

Achou um erro, uma frase estranha ou uma piada que se perdeu? Abra uma [issue](https://github.com/Julio-Rats/Fallout-1-PT-BR/issues) ou mande um *pull request*.

Antes de editar um arquivo:

- **Consulte o [`NOMES.md`](NOMES.md).** Ele define como traduzir lugares, personagens, itens e termos.
- **Não mexa nas chaves.** Em `{125}{}{Olá, mundo}`, mude só o texto do último campo.
- **Salve em ISO-8859-1.** Em UTF-8 os acentos aparecem errados no jogo. Só os arquivos `.md` e o `LICENSE` usam UTF-8.
- **Cuidado com o tamanho na pasta `GAME`.** Esses textos aparecem em botões e janelas pequenas.
- **Não altere `DATA_ENGLISH`.** É o original em inglês, para comparar.

<details>
<summary><b>Como o repositório está organizado</b></summary>
<br>

```text
├── BASE v1.0/
│   ├── DATA/            tradução completa
│   ├── DATA_ENGLISH/    original em inglês
│   └── fallout.cfg      exemplo de configuração
├── PATCH v1.1/          só os arquivos que mudam no patch 1.1
├── PATCH v1.2/          só os arquivos que mudam no patch 1.2
├── FIXT/
│   ├── DATA/            só os textos que o Fallout Fixt mudou ou criou
│   └── DATA_ENGLISH/    original em inglês do Fallout Fixt
├── NOMES.md             nomes, termos e regras da tradução
└── LICENSE
```

</details>

## 📄 Licença e créditos

A tradução está sob a licença [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.pt-br): pode usar e adaptar, sem fins comerciais, dando crédito e mantendo a mesma licença.

O *Fallout Fixt* é de [Sduibek](https://github.com/Sduibek/fixtsrc) e colaboradores.

*Fallout*, seus textos originais e as imagens desta página pertencem aos seus donos e não fazem parte dessa licença. Este é um projeto de fã, sem vínculo com a Bethesda ou a Interplay.

<div align="center">
<br>

***Guerra. A guerra nunca muda.***

</div>
