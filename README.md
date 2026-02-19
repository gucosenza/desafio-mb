# 📱 Desafio MB

Projeto iOS baseado nas especificações encontradas no [querosemb](https://github.com/mb-desafio/querosermb).

Desenvolvido utilizando:

-   ✅ Swift
-   ✅ UIKit
-   ✅ XcodeGen
-   ✅ SwiftLint
-   ✅ SwiftGen
-   ✅ SnapshotTesting
-   ✅ Makefile para automação

------------------------------------------------------------------------

# 🚀 Como Rodar o Projeto

## 1️⃣ Pré-requisitos

Instale as ferramentas necessárias utilizando o **Homebrew**:

``` bash
brew install xcodegen
brew install swiftlint
brew install swiftgen
```

Verifique se todas foram instaladas corretamente:

``` bash
xcodegen --version
swiftlint version
swiftgen --version
```

------------------------------------------------------------------------

## 2️⃣ 🔐 Configuração da API Key

1.  Duplique o arquivo:

```
Secrets.example.xcconfig
```
    

2.  Renomeie para:

```
Secrets.xcconfig
```
    

3.  Insira sua **CoinMarketCap API Key**:

``` xcconfig
CMC_API_KEY = SUA_CHAVE_AQUI
```

4.  Caso o arquivo não exista, crie manualmente:

```
File → New → File → Configuration Settings File
```
    

5.  Após criar, valide no **Project Settings → Info → Configurations**
    se o arquivo está vinculado corretamente ao target.

![Secrets configuration](ReadmeImage/image-1.png)
------------------------------------------------------------------------

## 3️⃣ Gerar o Projeto com XcodeGen

O projeto utiliza **XcodeGen**, portanto o `.xcodeproj` não deve ser
versionado.

Para gerar:

``` bash
xcodegen generate
```

Isso criará o arquivo:

    MercadoBitcoin.xcodeproj

------------------------------------------------------------------------

## 4️⃣ Setup Automático (Recomendado)

O projeto possui um **Makefile** para automatizar tudo.

Execute:

``` bash
make setup
```

Esse comando irá:

-   ✅ Gerar o projeto com XcodeGen

------------------------------------------------------------------------

# 🧹 SwiftLint

Para rodar manualmente:

``` bash
swiftlint
```

Para corrigir automaticamente problemas simples:

``` bash
swiftlint --fix
```

------------------------------------------------------------------------

# 🎨 SwiftGen

Para gerar os arquivos automaticamente:

``` bash
swiftgen
```

Ou, se necessário:

``` bash
cd MercadoBitcoin
swiftgen
```

------------------------------------------------------------------------

# 🧪 Testes

### Rodar todos os testes:

``` bash
⌘ + U
```

### Snapshot Tests

Se for gerar snapshots pela primeira vez:

``` swift
isRecording = true
```

Depois volte para:

``` swift
isRecording = false
```

------------------------------------------------------------------------

# 🏗 Estrutura do Projeto

O projeto segue:

-   MVVM
-   Coordinator Pattern
-   Injeção de Dependência
-   Testes Unitários
-   Snapshot Testing

------------------------------------------------------------------------

# 🛠 Comandos Úteis

Gerar projeto novamente:

``` bash
xcodegen generate
```

Rodar tudo novamente:

``` bash
make setup
```

------------------------------------------------------------------------

# 📌 Observações

-   O `.xcodeproj` é gerado automaticamente.
-   Sempre rode `make setup` após clonar o projeto.
-   Não commitar `Secrets.xcconfig`.
