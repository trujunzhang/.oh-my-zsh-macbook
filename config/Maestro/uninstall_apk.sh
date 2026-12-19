#!/usr/bin/env bash

apk_apps=(
    # tantan
    "com.p1.mobile.putong"
    # 韩小圈
    "com.babycloud.hanju"
    # 牵手
    "com.tantan.x"
    # BeautCam
    "com.meitu.meiyancamera"
    # 虎牙直播
    "com.duowan.kiwi"
    # 腾讯地图
    "com.tencent.map"
    # 腾讯新闻
    "com.tencent.news"
    # 盒马
    "com.wudaokou.hippo"
    # 欢游
    "com.sabac.hy"
    # baidu
    "com.baidu.searchbox"
    # 速来免费清理
    "com.ailmenacrid.gtsagitate"
    # 开拍
    "com.meitu.action"
    # 今日看点极速版
    "com.jinrikd.news"
    # 今日看看极速版
    "com.syey.jinrikk"
    # 网易小蜜蜂
    "com.netease.community"
    # 捞月狗
    "com.laoyuegou.android"
    # 欢游
    "com.sabac.hy"
    # 夸克
    "com.quark.browser"
    # 七猫免费小说
    "com.kmxs.reader"
    # 慢慢买
    "com.manmanbuy.bijia"
    # 360AI智剪
    "com.qihoo.editing"
    # 智联招聘
    "com.zhaopin.social"
    # 汽水音乐
    "com.luna.music"
    # 小猿AI
    "com.fenbi.android.leo"
    # 迅雷
    "com.xunlei.downloadprovider"
    # 书旗小说
    "com.shuqi.controller"
    # 酷狗音乐
    "com.kugou.android"
    # tada
    "com.anonymous.mazeapp"
    # 作业帮
    "com.baidu.homework"
    # 明日方舟：终末地
    "com.hypergryph.endfield"
    # 微众银行
    "com.webank.wemoney"
    # 灵光
    "com.antgroup.leopard.android"
    # 全民k歌
    "com.tencent.karaoke"
    # 小红书
    # "com.xingin.xhs"
    # 华为乾坤
    "com.yinwang.qiankunapp"
    # momo
    "com.immomo.momo"
    # 优酷视频
    "com.youku.phone"
    # 天天快看极速版
    "com.xdth.tiantiankk"
    # NFC门禁卡包通
    "com.hkfynfc.control"
    # 玩吧
    "com.wodi.who"
    # 福喜满满
    "com.hongliang.fxmm"
    # TT语音
    "com.yiyou.ga"
    # 懒人听书
    "bubei.tingshu"
    # Sohu TV
    "com.sohu.sohuvideo"
    # 好看云壁纸
    "com.ziyou.haokan"
    # 咕咕语音
    "com.dyheart.chat"
    # 雷电云手机
    "com.ld.dianquan"
    # 火车信息价格查询助手
    "cn.yq.hcxxjgcx"
    # Migu Video
    "com.cmcc.cmvideo"
    # 腾讯微视
    "com.tencent.weishi"
    # PalmChat
    "com.zenmen.palmchat"
    # 中青看点
    "cn.youth.news"
    # 京东金融
    "com.jd.jrapp"
    # 叮咚买菜
    "com.yaya.zone"
    # 松鼠畅听
    "com.csxh.squirrel.listening"
    # 人社一点通
    "com.xunruan.rsydt"
    # 阿福
    "com.antgroup.aijk.android"
    # Ximalaya
    "com.ximalaya.ting.lite"
    # 货拉拉
    "com.lalamove.huolala.client"
    # 哔哩哔哩
    "tv.danmaku.bili"
    # 天眼查
    "com.tianyancha.skyeye"
    # 花椒直播
    "com.huajiao"
    # 京东特价版
    "com.jd.jdlite"
    # 英雄没有闪
    "com.sqw.yxmys.yxmys_gdt3"
    # 全国铁路车票
    "com.trainticket.alltrain"
    # QQ音乐
    "com.tencent.qqmusic"
    # 魔域互通版
    "com.nd.myht"
    # Meitu
    "com.mt.mtxx.mtxx"
    # 酷我音乐
    "cn.kuwo.player"
    # 手机监控实时查看
    "com.hzzx.sjjksssh"
    # 走路生财运
    "com.amenabextran.zlscy"
    # vivo.com
    "com.vivo.space"
    # 云视频监控看家
    "com.monitorfy.video"
    # 流量卡办理方舟平台
    "com.fangzhouad"
    # 松鼠畅读极速版
    "com.syey.songshucd"
    # CamScanner
    "com.intsig.camscanner"
    # 贝壳
    "com.lianjia.beike"
    # 58同城
    "com.wuba"
    # 喜马拉雅
    "com.ximalaya.ting.android"
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
    #
    # ""
)

for ((i = 0; i < ${#apk_apps[@]}; i = i + 1)); do
    package_name="${apk_apps[$i + 0]}"

    # set deviceIds @moto ZY32M7GPDD \
    #   @vivo 000003764c24664e

    device_moto="ZY32M7GPDD"
    device_vivo="000003764c24664e"
    adb -s "$device_moto" uninstall "${package_name}"
done
