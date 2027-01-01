<?php
$path = dirname(__DIR__) . '/app/Models/QuizModel.php';
$c = file_get_contents($path);
$c = preg_replace('/function __construct\(\)\{\s*parent::__construct\(\);\s*\}/', '', $c);
$c = preg_replace('/\$this->db->select\(([^)]+)\)\s*->from\(\'([^\']+)\'\)/', "\$this->db->table('$2')->select($1)", $c);
$c = preg_replace('/\$this->db->where\(([^)]+)\)->get\(\'([^\']+)\'\)/', "\$this->db->table('$2')->where($1)->get()", $c);
$c = preg_replace('/\$this->db->where\(\[([^\]]+)\]\)->get\(\'([^\']+)\'\)/', "\$this->db->table('$2')->where([$1])->get()", $c);
$c = preg_replace('/\$this->db->where\(\'([^\']+)\',([^)]+)\)->get\(\'([^\']+)\'\)/', "\$this->db->table('$3')->where('$1',$2)->get()", $c);
file_put_contents($path, $c);
echo "fixed\n";