function dinstall_homebrew_maestro
    brew tap mobile-dev-inc/tap
    brew trust --formula mobile-dev-inc/tap/maestro
    brew install mobile-dev-inc/tap/maestro
end

set mobile_device_types moto vivo
set mobile_only_moto_device_types moto 

function dsearch_adb_app_package
    set pkgName $argv[1]
    adb shell pm list packages | grep $pkgName
end

function drun_adb_devices
    adb kill-server && adb start-server
    adb devices
end

set appIds yybao com.tencent.android.qqdownloader \
    all_apps com.all.apps \
    taobao com.taobao.taobao \
    xigua_shipin com.ss.android.article.video‌ \
    hongguo_mianfei_duanju com.phoenix.read \
    google_chrome com.android.chrome \
    toutiao_lite com.ss.android.article.lite \
    toutiao_base com.ss.android.article.news \
    meituan com.sankuai.meituan \
    uc_browser_lite com.ucmobile.lite \
    aiqiyi com.qiyi.video.lite \
    kuaiying com.kwai.videoeditor \
    baidumap com.baidu.BaiduMap \
    kuaishou_lite com.kuaishou.nebula \
    kuaishou_base com.smile.gifmaker

set deviceIds @moto ZY32M7GPDD \
    @vivo 000003764c24664e

function run_maestro_app --argument-names fileName appName envKey1 envValue1 envKey2 envValue2
    set -l appId (dict get appIds $appName)
    set -l deviceId (dict get deviceIds @moto)

    info_red_color " 🎉 appName is <$appName>"
    info_red_color " 🎉 appId is <$appId>"
    info_red_color " 🎉 deviceType is <@moto>"
    info_red_color " 🎉 deviceId is <$deviceId>"

    set file_path $TRUJUNZHANG_DOTFILES_HOME/config/Maestro/"$fileName".yaml

    if test -n "$envKey2"
        info_red_color " 🎉 EnvKey1 argument provided: $envKey1"
        info_red_color " 🎉 EnvValue1 argument provided: $envValue1"
        info_red_color " 🎉 EnvKey2 argument provided: $envKey2"
        info_red_color " 🎉 EnvValue2 argument provided: $envValue2"
        maestro --device $deviceId test -e appId=$appId -e deviceType=$deviceType -e $envKey1=$envValue1 -e $envKey2=$envValue2 "$file_path"
    else
        info_green_color " 💥 Error: EnvKey2 argument is not set"

        if test -n "$envKey1"
            info_red_color " 🎉 EnvKey1 argument provided: $envKey1"
            info_red_color " 🎉 EnvValue1 argument provided: $envValue1"
            maestro --device $deviceId test -e appId=$appId -e deviceType=$deviceType -e $envKey1=$envValue1 "$file_path"
        else
            info_green_color " 💥 Error: EnvKey1 argument is not set"
            maestro --device $deviceId test -e appId=$appId -e deviceType=$deviceType "$file_path"
        end
    end
end

function run_with_buttonIndex_in_maestro_app --argument-names fileName appName deviceType buttonIndex
    set -l appId (dict get appIds $appName)
    set -l deviceId (dict get deviceIds $deviceType)

    info_red_color " 🎉 appName is <$appName>"
    info_red_color " 🎉 appId is <$appId>"
    info_red_color " 🎉 deviceType is <$deviceType>"
    info_red_color " 🎉 deviceId is <$deviceId>"
    info_red_color " 🎉 buttonIndex is <$buttonIndex>"

    set file_path $TRUJUNZHANG_DOTFILES_HOME/config/Maestro/"$fileName".yaml

    maestro --device $deviceId test -e appId=$appId -e deviceType=$deviceType -e buttonIndex=$buttonIndex "$file_path"
end

function run_special_device_in_maestro_app --argument-names fileName appName deviceType
    set -l appId (dict get appIds $appName)
    set -l deviceId (dict get deviceIds $deviceType)

    info_red_color " 🎉 appName is <$appName>"
    info_red_color " 🎉 appId is <$appId>"
    info_red_color " 🎉 deviceType is <$deviceType>"
    info_red_color " 🎉 deviceId is <$deviceId>"

    set file_path $TRUJUNZHANG_DOTFILES_HOME/config/Maestro/"$fileName".yaml

    maestro --device $deviceId test -e appId=$appId -e deviceType=$deviceType "$file_path"
end

alias dmaestro_kuaiying_watch_and_return_9="run_maestro_app moto_kuaiying_only_watch_and_return kuaiying"

