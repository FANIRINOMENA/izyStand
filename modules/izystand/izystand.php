<?php
if (!defined('_PS_VERSION_')) {
    exit;
}

class Izystand extends Module
{
    public function __construct()
    {
        $this->name = 'izystand';
        $this->tab = 'front_office_features';
        $this->version = '1.0.0';
        $this->author = 'IZY STAND';
        $this->need_instance = 0;
        $this->ps_versions_compliancy = [
            'min' => '1.7',
            'max' => _PS_VERSION_
        ];
        $this->bootstrap = true;

        parent::__construct();

        $this->displayName = $this->l('IZY STAND');
        $this->description = $this->l('Module pour la présentation des stands en bois intelligent');
        
        $this->confirmUninstall = $this->l('Êtes-vous sûr de vouloir désinstaller?');
    }

    public function install()
    {
        if (!parent::install() ||
            !$this->registerHook('displayHome') ||
            !$this->registerHook('displayHeader') ||
            !$this->installDb()) {
            return false;
        }
        return true;
    }

    public function uninstall()
    {
        if (!parent::uninstall() || !$this->uninstallDb()) {
            return false;
        }
        return true;
    }

    private function installDb()
    {
        $sql = include dirname(__FILE__) . '/sql/install.sql';
        return Db::getInstance()->execute($sql);
    }

    private function uninstallDb()
    {
        return Db::getInstance()->execute('DROP TABLE IF EXISTS ' . _DB_PREFIX_ . 'izystand');
    }

    public function hookDisplayHeader()
    {
        $this->context->controller->registerStylesheet(
            'izystand-css',
            'modules/' . $this->name . '/views/css/izystand.css',
            ['media' => 'all', 'priority' => 150]
        );
        
        $this->context->controller->registerJavascript(
            'izystand-js',
            'modules/' . $this->name . '/views/js/izystand.js',
            ['position' => 'bottom', 'priority' => 150]
        );
    }

    public function hookDisplayHome($params)
    {
        $this->context->smarty->assign([
            'izystand_title' => $this->l('Le stand en bois intelligent'),
            'izystand_description' => $this->l('Pensé pour simplifier vos événements'),
            'features' => [
                [
                    'icon' => 'compact',
                    'title' => $this->l('COMPACT'),
                    'description' => $this->l('Design compact et portable')
                ],
                [
                    'icon' => 'facile',
                    'title' => $this->l('FACILE'),
                    'description' => $this->l('Simple à monter et utiliser')
                ],
                [
                    'icon' => 'rapide',
                    'title' => $this->l('RAPIDE'),
                    'description' => $this->l('Installation en quelques minutes')
                ]
            ]
        ]);

        return $this->display(__FILE__, 'views/templates/hook/displayHome.tpl');
    }

    public function getContent()
    {
        return $this->display(__FILE__, 'views/templates/admin/configure.tpl');
    }
}