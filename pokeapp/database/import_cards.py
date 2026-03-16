
# Script to import full Pokémon card dataset using the Pokémon TCG API
import requests, psycopg2

conn = psycopg2.connect(database="pokemon",user="postgres",password="password")
cur = conn.cursor()

page = 1
while True:
    r = requests.get(f"https://api.pokemontcg.io/v2/cards?pageSize=250&page={page}").json()
    cards = r["data"]
    if not cards:
        break

    for c in cards:
        cur.execute("""
        INSERT INTO cards(id,set_id,name,number,rarity,image_small,image_large)
        VALUES(%s,%s,%s,%s,%s,%s,%s)
        ON CONFLICT DO NOTHING
        """,(
            c["id"],
            c["set"]["id"],
            c["name"],
            c["number"],
            c.get("rarity"),
            c["images"]["small"],
            c["images"]["large"]
        ))
    conn.commit()
    page += 1
