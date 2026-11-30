/*
const List appsData = [
  {
    "id": "com.sony.tvsideview.videoph",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonyericsson.android.addoncamera.artfilter",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonyericsson.android.omacp",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonyericsson.conversations.res.overlay",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonyericsson.idd.agent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonyericsson.mtp",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonyericsson.mtp.extension.backuprestore",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonyericsson.mtp.extension.update",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonyericsson.music",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonyericsson.settings.res.overlay_305",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonyericsson.startupflagservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonyericsson.textinput.chinese",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonyericsson.trackid.res.overlay_305",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonyericsson.trackid.res.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonyericsson.unsupportedheadsetnotifier",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonyericsson.wappush",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonyericsson.xhs",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.advancedlogging",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.advancedwidget.topcontacts",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.android.addoncamera.soundphoto",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.androidapp.cameraaddon.areffect",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.android.externalkeyboard",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonymobile.android.contacts.res.overlay_305",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.android.externalkeyboardjp",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonymobile.anondata",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.apnupdater",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonymobile.apnupdater.res.overlay_305",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.aptx.notifier",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonymobile.assist",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.assist.persistent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.cameracommon.wearablebridge",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.cellbroadcast.notification",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonymobile.coverapp2",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.demoappchecker",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.deviceconfigtool",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.dualshockmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.email",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.entrance",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.getmore.client",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.getset",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.getset.priv",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.gettoknowit",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.glovemode",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.googleanalyticsproxy",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.intelligent.backlight",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.indeviceintelligence",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.intelligent.gesture",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.intelligent.iengine",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.intelligent.observer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.lifelog",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.moviecreator.rmm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.mtp.extension.fotaupdate",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonymobile.music.googlelyricsplugin",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.music.wikipediaplugin",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.music.youtubekaraokeplugin",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.music.youtubeplugin",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.pip",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.pobox",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.prediction",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.retaildemo",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.scan3d",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.simlockunlockapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.smartcharger",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.support",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.synchub",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.themes.xperialoops2",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.xperialounge.services",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.xperiaxlivewallpaper.product.res.overlay",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonymobile.xperiaservices",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.xperiatransfermobile",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.xperiaweather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonyericsson.album",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonymobile.camera",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonyericsson.android.camera3d",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sonymobile.android.contacts",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.mobitv.client.tmobiletvhd",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.tmobile.pr.adapt",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.tmobile.pr.mytmobile",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.tmobile.services.nameid",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.tmobile.simlock",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.tmobile.vvm.application",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.whitepages.nameid.tmobile",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "us.com.dt.iq.appsource.tmobile",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.asurion.android.verizon.vms",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.customermobile.preload.vzw",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.LogiaGroup.LogiaDeck",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motricity.verizon.ssodownloadable",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.securityandprivacy.android.verizon.vms",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.telecomsys.directedsms.android.SCG",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.vcast.mediamanager",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.verizon.llkagent",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.verizon.loginengine.unbranded",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.verizon.messaging.vzmsgs",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.verizon.mips.services",
    "list": "Carrier",
    "removal": "Advanced"
  },
  {
    "id": "com.verizon.obdm_permissions",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.verizon.permissions.vzwappapn",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.verizon.vzwavs",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.verizontelematics.verizonhum",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.vznavigator.Generic",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.vzw.apnlib",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.vzw.apnservice",
    "list": "Carrier",
    "removal": "Advanced"
  },
  {
    "id": "com.vzw.hss.myverizon",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.vzw.hss.widgets.infozone.large",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.vzw.qualitydatalog",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.vzw.mot5gmod",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.vzw.phone.extensions",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.service.vzw.entitlement",
    "list": "Carrier",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.vzw.cloudsetup",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.ltebroadcastservices_vzw",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.vzw.loader",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.omadm.vzw",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.vzw.provider",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.visualvoicemail",
    "list": "Carrier",
    "removal": "Advanced"
  },
  {
    "id": "com.android.sprint.hiddenmenuapp",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.asurion.home.sprint.vpl",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.asurion.home.sprint",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.hyperlync.Sprint.Backup",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.hyperlync.Sprint.CloudBinder",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.locationlabs.finder.sprint",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.mobitv.client.sprinttvng",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.omadm.sprint",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.sprintwfc",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.sprint.wfcstub",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.android.musicplus2033.vpl",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.ecid",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.care",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.ce.updater",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.fng",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.international.message",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.psdg.sw",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.ms.cdm",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.ms.cnap",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.ms.smf.services",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.safefound.vpl",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.topup",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.w.installer",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.w.v8",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.zone",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.aetherpal.attdh.se",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.aetherpal.attdh.zte",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "net.aetherpal.device",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.asurion.android.mobilerecovery.att",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.asurion.android.protech.att",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.android.attsmartwifi",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.callprotect",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.csoiam.mobilekey",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.dh",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.dtv.shaderemote",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.iqi",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.mobiletransfer",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.myWireless",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.mobilesecurity",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.mobile.android.vvm",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.personalcloud",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.tv",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.att.tv.watchtv",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.matchboxmobile.wisp",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.dti.att",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.locationlabs.cni.att",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.att.phone.extensions",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.attvowifi",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.wavemarket.waplauncher",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.attvvm",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.ewidgetatt",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.omadm",
    "list": "Carrier",
    "removal": "Expert"
  },
  {
    "id": "com.sec.omadmspr.syncmlphoneif",
    "list": "Carrier",
    "removal": "Expert"
  },
  {
    "id": "com.synchronoss.dcs.att.r2g",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "fr.bouyguestelecom.ecm.android",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "fr.bouyguestelecom.tv.android",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "fr.bouyguestelecom.vvmandroid",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.aura.oobe",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.mail.fr",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.miorange",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.mylivebox.fr",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.mysosh",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.orangeetmoi",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.owtv",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.tdd",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.update",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.update.OrangeUpdateApplication",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.vvm",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.orange.wifiorange",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "fr.orange.cineday",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sfr.android.moncompte",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sfr.android.sfrcloud",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sfr.android.sfrmail",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sfr.android.sfrplay",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sfr.android.vvm",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "de.telekom.tsc",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.android.keyguard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.hwmirror",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.baidu.input_huawei",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.bjbyhd.screenreader_huawei",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.hicloud.android.clone",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.chr",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.FloatTasks",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.hsf",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.hwpay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.instantonline",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.instantshare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.karaoke",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.mirrorshare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.pushagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.remotecontroller",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.tips",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.totemweatherwidget",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.wfdirect",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.appmarket",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.arengine.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.bd",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.bluetooth",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.browser",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.browserhomepage",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.compass",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.contactscamcard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.contacts.sync",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.desktop.explorer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.email",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.fido.uafclient",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.game.kitserver",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.gameassistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.geofence",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hwsearch",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hwid",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hiaction",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hiai",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hiassistantoversea",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hicard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hicloud",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hifolder",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hiviewtunnel",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.himovie.overseas",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hitouch",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hwasm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hwblockchain",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hwdetectrepair",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.HwMultiScreenShot",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hwvoipservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.meetime",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.ohos.inputmethod",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.mycenter",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.maps.app",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.webview",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.huawei.iaware",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.ihealth",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.intelligent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.health",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.magazine",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.mirrorlink",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.music",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.parentcontrol",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.pcassistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.phoneservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.powergenie",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.stylus.floatmenu",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.synergy",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.tips",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.trustagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.vassistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.videoeditor",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.wallet",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.watch.sync",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.iflytek.speechsuite",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.nuance.swype.emui",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.hisi.mapcon",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.KoBackup",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.android.thememanager",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.huawei.aod",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.internal.app",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.android.launcher",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.calendar",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.contacts",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.deskclock",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.photos",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.android.mediacenter",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.messaging",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.hidisk",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.huawei.search",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.securitymgr",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "android.autoinstalls.config.motorola.layout",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lenovo.lsf.user",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lmi.motorola.rescuesecurity",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.android.fmradio",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.android.jvtcmd",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.android.nativedropboxagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.android.providers.chromehomepage",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.android.provisioning",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.android.settings.diag_mdlog",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.android.settings.modemdebug",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.appdirectedsmsproxy",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.bach.modemstats",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.brapps",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.bug2go",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.ccc.devicemanagement",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.ccc.mainplm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.ccc.notification",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.contacts.preloadcontacts",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.demo",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.demo.env",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.email",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.fmplayer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.frameworks.singlehand",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.genie",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.gesture",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.help",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.lifetimedata",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.hiddenmenuapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.moto",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.motocare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.motocit",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.motodisplay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.paks",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.programmenu",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.ptt.prip",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.setup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.slpc_sys",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.timeweatherwidget",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.camera2",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.actions",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.carriersettingsext",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.callredirectionservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.ccc.ota",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.motorola.comcast.settings.extensions",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.entitlement",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.motorola.faceunlock",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.faceunlocktrustagent",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.imagertuning_lake",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.invisiblenet",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.launcher3",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.motorola.launcherconfig",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.launcher.secondarydisplay",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.motosignature.app",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.nfc",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.omadm.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.pgmsystem2",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.systemserver",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.VirtualUiccPayment",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.motorola.config.wifi",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.coresettingsext",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.android.providers.settings",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.motorola.msimsettings",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.motorola.timezonedata",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.motorola.audiofx",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "android.autoinstalls.config.samsung",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.aura.oobe.samsung.gl",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.aura.oobe.samsung",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.cnn.mobile.android.phone.edgepanel",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.enhance.gameservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.galaxycontinuity",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.knox.vpn.proxyhandler",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mygalaxy",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mobeam.barcodeService",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.app.jansky",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.aasaservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.accessory",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.accessory.beansmgr",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.accessory.safiletransfer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.aircommandmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.allshare.service.mediashare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.accesscontrol",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.advsounddetector",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.appsedge",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.assistantmenu",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.camera.sticker.stamp.preload",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.camera.sticker.facearframe.preload",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.clipboardedge",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.cocktailbarservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.color",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.dressroom",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.episodes",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.filterinstaller",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.app.highlightplayer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.interactivepanoramaviewer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.ledcoverdream",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.omcagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.memo",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.mhswrappertmo",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.mirrorlink",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.news",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.notes",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.panel.naver.v",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.pinboard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.reminder",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.routines",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.sbrowseredge",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.settings.bixby",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.simplesharing",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.social",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.spage",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.storyalbumwidget",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.talkback",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.taskedge",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.tips",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.vrsetupwizardstub",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.watchmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.watchmanagerstub",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.withtv",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.ardrawing",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.arzone",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.aremoji",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.aremojieditor",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.asksmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.authfw",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.aware.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bbc.bbcagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bbc.fileprovider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.beaconmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bixby.agent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bixbyvision.framework",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.calendar",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.coreapps",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.da.daagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.dlp.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.dqagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.drivelink.stub",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.dynamiclock",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.gearoplugin",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.easysetup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.email.provider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.emojiupdater",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.fast",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.fmm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.game.gamehome",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.game.gametools",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.game.gos",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.gametuner.thin",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.homemode",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.hmt.vrshell",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.hmt.vrsvc",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.icecone",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.intelligenceservice2",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.ipsgeofence",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.keyguardwallpaperupdator",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.kidsinstaller",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.knox.attestation",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.knox.containercore",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.knox.containerdesktop",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.livestickers",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.location",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.mateagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.mdecservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.mdm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.mdx",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.mdx.kit",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.mdx.quickboard",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.mobileservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.net.wifi.wifiguider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.networkdiagnostic",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.oneconnect",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.provider.shootingmodeprovider",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.providers.context",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.rubin.app",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.samsungpass",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.samsungpassautofill",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.samsungpositioning",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.sdk.handwriting",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.sdk.professionalaudio.utility.jammonitor",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.sdk.professionalaudio.app.audioconnectionservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.shortcutbackupservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.sdm.config",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.slinkcloud",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.smartface",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.smartswitchassistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.stickerplugin",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.sm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.scloud.sync",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.scloud",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.scloud.auth",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.sconnect",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.securitylogagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.service.livedrawing",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.mfi",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.service.peoplestripe",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.service.travel",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.smartcallprovider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.smartmirroring",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.spayfw",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.spay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.spaymini",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.spdfnote",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.stickercenter",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.ststub",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.svcagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.svoice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.svoiceime",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.themecenter",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.themestore",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.tripwidget",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.unifiedprofile",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.universalswitch",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.visionarapps",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.visioncloudagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.visionintelligence",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.voc",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.voicewakeup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.weather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.forest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.wellbeing",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.widgetapp.yahooedge.finance",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.widgetapp.yahooedge.sport",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.crane",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.daydream.customization",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.desktopsystemui",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.discover",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.discover.sep",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.ecomm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.enhanceservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.faceservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.fresco.logging",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.groupcast",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.helphub",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.ipservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.klmsagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.knox.analytics.uploader",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.knox.keychain",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.knox.knoxtrustagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.knox.kss",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.knox.pushmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.knox.securefolder",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.knox.securefolder.setuppage",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.logwriter",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.mdl.radio",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.mlp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.mdl.radio.radiostub",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.oh",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.rcs",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.safetyinformation",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.SMT",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.storyservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.svoice.sync",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.systemui.bixby2",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.tmovvm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.ucs.agent.boot",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.ucs.agent.ese",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.visionprovider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.voiceserviceplatform",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.vvm.se",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.allsharecastplayer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.apex",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.applinker",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.billing",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.camera",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.app.bluetoothtest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.chromecustomizations",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.DataCreate",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.desktoplauncher",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.diagmonagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.dictionary",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.easysetup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.factorykeystring",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.gamehub",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.hwmoduletest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.magnifier",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.mt",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.ocr",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.parser",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.quicktool",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.ringtoneBR",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.samsungapps",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.safetyassurance",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.app.sbrowser",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.sbrowser.lite",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.scloud",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.SecSetupWizard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.servicemodeapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.setupwizardlegalprovider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.shealth",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.sns3",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.setupwizard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.suwscriptplayer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.sysscope",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.translator",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.voicenote",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.withtv",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.wlantest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.AutoPreconfig",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.cover.ledcover",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.daemonapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.desktopcommunity",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.desktopmode.uiservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.app.dexonpc",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.easyMover",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.easyMover.Agent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.easyonehand",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.fido.uaf.asm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.fido.uaf.client",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.game.gamehome",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.mimage.avatarstickers",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.mimage.gear360editor",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.preloadinstaller",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.providers.security",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.screenshot",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.provider.snote",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.RilServiceModeApp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.service.health",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.sidesync30",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.splitsound",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.uibcvirtualsoftkey",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.widgetapp.diotek.smemo",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.widgetapp.easymodecontactswidget",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.widgetapp.samsungapps",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.widgetapp.webmanual",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.app.RilErrorNotifier",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.bcservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.downloadablekeystore",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.enterprise.knox.attestation",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.enterprise.knox.cloudmdm.smdms",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.enterprise.knox.shareddevice.keyguard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.enterprise.mdm.services.simpin",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.enterprise.mdm.vpn",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.epdgtestapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.everglades",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.everglades.update",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.factory",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.factory.camera",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.factory.iris.usercamera",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.hiddenmenu",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.imslogger",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.kidsplat.installer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.bluetooth",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.bridge",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.containeragent2",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.foldercontainer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.knoxsetupwizardclient",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.packageverifier",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.shortcutsms",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.switchknoxII",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.switchknoxI",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.knox.switchknox",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.location.nsflp2",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.mldapchecker",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.modem.settings",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.phone",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.readershub",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.smartcard.manager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.spp.push",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.sve",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sec.yosemite.phone",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.skms.android.agent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.usbsettings",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.monotype.android.font.samsungone",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.vlingo.midas",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.wsomacp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.wssnps",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "tv.peel.samsung.app",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.osp.app.signin",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.policydm",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.advp.imssettings",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.accessibility",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.allshare.service.fileshare",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.amcagent",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.aodservice",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.galaxyfinder",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.motionpanoramaviewer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.selfmotionpanoramaviewer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.smartcapture",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.app.soundalive",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.mcfserver",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.app.newtrim",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.epdg",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.app.multiwindow",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.bio.face.service",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.biometrics",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.biometrics.app.setting",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.bluelightfilter",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.contacts",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.fingerprint.service",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.lool",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.messaging",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.provider.stickerprovider",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.sm.devicesecurity",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.server.iris",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.smartfitting",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.spdclient",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.tadownloader",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.tapack.authfw",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.video",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.app.slowmotion",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.sec.android.application.csc",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.upsmtheme",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.clipboardsaveservice",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.cmh",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.dcmservice",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.sdm",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.sdm.sdmviewer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.tmowfc.wfcpref",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.app.dofviewer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.app.fm",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.app.launcher",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sec.android.app.clockpackage",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.app.myfiles",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.app.personalization",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.app.popupcalculator",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.emergencylauncher",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.app.vepreload",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.inputmethod.beta",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.emergencymode.service",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.gallery3d",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.gallery3d.panorama360view",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.honeyboard",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sec.android.mimage.photoretouching",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.ofviewer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.provider.badge",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.provider.emergencymode",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.sdhms",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.android.wallpapercropper2",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.imsservice",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sec.automation",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.hearingadjust",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.ims",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sec.internal.vsim.VSimServiceApp",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.vsimservice",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sec.vsim.ericssonnsds.webapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.svoice.lang.en_GB",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.wssyncmldm",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.applock",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.SettingsReceiver",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.timezone.data_Q",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.timezone.data.P",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.timezone.autoupdate_O",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.timezone.data.updater",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.app.soundpicker",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.clipboarduiservice",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.communicationservice",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.incallui",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.MtpApplication",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.provider.filterprovider",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.networkui",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.sm.policy",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.sec.android.app.simsettingmgr",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.bluetoothmidiservice",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.bookmarkprovider",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.carrierdefaultapp",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.companiondevicemanager",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.dreams.basic",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.dreams.phototable",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.dreams.phototable.overlay",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.egg",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.galaxy4",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.htmlviewer",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.magicsmoke",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.musicvis",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.noisefield",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.phasebeam",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.email.partnerprovider.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.partnerbookmarks",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.runintest.ddrtest",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.simappdialog",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.soundrecorder",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.stk2",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.stk",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.traceur",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.wallpaper.holospiral",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.wallpaper.livepicker.overlay",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.wallpapercropper",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.example.android.notepad",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "android.auto_generated_vendor_",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "android.auto_generated_rro__",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.apps.tag",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.backupconfirm",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.bio.face.service",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.bluetooth",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.browser",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.browser.provider",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.calendar",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.calculator2",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.calllogbackup",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.captiveportallogin",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.carrierconfig",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.cellbroadcastreceiver",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.contacts",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.cts.priv.ctsshim",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.deskclock",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.email",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.emergency",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.exchange",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.facelock",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.gallery3d",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.hotspot2",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.inputdevices",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.inputmethod.latin",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.display.cutout.emulation.corner",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.display.cutout.emulation.double",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.display.cutout.emulation.hole",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.display.cutout.emulation.noCutout",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.display.cutout.emulation.tall",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.display.cutout.emulation.waterfall",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.systemui.navbar.gestural",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.systemui.navbar.gestural_extra_wide_back",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.systemui.navbar.gestural_narrow_back",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.systemui.navbar.gestural_wide_back",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.systemui.navbar.twobutton",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.internal.systemui.navbar.threebutton",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.musicfx",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.mms",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.nfc",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.ons",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.managedprovisioning",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.otaprovisioningclient",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.pacprocessor",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.phone.recorder",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.printservice.recommendation",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.printspooler",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.blockednumber",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.calendar",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.drm",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.userdictionary",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.proxyhandler",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.quicksearchbox",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.se",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.settings.intelligence",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.sharedstoragebackup",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.smspush",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.systemui.plugin.globalactions.wallet",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.android.systemui.theme.dark",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.theme.icon_pack.rounded.systemui",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.timezone.updater",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.voicedialer",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.wallpaperpicker",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.wallpaperbackup",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.webview",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.certinstaller",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.defcontainer",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.documentsui",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.documentsui.a_overlay",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.dynsystem",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.externalstorage",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.keychain",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.localtransport",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.location.fused",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.mms.service",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.mtp",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.packageinstaller",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.provision",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.phone.a_overlay",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.providers.applications",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.providers.contacts",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.downloads",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.providers.downloads.ui",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.providers.media",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.settings",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.providers.telephony",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.server.telecom",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.server.telecom.a_overlay",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.settings",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.shell",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.statementservice",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.storagemanager",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.systemui",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.vpndialogs",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "cn.oneplus.photos",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.example.wifirftest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.fingerprints.fingerprintsensortest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.fingerprints.serviceext",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oem.autotest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oem.logkitsdservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oem.nfc",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oem.oemlogkit",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.backuprestore",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.brickmode",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.bttestmode",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.card",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.carrierlocation",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.commonoverlay.android",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.commonoverlay.com.android.networkstack.inprocess",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.commonoverlay.com.android.networkstack.inprocess.cn",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.commonoverlay.com.android.systemui",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.commonoverlay.com.android.wifi.resources",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.commonoverlay.com.google.android.networkstack",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.commonoverlay.com.google.android.networkstack.cn",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.commonoverlay.com.oneplus",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.communication.data",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.cota",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.engmode",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.factorymode",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.factorymode.specialtest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.gamespace",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.note",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.opbugreportlite",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.productoverlay.android",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.productoverlay.com.oneplus",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.productoverlay.com.android.providers.settings",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.providers.media",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.skin",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.soundrecorder",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.tencent.soter.soterserver",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.wapi.wapicertmanage",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "net.oneplus.commonlogtool",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "net.oneplus.forums",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.opsports",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.orm",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "net.oneplus.odm.provider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "net.oneplus.odm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "net.oneplus.provider.appcategoryprovider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "net.oneplus.push",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "net.oneplus.wallpaperresources",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "net.oneplus.weather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "net.oneplus.widget",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.opshelf",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.iconpack.circle",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.iconpack.oneplus",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.iconpack.square",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "cn.oneplus.oemtcma",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "cn.oneplus.oem_tcma",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.filemanager",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.zte.assistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "cn.zte.recorder",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.zte.videoplayer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.zte.heartyservice.strategy",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.zte.burntest.camera",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.zte.weather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.zte.contacts.sub",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.zte.privacypolicy",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.bluetooth.tempow",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.mmi",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.mediatek.gba",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.adups.fota.sysoper",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.camera",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.protips",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.mediatek.ygps",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.mms.appservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.adups.fota",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.st.nfc.dta.mobile",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.launcher3",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.mdmlsample",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.wtk.factory",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.batterywarning",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "ma.android.com.mafactory",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.wtk.stresstest",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.dialer",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.calendarimporter",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.thermalmanager",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.gnssdebugreport",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.elephanttek.faceunlock",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.lbs.em2.ui",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.location.mtknlp",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.dataprotection",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "android.autoinstalls.config.oneplus",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "android.overlay.common",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "android.overlay.target",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "android.qvaoverlay.common",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "cn.oneplus.nvbackup",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "cn.oneplus.opmms",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.bluetooth.overlay.common",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.cellbroadcastreceiver.basiccolorblack.overlay",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.cellbroadcastreceiver.basiccolorwhite.overlay",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.cellbroadcastreceiver.overlay.common",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.dialer.basiccolorblack.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.dialer.basiccolorwhite.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.emergency.basiccolorblack.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.emergency.basiccolorwhite.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.mms.overlay.ct",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.networkstack.inprocess",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.networkstack.permissionconfig",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.phone.basiccolorblack.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.phone.basiccolorwhite.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.phone.overlay.common",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.server.telecom.basiccolorblack.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.server.telecom.basiccolorwhite.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.server.telecom.overlay.common",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.settings.basiccolorblack.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.settings.basiccolorwhite.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.settings.intelligence.basiccolorblack.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.settings.intelligence.basiccolorwhite.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.settings.overlay.ct",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.systemui.overlay.common",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.theme.icon.circle",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.theme.icon.square",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.example.rftuner",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.gsma.rcs",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oem.rftoolkit",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.accessory",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.account",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.account.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.account.basiccolorwhite.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.android.cellbroadcast.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.aod",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.aod.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.aod.basiccolorwhite.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.aodnotification.overlay.gold",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.aodnotification.overlay.purple",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.aodnotification.overlay.red",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.applocker",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.appupgrader",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.asti",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.backuprestore.remoteservice",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.calculator",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.calculator.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.calendar.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.calendar.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.camera",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.camera.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.card.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.card.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.cloud.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.cloud.basiccolorwhite.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.config",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.contacts",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.contacts.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.contacts.basiccolorwhite.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.coreservice",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.dataoptimization",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.deskclock",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.deskclock.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.deskclock.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.diagnosemanager",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.dirac.simplemanager",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.dirac.simplemanager.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.dirac.simplemanager.basiccolorwhite.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.faceunlock",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.filemanager.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.filemanager.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.gallery",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.gamespace.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.gamespace.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.ifaaservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.minidumpoptimization",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.mms",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.mms.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.mms.basiccolorwhite.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.note.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.note.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.odmoverlay.android",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.odmoverlay.com.oneplus",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.odmoverlay.com.android.settings",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.odmoverlay.com.android.systemui",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.opbackup",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.opbackup.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.opbackup.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.opwlb",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.opwlb.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.opwlb.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.screenrecord",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.screenrecord.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.screenrecord.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.screenshot",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.sdcardservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.security",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.security.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.security.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.ses",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.setupwizard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.simcontacts",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.simcontacts.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.simcontacts.basiccolorwhite.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.sms.smscplugger",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.soundrecorder.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.soundrecorder.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.telephonyoptimization",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.twspods",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.wallpaper",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.wifiapsettings",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oneplus.wifiapsettings.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.wifiapsettings.basiccolorwhite.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.devicestatisticsservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.qti.diagservices",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qti.ltebc",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qti.pasrservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.biometrics.fingerprint.service",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.improvetouch.service",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.qtisettings",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qtil.aptxals",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qtil.aptxalsOverlay",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qtil.aptxui",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.recognize.number",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.roaming.android.gsimbase",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.roaming.android.gsimcontentprovider",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.rongcard.eid",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "net.oneplus.launcher",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "net.oneplus.launcher.black.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "net.oneplus.launcher.white.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "net.oneplus.weather.basiccolorblack.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "net.oneplus.weather.basiccolorwhite.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.systemui.gesture.line.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.systemui.navigation.bar.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.wifi.resources",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.android.wifi.resources.overlay.common",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.wifi.resources.overlay.target",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "android.auto_generated_rro_product__",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "android.auto_generated_rro_vendor__",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.hotspot2.osulogin",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.theme.icon.pebble",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.theme.icon.taperedrect",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.theme.icon.vessel",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.theme.icon_pack.rounded.themepicker",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.apps.assistant",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.searchlite",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.carrier.carrierwifi",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.as",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.cellbroadcastreceiver",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.cellbroadcastservice",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.connectivity.resources",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.networkstack.tethering",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.networkstack.tethering.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.overlay.gmsconfig.common",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.overlay.gmsconfig.comms",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.overlay.gmsconfig.gsa",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.overlay.gmsconfig.photos",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.overlay.modules.cellbroadcastservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.overlay.modules.documentsui",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.overlay.modules.modulemetadata.forframework",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.providers.media.module",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.google.mainline.telemetry",
    "list": "Google",
    "removal": "Unsafe"
  },
  {
    "id": "com.qti.qualcomm.deviceinfo",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.cne",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.ims",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.performancemode",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.poweroffalarm",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.qdma",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.gpudrivers.kona.api30",
    "list": "Misc",
    "removal": "Unsafe"
  },
  {
    "id": "com.qualcomm.qti.gpudrivers.lahaina.api30",
    "list": "Misc",
    "removal": "Unsafe"
  },
  {
    "id": "com.qualcomm.qti.gpudrivers.lito.api30",
    "list": "Misc",
    "removal": "Unsafe"
  },
  {
    "id": "com.qualcomm.qti.qccauthmgr",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.seccamservice",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.services.secureui",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.services.systemhelper",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.server.wigig.tethering.rro",
    "list": "Pending",
    "removal": "Unsafe"
  },
  {
    "id": "com.qualcomm.qti.simcontacts",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.smq",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.workloadclassifier",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.xrvd.service",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "vendor.qti.hardware.cacert.server",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "vendor.qti.iwlan",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.verizon.cloudsetupwizard",
    "list": "Pending",
    "removal": "Recommended"
  },
  {
    "id": "com.jrd.verizonuriintentservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.vzwintents",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.vzwwifioffload",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.vzw.easvalidation",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.ts.setupwizard.overlay.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.jrdcom.Elabel.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.hawk.android.browser",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.hiya.axolotl.tcl",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.jrdcom.Elabel",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.jrdcom.Elabel.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.jrdcom.filemanager",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.jrdcom.filemanager.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.vendor.frameworkresoverlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.srin.indramayu",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.cmfa.framework",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.incall.contentprovider",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.service.tagservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.camerasdkservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.coldwalletservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.digitalkey",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.providers.carrier",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.wifi.resources",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.wifi.softap.resources",
    "list": "Pending",
    "removal": "Recommended"
  },
  {
    "id": "com.sec.android.Cdfs",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sec.android.smartfpsadjuster",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sec.location.nfwlocationprivacy",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.gamedriver.sm8250",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.gpuwatchapp",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.huxplatform",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.qosindicator",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.sait.sohservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.vklayer.sm8250",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.accessibility.talkback",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.app.earphonetypec",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.app.sharelive",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.app.telephonyui",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.appseparation",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.brightnessbackupservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.callbgprovider",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.cidmanager",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.container",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.dialer",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.dsms",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.hdmapp",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.localeoverlaymanager",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.mapsagent",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.mcfds",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.motionphoto.viewer",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.networkstack",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.networkstack.tethering.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.providers.contacts",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.providers.media",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.rajaampat",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.scs",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.secsoundpicker",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.server.wifi.mobilewips",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.service.stplatform",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.setting.multisound",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.singletake.service",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.smartsuggestions",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.sume.nn.service",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.uwb",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.vtcamerasettings",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.wifi.softapwpathree.resources",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.euicc",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.gamedriver.ex2100",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.ims.smk",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.internal.systemui.navbar.gestural_no_hint",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.internal.systemui.navbar.gestural_no_hint_extra_wide_back",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.internal.systemui.navbar.gestural_no_hint_narrow_back",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.internal.systemui.navbar.gestural_no_hint_wide_back",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.internal.systemui.navbar.sec_gestural",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.internal.systemui.navbar.sec_gestural_no_hint",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.pregpudriver.ex2100",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.sec.android.teegris.tui_service",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.slsi.audiologging",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sec.android.app.uwbtest",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sec.android.app.volumemonitorprovider",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sec.android.autodoodle.service",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sec.android.systemupdate",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sec.factory.cameralyzer",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sec.mhs.smarttethering",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sec.unifiedwfc",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.devicesecurity.service",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.home.product.res.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.swiqisystemservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.whitebalance",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.whitebalance.overlay.base",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.hmdglobal.enterprise.api",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.gallery3d.refocus",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "android.autoinstalls.config.TCL.PAI",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.providers.tctdatahubprovider",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.android.launcher",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.android.launcher.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.android.launchertheme.res",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.android.launchertheme.res.overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.android.wallpaper.livepicker",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.aota.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.camera",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.camera.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.compass",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.compass.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.demopage",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.entitlement",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.faceunlock",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.fmradio",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.fmradio.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.fota.system",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.fota.system.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.healthy",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.logger.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.mibc.tclplus",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.mibc.tclplus.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.nfc.gsma.usermenu",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.screenrecorder",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.screenrecorder.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.screenshotex",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.sos",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.tclswitch.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.token",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.usercare",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tcl.usercare.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tclhz.gallery",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tclhz.gallery.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.aio",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.android.secureinput",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.applock",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.batterywarning",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.calculator",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.calculator.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.cellular.arda",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.contacts.transfer",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.contacts.transfer.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.diagprotector",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.dialer",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.dialer.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.endusertest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.tct.faceunlock",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.tct.gamemode",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.gdpr",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.iris",
    "list": "Pending",
    "removal": "Unsafe"
  },
  {
    "id": "com.tct.music",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.onetouchbooster",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.onetouchbooster.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.privacymode",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.privatespace",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.retaildemo",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.retaildemo.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.setupwizard",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.simplelauncher",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.simplelauncher.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.simsettings",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.smart.account",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.smart.aikey",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.smart.cloud",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.smart.drivemode",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.smart.notes",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.smart.switchphone",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.smart.switchphone.service",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.soundrecorder",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.systemservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.video",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.weather",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.weather.a_overlay",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.tct.wfcwebiew",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.android.LGSetupWizard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.appbox.client",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.bnr",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.cic.eden.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.drmservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.easyhome",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.eltest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.email",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.eula",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.eulaprovider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.fmradio",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.friendsmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.gallery.collagewallpaper",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.gallery.vr.wallpaper",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.gcuv",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.gestureanswering",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.gnss.airtest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.gnsslogcat",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.gnsspostest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.gnsstest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.hifirecorder",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.hotspotlauncher",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.ia.task.incalagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.ia.task.smartcare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.ia.task.smartsetting",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.iftttmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.ime",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.lge.ime.solution.handwriting",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.ime.solution.text",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.launcher2.theme.optimus",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.lge.leccp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.lgaccount",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.lgdrm.permission",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.lginstallservies",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.lgmapui",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.LGSetupView",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.lgworld",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.lifetracker",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.mirrorlink",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.mlt",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.mtalk.sf",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.musicshare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.myplace",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.myplace.engine",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.phonemanagement",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.privacylock",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.qhelp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.qhelp.application",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.qmemoplus",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.remote.setting",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.sizechangable.weather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.sizechangable.weather.platform",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.sizechangable.weather.theme.optimus",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.lge.smartdoctor.webview",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.smartshare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.smartshare.provider",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.smartsharepush",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.snappage",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.springcleaning",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.sync",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.video.vr.wallpaper",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.videoplayer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.videostudio",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.voicecare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.vrplayer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.wernicke",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.wernicke.nlp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.wfd.spmirroring.source",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.wfds.service.v3",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.wifi.p2p",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.lgfmservice",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.bnr.launcher",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.clock",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.filemanager",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.homeselector",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.launcher2",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.launcher3",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.music",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.floatingbar",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lge.theme.titan",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.partnerbrowsercustomizations.btl.s600ww.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.calendar.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.settings.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.providers.settings.btl.s600ww.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.retaildemo.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.data.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.apnwidget.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.AprUploadService.data.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.autoregistration.overlay.d.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.batteryprotect.overlay.d.base.s600e0",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.bboxsbox.app",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.bokeheditor.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.CPClient.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.customerfeedback.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.dataagent.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.DbgCfgTool.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.defaultappconfigure.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.DeviceMonitorControl.data.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.email.data.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.factorywizard.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.foxlauncher.partner",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.fqc",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.legalterm.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.managedprovisioning.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.mappartner",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.nps.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.pandorasbox.app",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.partnerbrowsercustomizations.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.permissiondetection.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.phone.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.PowerMonitor.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.powersaving.g3.overlay.d.base.s600e0",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.providers.downloads.ui.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.providers.partnerbookmarks.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.providers.weather.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.pushagent.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.retaildemoapp.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.screenlock.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.settings.data.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.SettingsUtils.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.SetupWizard.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.stbmonitor.data.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.telecom.data.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.UsageStatsLogReceiver.data.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.weatherservice.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.fih.infodisplay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.fih.StatsdLogger",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.foxconn.ifaa",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.hmdglobal.datago.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.hmdglobal.support",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.cellbroadcastreceiver.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.hmdglobal.camera2",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.evenwell.camera2",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.evenwell.fmradio.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.hdrservice",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.evenwell.OTAUpdate.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.coloros.appmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.assistantscreen",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.backuprestore",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.childrenspace",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.cloud",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.directui",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.findmyphone",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.gamespace",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.healthcheck",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.weather.service",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.coloros.weather2",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.coloros.mcs",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.ocrscanner",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.oppomultiapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.phonenoareainquire",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.smartdrive",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.soundrecorder",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.coloros.speechassist",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.widget.smallweather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coremobility.app.vnotes",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.heytap.cloud",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mobiletools.systemhelper",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.nearme.atlas",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.nearme.browser",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.nearme.instant.platform",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.nearme.themestore",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.fingerprints.fingerprintsensortest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.logkitservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.logkit",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.market",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.music",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.ovoicemanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.oppopowermonitor",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.quicksearchbox",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.securepay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.wallet",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.realme.findphone.client2",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.filemanager",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.coloros.pictorial",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.coloros.securitypermission",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.oppo.freefallingmonitor",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.oppo.webview",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.sohu.inputmethod.sogouoem",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.amazon.appmanager",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.avod.thirdpartyclient",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.mShop.android",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.fv",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.kindle",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.mp3",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.venezia",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.aa",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.aa.attribution",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.mShop.android.shopping.vpl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.mShop.android.shopping",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.amazon.clouddrive.photos",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "in.amazon.mShop.android.shopping",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.facebook.katana",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.facebook.system",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.facebook.appmanager",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.facebook.services",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.facebook.orca",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.instagram.android",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.whatsapp",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.skydrive",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.skype.raider",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.office.powerpoint",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.skype.m2",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.office.officehubhl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.office.officehub",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.office.officehubrow",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.appmanager",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.translator",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.caf.fmradio",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "org.codeaurora.gps.gpslogsave",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "org.codeaurora.bluetooth",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "org.codeaurora.ims",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "org.ifaa.aidl.manager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.qti.qualcomm.datastatusnotification",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qti.confuridialer",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qti.service.colorservice",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qti.snapdragon.qdcm_ff",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.qti.qcolor",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.privateshare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.atfwd",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.cabl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.embms",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.fastdormancy",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.location",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.qcrilmsgtunnel",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.simcontacts",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.svi",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.uimremoteserver",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.uimremoteclient",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.wfd.service",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.auth.fidocryptoservice",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.autoregistration",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.callenhancement",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.callfeaturessetting",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.qti.confdialer",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qti.dpmserviceapp",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.networksetting",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.optinoverlay",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.qms.service.trustzoneaccess",
    "list": "Misc",
    "removal": "Unsafe"
  },
  {
    "id": "com.qualcomm.qti.perfdump",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.qms.service.connectionsecurity",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.qms.service.telemetry",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.qtisystemservice",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.qti.roamingsettings",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.rcsimsbootstraputil",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.uceshimservice",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.qti.uceShimService",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.timeservice",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qti.xdivert",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.quicinc.cne.CNEService",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.quicinc.voice.activation",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.dynamicddsservice",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.qti.lpa",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.qti.remoteSimlockAuth",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.simsettings",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.telephonyservice",
    "list": "Misc",
    "removal": "Unsafe"
  },
  {
    "id": "com.qualcomm.qti.telephony.vodafonepack",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.qualcomm.qti.uim",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.qualcomm.qti.uimGbaApp",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.quicinc.fmradio",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.qualcomm.qti.qmmi",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "cci.usage",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.android.ld.appstore",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.aspiro.tidal",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.audible.application",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.bleacherreport.android.teamstream",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.blurb.checkout",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.booking",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.cequint.ecid",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.cnn.mobile.android.phone",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.contextlogic.wish",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.cootek.smartinputv5.language.spanishus",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.cootek.smartinputv5.language.englishgb",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.crowdcare.agent.k",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.devhd.feedly",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.diotek.sec.lookup.dictionary",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.directv.dvrscheduler",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.discoveryscreen",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.dna.solitaireapp",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.drivemode",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ebay.mobile",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ebay.carrier",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ehernandez.radiolainolvidable",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.emoji.keyboard.touchpal",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.eterno",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.evernote",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.galaxyfirsatlari",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.generalmobi.go2pay",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.gotv.nflgamecenter.us.lite",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.groupon",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.hancom.office.editor.hidden",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.handmark.expressweather.vpl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.hulu.plus",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ideashower.readitlater.pro",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.imdb.mobile",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.infraware.polarisoffice5",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ironsource.appcloud.oobe",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ironsource.appcloud.oobe.huawei",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.king.candycrush4",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.king.candycrushsodasaga",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.king.candycrushsaga",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.linkedin.android",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.lookout",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.micredit.in",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.netflix.mediaclient",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.netflix.partner.activation",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.niksoftware.snapseed",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.nuance.swype.input",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.opera.branding",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.opera.branding.news",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.opera.mini.native",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.opera.preinstall",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.opera.max.preinstall",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.particlenews.newsbreak",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.phonepe.app",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.pinsight.v1",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.playphone.gamestore",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.playphone.gamestore.loot",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.pure.indosat.care",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.huaqin.FM",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.nextradioapp.nextradio",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.pinsight.dw",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.realvnc.android.remote",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.remotefairy4",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.republicwireless.tel",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.rhapsody.vpl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.rhapsody",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.sem.factoryapp",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.servicemagic.consumer",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.setk.widget",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.sharecare.askmd",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.slacker.radio",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.shopee.id",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.smithmicro.netwise.director.comcast.oem",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.spotify.music",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.swiftkey.swiftkeyconfigurator",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.s.antivirus",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.telenav.app.android.cingular",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.telenav.app.android.scout_us",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.touchtype.swiftkey",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.touchtype.swiftkey.res.overlay",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.tracker.t",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.turner.cnvideoapp",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.tripadvisor.tripadvisor",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ubercab.eats",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ubercab.driver",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ubercab",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.UCMobile.intl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.ume.browser.northamerica",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.wb.goog.got.conquest",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.yahoo.mobile.client.android.liveweather",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.yellowpages.android.ypmobile",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.zhiliaoapp.musically",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "de.axelspringer.yana.zeropage",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "flipboard.app",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "flipboard.boxer.app",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "id.co.babe",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "in.mohalla.sharechat",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "in.playsimple.wordtrip",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "jp.co.omronsoft.openwnn",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "jp.gocro.smartnews.android",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "msgplus.jibe.sca.vpl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "net.sharewire.parkmobilev2",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "pl.zdunex25.updater",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "se.dirac.acs",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "tv.fubo.mobile.vpl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "tv.peel.app",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "zpub.res",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.monotype.android.font.rosemary",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.dsi.ant.sample.acquirechannels",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.dsi.ant.server",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.dsi.ant.service.socket",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "co.sitic.pp",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.gd.mobicore.pa",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.trustonic.teeservice",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.trustonic.tuiservice",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "org.simalliance.openmobileapi.uicc2terminal",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "org.simalliance.openmobileapi.service",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.atmwifimeta",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.mediatek.callrecorder",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.mediatek.engineermode",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.mediatek.gpslocationupdate",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.location.lppe.main",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.ims",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.mdmconfig",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.mediatek.mtklogger",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.mediatek.nlpservice",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.omacp",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.mediatek.providers.drm",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.mediatek.wfo.impl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "android.autoinstalls.config.Xiaomi.cactus",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "android.autoinstalls.config.Xiaomi.cepheus",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "android.autoinstalls.config.Xiaomi.daisy",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "android.autoinstalls.config.Xiaomi.dipper",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "android.romstats",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "cn.wps.xiaomi.abroad.lite",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.backup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.midrive",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.autonavi.minimap",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.baidu.duersdk.opensdk",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.baidu.input_mi",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.baidu.searchbox",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.bsp.catchlog",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.duokan.phone.remotecontroller",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.duokan.phone.remotecontroller.peel.plugin",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.facemoji.lite.xiaomi.gp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.factory.mmigroup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.fingerprints.sensortesttool",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huaqin.diaglogger",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huaqin.factory",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huaqin.sar",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.milink.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mipay.wallet.in",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mipay.wallet.id",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mipay.wallet",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.accessibility",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.audioeffect",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.cit",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.cloudservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.huanji",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.enbbs",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.greenguard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.hybrid",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.hybrid.accessory",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.micloudsync",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.miwallpaper",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.miui.nextpay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.qr",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.smsextra",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.touchassistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.translation.xmcloud",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.translationservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.userguide",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.analytics",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.android.fashiongallery",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.antispam",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.backup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.bugreport",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.cleanmaster",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.cleaner",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.cloudbackup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.cloudservice.sysbase",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.compass",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.contentcatcher",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.daemon",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.fm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.fmservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.gallery",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.klo.bugreport",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.miservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.msa.global",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.notes",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.personalassistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.phrase",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.player",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.providers.weather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.screenrecorder",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.spock",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.systemAdSolution",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.sysopt",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.translation.kingsoft",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.translation.youdao",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.video",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.videoplayer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.videoplayer.overlay",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.virtualsim",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.vsimcore",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.miwallpaper.mars",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.newmidrive",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.wapi.wapicertmanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.weather2",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.yellowpage",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mfashiongallery.emag",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.android.globalpersonalassistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.android.globalminusscreen",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.AutoTest",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.mi_connect_service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.global.bbs",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.global.shop",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.globalTrendNews",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.health",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.liveassistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.setupwizardoverlay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mi.webkit.core",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.qiyi.video",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sohu.inputmethod.sogou.xiaomi",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.wt.secret_code_manager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.ab",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.account",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.xiaomi.channel",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.gamecenter.sdk.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.joyose",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.jr",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.lens",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.midrop",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.macro",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.midrop.overlay",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.xiaomi.mipicks",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.o2o",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.pass",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.payment",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.scanner",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.shop",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.vipaccount",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.glgm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.micloud.sdk",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.mirecycle",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.oversea.ecom",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.providers.appindex",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.upnp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.simactivate.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.smarthome",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.xmsfkeeper",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.systemui.overlay.ct",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.systemui.overlay.ct",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "android.telephony.overlay.cmcc",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.mms.overlay.cmcc",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.settings.overlay.cmcc",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.systemui.overlay.cmcc",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.networksettings.overlay.ct",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.systemui.overlay.ct",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.miui.wmsvc",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.xiaomi.xmsf",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.wingtech.standard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.location.fused",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.camera2",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.android.fileexplorer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.android.globalFileexplorer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.incallui",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.thememanager",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.thememanager.module",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.fido.xiaomi.uafclient",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.audiomonitor",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.calculator",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.face",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.freeform",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.home",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.mi.globallayout",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.mishare.connectivity",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.misound",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.notification",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.miui.powerkeeper",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.zman",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.mi.android.globalFileexplorer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.xiaomi.bluetooth.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.xiaomi.bsp.gps.nps",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.core",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.miui.global.packageinstaller",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.miui.guardprovider",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.miui.systemui.carriers.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.miui.systemui.overlay.devices.android",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.xiaomi.discover",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.xiaomi.powerchecker",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.xiaomi.miplay_client",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.android.updater",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.lbe.security.miui",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.xiaomi.finddevice",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.miui.securitycenter",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.miui.securitycore",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.miui.system",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.miui.rom",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.miui.securityadd",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.xiaomi.misettings",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.asus.calculator",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.asus.ia.asusapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.asus.soundrecorder",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.hotwordenrollment.xgoogle",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.android.partnerbrowsercustomizations.chromeHomepage",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.android.chrome",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.chrome.beta",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.chrome.canary",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.chrome.dev",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.access.wifi.consumer",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.adm",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.ads.publisher",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.adwords",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.authenticator2",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.blogger",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.books",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.chromecast.app",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.cloudprint",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.cultural",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.currents",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.docs",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.docs.editors.docs",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.docs.editors.sheets",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.docs.editors.slides",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.dynamite",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.enterprise.cpanel",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.enterprise.dmagent",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.fireball",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.fitness",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.freighter",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.giant",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.googleassistant",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.handwriting.ime",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.hangoutsdialer",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.kids.familylink",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.kids.familylinkhelper",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.m4b",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.magazines",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.mapslite",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.meetings",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.messaging",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.nbu.files",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.paidtasks",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.pdfviewer",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.apps.photos",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.photos.scanner",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.plus",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.podcasts",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.restore",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.recorder",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.setupwizard.searchselector",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.santatracker",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.subscriptions.red",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.tachyon",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.tasks",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.translate",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.travel.onthego",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.uploader",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.vega",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.walletnfcrel",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.wallpaper",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.wellbeing",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.youtube.creator",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.youtube.gaming",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.youtube.kids",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.youtube.music",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.youtube.vr",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.backuptransport",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.calculator",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.calendar",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.configupdater",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.deskclock",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.feedback",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.googlequicksearchbox",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.instantapps.supervisor",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.keep",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.markup",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.marvin.talkback",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.music",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.onetimeinitializer",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.play.games",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.printservice.recommendation",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.projection.gearhead",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.pixel.setupwizard",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.soundpicker",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.street",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.syncadapters.bookmarks",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.syncadapters.calendar",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.syncadapters.contacts",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.talk",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.tts",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.tv.remote",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.videoeditor",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.videos",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.voicesearch",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.vr.home",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.vr.inputmethod",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.wearable.app",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.ar.core",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.ar.lens",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.chromeremotedesktop",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.earth",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.marvin.talkback",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.samples.apps.cardboarddemo",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.tango.measure",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.vr.cyclops",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.vr.expeditions",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.vr.vrcore",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.zxing.client.android",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.maps",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.nexuslauncher",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.apps.turbo",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.apps.work.oobconfig",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.carrierconfig",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.contacts",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.dialer",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.documentsui",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.ext.shared",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.GoogleCamera",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.gms",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.overlay.gmsgsaconfig",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.gms.location.history",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.gms.policy_sidecar_aps",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.gsf",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.gsf.login",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.location",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.partnersetup",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.webview",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.launcher",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.gm",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.gm.lite",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.ims",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.audio.hearing.visualization.accessibility.scribe",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.android.vending",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.inputmethod.latin",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.apps.inputmethod.hindi",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.inputmethod.japanese",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.inputmethod.korean",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.inputmethod.pinyin",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.captiveportallogin",
    "list": "Google",
    "removal": "Unsafe"
  },
  {
    "id": "com.google.android.modulemetadata",
    "list": "Google",
    "removal": "Unsafe"
  },
  {
    "id": "com.google.android.ext.services",
    "list": "Google",
    "removal": "Unsafe"
  },
  {
    "id": "com.google.android.overlay.modules.ext.services",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.networkstack",
    "list": "Google",
    "removal": "Unsafe"
  },
  {
    "id": "com.google.android.networkstack.permissionconfig",
    "list": "Google",
    "removal": "Unsafe"
  },
  {
    "id": "com.google.android.packageinstaller",
    "list": "Google",
    "removal": "Unsafe"
  },
  {
    "id": "com.google.android.packageinstaller.a_overlay",
    "list": "Google",
    "removal": "Unsafe"
  },
  {
    "id": "com.google.android.permissioncontroller",
    "list": "Google",
    "removal": "Unsafe"
  },
  {
    "id": "com.google.android.overlay.modules.permissioncontroller",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.overlay.modules.permissioncontroller.forframework",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.verizon.obdm",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.verizon.permissions.appdirectedsms",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.vzw.ecid",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.mot5gmod",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.vzw.pco.extensions.pcoreceiver",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.asurion.android.mobilerecovery.sprint.vpl",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.asurion.android.mobilerecovery.sprint",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.locationlabs.finder.sprint.vpl",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.mobolize.sprint.securewifi",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.android.musicplus2033",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.sprint.safefound",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.AprUploadService",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.AprUploadService.data.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.AprUploadService.data.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.autoregistration",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.autoregistration.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.autoregistration.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.autoregistration.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.autoregistration.overlay.d.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.batteryprotect",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.batteryprotect.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.batteryprotect.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.batteryprotect.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.bboxsbox",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.bokeheditor",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.evenwell.CPClient",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.evenwell.CPClient.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.CPClient.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.custmanager",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.evenwell.custmanager.data.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.custmanager.data.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.custmanager.data.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.dataagent",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.evenwell.dataagent.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.dataagent.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.DbgCfgTool",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.DbgCfgTool.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.DbgCfgTool.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.DeviceMonitorControl",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.evenwell.DeviceMonitorControl.data.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.DeviceMonitorControl.data.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.factorywizard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.factorywizard.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.legalterm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.managedprovisioning",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.managedprovisioning.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.managedprovisioning.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.nps",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.nps.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.nps.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.pandorasbox",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.partnerbrowsercustomizations",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.partnerbrowsercustomizations.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.partnerbrowsercustomizations.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.permissiondetection",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.phone.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.PowerMonitor",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.PowerMonitor.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.PowerMonitor.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.providers.downloads.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.providers.weather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.pushagent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.pushagent.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.pushagent.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.retaildemoapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.retaildemoapp.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.retaildemoapp.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.settings.data.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.SettingsUtils",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.SetupWizard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.SetupWizard.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.setupwizard.btl.s600ww.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.SetupWizard.overlay.d.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.stbmonitor",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.evenwell.stbmonitor.data.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.stbmonitor.data.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.telecom.data.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.telecom.data.overlay.base.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.UsageStatsLogReceiver",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.evenwell.UsageStatsLogReceiver.data.overlay.back.s600id",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.weather.overlay.base.s600ww",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.evenwell.weatherservice",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.hmdglobal.datago",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.hmdglobal.datago.overlay.base",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.hiya.star",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.airtel.stubapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.camera.sticker.facear.preload",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.camera.sticker.facear3d.preload",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.camera.sticker.facearavatar.preload",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.ledbackcover",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.app.vrsetupwizards",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bixby.agent.dummy",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bixby.es.globalaction",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bixby.plmsync",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bixby.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bixby.voiceinput",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.bixby.wakeup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.contacts",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.knox.containeragent",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.personalpage.service",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.hiddennetworksetting",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.systemui.bixby",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.vvm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.asus.easylauncher",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.asus.userfeedback",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.totemweather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.totemweatherapp",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.android.wfdft",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.hwstartupguide",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.livewallpaper.paradise",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.livewallpaper.artflower",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.livewallpaper.flowersbloom",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.livewallpaper.mountaincloud",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.livewallpaper.naturalgarden",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.livewallpaper.ripplestone",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.mirror",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.scanner",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.easyprefix",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.motocare.internal",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.motorola.comcastext",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonyericsson.conversations.res.overlay_305",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonyericsson.warrantytime",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.sonymobile.themes.sou.cid18.black",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.themes.sou.cid19.silver",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.themes.sou.cid20.blue",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.themes.sou.cid21.pink",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sonymobile.xperiaxlivewallpaper",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.miui.miwallpaper.earth",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.hotwordenrollment.okgoogle",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.inbox",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.navlite",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.backup",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.setupwizard",
    "list": "Google",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.setupwizard.a_overlay",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.youtube",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.youtube.mango",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.email",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.tag",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.office.excel",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.office.word",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.office.outlook",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.microsoft.office.onenote",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.aaa.android.discounts",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.aaa.android.discounts.vpl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.aspiro.tidal.vpl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.draftkings.dknativermgGP.vpl",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.handmark.expressweather",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.opera.max.oem",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.til.timesnews",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.yelp.android",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.monotype.android.font.chococooky",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.monotype.android.font.cooljazz",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.monotype.android.font.foundation",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.dsi.ant.plugins.antplus",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.android.bips",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.android.email.partnerprovider",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.android.wallpaper.livepicker",
    "list": "Aosp",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.cameraxservice",
    "list": "Pending",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.kgclient",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.lge.updatecenter",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.theme.black",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.lge.theme.white",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.theme.highcontrast",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.signboard",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.equalizer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.exchange",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.task",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.gametuner",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.touchcontrol",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.wapservice",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.rcs.sharedsketch",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.faceglance.trustagent",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.lge.app.floating.res",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.tmobile.echolocate",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "uk.co.ee.myee",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "android",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.android.phone",
    "list": "Aosp",
    "removal": "Unsafe"
  },
  {
    "id": "com.agui.game",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.agui.studentmodel",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.t2m.euiccoverlay",
    "list": "Pending",
    "removal": "Unsafe"
  },
  {
    "id": "com.fairphone.activator",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.fairphone.myfairphone",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.fp.camera",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.mi.globalbrowser",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.xiaomi.calendar",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.tblenovo.center",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.lenovo.ue.device",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.tblenovo.lenovotips",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.dolby.daxservice",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.sound.tuner",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.apps.nbu.paisa.user",
    "list": "Google",
    "removal": "Recommended"
  },
  {
    "id": "com.zaz.translate",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.tecnospot",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.rlk.weathers",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.carlcare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.talpa.hibrowser",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.hiparty",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.talpa.share",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "net.bat.store",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.transsnet.store",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.magicshow",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.plat.appupdate",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.magazineservice.hios",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.idea.questionnare",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.filemanagerx",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.gallery20",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.transsion.videocallenhancer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.magicfont",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.kolun.assistant",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.health",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.audioshare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.microintelligence",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.phonemaster",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.smartpanel",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.hamal",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.agingfunction",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.dirac",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.transsion.batterylab",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.stasticalsales",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.childmode",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.transsion.trancare",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.cosa",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.synergy",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.heytap.accessory",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.heytap.mcs",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.games",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.huawei.fastapp",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "ca.bell.wt.android.tunesappswidget",
    "list": "Carrier",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.partnerbrowsercustomizations",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.redteamobile.roaming",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.redteamobile.roaming.deamon",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.nearme.deamon",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.nearme.statistics.rom",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.setupindiaservicestnc",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.compass2",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.coloros.gamespaceui",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.onekeylockscreen",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.heytap.market",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.oshare",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.coloros.phonemanager",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.securepay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.systemclone",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.coloros.video",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.heytap.browser",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.heytap.habit.analysis",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.heytap.music",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.heytap.pictorial",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.heytap.themestore",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.heytap.usercenter",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oplus.kekepay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.logkit",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.multiapp",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oplus.pay",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.securitykeyboard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.statistics.rom",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.sos",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.realme.link",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.realme.securitycheck",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.operationManual",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oppo.sos",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.finshell.fin",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.glance.internet",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.opos.cs",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.oneplus.chargingpilar",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.coloros.activation",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oplus.appplatform",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oplus.athena",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oplus.atlas",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oplus.crashbox",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.exsystemservice",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oplus.stdid",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.oplus.lfeh",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.ocar",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.oplus.wifibackuprestore",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.tripledot.solitaire",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "net.supertreat.solitaire",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "air.com.playtika.slotomania",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.staplegames.blocksClassicSGGP",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "in.playsimple.tripcross",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.tripledot.woodoku",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.pandora.android",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.digitalturbine.toolbar",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.android.soundpicker",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.geoiptime",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.oneplus.dialer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.tiqiaa.remote",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.agui.toolbox",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.agui.usbcamera",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.agui.game",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.agui.newsos",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.agui.nfc",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.android.fmradio",
    "list": "Aosp",
    "removal": "Recommended"
  },
  {
    "id": "com.haoba.btsmart",
    "list": "Misc",
    "removal": "Recommended"
  },
  {
    "id": "com.scanning.agold.agoldscanning",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.agui.studentmodel",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mediatek.simprocessor",
    "list": "Misc",
    "removal": "Advanced"
  },
  {
    "id": "com.mediatek.ims.pco",
    "list": "Misc",
    "removal": "Expert"
  },
  {
    "id": "com.agui.update",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.agui.update.overlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.agui.screenshot",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.agui.batterystatsdumper",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.agui.app.imei",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.agui.appblock",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.agui.providers.pedometer",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.agui.app.memtester",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.overlay.modules.cellbroadcastreceiver",
    "list": "Google",
    "removal": "Expert"
  },
  {
    "id": "com.aura.oobe.kbdi",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.bkk.theme",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.bbk.iqoo.logsystem",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.mobile.iroaming",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.vivo.space",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.baidu.input_vivo",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.bbk.calendar",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.vivo.share",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.yozo.vivo.office",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.vivo.browser",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.vivo.dream.weather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.vivo.hybrid",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.vivo.puresearch",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.vivo.voicewakeup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.bbk.appstore",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.bbk.account",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.wearable.assistant",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.wearable.batteryservices",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.advancedcallservice",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.clockwork.oemsetup",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.google.android.apps.wearable.retailattractloop",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.mediacontroller",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.shealthmonitor",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.cameracontroller",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.watch.findmywatch",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.findmyphone",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.runestone.app",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.watch.watchface.analoguefont",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.animal",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.aremoji",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.basicclock",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.basicdashboard",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.bespoke",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.bitmoji",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.boldindex",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.digitalfont",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.digitalmodular",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.dualwatch",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.dynamicfont",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.gradientfont",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.healthmodular",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.infomodular",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.large",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.livewallpaper",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.mypebble",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.myphoto",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.mystyle",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.premiumanalog",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.simpleanalogue",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.simplecomplication",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.superfiction",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.together",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.typography",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.weather",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.analogmodular",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.simpleclassic",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.emergency",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.watchface.companionhelper",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.watch.watchface.tickingsound",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.weather",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.watch.worldclock",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.wear.blockednumber",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.wear.musictransfer",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.wearable.setupwizard",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.wear.contacts.sync",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.cts.ctsshim",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.cidmanager",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.packageinstalleroverlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.wcs.exstention",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.stextclassifier",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.sec.android.soagent",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.packageinstalleroverlay",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.wearable.healthservices",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.service.health",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.wear.shealth",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.wearable.samsungaccount",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.samsung.android.watch.stopwatch",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.watch.screencapture",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.flashlight",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.samsung.android.watch.compass",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.watch.alarm",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.storage.watchstoragemanager",
    "list": "Oem",
    "removal": "Unsafe"
  },
  {
    "id": "com.samsung.android.watch.timer",
    "list": "Oem",
    "removal": "Recommended"
  },
  {
    "id": "com.samsung.android.gallery.watch",
    "list": "Oem",
    "removal": "Advanced"
  },
  {
    "id": "com.google.android.wearable.ambient",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.apps.wearable.settings",
    "list": "Oem",
    "removal": "Expert"
  },
  {
    "id": "com.android.modulemetadata",
    "list": "Aosp",
    "removal": "Expert"
  },
  {
    "id": "com.google.android.apps.safetyhub",
    "list": "Google",
    "removal": "Advanced"
  }
];
*/
