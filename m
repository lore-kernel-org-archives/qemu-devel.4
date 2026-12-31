Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B99606A684
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T3jc46+A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj6AL-0002g4-6g; Wed, 30 Dec 2026 21:45:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xj6AD-0002Uy-Sl
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 21:45:16 -0500
Received: from mgamail.intel.com ([198.175.65.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xj6AB-0002vK-1S
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 21:45:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798685111; x=1830221111;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=O7z5zD2Fv1gAcj841bzRYkw4NRzvcxNRXMIO2ZHOuIc=;
 b=T3jc46+Aw9r7yr8osKOao32eelCpM84B/Towd6C9E4lEtoqVOUjwp2gw
 vQjsV7r/pByVSIuJBmKNzJ4PTlPO5YBC56NKBMLoa3XqtAmUU/l8oHYBp
 xT/U2SPd7sN3fMqQsHsYU7vEygNWYS0MXdOYw1Pv/yJvBHdtRalRDLGLU
 yUKick//L3XuYntSTriKUmnKBcTvxBzwLSOswoqRDtuz2+yu9tOWcgeKu
 /FbFjA7foA1V+MXLx34w8pMGGiKjYB2Bz2coD17NE9mMUpe4Bcuhd8UxI
 AuVbJU5Ee6aoBNZ96AdH+DzbfVRUHQ69RgBwGDS7uF58RKHJLeoTEktiD w==;
X-CSE-ConnectionGUID: cRQCWuZXQOGplmLR7rKFdw==
X-CSE-MsgGUID: 67iMmQB8R6uNGc+IHXVmlw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7625794"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7625794"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 18:45:06 -0800
X-CSE-ConnectionGUID: 6d81xnRZS6OOqUhd0KqmlQ==
X-CSE-MsgGUID: jC3Qre2MS8aCRIDjJFB/Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20473486"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 18:45:06 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 18:45:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 18:45:05 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.22) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 18:45:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aE36NoEQHOtttK1CNOYGLdNLfeEyblnC22fBpDT/pUIt/KGN97fxU2W4D9cqJGcbbyBb0Tc2xjrxxKccfSq1pZiMc9GMFa44Qogip6NzNRGER72wbMsjULCxtxVynVvkDPY9aMcMBeiurAamZnclZAsVeJrORAO5Bp+wNqvOcLsbZfLHC4Pm9cjHWAhx7VPAC5bSTjNxssVRt8+JBkbFuXeJZoPpMA23HO7pOPNhRHvJbb/V91MK3EOtmCHkPMIp3Llw9TJEr1JY+AB/sN8BQKQtdjWhBqYZWlGDE0M9layiXmsZEaLfaq234YFYaQqG1je+3A8uR9yMa/d3Oz1wgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O7z5zD2Fv1gAcj841bzRYkw4NRzvcxNRXMIO2ZHOuIc=;
 b=gzu1XrN3gk7RpjKuTt9H4tbRUPxAKpl4k/VMwguDxwfpMM7KdBb4DINFjJM9gA0Nf6wX+qP6Qpkaa0yr2KVl1a5R7tiWi8UyiB4l/DEisdnNdJqkdkx47vinMun60hhVoKt+QwL6NbGV3qOt2jfD7qGPG2v2dBKiOyOGKHmiyPELU0v0aCpx1FoCksUJ+xFR/Cnks/rTWoA8HGgUJB2L2NMqRF/nTYM+Eg48ZbG2x9RNUzDliyNQs1/6aVeaiw/mKwC64EhHcR5avhceKizPjjWCRSYZR73t9HdJB+QrUnDlJQhLcZwDTMc0HZQVc/VaNg7SBGAG72dr4e2KEMXjEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA0PR11MB4527.namprd11.prod.outlook.com (2603:10b6:806:72::17)
 by DS4PR11MB330492.namprd11.prod.outlook.com (2603:10b6:8:508::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 02:45:01 +0000
Received: from SA0PR11MB4527.namprd11.prod.outlook.com
 ([fe80::1058:e1d:9694:c2fe]) by SA0PR11MB4527.namprd11.prod.outlook.com
 ([fe80::1058:e1d:9694:c2fe%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:45:01 +0000
Message-ID: <839318e7-3f84-4052-b5ee-f6bd891c95a0@intel.com>
Date: Thu, 31 Dec 2026 10:53:23 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 3/4] intel_iommu: Update s->iq_last_desc_type after
 completing a descriptor
To: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "clement.mathieu--drif@bull.com"
 <clement.mathieu--drif@bull.com>
References: <20261216113233.106931-1-yi.l.liu@intel.com>
 <20261216113233.106931-4-yi.l.liu@intel.com>
 <DM6PR11MB4010A0925F06F7D217A29C739258A@DM6PR11MB4010.namprd11.prod.outlook.com>
 <06680180-1315-4c1a-8e73-2dce0d55001d@intel.com>
 <DM6PR11MB4010C9772C3395DF9EFA87E39222A@DM6PR11MB4010.namprd11.prod.outlook.com>
Content-Language: en-US
From: Yi Liu <yi.l.liu@intel.com>
In-Reply-To: <DM6PR11MB4010C9772C3395DF9EFA87E39222A@DM6PR11MB4010.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SIAPR04CA0020.apcprd04.prod.outlook.com
 (2603:1096:4:28a::18) To SA0PR11MB4527.namprd11.prod.outlook.com
 (2603:10b6:806:72::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR11MB4527:EE_|DS4PR11MB330492:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f6a32d5-18b0-4fa7-b743-08df66e810ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|42112799006|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|261021121427099003|261022115727099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: l/vwUDTXgLiE0iILe+5mo/S55aljzVDCHxiqnUzVV6JrlVhNOdR5bf8IDvPe7JO1wpoXAqs8av5ZglrV+28KoVlTbe3RmtPo2KgNeEOkAlILbdt0hO3vWrdUxamM2FMBLScA8B9gI5dCh4j4An+uLh8zv71ghWkSEM1uvzZpnrvyySimC2XMBuWhdAqPFkDNl5oQvuie9AcyjhsvYfLUpXhEX74FEoqZDQR+bAZAg/A4yUKWWxdlKM9bEkVF4AUAzu46TOi0YB9OPY62jSdOaUaPsTTOJwE0eylMuBKykAuGcmgagMLsdEgQ59fpYPXUiYvhwY0PaILFt/DOwt0jj5XSerR1yAlxj6wTgOnm8yVMtBWuENIirmpOxnXcRNbn1Nr2Xy+/fS4BI86nJN2GH6GIm3GfhKiv4WYL7l0qw2rIwXYOyoG5Z3MzjlXIbvV4t3lZbAiF4lGqsM/Y6ESrov739yenZRE7uPDpiafzIZ1L30W2EtKGwAYt5Xx6HyhTAH3Ggo+tvS1NzeZBU9s8/1UvYN+2vznVQdM9e87SWd6vkSrHduT4Izy+H9+O13Jze2t3HRhEoTlEUcTW60xK4gmWet3yT/uQys/WPz2OF5R5QcGh3357Z4YBRNzYJf9AC7ZgJbjUvrg30ma1UTGZ2fUurGjc3bt55KvYdOUSQY8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR11MB4527.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(42112799006)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022115727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ylk4aEp4U1U3YjcxWkZoQVBsL01LaFQ4eDhTOFpsOHRzVVZvSTJUdHR1RHor?=
 =?utf-8?B?SEdCM1Q0N3VRa1hPWFBxZTdiaW5GZGR6S0FvRmlhd0d2WHdoYjVTS0E4SUJY?=
 =?utf-8?B?RDdkOXBySmZKUWhoM2pua1grdGJFZmtRYkN0Z0toOFE1QUJQRGZJYzNYSGFJ?=
 =?utf-8?B?NG1jV2VaOGdJdzhrWnF0OERoZmhBSkd6emRkTmRoWkdRVmlKaUxQVTVieERJ?=
 =?utf-8?B?aU90TVVCZ2g1R2ZoWVA3djRNZisvdjZrOU9xamJtMGtpajUzZ1pXOWthMjI4?=
 =?utf-8?B?NDI4WjNqSWQwVzhOZ0RFZS9WWWZCL25YcXZYQnJqZzBhQkVQT1VIMCtUTksz?=
 =?utf-8?B?ZlNYbHZrMXZETjFwOEdnTGpxUWViWmlGc3pqc3l5VjVpL2NzY0VFUzB1R0dE?=
 =?utf-8?B?ZlVmcUN0Ny91MXJVTzJvNTFXakhVSko2Q3N3Y2FYZ0xpaG9CdGp2ZDBnWFhi?=
 =?utf-8?B?MnVIMVVqa2Zic0NXVElYTkVsQUp6MHBTb1dSY0x1Q3JGMUdqeVQzMnZMeEk0?=
 =?utf-8?B?cmRBOU55WU85YU56ZTVuOGRqYXY5eXRnZ21udkdkSnF0SVAybVNxM1p6Skhv?=
 =?utf-8?B?T09sajNvM3dNUWhKcEtKK0tQVTJ0dU12T0E3Wk9TeExuUW12NWU1L3FuZC9C?=
 =?utf-8?B?WFJ1K2ptVEZyTk1Oa29kQXVoTmF0eEprQU4zeTY3bWZ5N0xJL1d6QWhTSC9t?=
 =?utf-8?B?d3dWK2pNcEtkVFNrZVJELzhzY0t6NFFZQkJ2TGxiaWljOFl1RHQzQ2Y0cE54?=
 =?utf-8?B?TG9GS1JFbXl6OHNwTXNzanlxUnpDbW5BaGtGd2xZMThLbVdJYlVqUGRkakxU?=
 =?utf-8?B?cmRWZkhQUFhlZTkvd0RhN3R6dTJNRU1jcWpQM3RLWDR6Y2pNN0RnSTZtb0lR?=
 =?utf-8?B?T2l2UUtJVDNTbkFCbEltTDdFaUN5VTNMOG9tSE5ad1J2T3ZCcm9rUkdBNmV3?=
 =?utf-8?B?NTdNRVhheVRkNmpmSzJQTDcrZlp3SHhOZWpsZ1NaVDdUd1dYdk9ZTFpQR2lB?=
 =?utf-8?B?RHhxTC9DNHlxNHQ5UVdQVVVyVUFFS2Z1Sm1nQVlWZ1Bmek5TY2dXTzdWVXp1?=
 =?utf-8?B?TDUrUE9JK3JvMWZrS2R0a2s5endLZlBic2ZUdlV1VjJvUmV3eHcxd1lnb1VW?=
 =?utf-8?B?a1ZRSDdnTzJNTXVzaGVjTUNaV3QrNklGMG4waUFXQWp0Wm5tMnBZaHFtb1Ru?=
 =?utf-8?B?SzhZM05GQVIzNVJpWHpFb1czaEgxUTBzRW44OFVnUWlzVHUxell2YlgvYUVI?=
 =?utf-8?B?UEhGQnhCVzdEcjRlM3Y4ME43Uk1ENFpjYmdRcmVuZlE1ZTVqVVJoZ2Mzb21P?=
 =?utf-8?B?a2E5NkJ1ZncwR2dZdWJHVU9hL0l6QUdDRnkzUEdldUd4T1dXSE1DZHQ2Rytn?=
 =?utf-8?B?bU5JUE5Nak5oMW4zaFh6R084eFo4Tmx6UU5zU2RsTGlkcFQrUmdXRlVWTmRn?=
 =?utf-8?B?NFVHV0J6MzNoSW8wRlV6TlBQV3RoekJ0S0RFNTBHUzNZaVdvSm5NRmVpMy8z?=
 =?utf-8?B?OXN6VzlhZjlvbERmZWhVUHozWVp6a2dNdDhiR0ROK0dwTHA2RWpYMzZvSXlT?=
 =?utf-8?B?amJTUnZLR1MveHpmMStienFDdEtrakZWRFlYMURsaE40aHBySVllZUlnc2Vk?=
 =?utf-8?B?L01CaFdtOUhkRlJ4RXBYaWc3clhsMUoyL3h3b0N0eGJjVEF4eTZVMW95Sk1s?=
 =?utf-8?B?d2tUMEQ3VTFIQXdBc2UvUWtObXB0T1RSc0dhMHlWNUpoQS82OUNESWVkRmY2?=
 =?utf-8?B?dVBCeC9xYzhTY1pmS2loZmVYTHFUUk41N2JBM05KalRSb25jWEJPNXgxWTgw?=
 =?utf-8?B?V0Vyb1pmdXBOaFRsUWthT2VvUFl1a29vNXB0T0ZkREZKdzIvSFgvdlVlQ01x?=
 =?utf-8?B?b21VeHJEVDByL2F2bEdUUjNPRjU0U3VTR0RPVVpnSTFjcFRhV0tWRjAycHF5?=
 =?utf-8?B?OHd3OUtPUE5KYkZyUCswbml1bGtlMTdwb29GNVZ0aFVaNHBQUFE1VE5NRUR6?=
 =?utf-8?B?SEpENHVIR3NWdU1PS2ttYlc1OHlWdUFtMDRXQTRnMzZud0ZVbWVEOGJiNVdX?=
 =?utf-8?B?VDNKVEFRUElVdG4rcThacGhWY2FCSkNWRXJRWDlUQ2tHakg2SEtxc0JNMm1i?=
 =?utf-8?B?WkM0TWxJQ3ZzMHl1V3U0K2hBS2JOWkRFaUYyRUxvWXVIRHhqMlJURUo1a0pp?=
 =?utf-8?B?bGV4MFJoekpFUUo2dmwyYXhvc0tlQStXakJRL1NpYkt6UURRb1ZKVVFRQUsv?=
 =?utf-8?B?czBtdGY2QjJQeHR0VW92M21qQ2l4eFArcjRkVnY4MDhrRUFzZWE0RmVkUzlr?=
 =?utf-8?B?K3hoU0NEQzJld3JQOHdPRm82djNBZXNmRDBjd2d5Mk93SG52bVRxUT09?=
X-Exchange-RoutingPolicyChecked: TgWxhbEzNk2O3F1tuM1YTMjs3S5HkVQg5lthNk3aLzDjEakvIXdgEvp1Xva9GOdup4w4IG6b03g1Jsrq8eEQUmL1y999wr/+ELwymZgMAyzhvsmpoHJgpcqFmMXrF6C0cY46Z0W2JSvoSG0m8Mpve9DIXBtV8iEWE6d004sPzODMtfi8lYrRe6HcR1NbRerbRcoC5tFKJn58x2GNm9VGHh/2gGGJ0uoTt5QnzGTlxJp7Izl/rYuS1Aysfolw+jvdZ0JghvgiSkpZ71G813Le4voGboMgsR8LiCys2Xyl1a6R5uJbS8lsdcWIb3QNidkLYPhtF55xGWUkWxu+c54s8g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f6a32d5-18b0-4fa7-b743-08df66e810ce
X-MS-Exchange-CrossTenant-AuthSource: SA0PR11MB4527.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:45:01.3499 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CP4VUHR71wbT2Dq+O2mPw9esXAI7VXUoA1G+0w7SzyN2drSt4ykaZI24nsI948cRYkxg7sxdrGUfVyS2hr8Lwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB330492
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=198.175.65.18; envelope-from=yi.l.liu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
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
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 18:12, Duan, Zhenzhong wrote:
> 
> 
>> -----Original Message-----
>> From: Liu, Yi L <yi.l.liu@intel.com>
>> Subject: Re: [RFC 3/4] intel_iommu: Update s->iq_last_desc_type after
>> completing a descriptor
>>
>> On 12/22/26 14:16, Duan, Zhenzhong wrote:
>>>
>>>
>>>> -----Original Message-----
>>>> From: Liu, Yi L <yi.l.liu@intel.com>
>>>> Subject: [RFC 3/4] intel_iommu: Update s->iq_last_desc_type after
>>>> completing a descriptor
>>>>
>>>> s->iq_last_desc_type is meant to record the type of the last
>>>> successfully completed invalidation descriptor, used only by
>>>> vtd_queued_inv_disable_check() to decide whether Queued Invalidation
>>>> can be safely disabled. The existing code updates it right after
>>>> fetching a descriptor, before dispatching it to the corresponding
>>>> handler, leaving a "should update at first or at last" FIXME. This is
>>>> not conceptually correct. If the handler later fails, the type of the
>>>> failed descriptor still ends up recorded as if it had completed.
>>>>
>>>> This does not cause an observable problem today. vtd_fetch_inv_desc()
>>>> only calls vtd_process_inv_desc() while s->iq_head != s->iq_tail, and
>>>> s->iq_head is advanced only after a descriptor is fully processed. So
>>>> whenever processing fails, s->iq_head stays behind s->iq_tail, and
>>>> vtd_queued_inv_disable_check() condition s->iq_head == s->iq_tail can
>>>> never hold immediately after a failure, hence the prematurely updated
>>>> value is never actually read in that case.
>>>
>>> So we can drop it safely?
>>
>> yeah, fetching failure means the tail and head is not equal. So drop the
>> set when fetching desc failed is fine as this field is not checked at all.
>>
>>> I'm not sure if the check in
>>> vtd_queued_inv_disable_check() is correct, imagine we enable QI then
>>> disable it immediately, the check returns false, we will fail to disable
>> QI?
>>
>> aha, good question. This seems to be another question. The existing logic
>> does not work in the case you raised. If we want to make this logic work,
>> we need to
>>
>> 1. initialize s->iq_last_desc_type to be VTD_INV_DESC_WAIT
>>
>> 2. reset this field to be VTD_INV_DESC_WAIT when IQ gets disabled.
> 
>  From the code, I see we can only disable QI when last descriptor is WAIT
> and IQ head=tail, is this defined in spec? I didn't find it.

yes. section 6.5.2 has below words:

Once enabled, to disable the queued invalidation interface, software must:
• Quiesce the invalidation queue. The invalidation queue is considered 
quiesced when the queue is
empty (head and tail registers equal) and the last descriptor completed 
is an Invalidation Wait
Descriptor (which indicates no invalidation requests are pending in 
hardware).
• Disable queued invalidation. The queued invalidation interface is 
disabled through the Global
Command Register. When disabled, hardware resets the Invalidation Queue 
Head Register to
zero, and clears the QIES field in the Global Status Register.

That said, I think this is more like guidance for software, rather than
a state hardware exposes to indicate the IQ is quiesced — there's no
register bit for "last completed descriptor was a wait descriptor", so
it's on software to track it if it wants to enforce this before
disabling QI.

> I'm thinking if we can just remove iq_last_desc_type?

Removing it is an option, but I'd lean towards keeping it as a safe
guard in vtd_queued_inv_disable_check(), with just a minor fix to update
it at the right time (after completion, not after fetch). We could also
add a log to warn when software fails to follow the spec guidance.

Regards,
Yi Liu


