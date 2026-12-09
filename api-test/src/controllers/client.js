import { Router } from 'express'
const router = Router()

router.get('/test', (req, res) => {
  const { name, email } = req.query
  res.json({ name, email })
})

export default router