Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFA7606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d8g3p3Ca
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftBB-0005i6-6K; Tue, 22 Dec 2026 01:16:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xftB0-0005gZ-I5
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:16:47 -0500
Received: from mgamail.intel.com ([198.175.65.14])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xftAy-0001SM-Ja
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:16:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797920204; x=1829456204;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=EJBnA2RVThklTTQTdpvnyurUMKa2JKDiXjITqzXCOZU=;
 b=d8g3p3CapR1hlNYyknGVcSyieqwo0/ZoQ8b++qnQ3IbXq2fpYCkVg4fz
 UUyCU6vFP2wkD7tffF9U9Q0eH0VuOZosaIe4oPKXGMnbigJK0FjyCtqKy
 9b9AYsKHHlZwvs7XHV5rwtYf9A32h/cpwPOSe6spKobV8+gLPNW1hxtQs
 eLL4kg7xVa5vT9jKvv/nyxsc6bk/dQ2lxRE3xRcPpQsE3B1tNGqKqFDw5
 1Ae78P3VQRSSKjJuxunnztDXZAc6Hq3HWLjRBnH4e9eDv0MxfPNs02eL9
 7dU8Fovdh6lBYtpFe7XKcY6y6OBeNYtzjKd/P77etPKpr/KzljrkHqoWb w==;
