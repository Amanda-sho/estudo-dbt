from bs4 import BeautifulSoup
with open("scraper/pagina_teste.html", "r", encoding="utf'-8") as arquivo:
          conteudo = arquivo.read() 

soup =BeautifulSoup(conteudo, "html.parser")
          
imoveis = soup.find_all("div", class_="imovel")

for imovel in imoveis:
  titulo = imovel.find("h2").text
  preco = imovel.find("span", class_="preco").text
  cidade = imovel.find("span", class_="cidade").text
  print (titulo)
  print (preco)
  print (cidade)