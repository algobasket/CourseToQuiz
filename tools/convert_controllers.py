#!/usr/bin/env python3
"""Convert CI3 controllers under /tmp/ci3_application/controllers to CI4 app/Controllers."""
import re
import os
from pathlib import Path

SRC = Path("/tmp/ci3_application/controllers")
DST = Path("/agent/repos/CourseToQuiz/app/Controllers")

MODEL_MAP = {
    "auth_model": "authModel",
    "crud_model": "crudModel",
    "courses_model": "coursesModel",
    "quiz_model": "quizModel",
    "report_model": "reportModel",
    "user_model": "userModel",
    "welcome_model": "welcomeModel",
    "category_model": "categoryModel",
    "payment_model": "paymentModel",
    "setting_model": "settingModel",
    "subscription_model": "subscriptionModel",
    "question_answer_model": "questionAnswerModel",
}

def pascal(name: str) -> str:
    return "".join(p.capitalize() for p in re.split(r"[_-]", name))


def convert_body(body: str) -> str:
    body = re.sub(r"defined\s*\(\s*'BASEPATH'\s*\).*?;", "", body)
    body = re.sub(r"use Spipu\\Html2Pdf.*?;\n", "", body, flags=re.S)
    body = re.sub(r"use checkAuth;\s*", "", body)
    body = re.sub(r"trait checkAuth.*", "", body)
    body = body.replace("function __construct()", "public function initController(\\CodeIgniter\\HTTP\\RequestInterface $request, \\CodeIgniter\\HTTP\\ResponseInterface $response, \\Psr\\Log\\LoggerInterface $logger)\n    {\n        parent::initController($request, $response, $logger);")
    body = re.sub(r"parent::__construct\(\);\s*", "", body)
    for old, new in MODEL_MAP.items():
        body = body.replace(f"$this->load->model('{old}')", f"$this->{new} = model('{pascal(old.replace('_model',''))}Model')")
        body = body.replace(f"model('{old}')", f"model('{pascal(old.replace('_model',''))}Model')")
        body = re.sub(rf"\$this->{old.replace('_model','')}_model", f"$this->{new}", body)
        body = re.sub(rf"\$this->{old}\b", f"$this->{new}", body)
    body = body.replace("$this->load->helper(", "helper(")
    body = re.sub(r"\$this->load->library\('form_validation'\);?", "", body)
    body = re.sub(r"\$this->load->library\('upload'[^)]*\);?", "", body)
    body = re.sub(r"\$this->load->library\('image_lib'[^)]*\);?", "", body)
    body = body.replace("$this->input->post(", "$this->request->getPost(")
    body.replace("$this->input->get(", "$this->request->getGet(")
    body = body.replace("$this->session->userdata(", "session()->get(")
    body = body.replace("$this->session->set_userdata(", "session()->set(")
    body = body.replace("$this->session->set_flashdata(", "session()->setFlashdata(")
    body = body.replace("$this->session->unset_userdata(", "session()->remove(")
    body = body.replace("$this->uri->segment(", "$this->request->getUri()->getSegment(")
    body = re.sub(r"\$this->load->view\(([^)]+)\);", r"return view(\1);", body)
    body = re.sub(r"redirect\('([^']+)'\);", r"return redirect()->to(site_url('\1'));", body)
    body = re.sub(r"redirect\((\$[^)]+)\);", r"return redirect()->to(\1);", body)
    body = body.replace("validation_errors()", "\\Config\\Services::validation()->getErrors()")
    body = re.sub(r"\$this->form_validation->set_rules\(([^)]+)\);", r"# validation rule: \1", body)
    body = re.sub(r"if\s*\(\s*\$this->form_validation->run\(\)\s*==\s*FALSE\s*\)", "if (false /* form validation skipped */)", body)
    body = re.sub(r"if\s*\(\s*\$this->form_validation->run\(\)\s*==\s*TRUE\s*\)", "if (true)", body)
    body = body.replace("$this->upload->", "$this->request->getFile(...) // upload removed ")
    body = body.replace("$this->email->", "// email removed $this->email->")
    return body


def convert_file(src: Path, dst: Path, base: str):
    code = src.read_text()
    m = re.search(r"class\s+(\w+)\s+extends\s+(\w+)", code)
    if not m:
        return
    cls, ext = m.group(1), m.group(2)
    body = convert_body(code)
    ns = "App\\Controllers\\Admin" if "admin" in str(src.parent) else "App\\Controllers"
    if ext == "Base":
        ext = "SecureController"
    elif ext == "ALGO_Auth":
        ext = "AuthGateController"
    elif ext == "CI_Controller":
        ext = "BaseController"
    use = "use App\\Controllers\\SecureController;\n" if ext == "SecureController" else ""
    use += "use App\\Controllers\\AuthGateController;\n" if ext == "AuthGateController" else ""
    out = f"<?php\n\nnamespace {ns};\n\nuse App\\Controllers\\AuthGateController;\nuse App\\Controllers\\SecureController;\nuse CodeIgniter\\HTTP\\ResponseInterface;\n\nclass {cls} extends {ext}\n{{\n"
    # strip header through first {
    body_only = re.sub(r"^.*?class\s+\w+\s+extends\s+\w+\s*\{", "", body, count=1, flags=re.S)
    body_only = body_only.rstrip().rstrip("}")
    out += body_only + "\n}\n"
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text(out)
    print(dst)


for path in SRC.rglob("*.php"):
  if path.name.lower() == path.stem.lower() + ".php":
    rel = path.relative_to(SRC)
    if rel.parts[0] == "admin":
      dst = DST / "Admin" / rel.name
    else:
      dst = DST / rel.name
    convert_file(path, dst, "")