X-CSE-ConnectionGUID: uI5nuBK0TzGOKdyLVu7d/g==
X-CSE-MsgGUID: +bEO5ICWTWSOKTbt2oJLkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6951093"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6951093"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:16:28 -0800
X-CSE-ConnectionGUID: SoHJrPTdSx6FRWqzHHiK8A==
X-CSE-MsgGUID: u/lE08+zRr+27gtL5uNDmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19061696"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:16:28 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:16:27 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:16:27 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.10) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:16:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=if0mm9hWwElGw2kvw6Lm/LCu32fHADeHrSemNRT9sYK1tRveQ2vc3aISFSQbOWugPMjHLmNnTq1sOlCqfnIAEVbp+sN5dGVbVdwDtCpuL0PvF+Y/X4zVZgwlVXiTswqepZHe2A6/AiOxaiOxERrhOi9JG+Y3pPlC/bL4CYs+SHGnawocYj0la35bDwL61xPmyPN1SBl2Bn/3206UuXqyTXmUIyUXWsE/nkVM+dR5tLZLbIVAcmhssvMplq5wLvjeqOkUlB3dQLDdhuOFhNYo1icITNUmYKL+exZmgffQ20Ai1MWCHMzHoIHom0dyA5cjfx0ioRjlBTBUwlkXSSd9aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EJBnA2RVThklTTQTdpvnyurUMKa2JKDiXjITqzXCOZU=;
 b=AJCUcod8KXzsRuenKLCaemHWEdh17WPczfezbUoFqukg3BNSOPCzpmI9Z4z250dYcIrVi8Z0i0MxwZl/OJ/KvBruoHYQk6UbwUGs2PFR89wh47XX0rfYC0/06yBR9487Fc1G2BCl/Ho5UbqMW6GoF1ZNDqU55Z+1uIJC/IfodOg9eFdglEcGOigOsTaARTs4OXqjs6DzIIDWMxx4lwISuaO8U5Erav/GGnLhA55oFL92UoqY1CsOBR/mbq1K5l1eGaldFI3buzFjGl8to3vsWFWmDYJ7YHvc2UK1bJroffY2Pb046wsGnfuVXvlahAW6nZ+j3E3phclprYNam1VRGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by IA3PR11MB9349.namprd11.prod.outlook.com (2603:10b6:208:571::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:16:24 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:16:24 +0000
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
Thread-Index: AQHdjVFzkTbUio3wN02Sv9vBOTA/Z7donEGQ
Date: Tue, 22 Dec 2026 06:16:24 +0000
Message-ID: <DM6PR11MB4010A0925F06F7D217A29C739258A@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261216113233.106931-1-yi.l.liu@intel.com>
 <20261216113233.106931-4-yi.l.liu@intel.com>
In-Reply-To: <20261216113233.106931-4-yi.l.liu@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|IA3PR11MB9349:EE_
x-ms-office365-filtering-correlation-id: 9a7ae6d3-43f8-4f9c-5ac7-08df5ff31add
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|38070700021|4143699003|11063799006|56012099006|22082099003|18002099003|10067099003|261026140227099003|261021123027099003|261009223027099003|261022105027099003|261021121427099003|261022115727099003|261028144727099003|261026121527099003|261102123227099003;
x-microsoft-antispam-message-info: UDL43Ur7in0MYKQpxvxxEvgE6B8CMXY1L1rT6kQ96u94K3mMbjOkjmK3C4Fe4EkKa3smN7O/LkFzg3jyI1abmX6ZTYE/OXxSRIRLeWhMs1krVbZF8M1hWL9jlA/BGOgypQq94UBithwJoSJtrbAzlhEMKmatz9esUUM+mZidBFoP31n5liQssTKt/swBb04lAEkBbqEKT9CnUYv8+D/rMThhaSD/La5tGG60Oqad4rA0Z4oY6kJujUZMktwklG3Bzia5Pb++bBolixdlX8Qbl8aMk5AF+YrablRq0yXIk13qePe4nKXDAMcOwcBX/D4p5tozuUdOu0C1fctCl3Vp643Aq7e1dBY8JwI/QT7I2oDB3sG0cVVmarpdm7cceWtSJqv+gKXhJn5GkmmA9C1FVoFPupJoeC/bwq9dErp5Uoup8w91eF76RGIrQM5RdZ2XJ4BI+whIqXRN2YIO6/4iAZDSpWf/v37urWTv+3cry6kdkI8PPRIL6JCE+eMKQiKwIC1a26zde9Ww1KCZYYUkTFi/P6TFw6HTQ/bFTPtEegVB1FuWqxUrreabZ92SS4kiFqJ+kWub/Oid/x6QWx7B0gyxIVK/PJyPzVFR9KCUeP2pybBN/r+bidH5uzHAxyJUl+R8VIS/KZQl5FnXNpBt2DAAYOlYaN8kQdDCmjaIG9YCchlKrPWSAZE+tU152zBAfB2TInEPRArKc+nqgJTJuo74JJS0g4JIapDJZBNYqsY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(38070700021)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021123027099003)(261009223027099003)(261022105027099003)(261021121427099003)(261022115727099003)(261028144727099003)(261026121527099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?6Jtzy72nc/8Fju5pIAEJK2Xm6utIkLO4eJh6yfQ3q81GFx8A1K6U48DIbQ9d?=
 =?us-ascii?Q?owjNhiUFW3Y4owdYSzAwK9eOCI4Yfhvz2cWXPdl3avVL33U23EK3Jj0yVvu9?=
 =?us-ascii?Q?N/GNazcgoMrk9unLm+ZRgXUU8W6ThDKimjV1sJH1oX+JEHqUSQ27k1VO2bdn?=
 =?us-ascii?Q?xjN51EdGeN2NRX8PMVuTalPBRdVt81fSWw0+rEG1QL8JiIJCvJqApR8Y4vZd?=
 =?us-ascii?Q?rrACnpMP02Dai3zWg8C6zgfpkAJsk0Ag9pgeuh9xxPU3rvCa/7d7fomrh4/v?=
 =?us-ascii?Q?h4xcWfm4S3QWw18yjsbts0IS6EJhP30yclmh5ulYI8wPM8lVT+XvMGKfkqcg?=
 =?us-ascii?Q?dtBCjT4FF1x7PhHuWmE0FMZMhZjkC4V9I671zCoOD4DGVjqLuAQtTR/hPbzN?=
 =?us-ascii?Q?q4/6Yk2YGzGPJraeUb34Q6u8JMijPuAoJVcdaTyUhOXYnw2LF0Plpeuy1O77?=
 =?us-ascii?Q?W6nTHGDdJ6Jv25pCwQ/SfsPc3c2sZ/sT6mQdl46jqmqPZXzImdCyLDTeiQ32?=
 =?us-ascii?Q?377H6g5/pWSh4/8/bal4/M7BONds0iSWihxznst+SgUTAdYbGr+/HCxcEUm8?=
 =?us-ascii?Q?U0DKlli1IOrgfdcsA3kF3Gy7OpXHECNXh0Da5MBrc5qBIHR8rb2/4WQJ1xCK?=
 =?us-ascii?Q?ZWg8YOTmmpFpKBZkD6ozOD8Dp4Q3/1tnLlVwEsUXbvSuyb745kD0PbWEB9nS?=
 =?us-ascii?Q?YbDpxNtjsden5kFAlVTwxJfdGaqxllvQ8NtjhZDzMnLnbMXEFZqmjRm435HA?=
 =?us-ascii?Q?al2QWpErJj/9CTRAp4h93g4hZCGdtMinl/wM+3jSWf8wevHeZAlz9sAbA+r9?=
 =?us-ascii?Q?LuWMAMHEZc78JuqXfl6Apagp9gNQSKiVFYdeuu87v5nct68dyal6UvcLCBcq?=
 =?us-ascii?Q?dWo8sqcIpSuknIDlstLj9dkbxtrVZ1G2EfIe3Z/Y1VRIocomCMcGw7Y1Kn9i?=
 =?us-ascii?Q?jtFDklRsjKb3pdtzEEjdTzwUP9UsSCE/vaUBsc+97GuOjgfVChMBz+trMV7T?=
 =?us-ascii?Q?1vedZLAhYhuAxrQdO25FyItNzMpy1SZG+TYoTD9PzUGmdYRa3VpSNuICs7CP?=
 =?us-ascii?Q?Nx/y6jRSxP/2OFwyl1v5EUOnvUHXwZhcEfZ6DFSTZ3Sx4yn3/M/+0Y8VC9wB?=
 =?us-ascii?Q?c5LhH2EgdD7yYxdE6yaSlqOj+HZv7X9adFVQO6ADCbumLXKeQgK1TuCOTPgK?=
 =?us-ascii?Q?KJnViYod7Py6ZPjPFZnVMkVR5QjEanG5l8OeTDp1ichI/unJzRXs4lHambZR?=
 =?us-ascii?Q?I+gWqN5CXiDVwBtvgM09rgJrVOisD2De+MlqujN5XeMbhbtzbX5axoXEfIEx?=
 =?us-ascii?Q?38AiKg5A4Yq2G/fuZBnfl4+ipuwt4nxZKloPMh5i1xmGePmzuelByvkBP/RH?=
 =?us-ascii?Q?U3nQvt8gyNX7jz1JDU++1ZjrlUFQPvwxhJLUE/7j2/LNYoueSZ2kfhzI3nne?=
 =?us-ascii?Q?dunfre1KhnygXbtYIxSf21/eFVFPkuvzOMK99ty0LCuNzlPnbqFzMyP72pjA?=
 =?us-ascii?Q?vmlWu6mffWHffHNKVmpW57ijENWnjNK4wA6mr/hK9H1zvfkUPe1aPOhOOYgO?=
 =?us-ascii?Q?QgzQwEvEjHEwqabIikU6MP1gxIOV50GJTQaBD/joPYUdaAZc069uvrNgT7CB?=
 =?us-ascii?Q?HAp5jlsjubsWVa2pol6SAeCUnnCNpjpq6whRyCrEOWQ+YE94FvBb5+R4dUZ4?=
 =?us-ascii?Q?XcOmENOzAtYFnEqVsH018UvogteIFEum9SnzxSHjtrYzsHqv7Y3l3BbgSAJc?=
 =?us-ascii?Q?5JBNUutwuw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: P3kwF1XCm0HEJEymcslXA3GlqARsDXcKEXG8NVtcXWjiwxv4R36ljk15XKwld3KbiUxczV2SVKG01WA++0L8C3sV2odgBJ9YAlcvJuiaF4eEbJ+1+3NSOPsaYpIt6+4zIPzxzXm9KNfpJRklr0JgSmYQQIVCr6F78cs9Dkttu2ubOyuQN0KNZLs1f/a60OFa5LdkxEYu9MCpuU/APHAWkfYgxiEtgLQ/C2EnUB1qvcVh8omsgrlaYRrE2hqJ3wPDoaNDzrjaXUZpxVa657PlKQYpGACqcHWC+RkbayBR9D4PasS4WJkGtDv5s0Ph7I50WJ7lNLeL/QAvFhchZuVVjw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a7ae6d3-43f8-4f9c-5ac7-08df5ff31add
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:16:24.2086 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6shwDG71vA59mEaCsKtnparG2B5+q6s7eKGD36KFbNuFvWfC1OzCu5tuhga19Vb9TcMFXHLcO/JwWKt0kU5CayOQOQPbqHohhLvkTZ7p38s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9349
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=198.175.65.14;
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>-----Original Message-----
>From: Liu, Yi L <yi.l.liu@intel.com>
>Subject: [RFC 3/4] intel_iommu: Update s->iq_last_desc_type after
>completing a descriptor
>
>s->iq_last_desc_type is meant to record the type of the last
>successfully completed invalidation descriptor, used only by
>vtd_queued_inv_disable_check() to decide whether Queued Invalidation can b=
e
>safely disabled. The existing code updates it right after fetching a
>descriptor, before dispatching it to the corresponding handler, leaving a
>"should update at first or at last" FIXME. This is not conceptually
>correct. If the handler later fails, the type of the failed descriptor
>still ends up recorded as if it had completed.
>
>This does not cause an observable problem today. vtd_fetch_inv_desc() only
>calls vtd_process_inv_desc() while s->iq_head !=3D s->iq_tail, and
>s->iq_head is advanced only after a descriptor is fully processed. So
>whenever processing fails, s->iq_head stays behind s->iq_tail, and
>vtd_queued_inv_disable_check() condition s->iq_head =3D=3D s->iq_tail can =
never
>hold immediately after a failure, hence the prematurely updated value is
>never actually read in that case.

So we can drop it safely? I'm not sure if the check in
vtd_queued_inv_disable_check() is correct, imagine we enable QI then disabl=
e
it immediately, the check returns false, we will fail to disable QI?

>
>Here, update s->iq_last_desc_type after the descriptor has been fully
>handled rather than when it is fetched, to match its intended meaning and
>resolve the FIXME. Also take this chance to drop resetting
>s->iq_last_desc_type to VTD_INV_DESC_NONE when fetching the descriptor
>itself fails. The same reasoning applies: this failure also leaves
>s->iq_head !=3D s->iq_tail, so setting to VTD_INV_DESC_NONE is not necessa=
ry.
>Keeping the last successfully completed type is more consistent with the
>field's meaning.
>
>Signed-off-by: Yi Liu <yi.l.liu@intel.com>
>---
> hw/i386/intel_iommu.c | 6 +++---
> 1 file changed, 3 insertions(+), 3 deletions(-)
>
>diff --git a/hw/i386/intel_iommu.c b/hw/i386/intel_iommu.c index
>da8e0207ed..ff90cab923 100644
>--- a/hw/i386/intel_iommu.c
>+++ b/hw/i386/intel_iommu.c
>@@ -3451,13 +3451,10 @@ static bool vtd_process_inv_desc(IntelIOMMUState
>*s)
>
>     trace_vtd_inv_qi_head(s->iq_head);
>     if (!vtd_get_inv_desc(s, &inv_desc)) {
>-        s->iq_last_desc_type =3D VTD_INV_DESC_NONE;
>         return false;
>     }
>
>     desc_type =3D VTD_INV_DESC_TYPE(inv_desc.lo);
>-    /* FIXME: should update at first or at last? */
>-    s->iq_last_desc_type =3D desc_type;
>
>     switch (desc_type) {
>     case VTD_INV_DESC_CC:
>@@ -3529,6 +3526,9 @@ static bool vtd_process_inv_desc(IntelIOMMUState *s)
>                           inv_desc.lo);
>         return false;
>     }
>+
>+    s->iq_last_desc_type =3D desc_type;
>+
>     s->iq_head++;
>     if (s->iq_head =3D=3D s->iq_size) {
>         s->iq_head =3D 0;
>--
>2.43.0


