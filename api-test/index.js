import cors from 'cors'
import express from 'express'
import clientRouter from './src/controllers/client.js'

const app = express()
const { urlencoded, json } = express
const corsOptions = {
  origin: '*',
  optionSuccessStatus: 200
}

app.use(json())
app.use(urlencoded({ extended: true }))



app.use(cors(corsOptions))


app.use('/api', clientRouter)

app.listen(3000, () => {
  console.log('Server running on port 3000 🤖')
})