alias dmaestro_toutiao_base_任务_赚钱页面_9="run_special_device_in_maestro_app moto_toutiao_tasks_in_the_zhuangqian_page toutiao_base @moto"
alias dmaestro_toutiao_lite_任务_赚钱页面_9="run_special_device_in_maestro_app moto_toutiaolite_tasks_in_the_zhuangqian_page toutiao_lite @moto"

alias dmaestro_vivo_kuaishou_lite_打卡_观看精彩视频_9="run_special_device_in_maestro_app vivo_kuaishoulite_watch_ads kuaishou_lite @vivo"

# kuaishou lite
alias dmaestro_kuaishou_lite_领金币_pos_11="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_lite buttonText 领金币 buttonIndex 0"
alias dmaestro_kuaishou_lite_领金币_pos_12="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_lite buttonText 领金币 buttonIndex 1"

alias dmaestro_kuaishou_lite_去领取_pos_21="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_lite buttonText 去领取 buttonIndex 0"
alias dmaestro_kuaishou_lite_去领取_pos_22="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_lite buttonText 去领取 buttonIndex 1"

alias dmaestro_kuaishou_lite_去打开_pos_31="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_lite buttonText 去打开 buttonIndex 0"
alias dmaestro_kuaishou_lite_去打开_pos_32="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_lite buttonText 去打开 buttonIndex 1"

alias dmaestro_kuaishou_lite_去浏览_pos_41="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_lite buttonText 去浏览 buttonIndex 0"
alias dmaestro_kuaishou_lite_去浏览_pos_42="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_lite buttonText 去浏览 buttonIndex 1"

# kuaishou base
alias dmaestro_kuaishou_base_去领取_pos_11="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_base buttonText 去领取 buttonIndex 0"
alias dmaestro_kuaishou_base_去领取_pos_12="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_base buttonText 去领取 buttonIndex 1"

alias dmaestro_kuaishou_base_去打开_pos_21="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_base buttonText 去打开 buttonIndex 0"
alias dmaestro_kuaishou_base_去打开_pos_22="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_base buttonText 去打开 buttonIndex 1"

alias dmaestro_kuaishou_base_去浏览_pos_31="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_base buttonText 去浏览 buttonIndex 0"
alias dmaestro_kuaishou_base_去浏览_pos_32="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_base buttonText 去浏览 buttonIndex 1"

alias dmaestro_kuaishou_base_去参与_pos_41="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_base buttonText 去参与 buttonIndex 0"
alias dmaestro_kuaishou_base_去参与_pos_42="run_maestro_app moto_kuaishou_app_tasks_in_the_homepage kuaishou_base buttonText 去参与 buttonIndex 1"

alias dmaestro_google_chrome_close_tabs_9="run_special_device_in_maestro_app moto_google_browser_close_other_tabs google_chrome @moto"

alias dmaestro_uc_browser_lite_watch_and_return="run_maestro_app moto_uc_browser_lite_only_watch_and_return uc_browser_lite"
alias dmaestro_uc_browser_lite_打卡任务_9="run_maestro_app moto_uc_browser_lite_click_ads uc_browser_lite"
alias dmaestro_vivo_uc_browser_lite_浏览并点击任意广告_1="run_special_device_in_maestro_app vivo_uc_browser_lite_browse_and_click_any_ads uc_browser_lite @vivo"
alias dmaestro_vivo_uc_browser_lite_看视频轻松赚元宝_2="run_special_device_in_maestro_app vivo_uc_browser_lite_kanshipin_zhuan_yuanbao uc_browser_lite @vivo"

alias dmaestro_meituan_去完成_pos_11="run_special_device_in_maestro_app moto_meituan_only_watch_and_return meituan @moto"
alias dmaestro_meituan_看广告赚金币_13="run_special_device_in_maestro_app moto_meituan_kan_ads_zhuan_jinbi meituan @moto"
alias dmaestro_meituan_浏览精选内容_14="run_special_device_in_maestro_app moto_meituan_browse_jingxuan_content meituan @moto"
alias dmaestro_meituan_逛精选好物_15="run_special_device_in_maestro_app moto_meituan_guan_jingxuan meituan @moto"
alias dmaestro_meituan_点击立即得金币_16="run_special_device_in_maestro_app moto_meituan_click_dejinbi meituan @moto"
alias dmaestro_meituan_浏览好物得金币_17="run_special_device_in_maestro_app moto_meituan_liulanhaowu_dejinbi meituan @moto"
alias dmaestro_meituan_看视频开广告_18="run_special_device_in_maestro_app moto_meituan_kanshipin_kai_ads meituan @moto"
alias dmaestro_meituan_点击合作任务_19="run_special_device_in_maestro_app moto_meituan_click_tasks_in_the_grid meituan @moto"

