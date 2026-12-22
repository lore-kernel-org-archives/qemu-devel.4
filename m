Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE66F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pb9K0Oqu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xft6M-0003xC-1D; Tue, 22 Dec 2026 01:11:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xft6A-0003wi-6m
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:11:46 -0500
Received: from mgamail.intel.com ([198.175.65.9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xft68-0000cU-EZ
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:11:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797919905; x=1829455905;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=lT0u8B/t255u+NHZlSwfW9X2htJTplCWKAyo6iupoxI=;
 b=Pb9K0OquDcl7s14tkPXewTmdqTK2pkIB0uQCSScYfDmUlhEuVUlMWrCA
 sWk4UwGVdKoA42CWJsJSpI/2dzlMKnFUOJ6FWf2FY4u8lnH+KmOUnQA6Z
 joH23PfAVcM5A0o3SY1Kss3bC2ZyUa2Xuz92B7aM7nSd/fsg70bvBeyLJ
 5kJYjKWiYC86kYPz0oF7FPCEjheG1ziNsrnSGT0y3fNYwSH6Y10D/bDNe
 a4Y3ztmgspb1Ov9CDNs0Be0zUvWnQdn5Zd+x6mMvbLNcv8wPeMUz/deKx
 m956aw7soEHt2bWi29NkJRV0Xol+yVMp69Gx7eTYQL1KU92TLwd2OgH34 A==;
X-CSE-ConnectionGUID: JSN6HRfARQuL2BOrpHxORQ==
X-CSE-MsgGUID: zH3HpE1NTPmaFcT+BBjBPw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6958203"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6958203"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:11:40 -0800
X-CSE-ConnectionGUID: J4SQqP//ROqCKxBivjLV9g==
X-CSE-MsgGUID: jBG4cKdBT6iN3ap4ZETp4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20623966"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:11:39 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:11:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:11:38 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.61) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:11:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mhmk7ycHovfnCvXzcbeqMDRbB/KY5JXCkHvdg81/qGoLY8AF/ysO/cvcprlNSDmiaWwVfprG4ZSZ5vpD6M5j6Y6AdK3TDd8U4uqhGfNs2/zxywExm8f90rUYHk/Qk3+LopRCAwwrFVTGM3i7d2guUojVRn5uoUj95juMN9aUSWDa44a7/GuQc1m4NGImL6ryFPCU0x31QrUURbBw2ByNX8FU21RGZflcQ/dIJ2ByY/hnWiAk1r8OyfARKeuJoNgivLpCE/M0zDrfwk+VMNniAHJfMGDLielCj2nGXyGBTadhgVh/hQjr+s3w/X9aNcCVA/ObSOxkeokCFdd/OcRM2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lT0u8B/t255u+NHZlSwfW9X2htJTplCWKAyo6iupoxI=;
 b=ul14WF+99Wzxd/1b5pAi+EIskCUdWFieAATteVujgf46GtQiTGbF84aTNeEv2pOTIOn/UdOTHBCF5ujnN9uD7T1BVVtHWGm+bv2yt0bFskG9JOQxySRlET/AI3i2aYRlmhcYiWbrlPdBmwEcrXWhgJDDcEBQxJlsnbp5h8uRAoB/5r/6QXvDdagJimwdmvoaQRnzOHRbCqIE2+s+qSTKxn5j3U8ZP8nmj9MTw5SCVoqA1W72A8h7fIKP37uHYDprziehQ/uYmH/Ea9qXi/R5fCttfhQZvBumDfGeSEs/b4v1P4Qd/RS8fMpbcnzUWBKMazYUmKgPCw4pcmYEgCLrcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by IA3PR11MB9349.namprd11.prod.outlook.com (2603:10b6:208:571::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:11:35 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:11:35 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: "Liu, Yi L" <yi.l.liu@intel.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
 <jasowangio@gmail.com>, "clement.mathieu--drif@bull.com"
 <clement.mathieu--drif@bull.com>
Subject: RE: [RFC 1/4] intel_iommu: Consolidate the IQE check into
 vtd_fetch_inv_desc()
Thread-Topic: [RFC 1/4] intel_iommu: Consolidate the IQE check into
 vtd_fetch_inv_desc()
Thread-Index: AQHdjVFzHBuycmwluUi+RbJGBc+/Fbdom7Cw
Date: Tue, 22 Dec 2026 06:11:34 +0000
Message-ID: <DM6PR11MB4010B85CE6E9B717496B3D359258A@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261216113233.106931-1-yi.l.liu@intel.com>
 <20261216113233.106931-2-yi.l.liu@intel.com>
In-Reply-To: <20261216113233.106931-2-yi.l.liu@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|IA3PR11MB9349:EE_
x-ms-office365-filtering-correlation-id: 966d66e3-1a7b-4437-68b3-08df5ff26e78
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|38070700021|4143699003|11063799006|56012099006|22082099003|18002099003|3613699012|10067099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003;
x-microsoft-antispam-message-info: DUqynmNXKkO3BFHPglkzVyn4zfEeFlof4YBGdFK88vxZNbNjzoEpyihYv0lw0tM4SDcgHkDD5FACsfwZvxZBjHvDFRF5aOAaCdZZUej0+/OAFf2SAK2rA+ib7TRQJO2R4KvCrVmzmNp53e1N+htT0OwksUyR8s+Ffnx+b0YtpjqRouDDlkRdgao+Xa40c6yXZEZBstgkaP0+hEh4ZKMzyctLbY+1ZghPT8XD9wofgMmlQoavfRdE4FSmxJD5Sk9PJpmA7K+S7HaoXsouyghYCvYgv53olIc/47uLLnIsUOeqx23fvPKUCOJoxNjJ2ADo63VXJ01Hv6XhNhwT2M+Nus7q8Ylz/PnhSi2AqIDEQkIi13qxWx7tydNq+kHubQSM6LMs3BUzKo7P694tXNPihizaqhWMICNCxDaky4xyYvcsLJdrIn0ZQNI9bdCQFDfrbBxEg2kj2+52frtffYPtzEXLxxAq7krfX+8eoqp9O/tH7o4jjbwNTdX+oIOrzHGFo7xN0/e/GYOiS1HprlJ53u+oGiB7Eq9bJiwq5FWAjVnhnKCzWAzW8irwPL0o34EQm+zAhRdXQHomJJzzYw4U8z11eCc5DdtNeQ49k+UAGIDzkqUQNQ35v9Be2JNj26KhcpGfARggv4VAJk52K7iVNfgAQiHnyZPNKBphLom6YkCgDvrv+idErcKlkq5vyrGzWpoAV4CjRqARPivCtxPnckAtSex81YQvlkexTDa2JWgTMtg8x2QGAQhD/j3f4u3W
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(38070700021)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(3613699012)(10067099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ABl78OK/zPJxcGIjpUyTWaBFmlpt1yiBbz/GDXzAU1ZTediG+hGd/CNjVH8P?=
 =?us-ascii?Q?y68MX9rziccyp29fKv4unxe+aGHbzrsVcaLFzPb5eobbov/4doJu6saNVbom?=
 =?us-ascii?Q?NPLq1c9/mPRj6ZyydIUH62MT3Fa7Yb/CltwfCAJJCO7JbAoHqEoiOlRbrljm?=
 =?us-ascii?Q?1RKwhwYT/d4qFVJhJxeq+K9jNyzQPR66ueeLAqvEyxPxBSVrZZWX4zF8SWW9?=
 =?us-ascii?Q?EpynNUnIajpSNCj+TWSSZUyQa8Y5Vtra/RK2QFsrB/JPInOkQ9DNDEoHXiAO?=
 =?us-ascii?Q?+E739PghuiKlhvTlQMGAgC0gwJFJv9JjT+IRu4EeiYtfWbEY4xFRlyxeAL6Z?=
 =?us-ascii?Q?vsrokcL3cOR9DyzvXbuVdDxdqz8+9bczBx6KZRFJTfHylwZXZZKBlrajfD/T?=
 =?us-ascii?Q?nenw3nv7MbQJTCL3tSdAFPKDcV7R4sYU05Dwz9G85OavpgFm6qGsS58KncLF?=
 =?us-ascii?Q?o4s1al2l9jNpfGdoYi8qXorUPenGHhVDiz0fi7NhCBRjzX0f3TLcRvywI+Zd?=
 =?us-ascii?Q?Dd4YwD9PLsIbGFzi/LDBHDODwxXNhPEGxFfsEBj+Y4tR8+AT5CgKgm8OjqxF?=
 =?us-ascii?Q?c/9GAfp+z38O/9XEr4DpnX7fFsv+VEFwFCFTVcNrvTkHgtsDyEPpweGlBton?=
 =?us-ascii?Q?sO7xUoZgvzHkZ+vSs4napHBhDeXSIvLU0zDpoCE0geAbMX+btwWYlS0yBNrA?=
 =?us-ascii?Q?QBU52+A/8d3uYqYKt9/AAiEn904EKiQFhRv9ZoFypgDr3NZ6ukAlCh9AcgkB?=
 =?us-ascii?Q?Dq8ZuivHmD+PAiwGLg8sB7QLeXwfGjVgs5RXuCKDRI938JsmqfE/wae5Lace?=
 =?us-ascii?Q?1bMzvjSuy2ILGWZ9wUAcauNOegK1zwtozjijZP7vpAyZZkLreMHdwLaW8rKy?=
 =?us-ascii?Q?WfNR4eK86sC0Orehd5dCuszecVegBesFbMq0KwVFJQ6IU7Z5bdiiyQAmN8nq?=
 =?us-ascii?Q?dooABEPFUvxOdKfr7pxqQozQbaODs3iPaRqy0YTH5mIC76Q9VAGMbvvUr0GX?=
 =?us-ascii?Q?pmmeznKE62GTHu0Qlnjp/vDzkvFm56pH7+etvnDMAESpzTfT+kttzbqHv0dw?=
 =?us-ascii?Q?G2s4zKkBweZobeX0Q8obGuS9d93GJkeAEX3Q+Hc93Z3nQMw1Dpr7A93tIeox?=
 =?us-ascii?Q?38Qyb9rLAyPVnF/KWHiZA7HjOFRu5upwUBFnS9nVKbuyTIYhF3HRuQ33uH+n?=
 =?us-ascii?Q?ke1Co8EeLFmHBGFvXVOYOEUy4nmg/O9Lkg1vP6Baq8/nylJH0YkL4JExfbPY?=
 =?us-ascii?Q?fWeshfMUcAEfE/eXOPTq5CfcItkxihvD7YUsUemotsBhVFkELRFjnfTUdGNb?=
 =?us-ascii?Q?HK5HzkhwSzzKFd3ZXKukD+nM+/icNRg0U6yloEdaYblem7N4sDn8iyh2VaO1?=
 =?us-ascii?Q?JfJ34ikki9habl3udDhC3T4CM/FFyCsCvvyrkODJ+HxLryl7v34HFXlG/8Dj?=
 =?us-ascii?Q?dfVKAIjCwlm5wMn9gXAJokc98VZw09b/IBcD9ct1tnDy7otDfeAxp6k7eQfW?=
 =?us-ascii?Q?AS3bfrr3QoOKi0nRz8DfunluObMHdCdfTim5CeT1FUWobsIN67uBZK+tI+Es?=
 =?us-ascii?Q?Qdm8i9IOSPfGYUSW2eStk9GHnAxxIta1mlX00xnjjIa4OwUmefJ7QY3L2r7S?=
 =?us-ascii?Q?4ITlXUTMCMAT6/XcPag7sG1me8X/UbudNEKr6wPGmJc/vBOoiJ7You+Lrvpc?=
 =?us-ascii?Q?bdKCr7P+29MnlQIQLZJKIIeold/Xv+Isux6t8xSd5WgB72F62Ruxkcyzes+T?=
 =?us-ascii?Q?0g/xBGWc4Q=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Tu4PWzOcoa3iIeac7ANsvx4acp6g+WM+ahi2dHH63ljceSlcyO1q1nB0fR2H1QEhCh96nLjJr8nMVngs+dVTSJ0RhY1SMT6oXNB4xHFARLl8LsPjJai5kasdxiR5fSMq9pfMbtUuhXE4YhO4Df+++s5TFFDmiEpTZsxK846RU3UIHLT9XZoRNW9p6hAcdPYpJnBtaWWA67YQ4M6yMAeYkgKF0zmQP2xGVoZl8kGssGckyvg3GFQMTb1ba0ytNGBK/a7iA4FinSLjWYPbe0GoRsZ3S6idjKysjy/yE1Z+5UmTOQr1xx9pnhGmi82qE5w1+Rh5ZlWmpSmPiwWG3eu3fQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 966d66e3-1a7b-4437-68b3-08df5ff26e78
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:11:34.9964 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AXS+QaMclI5+s2T6N6HtUIH98K+kLCXsULDGDMxxnIueibHIGw9mnXgEP/rQ2osK29XrFhVeeiFW/SS47BRP5pHdgtTFuFCS4YpCzj7hHfA=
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
>Subject: [RFC 1/4] intel_iommu: Consolidate the IQE check into
>vtd_fetch_inv_desc()
>
>There are two places calling vtd_fetch_inv_desc() and each duplicates the
>IQE check before the call. Move the check into vtd_fetch_inv_desc() itself
>so callers no longer need to repeat it, and the function is self-contained
>with regard to the IQE gating condition.
>
>Signed-off-by: Yi Liu <yi.l.liu@intel.com>

Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>

Thanks
Zhenzhong

