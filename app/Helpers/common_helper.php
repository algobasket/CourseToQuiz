<?php
 if( ! function_exists('jsonPreetify')){
   function jsonPreetify($data){
     return json_encode($data,JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
   }
 }

 if( ! function_exists('jsonReadableHuman')){
    function jsonReadableHuman($json){
      $result      = '';
    $pos         = 0;
    $strLen      = strlen($json);
    $indentStr   = '  ';
    $newLine     = "\n";
    $prevChar    = '';
    $outOfQuotes = true;

    for ($i=0; $i<=$strLen; $i++) {

        // Grab the next character in the string.
        $char = substr($json, $i, 1);

        // Are we inside a quoted string?
        if ($char == '"' && $prevChar != '\\') {
            $outOfQuotes = !$outOfQuotes;

        // If this character is the end of an element,
        // output a new line and indent the next line.
        } else if(($char == '}' || $char == ']') && $outOfQuotes) {
            $result .= $newLine;
            $pos --;
            for ($j=0; $j<$pos; $j++) {
                $result .= $indentStr;
            }
        }

        // Add the character to the result string.
        $result .= $char;

        // If the last character was the beginning of an element,
        // output a new line and indent the next line.
        if (($char == ',' || $char == '{' || $char == '[') && $outOfQuotes) {
            $result .= $newLine;
            if ($char == '{' || $char == '[') {
                $pos ++;
            }

            for ($j = 0; $j < $pos; $j++) {
                $result .= $indentStr;
            }
        }

        $prevChar = $char;
    }

    return $result;
    }
 }

 if( ! function_exists('time_stamp')){
   function time_stamp($session_time)
    {

    $time_difference = time() - $session_time ;
    $seconds = $time_difference ;
    $minutes = round($time_difference / 60 );
    $hours = round($time_difference / 3600 );
    $days = round($time_difference / 86400 );
    $weeks = round($time_difference / 604800 );
    $months = round($time_difference / 2419200 );
    $years = round($time_difference / 29030400 );
    // Seconds
    if($seconds <= 60)
    {
    echo "$seconds seconds ago";
    }
    //Minutes
    else if($minutes <=60)
    {

        if($minutes==1)
       {
        echo "one minute ago";
        }
        else
        {
         echo "$minutes minutes ago";
        }

    }
    //Hours
    else if($hours <=24)
    {

      if($hours==1)
     {
      echo "one hour ago";
     }
     else
     {
      echo "$hours hours ago";
     }

    }
    //Days
    else if($days <= 7)
    {

     if($days==1)
     {
      echo "one day ago";
     }
     else
     {
      echo "$days days ago";
      }

    }
    //Weeks
    else if($weeks <= 4)
    {

      if($weeks==1)
     {
      echo "one week ago";
      }
     else
     {
      echo "$weeks weeks ago";
     }

    }
    //Months
    else if($months <=12)
    {

      if($months==1)
     {
      echo "one month ago";
      }
     else
     {
      echo "$months months ago";
      }

    }
    //Years
    else
    {

      if($years==1)
      {
       echo "one year ago";
      }
      else
     {
       echo "$years years ago";
      }

    }

   }

 }

 if( ! function_exists('getStatusName')){
    function getStatusName($statusId){
      $crud = model(\App\Models\CrudModel::class);
      $row = $crud->getOneRecord('status',['id' => $statusId]);
      return $row[0]['status_name'] ?? '';
    }
 }



if( ! function_exists('imageSearch')){
    include APPPATH . "Libraries/simplehtmldom/simple_html_dom.php";
 function imageSearch($word){
   $search_keyword=str_replace(' ','+',$word);
   $newhtml =file_get_html("https://www.google.com/search?q=".$search_keyword."&tbm=isch");
   $result_image_source = $newhtml->find('img',0)->src;
   return $result_image_source;
 }
}

if( ! function_exists('getStatusBgClassName')){
    function getStatusBgClassName($statusId){
       if($statusId == 1 || $statusId == 4){
          return "bg-success";
       }elseif($statusId == 3 || $statusId == 6 || $statusId == 0){
          return "bg-danger";
       }elseif($statusId == 5 || $statusId == 2){
          return "bg-warning";
       }
    }
}

if( ! function_exists('isCourseQuizAvailable')){
   function isCourseQuizAvailable($courseId){
     return model(\App\Models\QuizModel::class)->isCourseQuizAvailable($courseId);
   }
}

if( ! function_exists('browseCourse')){
   function browseCourse(){
     $report = model(\App\Models\ReportModel::class);
     return [
       'total_course' => $report->total_course(),
       'total_quiz' => $report->total_quiz(),
       'total_quiz_questions' => $report->total_questions(),
     ];
   }
}

if( ! function_exists('getNoOfQuizInsideCategory')){
   function getNoOfQuizInsideCategory($categoryId){
     return model(\App\Models\ReportModel::class)->getNoOfQuizInsideCategory($categoryId);
   }
}

if( ! function_exists('getNoOfCourseInsideCategory')){
   function getNoOfCourseInsideCategory($categoryId){
     return model(\App\Models\ReportModel::class)->getNoOfCourseInsideCategory($categoryId);
   }
}

if( ! function_exists('courseSubscribers')){
  function courseSubscribers($courseName){
    return model(\App\Models\QuizModel::class)->courseSubscribers($courseName);
  }
}

if (! function_exists('course_date_timestamp')) {
    function course_date_timestamp(array $course): ?int
    {
        $raw = $course['updated'] ?? null;
        if ($raw === null || $raw === '' || $raw === '0000-00-00 00:00:00') {
            $raw = $course['created'] ?? null;
        }
        if ($raw === null || $raw === '') {
            return null;
        }
        if (preg_match('/^\d{2}-\d{2}-\d{4}$/', (string) $raw)) {
            $dt = \DateTime::createFromFormat('d-m-Y', (string) $raw);

            return $dt ? $dt->getTimestamp() : null;
        }
        $ts = strtotime((string) $raw);

        return $ts !== false ? $ts : null;
    }
}

if (! function_exists('echo_course_time_ago')) {
    function echo_course_time_ago(array $course): void
    {
        $ts = course_date_timestamp($course);
        $minTs = strtotime('2000-01-01');
        if ($ts === null || $ts < $minTs || $ts > time()) {
            echo 'Recently updated';

            return;
        }
        time_stamp($ts);
    }
}

if (! function_exists('course_card_image_src')) {
    function course_card_image_src(array $course): string
    {
        $isAuto = (int) ($course['is_google_autoload'] ?? 0) === 1;
        $imageLink = $isAuto
            ? imageSearch('udemy+HD+' . $course['course_name'])
            : (string) ($course['image_link'] ?? '');
        if ($imageLink === '') {
            return '';
        }
        if (preg_match('#^https?://#i', $imageLink)) {
            return $imageLink;
        }

        return base_url(ltrim($imageLink, '/'));
    }
}

if (! function_exists('course_card_image_placeholder')) {
    function course_card_image_placeholder(string $title): string
    {
        $label = htmlspecialchars(mb_substr($title, 0, 36), ENT_QUOTES, 'UTF-8');
        $svg = '<svg xmlns="http://www.w3.org/2000/svg" width="400" height="225">'
            . '<rect fill="#343a40" width="100%" height="100%"/>'
            . '<text fill="#f8f9fa" x="50%" y="50%" dominant-baseline="middle" text-anchor="middle" '
            . 'font-family="system-ui,sans-serif" font-size="15">' . $label . '</text></svg>';

        return 'data:image/svg+xml,' . rawurlencode($svg);
    }
}

if (! function_exists('course_detail_image_src')) {
    function course_detail_image_src(array $course): string
    {
        $src = course_card_image_src($course);
        $link = (string) ($course['image_link'] ?? '');
        if ($link === '' || preg_match('#^https?://#i', $link) || (int) ($course['is_google_autoload'] ?? 0) === 1) {
            return $src;
        }

        $relative = ltrim($link, '/');
        $fullRelative = preg_replace('/_thumb(\.[A-Za-z0-9]+)$/', '$1', $relative);
        if (is_string($fullRelative) && $fullRelative !== $relative && is_file(FCPATH . $fullRelative)) {
            return base_url($fullRelative);
        }

        return $src;
    }
}

if (! function_exists('is_trending')) {
    /**
     * True when a course or category row is marked trending.
     */
    function is_trending($row): bool
    {
        if (! is_array($row)) {
            return false;
        }

        return (int) ($row['trending'] ?? 0) === 1;
    }
}

 ?>
