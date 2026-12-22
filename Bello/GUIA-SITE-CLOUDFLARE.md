GUIA DO SITE DO BELLO ESPETOS E BELLO BURGER

Como publicar o site e atualizar as informações



Este guia mostra como colocar o site do Bello Espetos na internet e como fazer mudanças simples, como atualizar preços, horários, telefone e endereço.



Você não precisa saber programar para publicar o site. Para editar informações, será necessário abrir alguns arquivos e localizar os trechos indicados aqui. Faça uma alteração por vez e guarde uma cópia dos arquivos originais.

1\. O que você precisa ter

Antes de começar, deixe estes itens separados:

1\. A pasta chamada site, que contém os arquivos do site.

2\. Uma conta na Cloudflare.

3\. O programa Visual Studio Code, caso precise alterar textos, preços ou horários.

4\. Acesso à internet.

Dentro da pasta site, você encontrará estes arquivos:



index.html: página inicial do site.

cardapio.html: página do cardápio.

mapa.html: página com a localização.

politica-de-privacidade.html: política de privacidade.

termos-de-uso.html: termos de uso.

bello-logo.jpg: logotipo do restaurante.

previa.jpg: imagem usada como prévia.

img: pasta com as imagens do site.

\_headers: arquivo com configurações de acesso e indexação.



O arquivo ZIP principal também pode ser usado para guardar ou transportar os arquivos. Para publicar, você pode usar o computador ou o celular. As etapas são parecidas, mas a tela da Cloudflare pode mudar conforme o aparelho e o navegador.



Importante: não apague nem renomeie arquivos da pasta site se não souber para que servem. As páginas e imagens dependem desses arquivos para funcionar.

2\. Como publicar o site pela primeira vez

A publicação será feita pela Cloudflare Pages. Pense nela como o serviço que guarda os arquivos do site e permite que outras pessoas acessem o endereço pela internet.



Siga os passos:

1\. Acesse https://dash.cloudflare.com/

2\. Entre na sua conta. Se ainda não tiver uma, crie uma.

3\. No painel, procure por “Workers \& Pages”.

4\. Escolha a opção para criar uma aplicação.

5\. Selecione “Pages”.

6\. Escolha a opção de enviar arquivos prontos. Ela pode aparecer como “Upload assets” ou “Direct Upload”.

7\. Quando pedir o nome do projeto, você pode usar belloespetos.

8\. Selecione os arquivos que estão dentro da pasta site.

Atenção ao selecionar os arquivos: o arquivo index.html, as outras páginas e a pasta img precisam ficar logo no início do conteúdo enviado. Não envie uma pasta que deixe os arquivos escondidos dentro de outra pasta site.



Se a Cloudflare não aceitar o arquivo ZIP, extraia o ZIP no computador e envie a pasta com os arquivos descompactados.

9\. Confira se os arquivos apareceram na tela.

10\. Inicie o envio e espere a Cloudflare terminar.

Quando a publicação acabar, será mostrado um endereço parecido com:



https://belloespetos.pages.dev



Esse é o endereço que as pessoas poderão usar para acessar o site.



Se aparecer uma escolha entre “Production” e “Preview”, selecione “Production”. Essa é a versão pública do site. “Preview” é uma versão de teste.

3\. Como abrir e editar os arquivos

Você pode fazer isso pelo computador ou pelo celular. Escolha as instruções do aparelho que estiver usando.



Pelo computador:

1\. Abra o Visual Studio Code.

2\. Clique em “File” e depois em “Open Folder”.

3\. Localize a pasta do site e selecione a pasta site.

4\. Os arquivos aparecerão na coluna do lado esquerdo.

5\. Clique no arquivo que deseja editar.

Para procurar uma palavra dentro do arquivo, pressione Ctrl + F, digite o texto indicado neste guia e pressione Enter.



Depois de alterar, pressione Ctrl + S para salvar. Se fizer algo errado, Ctrl + Z desfaz a última alteração.



Pelo celular:

1\. Primeiro, extraia o arquivo ZIP do site usando o aplicativo de arquivos do próprio celular.

2\. Abra a pasta extraída e localize a pasta site.

3\. Instale ou abra um editor de texto confiável que permita editar arquivos HTML. O aplicativo precisa salvar o arquivo como texto normal, sem transformar o conteúdo em um documento formatado.

4\. Dentro do editor, abra o arquivo que deseja alterar, como index.html ou cardapio.html.

