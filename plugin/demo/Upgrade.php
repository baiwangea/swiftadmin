<?php

namespace plugin\demo;

/**
 * 演示插件
 * 升级脚本
 */
class Upgrade
{
    /**
     * 插件升级方法
     * @access public
     * @return bool
     */
    public function execute()
    {
        var_dump('Upgrade');
        return true;
    }
}
