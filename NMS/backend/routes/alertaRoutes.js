const express = require('express');
const router = express.Router();
const alertaController = require('../controllers/alertaController');

router.get('/', alertaController.getAlertas);
router.put('/:id', alertaController.updateAlerta);
router.get('/:id/historial', alertaController.getHistorial);

module.exports = router;
