Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FDD606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aDfeLbdl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftB7-0005hE-Hs; Tue, 22 Dec 2026 01:16:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xftB1-0005gf-PI
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:16:47 -0500
Received: from mgamail.intel.com ([192.198.163.7])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xftB0-0001fJ-2f
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:16:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797920206; x=1829456206;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=UjynvCiYzsVnvgBZl4mOJUOnwNHq3XIm5l4pmCDbNgM=;
 b=aDfeLbdlvnxZKNzNwaL/EAVSUzFEj5MH1osXwizamPoektVDyUAYBqcr
 51W213+eXeosmmrRyrz6EQJlp2coBqUyqaPLEwOFOe0M1zgBUCbLEW78x
 ku1hAZlmrJitJk/JZLUls9lzi0lCIkHHSAdtbP6GpUX4YGSpeFsnnsMpt
 mw6u6VhRFqhAOey1jEJrMsZ07CE+JlUpTjlgQGkLwXXsMBYBtOmxhGEnR
 TD4hrGGGype9KZk796PbvKgUFoqJyBXZnDktQLKNwH52iZ7TpuENxjRI0
 S5OLVcGlfrml0nloAg8pqwkRglOWsCS88/eCFZavzdv6o2KzoVJ/wnaS5 w==;
X-CSE-ConnectionGUID: HcsdJdTBQbq8cdwRswO5tw==
X-CSE-MsgGUID: 3zTAO8jwQWWglz6C+wSM7g==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6876389"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6876389"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:16:39 -0800
X-CSE-ConnectionGUID: b1104Y6vRl+4nOCpvYo60g==
X-CSE-MsgGUID: XQEZAfhjRZ21mVnyB855vQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18874567"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:16:37 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:16:36 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:16:36 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.30) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:16:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KQw1FkrbSzpnU+7dEWexylEfXtXkzvOQZSE3jCpcvQI/OCoaCyJjQrK5GDYxyED1yXxplUOCSL4kf5+1VQckzKC9fy8AesJAd/1382Y5zmuz7JduCfI9J4HowHh6o0KiD9Np0DQubyisLgIKdXLHGEgY3MnCz8shNi9Xla6xAp2IeVd9caDQIBegIi7/kp1XLCLIzCOZX9WG3IQLL1WzL1MpzgUcHXQ/RpSsUruAKDsN7y2abzh47F0hW6X00MxakKkL2SxUxdgMTrZeK9B0z0OHt0uh5269qHu6C7+JgFGG5FFb8RyOyFTyqPYSgeKR7chs9dgydi6PgsMsraq59Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UjynvCiYzsVnvgBZl4mOJUOnwNHq3XIm5l4pmCDbNgM=;
 b=D5ydiI/H95yGiuJTD8CFJERtMcJW+mXgOVALVBeyaOq9ZZb4/ICzaiOTGQf8+hQzrCUZzKd/LNaA+f4SPg8bd2y1PhdpmsasRgzrxQorLVHXqC0RMaQcK8ACOnNrK4VyhyJOmYOfcV/uRetCZ9W4reJgYoYebf2R5XcA8WdSNbJxpBuvPWpS8elfLppyY3o6On1Fg/KMrQpuyRysfwXFKmcJhk+lU/zplYaLegwf+h3n4E9a4L9MRZ6Q1sPzHu8yrKcgFFthDVBTO/NQTbE/8NmnWx9Ff5xzq2IFgq7VED9rIdEv6QOk6bNZNSk3AO1AM5C/Td1iV5qnPExwGp+68g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by IA3PR11MB9349.namprd11.prod.outlook.com (2603:10b6:208:571::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:16:32 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:16:32 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: "Liu, Yi L" <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "clement.mathieu--drif@bull.com"
 <clement.mathieu--drif@bull.com>
Subject: RE: [RFC 4/4] intel_iommu: Sanitize the inv_desc type according to
 translation table mode
Thread-Topic: [RFC 4/4] intel_iommu: Sanitize the inv_desc type according to
 translation table mode
Thread-Index: AQHdjVFy3wOZ8JaSa06FTxXZuEJNQrdonCOg
Date: Tue, 22 Dec 2026 06:16:32 +0000
Message-ID: <DM6PR11MB4010FB7E87960A1889EBCF389258A@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261216113233.106931-1-yi.l.liu@intel.com>
 <20261216113233.106931-5-yi.l.liu@intel.com>
In-Reply-To: <20261216113233.106931-5-yi.l.liu@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|IA3PR11MB9349:EE_
x-ms-office365-filtering-correlation-id: 1b12b5a3-a03a-491a-fa10-08df5ff32004
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|38070700021|4143699003|11063799006|56012099006|22082099003|18002099003|3613699012|10067099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003;
x-microsoft-antispam-message-info: VnBuFPWa3kuzRZPnviIKMW4Zg2ev1+POY4+lgNkffMwhM/LvJmAoCYbPJr0TD+3ks7QqSdIHbTmuAJeEXJURoX+afMJNRUIiNf9OLVFknGDvsEkUgWkS6K427Vp+x4rVE36bboLtppR2jwXkZ8vETreIyqoHbup9nGXdtB27AxsHHgFeYxS9XACcXJdDyQFfHltvNKysF1V6ivV0GfnL43e6k/fe5pFme4StRRt8Je71KgnoMa4di4P3dJ61EPSweAdZnVz99QlDcHPRETwqbTwfc1eBVbvNAeQmy+UZcutR1YVZC20MK0P5K2dpaOTO2tOhc5rTp4GZ+J2yczaohxwumeYtkN/fErCnD5izjriMyBCtovte0On9EdB22sRbAngDaX8/M50nk4tyQgEzCoJqFzr3zli9yRE4mME4EkPrPpmDFbbbwWz8vKDRUDMEUP3ZQky3XA80IWsqCt2qALuquYVJQ8pds2Sn9jSEm1ssn5mapA/joA0518XV6jqCljm/plZhvfoVHMhgC/eFq3/7j01n992b3nGb6FlH8CZhBcBLll0NV/EdI1JqpJNobe7GIueXd9aJc2MtBE8FZ0YmRzE3hszmFAO0kroUBae7/779xs9cPe1MneDgKQwgNUWD2NBd8i+1OqDXzwUsd/Rn/WMWhpWTLovtqS8td6TOD8G2tk3m8lr78/MZdRQ3rx4XEWBLDFk+ltCJ4bqMFv6FsbGqnhbLFwdzPuZy//b/zZnzBa2XXmLqsBhQqrkD
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(38070700021)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(3613699012)(10067099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?cYAZIOK6GWxdEyQoTXDkL00IWQwlHXp5cadd1pFm+vckGKzz897XRgYI/v05?=
 =?us-ascii?Q?gSmv0i/cQ/YAYqOqbrqIos1VipbJtrjzYlY7jPpg1WAZjYAPaLGXbQLGKYzE?=
 =?us-ascii?Q?MTPiLV+FobRHT/2mY6AC1KUm0VVvfI5bI17VB5+2H6xCZUXCmnBAld7zuXot?=
 =?us-ascii?Q?jhrr/k5N0ET21AZc7KYtE3BYLmH1uO4r4Iu9fM04mcMtoazJEFS572J5WY7h?=
 =?us-ascii?Q?8aufXESGuo4Hl9CZeP95+RNi2+3icoe1RAEmDFgGAfUjX72G9wzmqeaju00f?=
 =?us-ascii?Q?QqqTP9YfhXl7lIxTf2bGh7DUVda4bD8S8kEJbauiFivJo8UgrFepeAPR0jyl?=
 =?us-ascii?Q?l6FtPRL2YtinAx20XcbDzE/jpuvb+IaIbaXYoiEUGU3xz4tso42vW1Jna5K+?=
 =?us-ascii?Q?TATmy8kKLkJQd9mXAojg2pCCrzcvfGNM/PWCaAmoI1BzOdXEXmCPjMrMe7YN?=
 =?us-ascii?Q?51NusfNzeG/Kw5SsZwL/jeVZRcmIUP+ax0BS58RtJGiBe1QpH7EsQin6etwl?=
 =?us-ascii?Q?nTVZ1mvaJn234OqbN0Z3ht4nAv5AKlp/EMycBSPxO5DZY9+HEhliqee78BUh?=
 =?us-ascii?Q?ngC6WwRI5T+vVaSS2iC0l07qRZk5EDPMSBfdXdw+9qjBGbSAJDYdRmQOdrJc?=
 =?us-ascii?Q?vZrBR2dpOc1iHUHEKfRjlrAb3w9XZyXQ2BmTQeCiDngq51CVr1x4JfEOp7oL?=
 =?us-ascii?Q?UfEDhf2h77PbrsmNDdnedZcvABFfGJqId0ROierBuXp/YX77oNxaHemqsBlN?=
 =?us-ascii?Q?mLa2p/YqK9ao4r3drZ1GvoGipDMePDBMIGBKXUEQx6B6mpnaZj+Q0Z8l+4Ar?=
 =?us-ascii?Q?BoNhYwByVZEhXYFo1sJ+c8Pn88xOfcXQebokyjclMh7Hymqhqp/n9O0X4QUu?=
 =?us-ascii?Q?fSa9ITRalrly0cEXxc/ua+eT2YTHqgPlcfnoWXytrj5y6LSEg0ienYXu2NjG?=
 =?us-ascii?Q?C1/xYCXxSuwGhJ7IR+a8TA+ubDSXK+u20OjDsBLhwhLTgjvGst9BuJ4P8uLG?=
 =?us-ascii?Q?2xmllXgMMqqvpbZBcecbYfFXJ3WkBZo9prYenCEAvCzcgghNlu0eaxG2cOH8?=
 =?us-ascii?Q?laFuvG3XlLlsADrvyNagB2dACMtm2TzY4nPK7PZTcuBI4vcNlWbffO4hP32o?=
 =?us-ascii?Q?dYkHyu7V5bkZQpa+b3l+aFe9pRjGyBh1N1pTijvQaYufiL5KnvcRaQ7uulLq?=
 =?us-ascii?Q?2YUN6JvdWVW3ZsRwZwbpGdb+VCqb1ic2WCoujUYdo1efMLmKpMm1J2eJqx8T?=
 =?us-ascii?Q?v+E0wNghSilkhCI+t08MfzOlPmMbZqTccth2mLQgAZ6nvc/akWzQPgKOZzgQ?=
 =?us-ascii?Q?P/fWZKzaFh5t1yzOVaibnLt0/rpnSMrSSuRPe/U4yX67E2PCcKKoohzATTVU?=
 =?us-ascii?Q?pZhr+crvMTFrCJ5CfLi+/8Q6mchfY+Cm1/kyunZ2C1Lslvd4iUvQ7GPCWrmu?=
 =?us-ascii?Q?+gwNErSAQCrpJ4CLmPGKK2QeXR6nr1vGYLvaIkQxAgl0iiuMIxN9xRcCuftQ?=
 =?us-ascii?Q?nAvoXQcqMJAv8Cl7Rywf+FVkvokf36tdyE8vkAElza9LH5CHlar9bkzdjhbr?=
 =?us-ascii?Q?QHgBZ74AgcLKGE0MrVcvLYEkoFCHn3u8FNZRuJkON597WAfkKvcT5XEXMnE1?=
 =?us-ascii?Q?TAqqIixR/ZXyk5cIF5TuKwnCQmCsw9iyg60zjtN3ve0EUD5omjUDmploT6Bk?=
 =?us-ascii?Q?5dQngYj8fhmWvjTex+qQFGTsmpS+PwXazRF7cQtGug+VbArhbaKa/+IHAjV9?=
 =?us-ascii?Q?1S3OnmfVeQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gz9J+jWqgGWu7OzkS5g5IoyK3x3Z48E4eYbOjOCzZlBkqsbG7y0t8tupybzrbHcS2/cBEsNF4Aw6IQKFB1IzF8YkHUZhoD9/YD9jNNMmxtqt/2EuxNwmIcDEiXdx6PftPNbhZaWMAWeKsWy8q6JuSnlFTyZqrB9Vdy3+/mQ43JUIc+DC/D56dEXDBZl2wCoCp4gxqj++VV8gFMcSiRgHKlM0K9sR3Ga7DndFOcfB0RF3p80eSchES9irqzMTTJZGj1rWecm2gTuXt+8pVtefZCLCblGuDsCo6J2Y+svxjiMmduF9ihPblH8TcEdKbhzNpS4LkF36ef+x9QUlAmUjUg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b12b5a3-a03a-491a-fa10-08df5ff32004
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:16:32.8411 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aeq58sGSkmbFCOcfibTQs6jLfUmso4lm/Tz5a9AZ+V3pcSagkfq9UPPjN/t+NBSqYFSaxS6ViEed1p6VKNnj1rnPaGXwHJGUtsccA8Q4orE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9349
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.7;
 envelope-from=zhenzhong.duan@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>-----Original Message-----
>From: Liu, Yi L <yi.l.liu@intel.com>
>Subject: [RFC 4/4] intel_iommu: Sanitize the inv_desc type according to
>translation table mode
>
>Per VT-d spec Table 26 "List of Valid Descriptor Types for Each Mode"
>(Section 6.5.2.11), only a subset of invalidation descriptor types is vali=
d
>depending on the Translation Table Mode (RTADDR_REG.TTM). Add a sanity
>check as follows; if violated, IQE is reported to the guest.
>
>   - legacy mode (TTM=3D00b): types 0x1..0x5 are valid, they are cc_inv_ds=
c,
>     iotlb_inv_dsc, dev_tlb_inv_dsc, iec_inv_dsc and inv_wait_dsc.
>   - scalable mode (TTM=3D01b): types 0x1..0x9 are valid, they are the
>     descriptors valid for legacy mode plus pc_inv_dsc, p_iotlb_inv_dsc,
>     p_dev_tlb_inv_dsc and pgrp_resp_dsc. The HPT Cache Invalidate
>     Descriptor (0xA) is not implemented yet, so it is treated as
>     invalid for now.
>
>With this change, the default branch of the "switch (desc_type)" in
>vtd_process_inv_desc() becomes unreachable for any type admitted by this
>check today. It is intentionally kept as a guard against future programmin=
g
>mistakes, e.g. extending the valid range above without adding a matching
>case.
>
>Signed-off-by: Yi Liu <yi.l.liu@intel.com>

Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>

Thanks
Zhenzhong

