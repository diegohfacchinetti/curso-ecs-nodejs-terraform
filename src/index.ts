import 'dotenv/config'
import express, { Request, Response } from 'express'
import { createServer } from 'http'
import { db, todos } from './db'
import { eq } from 'drizzle-orm'
import cors from 'cors'
import bodyParser from 'body-parser'
import compression from 'compression'
import helmet from 'helmet'
import { logger as pino } from './utils'
import pinoHttp from 'pino-http'
import { randomUUID } from 'crypto'


const app = express()

const logger = pinoHttp({
    logger: pino,
    genReqId: function (req: Request, res: Response) {
        const headerName = 'x-request-id'
        const hasId = req.id?? req.headers[headerName]
        if(hasId) {
            return hasId
        }

        const id = randomUUID()
        res.setHeader(headerName, id)
        return id
    }
})


app.use(bodyParser.json())
app.use(helmet())
app.use(compression())
app.use(cors())
app.use(logger)

app.get('/', (req: Request, res: Response) => {
    res.send("Hello World!")
})

app.get('/healthcheck', (req: Request, res: Response) => {
    try {
        res.status(200).send()
    } catch (error) {
        res.status(500).send()
    }
})

app.get('/api/v1/todos', async (req: Request, res: Response) => {
    try {
        const result = await db.select().from(todos)
        req.log.info(result)
        res.status(200).json(result)
    } catch (error) {
        console.log(error)
        res.status(500).send()
    }

})

app.get('/api/v1/todos/:id', async (req: Request, res: Response) => {
    try {
        const result = await db.select().from(todos).where(eq(todos.id, req.params.id))
        res.json(result)
    } catch (error) {
        console.log(error)
        res.status(500).send()
    }
})

app.post('/api/v1/todos', (req: Request, res: Response) => {
    res.send('POST TODOS')
})

app.patch('/api/v1/todos/:id', (req: Request, res: Response) => {
    res.send('PATCH TODOS BY ID')
})

app.delete('/api/v1/todos/:id', (req: Request, res: Response) => {
    res.send('DELETE TODOS BY ID')
})
const server = createServer(app)
const port = process.env.PORT || 8081

server.listen(port, () => {
    pino.info(`Server is running on port ${port}`)
})