5\. Use a ferramenta de busca do editor para localizar o texto indicado neste guia.

6\. Faça a mudança com cuidado e salve o arquivo.

Os nomes dos botões mudam de um aplicativo para outro. Procure opções como “Abrir arquivo”, “Localizar” ou “Salvar”.



Antes de editar, duplique a pasta site para manter uma cópia original. No celular, você pode fazer isso pelo aplicativo de arquivos, usando a opção “Copiar” e depois “Colar”.



Atenção: não abra os arquivos HTML em um aplicativo de documentos que altere a formatação. Eles precisam continuar como arquivos de texto com o final .html. Se o editor não mostrar o código ou não permitir salvar nesse formato, não use esse aplicativo.

4\. Como atualizar endereço, telefone e Instagram

As principais informações do restaurante ficam em uma parte dos arquivos chamada CLIENTE\_CONFIG.



Ela aparece em três páginas:



index.html

cardapio.html

mapa.html



Para encontrar essa parte:

1\. Abra o arquivo index.html.

2\. Pressione Ctrl + F.

3\. Pesquise CLIENTE\_CONFIG.

4\. Confira as informações que aparecem nessa configuração.

5\. Faça a alteração necessária.

6\. Repita a mesma mudança nos arquivos cardapio.html e mapa.html.

Os dados precisam ficar iguais nos três arquivos. Se mudar o telefone em apenas um deles, por exemplo, o site poderá mostrar números diferentes dependendo da página.



Endereço atual do restaurante:



Rua Lídia Lisfei, 227

Helena Maria, Osasco - SP

CEP 06253-080



O número correto informado para o restaurante é 227. Uma consulta ao Google Maps em 20/11/2026 mostrava o número 242, mas use o número 227 ao conferir ou atualizar os dados do site.



WhatsApp atual:



(11) 94835-9553



Dentro do link do WhatsApp, o número aparece sem espaços, parênteses ou traços:



5511948359553



Se o telefone mudar, atualize o número que aparece para o visitante e também o número usado no link. Caso contrário, o botão poderá continuar abrindo uma conversa com o telefone antigo.



Instagram atual:



@belloespetos.osasco



Se o perfil mudar, atualize o endereço do Instagram na configuração.

5\. Como mudar os horários

Os horários também ficam dentro de CLIENTE\_CONFIG, nos arquivos index.html, cardapio.html e mapa.html.



Procure por horarios. Você encontrará uma parte parecida com esta:

horarios: \[

&#x20; null,

&#x20; \["18:00", "23:30"],

&#x20; \["18:00", "23:30"],

&#x20; \["18:00", "23:30"],

&#x20; \["18:00", "23:30"],

&#x20; \["18:00", "23:30"],

&#x20; \["18:00", "23:30"]

]

A ordem começa no domingo e termina no sábado:



Domingo: primeiro item.

Segunda-feira: segundo item.

Terça-feira: terceiro item.

Quarta-feira: quarto item.

Quinta-feira: quinto item.

Sexta-feira: sexto item.

Sábado: sétimo item.



O valor null indica que não há horário cadastrado para aquele dia. No exemplo acima, o domingo está sem horário e os outros dias estão configurados das 18h às 23h30.



Para mudar um horário, altere os dois valores daquele dia. O primeiro é a hora de abertura e o segundo é a hora de fechamento. Use sempre o formato de 24 horas, com aspas e dois pontos. Por exemplo: \["17:00", "23:00"].



Faça a mesma alteração nos três arquivos. Não apague as vírgulas, os colchetes ou as aspas do código.



Também existe uma configuração chamada horarioTexto. Ela controla o texto de horário mostrado em algumas partes do site e usado pela personagem Bella. Atualize esse texto quando os horários mudarem.



A página inicial também tem um texto de horário escrito diretamente no HTML, atualmente “18h às 23h30”. Esse texto precisa ser atualizado separadamente.



Se não tiver certeza de qual trecho alterar, não apague nada. Peça ajuda antes de publicar.

6\. Como mudar os preços do cardápio

Os preços estão escritos diretamente nos arquivos do site.



Para encontrar os preços da página do cardápio:

1\. Abra cardapio.html.

2\. Pressione Ctrl + F.

3\. Pesquise menu-card-price.

4\. Procure o preço que deseja mudar e altere somente o valor que aparece na página.

Na página inicial, os preços usam o identificador product-price. Para encontrá-los, abra index.html e pesquise esse texto.



