<?php
// Local PoC template — run: php poc.php
function check($v) { return $v === 'expected'; }
var_dump(check('attacker-input'));
var_dump(check('expected'));
