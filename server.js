const path = require('path')
const express = require('express')
const logger = require('morgan')
const favicon = require('serve-favicon')

const apiRouter = require('./api/routes/index')

const PORT = process.env.PORT || 3000
const app = express()

app.use(logger('dev'))
app.use(express.static(path.join('public')))
app.use('/vendor/bootstrap', express.static(path.join(__dirname, 'node_modules/bootstrap/dist')))
app.use('/vendor/bootstrap-icons', express.static(path.join(__dirname, 'node_modules/bootstrap-icons/font')))
app.use('/vendor/jquery', express.static(path.join(__dirname, 'node_modules/jquery/dist')))
app.use('/vendor/chart.js', express.static(path.join(__dirname, 'node_modules/chart.js/dist')))
app.use(express.json())
app.use('/api', apiRouter)
app.use(favicon(path.join('public', 'img', 'favicon.png')))

app.listen(PORT, () => console.log(`Server running on port ${PORT}`))
