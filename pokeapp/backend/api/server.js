
const express = require("express")
const {Pool} = require("pg")

const app = express()
app.use(express.json())

const db = new Pool({
 user:"postgres",
 database:"pokemon"
})

app.get("/sets", async(req,res)=>{
 const sets = await db.query("SELECT * FROM sets ORDER BY release_date")
 res.json(sets.rows)
})

app.get("/set/:id/cards", async(req,res)=>{
 const cards = await db.query("SELECT * FROM cards WHERE set_id=$1",[req.params.id])
 res.json(cards.rows)
})

app.listen(3000,()=>console.log("API running"))
