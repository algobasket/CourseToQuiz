<?php
/**
 * One-off CI3 model → CI4 model converter (run from repo root).
 */
$srcDir = '/tmp/ci3_application/models';
$dstDir = __DIR__ . '/../app/Models';

$map = [
    'Auth_model.php' => 'AuthModel.php',
    'Category_model.php' => 'CategoryModel.php',
    'Courses_model.php' => 'CoursesModel.php',
    'Crud_model.php' => 'CrudModel.php',
    'Payment_model.php' => 'PaymentModel.php',
    'Question_answer_model.php' => 'QuestionAnswerModel.php',
    'Quiz_model.php' => 'QuizModel.php',
    'Report_model.php' => 'ReportModel.php',
    'Setting_model.php' => 'SettingModel.php',
    'Subscription_model.php' => 'SubscriptionModel.php',
    'User_model.php' => 'UserModel.php',
    'Welcome_model.php' => 'WelcomeModel.php',
];

foreach ($map as $src => $dst) {
    $content = file_get_contents("$srcDir/$src");
    $class = pathinfo($dst, PATHINFO_FILENAME);
    $content = preg_replace('/^<\?php\s*class \w+ extends CI_Model\{?/m', '', $content);
    $content = preg_replace('/\}\s*\?>\s*$/s', '', $content);
    $content = str_replace('$this->session->userdata', 'session()->get', $content);
    $content = str_replace("->num_rows()", '->getNumRows()', $content);
    $content = str_replace('->result_array()', '->getResultArray()', $content);
    $content = str_replace("->insert_id()", '->insertID()', $content);
    $content = str_replace("order_by('id', 'RANDOM')", "orderBy('id', 'RANDOM')", $content);

    $out = "<?php\n\nnamespace App\\Models;\n\nuse CodeIgniter\\Model;\n\nclass $class extends Model\n{\n    protected \$DBGroup = 'default';\n    protected \$returnType = 'array';\n    protected \$useTimestamps = false;\n\n    public function __construct(?\\CodeIgniter\\Database\\ConnectionInterface \$db = null)\n    {\n        parent::__construct(\$db);\n    }\n" . trim($content) . "\n}\n";
    file_put_contents("$dstDir/$dst", $out);
    echo "Wrote $dst\n";
}