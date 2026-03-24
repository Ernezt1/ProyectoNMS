const express = require('express');
const router = express.Router();
const interfaceController = require('../controllers/interfaceController');

router.get('/', interfaceController.getInterfaces);
router.get('/:id', interfaceController.getInterfaceById);
router.post('/', interfaceController.createInterface);
router.put('/:id', interfaceController.updateInterface);
router.delete('/:id', interfaceController.deleteInterface);

module.exports = router;