Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F6B606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 07:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U8adeS+g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgzTx-000675-LT; Fri, 25 Dec 2026 02:12:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xgzTv-000666-AM
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 02:12:51 -0500
Received: from mgamail.intel.com ([192.198.163.7])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yi.l.liu@intel.com>)
 id 1xgzTt-0006wn-8O
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 02:12:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798182769; x=1829718769;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=kdyy3phjFw46EgKlGNLkkqf9G/x8RRCbi2AT8O/hN4Y=;
 b=U8adeS+g/F+AVH/rPM0+UJnJyIEpnkE9U8RyGSCTiYm98xmTpLJrcgSH
 j53SvNBJLqqxphO8Mb7lP1KhvXLGfpynmEdIltAajRs98huucuhKQUlSv
 jvZUctEC9mO1MZs2f6Q/QKp5w3Ng03gp42KH37qUPLMQH6TSUjFoN5RRC
 r9Ax0xcgx3Abj5npqoLOHzYGLhnUAL+Mxuoki3tkXuAHGHHXStPiy2oug
 Rjg262J1CkNjSyI+lQGDDIsowg1ahYxF4PruXRuRCg7ngwbiIyHM2LTMn
 cPOA4P2Yq09MJ0hXm+Hi5bL+WmWf30jlPjDM1fEXHzAYjyJOeYi+9pHxA Q==;
