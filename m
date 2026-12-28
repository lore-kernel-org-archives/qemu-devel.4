Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47562606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k55ZZs5I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi7iZ-0000z6-JS; Mon, 28 Dec 2026 05:12:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xi7iW-0000yx-49
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:12:36 -0500
Received: from mgamail.intel.com ([198.175.65.14])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xi7iT-0007oq-Rc
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:12:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798452754; x=1829988754;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=jiYuEEfuL2j/DrAy94imtBYgMQQ8XSbxWGB/Jlyl0Yc=;
 b=k55ZZs5IfRuoGFXVYzX61GCa8P/XuO0pM6OBGm2A7IWrenvNdJDge1cV
 p5QvlY2HCq+uvzAUaG2FvKcJTh1qOa+XEyPzZVJ1zzDn3yv9cbH9PwCqe
 2u/7FNdWvVavHsqsctdaf7D9SuGLXpp5zIYdm1nkbihONzCMLVpwVh0D5
 kp4/Mp8ClnuiMa0vhzcwnQSA9IvBbHI35PfdlR7aC6RLHulweQq2YANA6
 QdZ8VZfCRwpAGE9r+iH1xnX+dPuotrU3eZ21uOXRGdJ6RaPTyRomfzpg8
 0nm2wtU1zECyjV2+MiVVlV46SuMp86iuEnOplV00AfVRznOGjTlOhmfO+ A==;
