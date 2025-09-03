<?php
declare (strict_types = 1);

namespace app\admin\model;

use think\Model;
/**
 * @mixin \think\Model
 */
class Demo extends Model
{

    // 自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';
    
    // 定义时间戳字段名
    protected $createTime = 'create_time';
    protected $updatetime = 'update_time';

    // 字段修改器
    public function setSortAttr($value) 
    {
        if (is_empty($value)) {
            return self::max('id') + 1;
        }

        return $value;
    }
}
