const express = require('express');
const router = express.Router();
const mapaController = require('../controllers/mapaController');

router.get('/', mapaController.getMapas);
router.post('/', mapaController.createMapa);

module.exports = router;