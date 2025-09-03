<?php
declare(strict_types = 1);

namespace app\admin\controller\demo;

use app\AdminController;

class Index extends AdminController{
    

    public function index() {
        echo '后台首页控制器<br/>';
        return view('/demo/index/index');
    }

}