alias dmaestro_vivo_hongguo_mianfei_duanju_skip_ads_9="run_special_device_in_maestro_app vivo_hongguo_mianfei_duanju_only_watch_and_scroll_up hongguo_mianfei_duanju @vivo"

alias dmaestro_vivo_xigua_shipin_lin_jinbi_9="run_special_device_in_maestro_app vivo_xigua_shipin_watch_and_lin_jinbi xigua_shipin @vivo"

for device_type in $mobile_device_types
    set device_tag "@$device_type"

    # all apps
    alias dmaestro_"$device_type"_all_app_scroll_up_9="run_special_device_in_maestro_app moto_all_apps_scroll_up all_apps $device_tag"
    alias dmaestro_"$device_type"_mobile_demo_9="run_special_device_in_maestro_app mobile_demo all_apps $device_tag"

    # meituan homepage
    alias dmaestro_"$device_type"_meituan_连续打卡_看x分钟指定视频_21 "run_special_device_in_maestro_app moto_meituan_DK_specify_videos meituan $device_tag"
    alias dmaestro_"$device_type"_meituan_连续打卡_看x个精选视频并点击_22 "run_special_device_in_maestro_app moto_meituan_DK_click_videos meituan $device_tag"

    # aiqiyi
    alias dmaestro_"$device_type"_aiqiyi_watch_and_return_9="run_special_device_in_maestro_app moto_aiqiyi_only_watch_and_return aiqiyi $device_tag"
    alias dmaestro_"$device_type"_aiqiyi_watch_and_return_自动_8="run_special_device_in_maestro_app moto_aiqiyi_auto_watch_and_return aiqiyi $device_tag"

    # baidu map
    alias dmaestro_"$device_type"_baidumap_watch_and_return_9="run_special_device_in_maestro_app moto_baidumap_only_watch_and_return baidumap $device_tag"

    # uc-browser lite
    alias dmaestro_"$device_type"_uc_browser_lite_打卡_完成看视频广告_49="run_with_buttonIndex_in_maestro_app moto_uc_browser_lite_DK_wanchen_kanshipin uc_browser_lite $device_tag 3"
    alias dmaestro_"$device_type"_uc_browser_lite_打卡_完成看视频广告_39="run_with_buttonIndex_in_maestro_app moto_uc_browser_lite_DK_wanchen_kanshipin uc_browser_lite $device_tag 2"
    alias dmaestro_"$device_type"_uc_browser_lite_打卡_完成看视频广告_29="run_with_buttonIndex_in_maestro_app moto_uc_browser_lite_DK_wanchen_kanshipin uc_browser_lite $device_tag 1"

end


for device_type in $mobile_only_moto_device_types
    set device_tag "@$device_type"

    # yybao
    alias dmaestro_"$device_type"_yybao_立即签到_qd_1="run_special_device_in_maestro_app moto_yybao_qiandao yybao $device_tag"
    alias dmaestro_"$device_type"_yybao_限时_xsxz_下载_2="run_special_device_in_maestro_app moto_yybao_click_download yybao $device_tag"
    alias dmaestro_"$device_type"_yybao_限时_打开_xsdk_3="run_special_device_in_maestro_app moto_yybao_click_open yybao $device_tag"
    alias dmaestro_"$device_type"_yybao_任务_提现页面_tx_4="run_special_device_in_maestro_app moto_yybao_click_ads_in_tixian_page yybao $device_tag"
    alias dmaestro_"$device_type"_yybao_任务_赚钱页面_zq_5="run_special_device_in_maestro_app moto_yybao_click_ads_in_zhuangqian_page yybao $device_tag"
    # alias dmaestro_moto_yybao_去下载_6="run_special_device_in_maestro_app moto_yybao_goto_download yybao @moto"
    alias dmaestro_"$device_type"_yybao_去浏览_qll_7="run_special_device_in_maestro_app moto_yybao_goto_browser yybao $device_tag"
    alias dmaestro_"$device_type"_yybao_领积分_ljj_8="run_special_device_in_maestro_app moto_yybao_click_lingjifen yybao $device_tag"
    alias dmaestro_"$device_type"_yybao_看视频赚积分_9="run_special_device_in_maestro_app moto_yybao_daily_haoli yybao $device_tag"
    
    # taobao
    alias dmaestro_"$device_type"_taobao_DK_红包签到_9="run_special_device_in_maestro_app moto_taobao_DK_tasks taobao $device_tag"
end

