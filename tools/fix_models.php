<?php
$dir = __DIR__ . '/../app/Models';
foreach (glob("$dir/*.php") as $file) {
    $c = file_get_contents($file);
    $c = preg_replace('/\nfunction __construct\(\)\{\s*parent::__construct\(\);\s*\}\s*/', "\n", $c);
    $c = preg_replace_callback(
        '/\$this->db->select\(([^;]+)\)\s*->from\(([^)]+)\)/s',
        static fn ($m) => '$this->db->table(' . $m[2] . ')->select(' . $m[1] . ')',
        $c
    );
    $c = str_replace('$this->db->insert(', '$this->db->table(', $c);
    $c = preg_replace('/\$this->db->table\(([^,]+),(\$)/', '$this->db->table($1)->insert($2', $c);
    // Fix insert: table(name,data) wrong - revert broken inserts
    $c = preg_replace(
        "/\\\$this->db->table\\('([^']+)'\\)->insert\\(\\$/",
        "\$this->db->table('$1')->insert(",
        $c
    );
    // Manual fix for simple inserts
    $c = preg_replace(
        '/\$this->db->table\(([^)]+)\),\s*(\$[a-zA-Z]+|\[)/',
        '$this->db->table($1)->insert($2',
        $c
    );
    $c = str_replace('$this->db->where(', '$this->db->table(\'user\')->where(', $c);
    file_put_contents($file, $c);
    echo basename($file) . "\n";
}