X-CSE-ConnectionGUID: jwAke2BsRHOviL1fdRlDgg==
X-CSE-MsgGUID: cuMQRZ9SRuO7/l6u4XIz6g==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7131674"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7131674"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 23:12:45 -0800
X-CSE-ConnectionGUID: pDUNohjaTUyWUM8F/lnhXg==
X-CSE-MsgGUID: qhs4XZvRTE+UnaZDe8GIjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; d="scan'208";a="19579468"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 23:12:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 23:12:44 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 23:12:44 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.11) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 23:12:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RuLdKnq4X8Vqb/RlslhOyawCDS7kqu6DHAYJY7RjBkJ34aREXRN/ZQuSD6HsFMt/VUo0auHGEFmFdk0FIrz4hefLJRO6JIAMionv7omzTOhC1+cxF3gCO/9pRlTsuNWcPRyI6JL1xX59nnpA+O9L9w4fjhWf50Pl73VB4M89EnmJHaTetTQ+CN/WzkdxoehGqx3JA+zqQpzzygtYLPSo+2k0YZtV8S48g6V7bbL+v78abVdUNAGqcUuwp/CXi6EpefmwBKtJjckTQ43x96uyjtC5utxtO5Qq6dvdFoZ/1ICw8yfmV+9ZA+PeGc3SlIKmHS8LMwFq1A9lEaAtPgaKWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kdyy3phjFw46EgKlGNLkkqf9G/x8RRCbi2AT8O/hN4Y=;
 b=IM5tyPWqa2p8SZYq8cC3OlCd6/ley5bGJlLGYiD/4Hjgo5sv1BKfJlswCVf1nic8/+neizl1fXU9JhDP6bIWJNNZY3S9ACHg9C1Asowx8c9uI3ttt5yAoOFxRvUGEg/L+E5GvMazQUmc5LZ/I0WzRw9TOExbkirnsUwo9g8Dd3hx0IJki2D9f4HRuBpxJXrtpwuKAsPE4Yb0LAH2MW7DMcY9gBgyeBo8kbpAuxKLD5tQVmfrFFyq55Kx7qQX5eiSKbouFLBkTfPEnNp6v6XCDm5ERaQSjo2rE1A8nZy9++LduR3oJ5lxdYNnkIuw9E6dYbpZdzg6i1ecXp/U7NbLmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA0PR11MB4527.namprd11.prod.outlook.com (2603:10b6:806:72::17)
 by LV2PR11MB361656.namprd11.prod.outlook.com (2603:10b6:408:3ae::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 07:12:40 +0000
Received: from SA0PR11MB4527.namprd11.prod.outlook.com
 ([fe80::1058:e1d:9694:c2fe]) by SA0PR11MB4527.namprd11.prod.outlook.com
 ([fe80::1058:e1d:9694:c2fe%4]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 07:12:40 +0000
Message-ID: <06680180-1315-4c1a-8e73-2dce0d55001d@intel.com>
Date: Fri, 25 Dec 2026 15:21:04 +0800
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
Content-Language: en-US
From: Yi Liu <yi.l.liu@intel.com>
In-Reply-To: <DM6PR11MB4010A0925F06F7D217A29C739258A@DM6PR11MB4010.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI3PR03CA0012.apcprd03.prod.outlook.com
 (2603:1096:4:297::12) To SA0PR11MB4527.namprd11.prod.outlook.com
 (2603:10b6:806:72::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR11MB4527:EE_|LV2PR11MB361656:EE_
X-MS-Office365-Filtering-Correlation-Id: de3e07d0-afab-4279-0cc1-08df6256762c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|42112799006|366016|23010399003|1800799024|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261022075727099003|261022105027099003|261022115727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: gbPmDvXvNUxVLVxhrIRhlBwq768ZMWW5L0yLxzRpkOV7J5AzsXfgi7LIfL8vQnJe7qsHaOHWeIINfEZZMryN7MWwZ6+XtkR8y3euIpxiZE3pmMDdSgrJBf2B2QDALyj7PljWqAikHP7gYeGVBZi9wpoIBQwUOsieXT4e44uXv5cqLLSfThw1SkX6TWDD1RQo2fZIetF3a5WdKS0FOL8SKI7xsnybNBR5wu2UslyacQuO2c3nKAjUdsK1ZB+eAae9VDkXGX7DefbcE9IUv07u1lIAx/Sgc6fGnESeR2felram3Wp26ICf7UcahfumeKb7gGNGAAdbQu5GeNWEHkeNWAnYCqjRK4fPXh3SZrA7D77PRfRZCyxj9TqxzM3lrYX9GATqUBzNPqjXA486MivW3OkMMlaj5k+AK+rBm6VdfY8tx0PKeTjWKST+27TP6UhysRzJQQIcB2Mljd4C7lm1g9TzMg6QyUYloSRLLCUq8ahHjDofEFcTEA/cpqqbXU1/gZje1fE5xLl2OQPhkIX0d4D8KKXgHdN6auDgBMDZIHFG1ZUAIi9pk3gSuYqWHD6gzZMdp4Ga+mWIj5e7hs1Bo5n83vXWM/pg/BG4ANzxb6b4D58jcdGxX6XvxK+B0aTd5lrtJDHOc/3ii6cviEyYEnH21EP2TT80JCw/VuIiRSc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR11MB4527.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(42112799006)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261022115727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVU1VW9McklRY1lwNHFKM0phQWc4UFpWQktNREVsbVFkNmRCRkVKa1hpTlA2?=
 =?utf-8?B?dkt5S3VPUk1jVnFHZmsxQlU4dFN4Y2VtS3lYU2ZZeU1NNXA2eXJ6OVdGTVRI?=
 =?utf-8?B?YUhhb0VQTW1YUzFmNS9RMVhNby9kdkQ2cDBkY0hZam9qTGFBNVVPWHpzakVQ?=
 =?utf-8?B?UlNYL3hzVTY2ZmZSMkdUTGtoLzRtc0xUNzdkaXlxWjlua1R5U3pTcmVNaEpz?=
 =?utf-8?B?d09zUm0vU254NTBrNXNmdDM0NVlZbVRPQ05iZjlLQnkzR2Jmdll2MUxsdG1v?=
 =?utf-8?B?SVFGRUY4T0ZDQWhQRUVFcGpVU3BQdzZMYUhqZzBYaVlYaGlGNTUxL25VNC9H?=
 =?utf-8?B?UHhYQy9wVzAxTXN1ckp4SlQ0Mmw1OGVGdmJmNXFYNWVXN1FTZ3NhMTYyT0d3?=
 =?utf-8?B?RzFWVnJhOWsxZlpCYTZFRVhMcHBGYktiMVVYSFZydk5ROXIyQzhrRHA4enJT?=
 =?utf-8?B?OEhyUDcyVTg5enhjdnJpam42MlFiRkJpTjREN01xbmJpU3ljUGh6VUpHWFZZ?=
 =?utf-8?B?azJyYnNwU3h2U3RKc3dlMWwycUNrK3dtL1U4RDZpeHNnU1dvaHdsWDVWYUhz?=
 =?utf-8?B?YWpCbE1ZaDlWaUdjWWtwbHVxQXpDOEg0NTZ0YWh0dGJKZ2NWYkl4bVc1bHpY?=
 =?utf-8?B?MnpNN3FnVWRCZHNwdURjYzBJa2FKb2MvL3J3ZnhSTE9RdWhJODRwNk9KM0dZ?=
 =?utf-8?B?a0lmOE4rdVVoREMva0hCcSs0WGdNYUhQdDhxanh0RW81MUdrdVBYd2VlYm5v?=
 =?utf-8?B?enN1SDNENkpnbnNtMFZVak43TGRKRXk1ZVZLbmdadkFrNGM0Q09ONURmcHNh?=
 =?utf-8?B?TDlNWDBFbGx5MlFTeDJBSklHSk5TVmg3bUMzRklJWFNHbTl4QXFRMmZUS2hp?=
 =?utf-8?B?Q2RJM0U5UEhiTlRUNVBCQlllM3QvZzlzUHRlMk16T3pWZVpReFBWUE9UQzBB?=
 =?utf-8?B?cG5FaTM0ZHVWTnhuRm5nazVtd2VtVC9WM3IrcHdkaGt5NnQvb2xtVDFKK1o4?=
 =?utf-8?B?bHB3dm9vZjVOYk5JYm1pdDlWQ051T3czUFpVUTk1emVVZ1V6VEt4Vk05bFF3?=
 =?utf-8?B?NlcvSVJYTW9jSFgyRlErVkswZEhnSFFjc1c0dUQwNEdDalhGNmdqbWpweEd2?=
 =?utf-8?B?ODBIVDRwbVRkQk5rZ2VKTjc2NjhJM1ppTXpzbUZFN1pWZHhxZlFudkNjRFZq?=
 =?utf-8?B?WGNZdE8yMWF4M2Y2ZnlLRFBxSjNrRGZ1MCtOUGtvdEd2bEZGT0x5bS92WDNJ?=
 =?utf-8?B?c0Vxb05lM1pzc2tUcnJvS1VxTWVkL0ZvWGh4VUFvM1VqWklRQ0Y1cEJ4Nk1o?=
 =?utf-8?B?K1lPT1ZQT2R0N2hlZFAydHpCMXhwaWc3bGV1YUhUSGMzL1hGOThBcGx5Z09Z?=
 =?utf-8?B?UnNDYU5rSWt6QktMOTdOalA2bzJnN1lvTEhhbk94dzRjSExNaGsybzloR0lC?=
 =?utf-8?B?M2tDWUVHMFd0aExwQkpyMDdIYUV0SVdNTkRXMTJtN2FicG5HcnRDaHdaZmhY?=
 =?utf-8?B?LzYrZzYrS2FucUlyRHpFbkxldmRMVTFrV2pEZHM0SXdOcW9XY010WFhFTlN6?=
 =?utf-8?B?dWhNWlFIZFE1MWduS2JJSTlZVklFRUFyNFc2aEVOekUrcjFCd3U3Ynd0RitO?=
 =?utf-8?B?NGM1d241UVA1emgxWkJ1WDJXalJFV29od2tMemhyQWhnQUw3N1JmRk0wRmpr?=
 =?utf-8?B?Z1ovMjNiZlVhcGE5cEN3d3JZdmgzamZZMkxhdFc4RDZoUHIwcUZuRzFDc2g4?=
 =?utf-8?B?dk11WnZseTFEM081ZndMdkFpMmpGWUFTTG42bHFFODk2MldOaXkyRGl0Vldt?=
 =?utf-8?B?VWV0bWxYS0pEY1pxTThQMkVHYml3U1AyTjlaQXRQVXdqRjhBYytKYUtIUVRl?=
 =?utf-8?B?YXlRTkVXNDJyNnY1TEo0N0NIQytFcFdha2R4S2p4eEd6RDg4ZkNwTlhCZWlH?=
 =?utf-8?B?R1JKYnNIdHI1RFhCQWxSTFBmVTFMdkxESWdhR1FvVU9lelJETnBkRVRacXp1?=
 =?utf-8?B?czZjb01Eb0FJbXk4bjRlTSsrRVZmemI1cmdSUzRFT21BU2EwYmNzWWd3UGZ2?=
 =?utf-8?B?czkwblRCUGFVT1hPUXZhdGVDNGdWSTdGbWU0SXphNmU2VnA3WFN0QzRDeWU2?=
 =?utf-8?B?WVpHZGdiS3dHN3RPbmoyR1V3ZUM5dG8zR1ZPa05qZXBPYmNjTnNOT1dtWlVY?=
 =?utf-8?B?bnpvdWV1OHRkNHJkUWNXVGIwVmV4N1RuWWxrTCt2ZFhCK2tQSWdNRWRqbUpG?=
 =?utf-8?B?R1BXKzl2VVM4K1J5SkJ6VjhFd3ZhSVpCU3B4UVJsWWhLdG00OExGZXFDZlhs?=
 =?utf-8?B?cEJNYWIxMFJXSFlSem9UN0RnV3d1eXBiUnVkNDR4Vk9CNTNUc1ludz09?=
X-Exchange-RoutingPolicyChecked: Zk1y0ThM3arXi2ZdfAraYehOpCgU3ewE8sDQQUDr5RbDXapM9jNwWixCJV9YZDCGcaL4XBbVmVYaeUg6o28UXB8SF/16WvyezZdqbh/q2ca0Arfj6LQDeEmUaQFh2s75KFbZyxt9+TmZY8hX+a37CasS1RdgwQbUY2FK22ih85teot//gsxUx22LHRKqUjv0jWBGXRnLlO4iATjoTYlqRntoBJbT5R26CMdKPiEEKoj+Xb11rXZfWjVq5nH7PcKw12Lh/iIrk3hQi/KlegErzvv+DQnU4Hmkh73aKbQArohgStqPYvdHV4il11O0srS1EH4OpY8p4LXhmgqw2JwcuA==
X-MS-Exchange-CrossTenant-Network-Message-Id: de3e07d0-afab-4279-0cc1-08df6256762c
X-MS-Exchange-CrossTenant-AuthSource: SA0PR11MB4527.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 07:12:40.2032 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mERToO6xMql3x9ld1gjsOGAaa7Mz2DC/G86yx0VN5tz7Ytz3u5r3q+goQ5/7RRshEGfSccbcUM++0jGehC0LXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB361656
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.7; envelope-from=yi.l.liu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -57
X-Spam_score: -5.8
X-Spam_bar: -----
X-Spam_report: (-5.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 14:16, Duan, Zhenzhong wrote:
> 
> 
>> -----Original Message-----
>> From: Liu, Yi L <yi.l.liu@intel.com>
>> Subject: [RFC 3/4] intel_iommu: Update s->iq_last_desc_type after
>> completing a descriptor
>>
>> s->iq_last_desc_type is meant to record the type of the last
>> successfully completed invalidation descriptor, used only by
>> vtd_queued_inv_disable_check() to decide whether Queued Invalidation can be
>> safely disabled. The existing code updates it right after fetching a
>> descriptor, before dispatching it to the corresponding handler, leaving a
>> "should update at first or at last" FIXME. This is not conceptually
>> correct. If the handler later fails, the type of the failed descriptor
>> still ends up recorded as if it had completed.
>>
>> This does not cause an observable problem today. vtd_fetch_inv_desc() only
>> calls vtd_process_inv_desc() while s->iq_head != s->iq_tail, and
>> s->iq_head is advanced only after a descriptor is fully processed. So
>> whenever processing fails, s->iq_head stays behind s->iq_tail, and
>> vtd_queued_inv_disable_check() condition s->iq_head == s->iq_tail can never
>> hold immediately after a failure, hence the prematurely updated value is
>> never actually read in that case.
> 
> So we can drop it safely? 

yeah, fetching failure means the tail and head is not equal. So drop
the set when fetching desc failed is fine as this field is not checked
at all.

> I'm not sure if the check in
> vtd_queued_inv_disable_check() is correct, imagine we enable QI then disable
> it immediately, the check returns false, we will fail to disable QI?

aha, good question. This seems to be another question. The existing 
logic does not work in the case you raised. If we want to make this
logic work, we need to

1. initialize s->iq_last_desc_type to be VTD_INV_DESC_WAIT

2. reset this field to be VTD_INV_DESC_WAIT when IQ gets disabled.

>>
>> Here, update s->iq_last_desc_type after the descriptor has been fully
>> handled rather than when it is fetched, to match its intended meaning and
>> resolve the FIXME. Also take this chance to drop resetting
>> s->iq_last_desc_type to VTD_INV_DESC_NONE when fetching the descriptor
>> itself fails. The same reasoning applies: this failure also leaves
>> s->iq_head != s->iq_tail, so setting to VTD_INV_DESC_NONE is not necessary.
>> Keeping the last successfully completed type is more consistent with the
>> field's meaning.
>>
>> Signed-off-by: Yi Liu <yi.l.liu@intel.com>
>> ---
>> hw/i386/intel_iommu.c | 6 +++---
>> 1 file changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c index
>> da8e0207ed..ff90cab923 100644
>> --- a/hw/i386/intel_iommu.c
>> +++ b/hw/i386/intel_iommu.c
>> @@ -3451,13 +3451,10 @@ static bool vtd_process_inv_desc(IntelIOMMUState
>> *s)
>>
>>      trace_vtd_inv_qi_head(s->iq_head);
>>      if (!vtd_get_inv_desc(s, &inv_desc)) {
>> -        s->iq_last_desc_type = VTD_INV_DESC_NONE;
>>          return false;
>>      }
>>
>>      desc_type = VTD_INV_DESC_TYPE(inv_desc.lo);
>> -    /* FIXME: should update at first or at last? */
>> -    s->iq_last_desc_type = desc_type;
>>
>>      switch (desc_type) {
>>      case VTD_INV_DESC_CC:
>> @@ -3529,6 +3526,9 @@ static bool vtd_process_inv_desc(IntelIOMMUState *s)
>>                            inv_desc.lo);
>>          return false;
>>      }
>> +
>> +    s->iq_last_desc_type = desc_type;
>> +
>>      s->iq_head++;
>>      if (s->iq_head == s->iq_size) {
>>          s->iq_head = 0;
>> --
>> 2.43.0
> 


