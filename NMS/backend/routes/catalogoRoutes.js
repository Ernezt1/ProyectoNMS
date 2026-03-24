const express = require('express');
const router = express.Router();
const catalogoController = require('../controllers/catalogoController');

router.get('/marcas', catalogoController.getMarcas);
router.get('/tipos', catalogoController.getTipos);

module.exports = router;