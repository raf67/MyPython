from urllib.request import urlopen as uReq
from bs4 import BeautifulSoup as soup
import datetime
my_url = 'https://www.bbc.co.uk/sport/football/premier-league/scores-fixtures/2023-09'

#open conn, grab page data
uClient = uReq(my_url)
page_html = uClient.read()
uClient.close()

# html parsing
page_soup = soup(page_html, "html.parser")

# grabs each fixture/result
containers = page_soup.findAll("article", {"class":"sp-c-fixture"})
x = datetime.datetime.now()

filename = "results_feb10.csv"
f = open(filename, "w")
headers = "home team, home score, away score, away team, result date\n"
f.write(headers)

# loops all divs with classname = sp-c-fixture__wrapper
for container in containers:
    title_container = container.findAll("span", {"class":"gs-u-display-none gs-u-display-block@m qa-full-team-name sp-c-fixture__team-name-trunc"})
    home = title_container[0].text

    title_container = container.findAll("span", {"class":"sp-c-fixture__number sp-c-fixture__number--home sp-c-fixture__number--ft"})
    homescore = title_container[0].text

    title_container = container.findAll("span", {"class":"sp-c-fixture__number sp-c-fixture__number--away sp-c-fixture__number--ft"})
    awayscore = title_container[0].text

    title_container = container.findAll("span", {"class":"gs-u-display-none gs-u-display-block@m qa-full-team-name sp-c-fixture__team-name-trunc"})
    away = title_container[1].text
    f.write(home + "," + homescore + "," + awayscore + "," + away  + "," + "2020-02-10\n")
    print("2020-02-10" + " " + home + " " + homescore + " " + awayscore + " " + away)
f.close()