X-CSE-ConnectionGUID: 2IQ9TFFQRu6jgip6z+l9hw==
X-CSE-MsgGUID: eCJLg7rKT/Wj6Slq1khwUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7332296"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7332296"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 02:12:29 -0800
X-CSE-ConnectionGUID: iNUHIcdGRpKi49p3TDSpTQ==
X-CSE-MsgGUID: +sSC98yaRUKOw4j0IQAgtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="17026761"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 02:12:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 02:12:28 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 02:12:28 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.13) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 02:12:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ShOnM+T4ITHQofgWXHe7GkdIQwGW4htaGI6EtjeVs4/3W0s6FDpsboQzmz4nA3ZouOwtyT9/cVGmyu69sbamtd3dCiDhYtubtLJI5rLILbHJ7FtthWCYLg1uekm1H0RfftHPIPPy3ixk9+Gp9U4mBoh0Lu2/ylkjlrFVST31KOEADBN+fnZ9wNxV7DoHsX/SkOtl83t9NhKz5sXudzlMwgkbnTzt7831PY5eBFuRLyBj16tsCRnMUGDvZh0UJhldrt+kNWAkQD5Nz4jiPaXRC5qKBrFtywFcM2mkdTvpOjlGbgmzvwjc3XGgjuZMxl4FR3CA+83nj0zFobQUgQ8lhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jiYuEEfuL2j/DrAy94imtBYgMQQ8XSbxWGB/Jlyl0Yc=;
 b=xYxY1QVx4T13l0ZHyseElf/avUtN3qC42pjn/QlF9/BULVYRH4AF81gFn+gxehLhRAloH/RTLIJMIXckA6YbRupeJPQdRFdLilClGH6tj0rYf3HK9qqoG0LUEevl5AWBa7On/T/DINuXzTpKkS59lyJCfE90BGaK4Ii1XuY1Xzhjh+Tw1N/rP964S0fFpwUFU4q4QwYeRmIK2DATybG3uBWInnGm7uhK41m1Xg/vKEnkZId2AXskDRQMxZcwhFI81xZO5tAMQkgfsmvTTguUrIr5axKbCHPzLCuUJJIb7Rjlrd/kRnu8Ji8zhf1zR8SkQKhKvWljdUP9GgF1E0Le+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by SA3PR11MB866706.namprd11.prod.outlook.com (2603:10b6:806:532::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:12:26 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 10:12:26 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: "Liu, Yi L" <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "clement.mathieu--drif@bull.com"
 <clement.mathieu--drif@bull.com>
Subject: RE: [RFC 3/4] intel_iommu: Update s->iq_last_desc_type after
 completing a descriptor
Thread-Topic: [RFC 3/4] intel_iommu: Update s->iq_last_desc_type after
 completing a descriptor
Thread-Index: AQHdjVFzkTbUio3wN02Sv9vBOTA/Z7donEGQgATKHACABOMicA==
Date: Mon, 28 Dec 2026 10:12:26 +0000
Message-ID: <DM6PR11MB4010C9772C3395DF9EFA87E39222A@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261216113233.106931-1-yi.l.liu@intel.com>
 <20261216113233.106931-4-yi.l.liu@intel.com>
 <DM6PR11MB4010A0925F06F7D217A29C739258A@DM6PR11MB4010.namprd11.prod.outlook.com>
 <06680180-1315-4c1a-8e73-2dce0d55001d@intel.com>
In-Reply-To: <06680180-1315-4c1a-8e73-2dce0d55001d@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|SA3PR11MB866706:EE_
x-ms-office365-filtering-correlation-id: 0af2d0a1-d138-4708-d924-08df64cb127d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|38070700021|261102123227099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261022115727099003|261022075727099003|261028144727099003|261021121427099003|261009223027099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: nWrX2lm9bQ98oqt3QQeJCoHH6bcAmOdByvfcpfrNB9YOUZBZ1fCOxYNModkFbL0odUgdXSYWg8d/sWHoh7UUdmD0A9Pzijx9dtzvSHHjKp5Hj0JLUPNav2AfH++y/GEI9RqjWZlO4u6INnlZuihVMitGoX0Frcw35DIysYKOe+Y83OnPqc2R23CjNI8MtRglywroSEDMrz5ixsYE2BfS0ToIUsU7dvg1wDYbTn6J3W0fIQE5IhkfCTuxBW3gGNUBoBY9rrM8mB/i8l7uO3F6e8IpzI7P8OabYJLpmL2DR3EDXF8w7VCrAyDCD7MKu2koOFPhTE7WIw2eBPmMnRScBHBucNNGH5tqemZ88PTGBdoZD5+YMivlDnCVadYrpTcpqHKGw+TMANieLyTitpW/h9vEsGiVE5i9JrO08/hWCA/G7juJJ4ShYMo37bFglimMksr5ZFqYXLt5AVh+PFYNO50FK09nuFWqQ+tNxEmYJfvMMaTbCr7SwN6DBXNPWowvMHURMLdbyGsfaNHlkldlQiGd9dmSdF2HYXh8twXNiU0qjAJgfNrGQ/3+KqN2epYo/TxsljJP0OQb1gHbM5VANvpK2rGwtEweVvMXSUir+qZ+TCOCSwOksa2zdxpKvz+Up7w4GbiwUFwJ9OFr2ThyQch3/JrjJfwI234RfvMT+ck32x7ujR/OOhYmci0Y1xpnkVdOKIgI1Egcbq9d7UNCtbIy+PkMw46FeL+BU2nteVc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(261102123227099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?T1NYZEJOOXk0YnIram5ycFFYc2tLU1JrZ0xYR3Z0VVM0bEFQUmp2clIxUTFZ?=
 =?utf-8?B?NElTc1ZnYm9kbFdoNTRYZ3JuRnAwRHB5WktDeUJRQVFoV1lCcmxDeFBndE0r?=
 =?utf-8?B?czZta3pFWlIxdDl1QjVaSkR5dDFDeDRWT3A2Y2JpcHp5ajU2MExHRTluZGQv?=
 =?utf-8?B?MDgxUzJ6TkJjcjkzNWpZVU1tU0l6a1AvTS9kMW5JYXFkR09xLzc2QUFaM0sr?=
 =?utf-8?B?UWtod2x3K0hOaDB2RTc0NmhjaTdoQnpJZW9yc1NLL3B5MWRCTDlQSk5UTHBm?=
 =?utf-8?B?QzFySmxFZVhNaW9hNHNVY0s4S2JwODdoVm9rdVYvdkRHekNQSHRYbU9oWUVJ?=
 =?utf-8?B?WVhXSEtmWVUyMUxhdTREZWJoUTFhT0VQMXZqQlhSZ1ppdkR2aHFoR1J2Wmoy?=
 =?utf-8?B?S0ZNeXFSekV6RWJnbkE3bHJ3cTFtU25QMXlEZUFPUEd0dDFJSDNpeXpUN0xi?=
 =?utf-8?B?TVF3ckhJWG9lWEQ4NmpiRE1sMDZCQkxJaStKQTNjajhJclE1elY0ZnhKbjlj?=
 =?utf-8?B?blA5VFc5cHBnL2RpL3lCY2FKY01tL0dEQUM2R1o3dExxbE81dXBHNklsN1g3?=
 =?utf-8?B?bHViaE83Q2d2b25kUmt5dHNqa1dEdlpDT2FIUnp0VWUzTTFLSTlIZTBjTHFD?=
 =?utf-8?B?ek9Gbzd1emY3bTdIZmJIbTVyUFBvTWNXWmZHckZpNTVaZThhbUloWUswZTNq?=
 =?utf-8?B?YjVyV2xKY2tueFQxQk1rZTlHMmRRZ25RajdEMHIycGdoWHYxTS9HVXI1ZlVo?=
 =?utf-8?B?b1hXc0dGdkNLc1hEZzhZai8xQlZEOEJBNjU2YXU1a1Brb2ZBR3lZRTB2U3lR?=
 =?utf-8?B?VzhWdVRGdHNVektYSGs0V0dPOGwyZ2ZVZnkxQ2hRSUtUa3gwV3dPZzZpcUpr?=
 =?utf-8?B?alJSRlRYaHlHY2dURDJHVHhBcDBoR2RtSU5kNzhlNGlpTnQ4eUdYZlVTbDFy?=
 =?utf-8?B?YlFWTXppUE5KSHd2WE9WdERZaHdvTnJmR1lmb1ZMUHI1ZnFualEzOVMwUlVQ?=
 =?utf-8?B?dVFqTjhyTnZncFh5aEtDd003dEcyeXBRNHlRcGlEbjZodzhNUUVDdWZQalJ4?=
 =?utf-8?B?dUZVaXdTZ3I2SVhsWEN5ZTN1SndBUFVJYklKV1ZKQmhYRTdjOWFhUDdsOU9q?=
 =?utf-8?B?ZXVHVGQ0WFdyQ0JxdUVGemxwdnJVQ2cvLzN2bFRYcklxWkN4YTFLSDNIellj?=
 =?utf-8?B?WTdHTndvUGVjSmQ4OHQrMEFtclNlT2YrbVZiU0RGUXJ0ejZPUW1tUEVCaTdh?=
 =?utf-8?B?c1FrN1Mrbm93VENSOXROaHh3TDcyUUJ1UStQdkc0MGNyUmozdmdRVXAweDk5?=
 =?utf-8?B?VkVCUENkaEgwTFFFTVRtRDg3eGUvaXFINzVUWkRJR3V6NjNTaFA1ZzFnaEhP?=
 =?utf-8?B?bmlmZ1JhTHdObXZVYVlDOVIwc1drOTlqOTZwclA4RHF2Z0Q3SmN2b0t0OW8v?=
 =?utf-8?B?YnU5eFZ2czQ2VXRSOGxZYzZRcW9QeTg2STRsSGpPcEoyL3NHcHl3UDRsL3VT?=
 =?utf-8?B?d0xuZHdwYUZUL1ZxZU5Vb1paZ0ZDS014Qk52WTZkVXArZ3VWN2t6enBrbEox?=
 =?utf-8?B?TTlOQ2ExMml6ems2bnRFcVNsNHF1dTVkQmNET1MwL0lRRW1VOUZkNGdwcDBt?=
 =?utf-8?B?TGVKYXdUelovR1ZVZ3RGL0lvby96UHF2alBZaGdnQTFRSHhIK1FYK0U3amJR?=
 =?utf-8?B?RTJNbDI5M1hha2N1aVhtcHpwM1hMVURGMUNMcHNqN0FVYnIrSUVZOUpaVnJW?=
 =?utf-8?B?WkUydTVwOGRpeVVyTmhlbGZ6NytqVnFCVXlWS3lZRktGRVU0bkV4di9xaXdl?=
 =?utf-8?B?elpBYW4wZ0tFU21TbWhDczBsYUJQY2NMa0w2YVU0RjRYd0o5THVIUDFDMUJq?=
 =?utf-8?B?QWkwUWg1cUpGNXBZYm5MaDBXTENWUlJ3Y3d1NkVGY09yV09aSWtKLzAzMXdu?=
 =?utf-8?B?V3BGbCtEemVnNCtDcjRmQVVvU0hwSVEydyszNnArdUJnSmtlRmx6dCszSGNa?=
 =?utf-8?B?c2ZLSmV6ZU9FRWZTOFYvU0cyRDk4ZDBQallES2Qxa281MGQ2QlVmWGZDRnM4?=
 =?utf-8?B?aVUrVGlDSzQ4bmQyZVI1TEN3ZG1BVmxBVlFjSlhtRjJTUDRVYVRzUXlBVWpi?=
 =?utf-8?B?SU44YnpWL25SMEdiQ1NhelM2WWRnY2JkWi95ZTBLNGgrUWZsck45YnNHSXlt?=
 =?utf-8?B?SUdmU2FHR05sdTZPZ2I1d2JGcWZzWi9jZ1VteitsTzNnSnpabUk4MXhvNWh1?=
 =?utf-8?B?S1lJd00rVEpFalI1VGFkMFlDLytSUTNxbWJQR21NOUdZd0kyeTYxQWprNVFK?=
 =?utf-8?B?bTFHK0FjdTRWdHJocnFkOW9oRWQvZVhFTmhCbTVlTGdLRFYyblFLQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: btDh5Pw0Wiu4pFrkE/eB1G7ewTKybuCDsvrR/hTG7vJvoryL2m6xnXsaphb3MNoa7C8xKFJjonXAUNLae7zwYuGOB1Vk90XP+ZRrjxTLlJ6Md0Rs53+iAvEEZgXDUAuYszlI2BMOPL3ni0+ITOZVTm1AKJs4mNUq3YZnQgku5S+Bd+dzT57oVIgaaJCmmZzl6bghhG3MEFw2v81kJM/e/jnkAItFmhOt2HWbf5Pu+9EI4MPktri7SMAUS97YVyN1OUZlZScIFeOynyQEDf//66PwTlh/Cctg73KWBN6V5dkehqAt0w89P62vZtMF3neB75cJR/fCIQumsCBTcaHOGw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0af2d0a1-d138-4708-d924-08df64cb127d
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 10:12:26.1025 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9yPPu6l0igjMoDYQki0m4sksNQkbdHBRuK1YNdSlxISPqyCPuFv+X8drGWEp4veoYjYBJSCK/Q4hG+Wyl3Gx9/XTA7wdFhrowl9PrOfDRck=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB866706
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=198.175.65.14;
 envelope-from=zhenzhong.duan@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.779,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4tLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPkZyb206IExpdSwgWWkgTCA8eWkubC5s
aXVAaW50ZWwuY29tPg0KPlN1YmplY3Q6IFJlOiBbUkZDIDMvNF0gaW50ZWxfaW9tbXU6IFVwZGF0
ZSBzLT5pcV9sYXN0X2Rlc2NfdHlwZSBhZnRlcg0KPmNvbXBsZXRpbmcgYSBkZXNjcmlwdG9yDQo+
DQo+T24gMTIvMjIvMjYgMTQ6MTYsIER1YW4sIFpoZW56aG9uZyB3cm90ZToNCj4+DQo+Pg0KPj4+
IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+Pj4gRnJvbTogTGl1LCBZaSBMIDx5aS5sLmxp
dUBpbnRlbC5jb20+DQo+Pj4gU3ViamVjdDogW1JGQyAzLzRdIGludGVsX2lvbW11OiBVcGRhdGUg
cy0+aXFfbGFzdF9kZXNjX3R5cGUgYWZ0ZXINCj4+PiBjb21wbGV0aW5nIGEgZGVzY3JpcHRvcg0K
Pj4+DQo+Pj4gcy0+aXFfbGFzdF9kZXNjX3R5cGUgaXMgbWVhbnQgdG8gcmVjb3JkIHRoZSB0eXBl
IG9mIHRoZSBsYXN0DQo+Pj4gc3VjY2Vzc2Z1bGx5IGNvbXBsZXRlZCBpbnZhbGlkYXRpb24gZGVz
Y3JpcHRvciwgdXNlZCBvbmx5IGJ5DQo+Pj4gdnRkX3F1ZXVlZF9pbnZfZGlzYWJsZV9jaGVjaygp
IHRvIGRlY2lkZSB3aGV0aGVyIFF1ZXVlZCBJbnZhbGlkYXRpb24NCj4+PiBjYW4gYmUgc2FmZWx5
IGRpc2FibGVkLiBUaGUgZXhpc3RpbmcgY29kZSB1cGRhdGVzIGl0IHJpZ2h0IGFmdGVyDQo+Pj4g
ZmV0Y2hpbmcgYSBkZXNjcmlwdG9yLCBiZWZvcmUgZGlzcGF0Y2hpbmcgaXQgdG8gdGhlIGNvcnJl
c3BvbmRpbmcNCj4+PiBoYW5kbGVyLCBsZWF2aW5nIGEgInNob3VsZCB1cGRhdGUgYXQgZmlyc3Qg
b3IgYXQgbGFzdCIgRklYTUUuIFRoaXMgaXMNCj4+PiBub3QgY29uY2VwdHVhbGx5IGNvcnJlY3Qu
IElmIHRoZSBoYW5kbGVyIGxhdGVyIGZhaWxzLCB0aGUgdHlwZSBvZiB0aGUNCj4+PiBmYWlsZWQg
ZGVzY3JpcHRvciBzdGlsbCBlbmRzIHVwIHJlY29yZGVkIGFzIGlmIGl0IGhhZCBjb21wbGV0ZWQu
DQo+Pj4NCj4+PiBUaGlzIGRvZXMgbm90IGNhdXNlIGFuIG9ic2VydmFibGUgcHJvYmxlbSB0b2Rh
eS4gdnRkX2ZldGNoX2ludl9kZXNjKCkNCj4+PiBvbmx5IGNhbGxzIHZ0ZF9wcm9jZXNzX2ludl9k
ZXNjKCkgd2hpbGUgcy0+aXFfaGVhZCAhPSBzLT5pcV90YWlsLCBhbmQNCj4+PiBzLT5pcV9oZWFk
IGlzIGFkdmFuY2VkIG9ubHkgYWZ0ZXIgYSBkZXNjcmlwdG9yIGlzIGZ1bGx5IHByb2Nlc3NlZC4g
U28NCj4+PiB3aGVuZXZlciBwcm9jZXNzaW5nIGZhaWxzLCBzLT5pcV9oZWFkIHN0YXlzIGJlaGlu
ZCBzLT5pcV90YWlsLCBhbmQNCj4+PiB2dGRfcXVldWVkX2ludl9kaXNhYmxlX2NoZWNrKCkgY29u
ZGl0aW9uIHMtPmlxX2hlYWQgPT0gcy0+aXFfdGFpbCBjYW4NCj4+PiBuZXZlciBob2xkIGltbWVk
aWF0ZWx5IGFmdGVyIGEgZmFpbHVyZSwgaGVuY2UgdGhlIHByZW1hdHVyZWx5IHVwZGF0ZWQNCj4+
PiB2YWx1ZSBpcyBuZXZlciBhY3R1YWxseSByZWFkIGluIHRoYXQgY2FzZS4NCj4+DQo+PiBTbyB3
ZSBjYW4gZHJvcCBpdCBzYWZlbHk/DQo+DQo+eWVhaCwgZmV0Y2hpbmcgZmFpbHVyZSBtZWFucyB0
aGUgdGFpbCBhbmQgaGVhZCBpcyBub3QgZXF1YWwuIFNvIGRyb3AgdGhlDQo+c2V0IHdoZW4gZmV0
Y2hpbmcgZGVzYyBmYWlsZWQgaXMgZmluZSBhcyB0aGlzIGZpZWxkIGlzIG5vdCBjaGVja2VkIGF0
IGFsbC4NCj4NCj4+IEknbSBub3Qgc3VyZSBpZiB0aGUgY2hlY2sgaW4NCj4+IHZ0ZF9xdWV1ZWRf
aW52X2Rpc2FibGVfY2hlY2soKSBpcyBjb3JyZWN0LCBpbWFnaW5lIHdlIGVuYWJsZSBRSSB0aGVu
DQo+PiBkaXNhYmxlIGl0IGltbWVkaWF0ZWx5LCB0aGUgY2hlY2sgcmV0dXJucyBmYWxzZSwgd2Ug
d2lsbCBmYWlsIHRvIGRpc2FibGUNCj5RST8NCj4NCj5haGEsIGdvb2QgcXVlc3Rpb24uIFRoaXMg
c2VlbXMgdG8gYmUgYW5vdGhlciBxdWVzdGlvbi4gVGhlIGV4aXN0aW5nIGxvZ2ljDQo+ZG9lcyBu
b3Qgd29yayBpbiB0aGUgY2FzZSB5b3UgcmFpc2VkLiBJZiB3ZSB3YW50IHRvIG1ha2UgdGhpcyBs
b2dpYyB3b3JrLA0KPndlIG5lZWQgdG8NCj4NCj4xLiBpbml0aWFsaXplIHMtPmlxX2xhc3RfZGVz
Y190eXBlIHRvIGJlIFZURF9JTlZfREVTQ19XQUlUDQo+DQo+Mi4gcmVzZXQgdGhpcyBmaWVsZCB0
byBiZSBWVERfSU5WX0RFU0NfV0FJVCB3aGVuIElRIGdldHMgZGlzYWJsZWQuDQoNCkZyb20gdGhl
IGNvZGUsIEkgc2VlIHdlIGNhbiBvbmx5IGRpc2FibGUgUUkgd2hlbiBsYXN0IGRlc2NyaXB0b3Ig
aXMgV0FJVA0KYW5kIElRIGhlYWQ9dGFpbCwgaXMgdGhpcyBkZWZpbmVkIGluIHNwZWM/IEkgZGlk
bid0IGZpbmQgaXQuDQoNCkknbSB0aGlua2luZyBpZiB3ZSBjYW4ganVzdCByZW1vdmUgaXFfbGFz
dF9kZXNjX3R5cGU/DQoNClRoYW5rcw0KWmhlbnpob25nDQo=