Atenção aos combos: o Combo Individual e o Combo Casal aparecem em mais de um lugar, incluindo as áreas de promoções e combos. Confira todas as aparições do produto para que ele não fique com preços diferentes.



Depois de alterar, pressione Ctrl + S para salvar cada arquivo.

7\. Como conferir as mudanças antes de publicar

Antes de enviar os arquivos para a internet, confira o resultado no computador.



No computador, abra a pasta site e dê dois cliques no arquivo index.html para abrir o site no navegador. No celular, abra o arquivo index.html pelo aplicativo de arquivos ou pelo navegador, se o aparelho permitir. Se não conseguir visualizar dessa forma, confira o site depois de publicar, usando o endereço público.



Confira se:

1\. O texto que você alterou está correto.

2\. Os preços aparecem como deveriam.

3\. Os horários estão certos.

4\. As imagens continuam aparecendo.

5\. Os botões e os links continuam funcionando.

Essa conferência ajuda a encontrar erros antes que os visitantes vejam a atualização.

8\. Como publicar uma atualização pelo computador ou celular

Salvar os arquivos no aparelho não atualiza o site que está na internet. Depois de editar, você precisa enviar a versão atualizada para a Cloudflare.



Pelo computador:

1\. Acesse https://dash.cloudflare.com/

2\. Entre em “Workers \& Pages”.

3\. Abra o projeto belloespetos.

4\. Procure a área de publicações, que pode aparecer como “Deployments”.

5\. Escolha a opção para fazer um novo envio de arquivos.

6\. Selecione o conteúdo completo da pasta site.

7\. Se aparecer a escolha entre “Production” e “Preview”, selecione “Production”.

8\. Aguarde a publicação terminar.

Pelo celular:

1\. Abra o navegador do celular e acesse https://dash.cloudflare.com/

2\. Entre na sua conta.

3\. Se a página estiver cortada ou faltarem opções, abra o menu do navegador e ative “Versão para computador” ou “Site para computador”.

4\. Entre em “Workers \& Pages” e abra o projeto belloespetos.

5\. Vá até “Deployments” e procure a opção de novo envio.

6\. Quando a Cloudflare pedir os arquivos, use o seletor de arquivos do celular para localizar o conteúdo atualizado da pasta site.

No celular, a seleção de pastas pode variar conforme o navegador. Se a página não permitir escolher a pasta inteira ou selecionar todos os arquivos necessários, faça a publicação pelo computador. Não envie apenas o index.html: as outras páginas, imagens e configurações também são necessárias.



Em qualquer aparelho, envie o conteúdo completo da pasta site, mesmo que tenha mudado apenas um preço.



Depois, abra o endereço público do site e confira as mudanças. Teste principalmente o WhatsApp, o Instagram, o mapa, o cardápio e os links entre as páginas.

9\. Como recuperar uma versão anterior

Se uma atualização deixar o site com algum problema, a Cloudflare mantém um histórico das publicações.

1\. Entre no painel da Cloudflare.

2\. Abra “Workers \& Pages” e selecione o projeto belloespetos.

3\. Entre em “Deployments”.

4\. Localize uma publicação anterior que estava funcionando.

5\. Confira a data antes de escolher a opção de voltar para aquela versão. Ela pode aparecer como “Rollback”.

Ao restaurar uma versão antiga, o site também volta aos dados daquela época. Isso inclui preços, horários, telefone e endereço. Depois da restauração, confira essas informações.

10\. Como fazer o site aparecer no Google

Atualmente, o arquivo \_headers contém esta configuração:

X-Robots-Tag: noindex, nofollow

Ela pede aos mecanismos de busca, como o Google, que não coloquem o site nos resultados de pesquisa.



Também pode existir uma configuração parecida dentro dos arquivos HTML, chamada noindex.



Quando o restaurante quiser permitir que o site apareça no Google, essas restrições precisarão ser removidas. Essa mudança deve ser feita com cuidado: se você não souber localizar as configurações, peça ajuda antes de editar o arquivo \_headers ou os arquivos HTML.



Mesmo depois de remover as restrições, o site pode levar um tempo para aparecer no Google. A inclusão nos resultados não é imediata nem garantida.

11\. Domínio próprio: opcional

O endereço terminado em pages.dev já funciona e pode ser divulgado. O restaurante não precisa comprar um domínio para manter o site no ar.



