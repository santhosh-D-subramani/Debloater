import 'package:device_apps_ng/device_apps_ng.dart';
import 'package:flutter/material.dart';

const appTitle = 'Debloater';
const ytID = 'cxZD6qPNw7U';
const Color defaultColor = Colors.red;
const ashellPackageName = 'in.sunilpaulmathew.ashell';
const shizukuPackageName = 'moe.shizuku.privileged.api';
const shizukuPlaystoreLink =
    'https://play.google.com/store/apps/details?id=moe.shizuku.privileged.api';
const discordLink = 'https://discord.gg/ym9m7SRrNQ';
const githubRepoLink =
    'https://github.com/santhosh-D-subramani/system-app-remover-';
const shizukuHelpPage =
    'https://shizuku.rikka.app/guide/setup/?night=1#start-via-wireless-debugging';
const githubIssuesLink =
    'https://github.com/santhosh-D-subramani/system-app-remover-/issues';
const githubProfile = 'https://github.com/santhosh-D-subramani';
const payPalLink = 'https://www.paypal.me/LuciferOtis';
const privacyPolicyUrl =
    'https://github.com/santhosh-D-subramani/Debloater/blob/main/PRIVACY_POLICY.md';

List<Application> appsDataOffline = [
  Application.fromMap({
    'app_name': "Tethering",
    'apk_file_path':
        "/apex/com.android.tethering/priv-app/TetheringGoogle@360526040/TetheringGoogle.apk",
    'package_name': "com.google.android.networkstack.tethering",
    'version_name': "16",
    'version_code': 36,
    'data_dir': "/data/user_de/0/com.google.android.networkstack.tethering",
    'system_app': true,
    'install_time': 1751256372558,
    'update_time': 1751256372558,
    'category': ApplicationCategory.undefined, // undefined
    'is_enabled': true,
  }),
  Application.fromMap({
    'app_name': "com.android.cts.priv.ctsshim",
    'apk_file_path':
        "/apex/com.android.apex.cts.shim/priv-app/CtsShimPriv@MAIN/CtsShimPriv.apk",
    'package_name': "com.android.cts.priv.ctsshim",
    'version_name': "15",
    'version_code': 35,
    'data_dir': "/data/user/0/com.android.cts.priv.ctsshim",
    'system_app': true,
    'install_time': 1751256370889,
    'update_time': 1751256370889,
    'category': ApplicationCategory.undefined, // undefined
    'is_enabled': true,
  }),
];
