Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B6F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k1fO2hdo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xft6v-000458-QG; Tue, 22 Dec 2026 01:12:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xft6g-00042M-2U
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:12:21 -0500
Received: from mgamail.intel.com ([198.175.65.9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xft6d-00036d-NN
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:12:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797919935; x=1829455935;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=FMwhGEI41oLvDSA57cULQDmkh0JvFLyEjPap7Aul2Uo=;
 b=k1fO2hdoolrRqVHxebcp+BPE87yUQbqh3kf3eXULeokIfrYVQQRnMN96
 p0ZS0YODAMtDD3T5IrSxHsnZ9oeeXlyfwE65/hU8otetOX+5NpYkdmbT1
 n4BR+dhQmE2MpR72fyqAWVVmqxN/MIMnPS45KJusNGf1jFCAhMgpTD9hm
 +nfzgMVH+7uNzUAP2mKm0RpPZro2XpzELPu2DO1hJyK4ktWOj+whBBhBi
 X2K1hRCKuosweBSBSjVwQeWBIU/EYVyb6zQY43kNrRCWit0uADxoOytG0
 G3m+5C7205RNaD/bJXhU/YfOcKDPlpVlOVAHqV1eCpWAksafzqAEsutzM w==;
X-CSE-ConnectionGUID: ukmq5+eVSbi+pAVRHJLGRw==
X-CSE-MsgGUID: JJAhtt+2SRWJduP6fBxTBA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6958238"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6958238"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:12:11 -0800
X-CSE-ConnectionGUID: OfgU7Ug/SKKJM6SJHLBYng==
X-CSE-MsgGUID: DunCTNsnQKOL/L40Gjx8OQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20624143"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:12:11 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:12:10 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:12:10 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.45) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:12:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aZxQdp+i7kFG7lmyG4aPDJpNP/feVN8rR3yEkJOCRJLEir4Y50hIeGylTQ1LUFT21Ti2TXh+SWVpgJlC4bQS/qFxmLcX0n5uu7ynUD6mscxKwwi50Y7VbjPMu1/d4lmFKd4J6ak8O8SBDXbEblezAocr3niRIqn1vgQNk5s8lkPhnMePh16IKlmzCBI9NcPtTN4aw/UIKkug/3Z+JZsMHL0XGfXnMaoDF99sciTvl1AqLLgsVzsU8glM257mVHZSNGA0PKnxx4MpURR4cYUlItp5R8eWRrZnNxJ0ZCalhH5srHd+DNjqEAtSrIVf72TPjc6EHj0ny/EiPpW7uEtrgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FMwhGEI41oLvDSA57cULQDmkh0JvFLyEjPap7Aul2Uo=;
 b=cRXFhLuHuRtgfKf2Vs/5Z5yMGFcbXuExHpH55NDLzLCuB7bjViebcNZGVQTf9iFyZj3U1Kktsvo20MeOujVtYhkmWalHw25FbcL8rRbtoM1N+tmpiMaOgyjBjbmJVTQDydV77dIUUqFKM655ogYMdVsnoYVKJ3wiqNUhHtf+iLX5h7X6CjiaGjvhej/t8CHbdrDlE4uZwzjGbSZQl8w6H0vB/Qxp6LlrCeal4ZB69hKRLFn7SybbCFYBnwKr5KqIjKMRSbY2mY2XFtbvR8NjIgFNqFtzbGbejXD0Sis1qVsjZr60THdB4KIqrbGsr7dbCUrpugXoDQ0Brdl4wrlb8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by IA3PR11MB9349.namprd11.prod.outlook.com (2603:10b6:208:571::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:12:03 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:12:03 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: "Liu, Yi L" <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "clement.mathieu--drif@bull.com"
 <clement.mathieu--drif@bull.com>
Subject: RE: [RFC 2/4] intel_iommu: Fetch inv_desc per VTD_FSTS_REG.IQE
 clearing
Thread-Topic: [RFC 2/4] intel_iommu: Fetch inv_desc per VTD_FSTS_REG.IQE
 clearing
Thread-Index: AQHdjVF1jZNb7oG0Z0edoGQkaz8+3bdonATw
Date: Tue, 22 Dec 2026 06:12:03 +0000
Message-ID: <DM6PR11MB401069795968C2A2486993AE9258A@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261216113233.106931-1-yi.l.liu@intel.com>
 <20261216113233.106931-3-yi.l.liu@intel.com>
In-Reply-To: <20261216113233.106931-3-yi.l.liu@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|IA3PR11MB9349:EE_
x-ms-office365-filtering-correlation-id: 1e100ade-d676-4a0e-01bd-08df5ff27f47
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|38070700021|4143699003|11063799006|56012099006|22082099003|18002099003|3613699012|10067099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261026121527099003|261102123227099003;
x-microsoft-antispam-message-info: K1pHjq3GnoJxEI1xhHjICCxhXXT6gHfMKKSf7NDRqTlY3tazKb+dV7Ysf6xBq99z1mZL/r4UDZGJ2eMG7KtGA/dG10rLvwX6yHKmRuZCWYf1r0vwt1YobISuaIV0p1+FOWijJqBKKPpDuq8YrOQ08frtpID+OLYWUcWRZ8Gv/PQFGEMMZuycJozZoZvy7W735m4XMD/A+h7Bn7waGddyzgCKwFlFFNM4NH8OVEupr3U3PFwGvpmbyMHhj5nXw1q2IRDBpuwXRIwpW0dWFCAmn65+/7lgy5XmYr+SmKGP0EZViNU3d0yIL3egp9xMKE4OV7VlafExEDtNctlEOt1Xlv/r2qSx6Kw4pV29WjU9ZvkOMj0uKedUQABh7xmcxOvrJMBvSo0etPC507v3et/Hh1h74kP1eJqsnzajQJhsHt6e6a8UFyRWWKArTrvErj6XBPH2V1Lf00NBp1MJbzEz7td095yyi5Ti5K23kPf+r+i7W+dIIvz14FbQWGz7RVaa9071tzjLxSQlQYX0/6Mu4jsX2AlI0piD3gvLgi1i4/ZbYlFEo4eiloaJDjMKpYr7CdzkIWYXlDvpToVk/hC1D+or/KvQJcgZSGi2FTI5lKc25d2h2nTGs8qbmsRAwughMOWSvpkhENcSh+YoFCGcBFn2nutMS48ZV7HHpkRkqhx1qDtOOmFMUfb+VxM6iBH6dChWLi7tTBQwSO+KxCUvgtZqMFKChppD5dj8q/s5ZQ5pNTz1L2dflCTqD7xDk5Cl
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(38070700021)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(3613699012)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026121527099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?sf3QIvNtu8qFQvFUgPST7vXCt1Xkm3kzW6MS1qNdW9tWyB4siKT40PFfipa/?=
 =?us-ascii?Q?ETpfk1b6Qv8zCtc+QaCFunVeJ+59mHp3p5KhZ2pfKXEEY8o4FLuAuKoY5QnX?=
 =?us-ascii?Q?u3w9P7Z1CjhyxOHw+Y2TbkGzf8kTBYIuh0gsmELOX3dzfrccwHrnPWFmO1LG?=
 =?us-ascii?Q?VI6IEc01DtPYem3ZEXX3Mf4WY1/Z+zVadnOztVE6J3cE/MkBT2ZH9xL2i5bF?=
 =?us-ascii?Q?9D832zZ4dbnmgDJ2185E1hbkC7G4+PHmq09QDftNV9wskdS+veGxIbVW6O7p?=
 =?us-ascii?Q?qRZvoBwth4eHWU7QIDB9HjccZH63elWvA5FNLRQ9vkcGcLJW8CQQKSd8Upls?=
 =?us-ascii?Q?TZqToYmTBchmhLsSebRN4kRGk6eKlpqElWWjKT0b3DbOuzhhWvcFVKG52nai?=
 =?us-ascii?Q?PAdgYoliOhba8p+TfdzZ0xYnIo7AFZb83Qw4CvZAMloQ6oej9P4Fzi1emBAH?=
 =?us-ascii?Q?Fadb2z6QIRu6cq1Y6cqd7FvOhUblEFr11s6NM89F0n+FQ1FoRcZFfes4ukQJ?=
 =?us-ascii?Q?bec0CH/KP3Mb26s1qhu+a5UXm46wvCxCN63X2el+WTFxB3vNSl7l4OKtIstC?=
 =?us-ascii?Q?sNtpsEcWUfM/eAct4wKubYU/LbmzM2XI+d7mCYJPjp6jlvTN22yzIMVyTCKM?=
 =?us-ascii?Q?qSHKtlBdCU4GE+VzI1Pt2z31tffMu3yGG9KK45xO8EQkRaFXUR5t75dUFpn1?=
 =?us-ascii?Q?VWz2a4Ttl+rWaJxPXOKGL+jkGPqEZT+Gf2S2ksf++/YYQ5EQ/SrFghC5xJ2z?=
 =?us-ascii?Q?v7mlE24CpEzQTqsPZKQRDzPW+Gc0dB301pjXI/XEtlsQpvmOAc6VkN7AqC9e?=
 =?us-ascii?Q?AXFCGr15Y0GnC3HSVNl2wu/T43suuZM+OW2WhTWXWrzmTDnLxYTShE+SWWHF?=
 =?us-ascii?Q?dUZyDMIJr36zA2cgeV/z0toyxkPRNuyLmSOTdwGWFefuivaqqEHsZfeMAajz?=
 =?us-ascii?Q?tTENv6B7E7nFRxPYvGCu8FZpQQkprOdeY0OiDNdh0qajwQmqaCuGbBGnAJSa?=
 =?us-ascii?Q?ZTSd5ZMIcX8wEEynSH+kbx8ArH2mJ3E257h2ubb96bjMHVofEIzhNABfbzTl?=
 =?us-ascii?Q?EuWCvRZoyymgV58TrpOo0uKi342Wef7ZCgdhHvfzB7C1mdj785xrTYdApjeg?=
 =?us-ascii?Q?iPh52dqGb+9s2VpfOzErwiWZyYjRkFlxcIpt2SPWGyMSTwIPzB2HzsHTr+6F?=
 =?us-ascii?Q?8DDkNqUWJXWtQWIp35dTn7bcFX+UbrqfWNxBdoUUMprCn/AY3X+4XQUZ+Jnv?=
 =?us-ascii?Q?roZ5jHC9zQh2MH5EQlQehq4Pi1QSB9JbvdzsAQ3OCw7osGx+Ku6pJqwztrX1?=
 =?us-ascii?Q?P5cr8BUbSYiJrXY7tMIe9DHcFO0+mGr+aHpcmib9V21OIxF4O9Wz3R+dZGlQ?=
 =?us-ascii?Q?DD0R9DWKAEREj/KdULN/t3yUkgJG6pFedlp+g2N0jkmLvzgkUFauCb7kCiTn?=
 =?us-ascii?Q?9kB6lCMUsjCED+o+byeVI8FvrtItKdfWJH3TZ76h4zgpbaKwCFUS92b9u7d4?=
 =?us-ascii?Q?Q7EBCMlDfOofH4e9NZbVdaO0eWBeoMzbR0SHmGLMT1db4VTNHsylkSEmm6mA?=
 =?us-ascii?Q?W81abpeH5XjGhRZF2F5O/+ZYfXUAYLrUT7HP4b1Xe5Rlc8ES7ta5QiQZnIzo?=
 =?us-ascii?Q?xw2S8FXey0RZA3f+QSx6iMssCmDZ2lpYQtAKGanSpiCuoCLQlCSU/rTgaiX6?=
 =?us-ascii?Q?zMFOrQ755/KjBJzxOPjRa2q9+UkAaoDx9PACl9FOK235dfuTB235GfQCvZTs?=
 =?us-ascii?Q?bySliUpOnQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hpBPUyVVy9oZzgB+UBprP6jTzmzZEwWBBVpbdFkHbPmVGBl80pRz0Y9wZK4HLgxxoJMWlZv8vt5KZuCotS8PT0a7JejznlnzqjgX3Rlu47wBCv0NjSMCONfeJcCHAnFt6S9SPKqKUVzNt1o/WKFj5a95YHj1qYWC0gxNQUf4/Kq9itH7sBalmQr5yCvydyuiInmf6MHZ+xIufu6PHkEKz05zXn8PLPgX8RxqkVHMOQaS5jIsY+15blF/iu9KkWQ2drzu8F5+3l1Fotv1ap48DlbfaelAZO++4D4q5kGauxGi+JKT3Xst007VeEm0FJF6ymj51nYa9l1LavXSANnZVQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e100ade-d676-4a0e-01bd-08df5ff27f47
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:12:03.1422 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zC2//0ya53IhXEPhQvrzTNYHUumdbMcVyDhfAq3SNurLKWzeEPUfxhtOa4GwcFU37tEr1943Tlpaj5O47XX2qv2dRSRmY5Gx7I0RQHC154w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9349
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=198.175.65.9;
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
>Subject: [RFC 2/4] intel_iommu: Fetch inv_desc per VTD_FSTS_REG.IQE
>clearing
>
>Per VT-d spec 6.5.2.11:
>
>  "No new descriptors are fetched from the Invalidation Queue until
>   software clears the IQE field in the Fault Status Register. ...
>   Tail pointer Register updates by software while the IQE field is
>   Set does not cause descriptor fetches by hardware."
>
>This means hardware resumes fetching descriptors when guest clears the IQE
>flag.
>
>Take Linux as an example, a Linux guest intel iommu driver relies on
>exactly this: on IQE it replaces the faulting descriptor and any pending
>ones with NOP descriptors (a wait descriptor without SW), resubmits a wait
>descriptor with FENCE at the "tail-1", then clears IQE and waits for
>QI_DONE. If vIOMMU does not resume the queue when IQE is cleared, the gues=
t
>spins with interrupts disabled for up to DMAR_OPERATION_TIMEOUT
>(10s) before giving up with -ETIMEDOUT, risking a soft-lockup/RCU-stall
>warning.
>
>Make vtd_handle_fsts_write() kick the queue whenever a write to
>VTD_FSTS_REG may have cleared IQE and let vtd_fetch_inv_desc() itself
>decide whether to actually resume. It already checks the current IQE state
>on entry and no-ops if IQE is still set. This also resolves a long standin=
g
>FIXME in vtd_handle_fsts_write().
>
>Signed-off-by: Yi Liu <yi.l.liu@intel.com>

Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>

Thanks
Zhenzhong