Se quiser usar um endereço como belloespetos.com.br, será necessário registrar o domínio, por exemplo, pelo Registro.br, e configurá-lo na Cloudflare.



O processo geral é:

1\. Adicione o domínio à conta Cloudflare.

2\. A Cloudflare mostrará quais servidores DNS devem ser usados.

3\. Entre na conta do Registro.br e substitua os servidores DNS antigos pelos informados pela Cloudflare.

4\. Aguarde a atualização.

5\. Volte ao projeto na Cloudflare e abra “Custom domains”.

6\. Adicione o domínio principal.

7\. Se quiser, adicione também o endereço com www.

Atenção: trocar os servidores DNS faz a Cloudflare assumir o gerenciamento do DNS do domínio. Se o domínio já for usado para e-mail ou outro serviço, os registros desse serviço também precisarão ser configurados na Cloudflare. Antes de trocar qualquer coisa, confirme se existem e-mails ou outros serviços ligados ao domínio. Se existirem, peça ajuda a quem administra esses serviços.

12\. Conferência final

Depois de publicar, abra o site pelo endereço público e confira:

1\. A página inicial abre normalmente.

2\. O cardápio mostra os preços corretos.

3\. O endereço aparece como Rua Lídia Lisfei, 227.

4\. O botão do WhatsApp abre o número correto.

5\. O Instagram abre o perfil do restaurante.

6\. O mapa mostra a localização certa.

7\. Os horários estão atualizados.

8\. As imagens aparecem.

9\. A política de privacidade e os termos de uso abrem.

10\. Você publicou em “Production”.

Também existe um endereço antigo de demonstração: belloespetos-abc.pages.dev. Publicar o novo site não apaga esse projeto antigo. Se ele não for mais necessário, você pode excluí-lo separadamente na Cloudflare, mas só faça isso depois de confirmar que o site definitivo está funcionando.

13\. Onde guardar os arquivos

Guarde uma cópia da pasta site em um local seguro. Pode ser no computador ou no celular, desde que você consiga encontrar os arquivos depois. Se possível, mantenha outra cópia em um serviço de armazenamento confiável.



Antes de fazer mudanças maiores, duplique a pasta e trabalhe na cópia. Assim, se alguma edição der errado, você ainda terá os arquivos anteriores para recuperar.



O endereço pages.dev pode ser divulgado assim que a publicação estiver concluída e o site tiver sido conferido. O domínio próprio pode ser configurado depois, se o restaurante decidir usar um.




14\. A aba do Bello Burger

O site agora tem duas abas no topo da página inicial: Bello Espetos e Bello Burger. As duas ficam no mesmo arquivo, index.html, e são publicadas juntas. Não existe arquivo novo para enviar.



Para abrir o site direto na aba do hambúrguer, use o endereço do site com #burger no final, por exemplo belloespetos.pages.dev/#burger. Esse é o link para colocar na bio do @bello.burger. O menu do topo das outras páginas também tem o atalho Burger.



As informações do Bello Burger ficam escritas no index.html, dentro do bloco que começa com id="burger". Para alterar, abra o index.html no Visual Studio Code, use Ctrl+F e procure pelo texto que quer trocar:

1\. Horário: procure por "Todos os dias". Hoje está 18h às 23h30, todos os dias.

2\. Endereço: procure por "Lídia Lisfei". Hoje está R. Lídia Lisfei, 210, Helena Maria, Osasco.

3\. Região de entrega: procure por "Osasco e Barueri".

4\. Link do iFood: procure por "bello-burger-helena-maria".

5\. Nota do Google: procure por "4,1" e "40 avaliações".

6\. Cardápio: cada lanche, porção e bebida tem o nome, a descrição e o preço escritos no index.html. Procure pelo nome do item (por exemplo "Bello Picanha") e troque o preço que aparece logo depois, como "R$ 34,99". As fotos ficam na pasta img/burger. Os preços foram copiados do iFood em 30/11/2026.



As avaliações mostradas na aba são as cinco melhores e mais recentes do Google (todas com 5 estrelas). Para trocar uma delas, procure pelo nome da pessoa e substitua o nome, a data e o texto, mantendo o resto do trecho igual.



O ícone redondo do topo muda conforme a aba. No Bello Espetos ele mostra o bello-logo.jpg e no Bello Burger mostra o burger-logo.jpg, os dois na pasta site. Para usar o logo oficial do Bello Burger, salve a imagem com o nome burger-logo.jpg (de preferência quadrada) e substitua o arquivo que está lá.
