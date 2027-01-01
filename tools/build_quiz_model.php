<?php
$src = file_get_contents('/tmp/ci3_application/models/Quiz_model.php');
$src = preg_replace('/^<\?php.*?\{/s', '', $src, 1);
$src = preg_replace('/\}\s*\?>\s*$/s', '', $src);
$map = [
    '->num_rows()' => '->getNumRows()',
    '->result_array()' => '->getResultArray()',
    '$this->session->userdata' => 'session()->get',
    "->order_by('id', 'RANDOM')" => "->orderBy('RAND()')",
    '$this->db->insert(' => '$this->db->table(',
];
foreach ($map as $from => $to) {
    $src = str_replace($from, $to, $src);
}
$src = preg_replace("/\\\$this->db->table\\('([^']+)',\\[/", "\$this->db->table('$1')->insert([", $src);
$src = preg_replace('/\\\$this->db->select\\(([^)]+)\\)\s*->from\\(\'([^\']+)\'\\)/', "\$this->db->table('$2')->select($1)", $src);
$src = preg_replace('/\\\$this->db->where\\(\\[([^]]+)\\]\\)->get\\(\'([^\']+)\'\\)/', "\$this->db->table('$2')->where([$1])->get()", $src);
$src = preg_replace('/\\\$this->db->where\\(([^)]+)\\)->get\\(\'([^\']+)\'\\)/', "\$this->db->table('$2')->where($1)->get()", $src);
$src = preg_replace('/\\\$this->db->where\\(\'([^\']+)\',([^)]+)\\)->get\\(\'([^\']+)\'\\)/', "\$this->db->table('$3')->where('$1',$2)->get()", $src);
$out = "<?php\n\nnamespace App\\Models;\n\nuse CodeIgniter\\Model;\n\nclass QuizModel extends Model\n{\n    protected \$DBGroup = 'default';\n" . trim($src) . "\n}\n";
file_put_contents(dirname(__DIR__) . '/app/Models/QuizModel.php', $out);
echo "QuizModel written\n";