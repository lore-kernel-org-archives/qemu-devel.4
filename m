Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAE1606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S9YFrY7j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjBz1-0005te-AU; Thu, 31 Dec 2026 03:58:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xjByp-0005rP-2q
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 03:57:51 -0500
Received: from mgamail.intel.com ([192.198.163.9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xjBym-0004tu-SJ
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 03:57:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798707469; x=1830243469;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=HdAIoK0CqnWPVsJJ2N/53J54xM7xp+13Tu4FIbMNUkU=;
 b=S9YFrY7jJ+eTerY+Fe2nTdQYkBENZp/wRE8cAuGa9nofVy85SkbQF9WW
 OOHFkhQbRobQ7yPure6hUv9HKPJoIjmfCx63KTKYVJ3vQFUwFZVDsIAUh
 65AYrJPJiyDDtsyZ5RUyq3dX3dI4zvefZV7TFZnNKCbeeC0wY6gJhQLZ4
 1zXjpstufhb2Blvb52NBhPLS28co3AsT+bgijr2BIIc8GSqJSEC/eTIPn
 yZ7oK5Qet4cP7t1ZbauJfCrJzRzZzPO1RkkrOKBzneGO/krr5rRaqtib1
 LnvRI/FYCwb9GVKOuL7dvvcoAKRt1oFN/jqYKL5Lz+kQoStsc2F5Rpsz9 A==;
X-CSE-ConnectionGUID: 1fyr6KClTkCY3J285LNPIA==
X-CSE-MsgGUID: MiQLLb8jQfKXnSB0mJtZIg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492836"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492836"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 00:57:41 -0800
X-CSE-ConnectionGUID: 89KlkDwZR6CDjqzkNlZYBw==
X-CSE-MsgGUID: Eh7mTQzpQvqu2Nn3o3dt6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="12433021"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 00:57:41 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 00:57:40 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 00:57:40 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.37) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 00:57:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BfgkxRQtc/PoLDHWgPs/rACei7JhKZqrjELcKokqnMcuQzC2Qg8yPEdq7t7IMA8+Z1OopgPTOFIwJQK0F7dtfKWwoSFoowR835YHCWEjiVGIHMtYX/3n/FfRyeM2ezbFn/PBxxE3yX7MaHKROaB2Y3zlIo7ye2y6SE6nPVNF8HViS8SvVWbyn1q6RskSL2NrBUMnn7z5T6cYnfERRRjhR8MdJ36D0sGidzpbH6beIaHwuiHBJPfpf3MxyxHNdMUpz+ORbRZ3RQWuVcWqkjiaB+AmSIYrysdKaD62xCxBc3uU2Nees6kkNZffrhzlTG9xIpQnFllRxUkzrYlvq/f0yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HdAIoK0CqnWPVsJJ2N/53J54xM7xp+13Tu4FIbMNUkU=;
 b=K1Dz5B9OoBKYTckwV5aBdcDjqA1+MFbhTH8WAbX6FBYukKER+lZUF4LoA8Y6zIvncxcF6xL3OMsJ812pzvQRgvQ6uuuUMxxsbMQtE96eU1u9y0P51261H2uCN1wRAoXIb1X3EE6zy19HMGO6o81cHfnSPb1QRkOU5ZZyFl3QREav80o6gXnHMQUzTN+LeZ6KfX3rmPeGacsaekQPdoCBuN9maYkBhAdLq19UctkxRwYVvzGjYQ2YEEHxR8iZtPcFMI1rsYVDpVxXHS67BDepOULG/4ELwChUTAiTzpvqxQ9wdjskkNjU3+0ABs3pb3TBjCY7DqJ81J70Kr8tTtOeeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB4010.namprd11.prod.outlook.com (2603:10b6:5:194::15)
 by CH3PR11MB7250.namprd11.prod.outlook.com (2603:10b6:610:149::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 31 Dec
 2026 08:57:32 +0000
Received: from DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d]) by DM6PR11MB4010.namprd11.prod.outlook.com
 ([fe80::210:ff0b:37a0:410d%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 08:57:31 +0000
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
Thread-Index: AQHdjVFzkTbUio3wN02Sv9vBOTA/Z7donEGQgATKHACABOMicIAEQBGAgABiD1A=
Date: Thu, 31 Dec 2026 08:57:31 +0000
Message-ID: <DM6PR11MB4010436A079A723385AE4957922FA@DM6PR11MB4010.namprd11.prod.outlook.com>
References: <20261216113233.106931-1-yi.l.liu@intel.com>
 <20261216113233.106931-4-yi.l.liu@intel.com>
 <DM6PR11MB4010A0925F06F7D217A29C739258A@DM6PR11MB4010.namprd11.prod.outlook.com>
 <06680180-1315-4c1a-8e73-2dce0d55001d@intel.com>
 <DM6PR11MB4010C9772C3395DF9EFA87E39222A@DM6PR11MB4010.namprd11.prod.outlook.com>
 <839318e7-3f84-4052-b5ee-f6bd891c95a0@intel.com>
In-Reply-To: <839318e7-3f84-4052-b5ee-f6bd891c95a0@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB4010:EE_|CH3PR11MB7250:EE_
x-ms-office365-filtering-correlation-id: 175f7754-da8d-4a23-f4ed-08df671c1af2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261223233116899003|261028144727099003|56012099006|4143699003|6133799003|11063799006|22082099003|18002099003|261021121427099003|261022115727099003|261022105027099003|261009223027099003|261026140227099003|261026121527099003|261022075727099003|261102123227099003|38070700021|10067099003;
x-microsoft-antispam-message-info: KtuEvCuUqPQseGopO0Vr/MdufgiddrjddywUq8D85OLX/Ni919bf4GA3erECdJ/sLJ1CtuW8qE8CDA+ZWRfu2IC7aXZB3XHtKeuyuPlbqeBGWDZhXRxE6FphcQNfHuW4weTcWP+y4a0ZJvXNE86aAglB+2ZnW7SDkMrkt1LhsVv1uk9O0ttcVARMKfj7jDLeWygtHbh8RmlsSQpCpv9o5uyZOdTCphcrrT/e35DjPmrxc/UJC8wu+eKQ291mRC1ooyJPD63DTYfRfOLqTHRLFy1wuKNavAfQyGf6nBEBVs+L/bwbdyTSj9w/nHUr/PA1hUpnC8C5i0cqwEXtlwPEeVdrGtwE71g6ORJcnPHewFE/tymmdZ7mWDrWzpQzp/WSx5kHZOWsmlusrUBicIjYYrZzP0J6/rwryzmpCNU9s05Thh6P7I2MPYDRBhkc4KTaGNtKa4sYYx+38keJpnrU6IekG/nOvH3+ufvuVHaNtnLIlck9whXUvzY9kR28CoNx1SLYuhIUd0KNyq0CeY/0eCySEPkZKNBy6vYr6Hjzb7/bDrmBUz3QqosKA7RkvuG61g4EMB7VSYGJQWf9cLSFtvNd5+gkm0G9lYgVgpDkdQgFIMN8go0qGEgXCKpL1TxDGHoVUwfNw7BMuTyHkG05BiDTsyADZg8Vvk0mB6hz4zUbFmKscCZLrbX4XHRwEXhWcG3Q6N66sjRXrRLwplZlHUxQrhGYp7m5utP2Qoh++pk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261223233116899003)(261028144727099003)(56012099006)(4143699003)(6133799003)(11063799006)(22082099003)(18002099003)(261021121427099003)(261022115727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RkVoTmNBTTFPM2o4K1VITmFNaklvVGQwL3NTQmI1TFdMdjBwUi9mbGZjSm13?=
 =?utf-8?B?dnozM3JYSDJnc1pTc1pSYjFPbjA5QVZ1QmJGQU5VUnE4a3d3K3NVekV2a2tI?=
 =?utf-8?B?ai8zSCt3cHFQK2lMVSt3U25haUYxV2ErdExNNlN2SVBPVGtRWXJFZU5nQmc1?=
 =?utf-8?B?ZGRMeUNkaWp1Nk9MMDl5bzhvWERxMjJycTdtSkc4eVVLTGs3ZFZEbElPNlUz?=
 =?utf-8?B?QWhtVGFCNkJVL0tOMklRbzgvQWZLa0dCZ2NXbWNIWTdDYURuY1lBd1paTU9F?=
 =?utf-8?B?bXgweVZQV1VjdnpHK01uT2E2UVVqRlMxQkg3TFRwV0xIM1VMQ2g2T1lZM29l?=
 =?utf-8?B?OWNPSldKK1NnWmRDYWptOFdLNDlONDdON0JIL3lhakgzNndxSUtWcnA3SmlM?=
 =?utf-8?B?SEwwbTQ5NG1YcEo3SnZOZDM2dHpQUHVXMXBSQmUxY01BK3VHQmphZ3VUeXZ2?=
 =?utf-8?B?emc2RzRPQ0t3d055MloyZkdJZmFkUmlaQnhELzJvTzFvbUswMUFtZzEwdUhu?=
 =?utf-8?B?U2ZlUE5sbEVYRHdMdGhUaSs4S0JPR3I1NUFYNDV2TUlkSEtRVjFKY0NiOFUz?=
 =?utf-8?B?R2JUdjJMS1lIN0pkMHhmSU5OV050dXZ0TVgwNGJKSmdhMFN2d3Rzbm0wdjVs?=
 =?utf-8?B?YXU4RmJhZ2lHcVRnS3lFOTJSYm1iZU41YVpCb0R5ZzNKcGpla0hFR3RXdmJS?=
 =?utf-8?B?STRTZytUQTQyMlk1RFRjU1RhMFJRc1c2Z3RtTDZnWVlZTUVpa1NYS3VoSTlO?=
 =?utf-8?B?OVJsZHFZSlk4cGFySXdYRldPSEczRGNVeE9FbVIwN1N1Q2hDMnJDQWNEUXlD?=
 =?utf-8?B?TG50azJVaEt1WjJmUTNlMEV3QmxYditJVVF2VjNJRlQ2U3JvUEt3WGtIcUNH?=
 =?utf-8?B?Vjl0ZE1nVjZNWXNlcHhTdS8yenpPVmpVU1NmU1V6SlFtSmt3d0p4QUtHUnpv?=
 =?utf-8?B?S3BVVkpEUjdVVFpkZS90L0RtVzFMM3YzQ0FZNGtPSXRtN1lQWThzdW5EWEpa?=
 =?utf-8?B?eXpVVXdyWWJlOEFCNnBpeXBzVXEzeXB1UHlYdk1lNkMzZzNObncxalpYZE12?=
 =?utf-8?B?RWN1UG9TdXhHSGE2UWc2SFFKRytCaFdTTXROaUI2RHN0Z3JCMlVsS1RtWUNs?=
 =?utf-8?B?ZThUWmdUajRoUStLUzJmRnNwQ1I5ZUdUTDVaYWxqbUkrVnBISFlRcFJFRU9m?=
 =?utf-8?B?Y3M4ZEZ5ZkVWOTl4bmdmZVdYSHJoNEFrQnpLWTh1UGV6NGdVSDdJc25DZHlv?=
 =?utf-8?B?YmZyOFJoemhUVUpoZ1RDMW9FMWt3VWY2WXZnZDVwdnE0akhLbU1mS3Q2RGRE?=
 =?utf-8?B?RUpzaFRKUXBnZmloWGFkU2lKSWlPSjg2c0R5Nzl3eTlYd0FSU29BUmxjZUNz?=
 =?utf-8?B?TzJ3MUFhR1NNVW9LWmp3azIrakRmZnVFQWxvZXR6Zy91V2ZBM2pkdGZTN0cv?=
 =?utf-8?B?NkZGYmV6a1psVVVWYXVVSHNWRDRhS0ZURkdHU1VrRndaTmx4K0IxZ01od0dy?=
 =?utf-8?B?UHU1QTlZVmlQaFlyelNXa1ptSVZtY1pXT3lpd0QzSDZCQTRpa01SRGNQVXdE?=
 =?utf-8?B?ZG53VlN3ZXpmWWJCaWF2VTViaDQrZEk2VFUxSWNyVWRjMituU08xblZZZFND?=
 =?utf-8?B?bmE2RE51aHlEcGJLWUNGT1dBSFNtQUZnSEhmTUJwakdybDliTU9MaXo4Q2xl?=
 =?utf-8?B?OVVzYnVqNWhKRkxhcmNrNlpZTHpVMXJRQmF0ZWhDbjRxNThaTUc3QVJvbWhW?=
 =?utf-8?B?aCtIYjFUeW5yOVdaSU5BeEhHN3Z3cGJnMDBnTVNYVUZmT01GZ3dFYVpMREE2?=
 =?utf-8?B?ZE1MVit2cWl1U0cvamxWMmxwKzkyRmRVcmhTMExNNWtJQW44Uk1aTU9wT1Ez?=
 =?utf-8?B?em1lTytPRUtVLzNNWGt1NDJoVG1PZVErYjgvL1UvSEFwa25XYm9sUXA0bWZM?=
 =?utf-8?B?MkVSeDNlRGJ6dlliNWM0L3VIei8vRXpxbGxoTHNpVUZvek03MXBPcS9IRHBu?=
 =?utf-8?B?dTNoYWptVWQwaGYvQVFDT0xLdFg3bUYxWjhleU11citLV3U1Y3JHdkJpTmpD?=
 =?utf-8?B?Ri9zMXlBYUU1WXpQQWZVWXJDZk8ya3laOTJ2UnR0M0p4bFVJbS92bVpWMlJC?=
 =?utf-8?B?MVlxUXQ0NFRXdDl5NndFNmdrem14c3dFb1JDUG55YUpwN3JYbzVHa1FsUk1H?=
 =?utf-8?B?bEJtRzVqQkxQVGY4bFB3STdJd3NzdGNhdVJQYXFFbGtDSHNTREVqSU5hSEMy?=
 =?utf-8?B?RWh6U1BmWnFLVkVYK2Rqelp1RllTNTRNcUM5Uk9Id2oydjFzQzZNZGxaZE1H?=
 =?utf-8?B?aFoyckpmSTFCdVB1eEcyUDVEQUVZN2oxQmRIYXFNSSt3UWkrNmJ2QT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NcQUugbEP6USQYd0Fet8DVvmdoIRtgR81iwzB+GyDz5di/gQ5ODzIIE8orI0DUS9ngyVJiOvFi7CAJvErh8AAkXOZy5fG5lh8IR/+GVXIX0bJYhnQo050qQULjvxY3S479pCNB2AmhiImVRT9Fb0uJAe5dqQM2CO59Fi8ptDOL3AqelR8Tvh0GskbsUO1Oms7VhshRhoCo1O2Nqr0XsvyIeVPng3kbgiUWLuiQpiLvZUaFV2DL8HgHoQ+Jr0gRqIfmi4vrSEjrs2SyuBL0CBWHapuY+B4hqJAB/jBVYqJEgflUWcUlxcfpyDmNdMZGGqR719VWyoIELS8ySn6H59gQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 175f7754-da8d-4a23-f4ed-08df671c1af2
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 08:57:31.8663 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rOEWEAOq4k8WEF0QK/uPWqYmv75Gswfxl7wDqJKL6dqSpdinfnHBSjd0h4tZKwYW05ItPMiEYg/pxitjYxL5KPP1ItQ/LcIcKgu22XjePWA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7250
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.9;
 envelope-from=zhenzhong.duan@intel.com; helo=mgamail.intel.com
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4tLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPkZyb206IExpdSwgWWkgTCA8eWkubC5s
aXVAaW50ZWwuY29tPg0KPlN1YmplY3Q6IFJlOiBbUkZDIDMvNF0gaW50ZWxfaW9tbXU6IFVwZGF0
ZSBzLT5pcV9sYXN0X2Rlc2NfdHlwZSBhZnRlcg0KPmNvbXBsZXRpbmcgYSBkZXNjcmlwdG9yDQo+
DQo+T24gMTIvMjgvMjYgMTg6MTIsIER1YW4sIFpoZW56aG9uZyB3cm90ZToNCj4+DQo+Pg0KPj4+
IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+Pj4gRnJvbTogTGl1LCBZaSBMIDx5aS5sLmxp
dUBpbnRlbC5jb20+DQo+Pj4gU3ViamVjdDogUmU6IFtSRkMgMy80XSBpbnRlbF9pb21tdTogVXBk
YXRlIHMtPmlxX2xhc3RfZGVzY190eXBlIGFmdGVyDQo+Pj4gY29tcGxldGluZyBhIGRlc2NyaXB0
b3INCj4+Pg0KPj4+IE9uIDEyLzIyLzI2IDE0OjE2LCBEdWFuLCBaaGVuemhvbmcgd3JvdGU6DQo+
Pj4+DQo+Pj4+DQo+Pj4+PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPj4+Pj4gRnJvbTog
TGl1LCBZaSBMIDx5aS5sLmxpdUBpbnRlbC5jb20+DQo+Pj4+PiBTdWJqZWN0OiBbUkZDIDMvNF0g
aW50ZWxfaW9tbXU6IFVwZGF0ZSBzLT5pcV9sYXN0X2Rlc2NfdHlwZSBhZnRlcg0KPj4+Pj4gY29t
cGxldGluZyBhIGRlc2NyaXB0b3INCj4+Pj4+DQo+Pj4+PiBzLT5pcV9sYXN0X2Rlc2NfdHlwZSBp
cyBtZWFudCB0byByZWNvcmQgdGhlIHR5cGUgb2YgdGhlIGxhc3QNCj4+Pj4+IHN1Y2Nlc3NmdWxs
eSBjb21wbGV0ZWQgaW52YWxpZGF0aW9uIGRlc2NyaXB0b3IsIHVzZWQgb25seSBieQ0KPj4+Pj4g
dnRkX3F1ZXVlZF9pbnZfZGlzYWJsZV9jaGVjaygpIHRvIGRlY2lkZSB3aGV0aGVyIFF1ZXVlZA0K
Pj4+Pj4gSW52YWxpZGF0aW9uIGNhbiBiZSBzYWZlbHkgZGlzYWJsZWQuIFRoZSBleGlzdGluZyBj
b2RlIHVwZGF0ZXMgaXQNCj4+Pj4+IHJpZ2h0IGFmdGVyIGZldGNoaW5nIGEgZGVzY3JpcHRvciwg
YmVmb3JlIGRpc3BhdGNoaW5nIGl0IHRvIHRoZQ0KPj4+Pj4gY29ycmVzcG9uZGluZyBoYW5kbGVy
LCBsZWF2aW5nIGEgInNob3VsZCB1cGRhdGUgYXQgZmlyc3Qgb3IgYXQNCj4+Pj4+IGxhc3QiIEZJ
WE1FLiBUaGlzIGlzIG5vdCBjb25jZXB0dWFsbHkgY29ycmVjdC4gSWYgdGhlIGhhbmRsZXIgbGF0
ZXINCj4+Pj4+IGZhaWxzLCB0aGUgdHlwZSBvZiB0aGUgZmFpbGVkIGRlc2NyaXB0b3Igc3RpbGwg
ZW5kcyB1cCByZWNvcmRlZCBhcyBpZg0KPml0IGhhZCBjb21wbGV0ZWQuDQo+Pj4+Pg0KPj4+Pj4g
VGhpcyBkb2VzIG5vdCBjYXVzZSBhbiBvYnNlcnZhYmxlIHByb2JsZW0gdG9kYXkuDQo+Pj4+PiB2
dGRfZmV0Y2hfaW52X2Rlc2MoKSBvbmx5IGNhbGxzIHZ0ZF9wcm9jZXNzX2ludl9kZXNjKCkgd2hp
bGUNCj4+Pj4+IHMtPmlxX2hlYWQgIT0gcy0+aXFfdGFpbCwgYW5kDQo+Pj4+PiBzLT5pcV9oZWFk
IGlzIGFkdmFuY2VkIG9ubHkgYWZ0ZXIgYSBkZXNjcmlwdG9yIGlzIGZ1bGx5IHByb2Nlc3NlZC4N
Cj4+Pj4+IHMtPlNvDQo+Pj4+PiB3aGVuZXZlciBwcm9jZXNzaW5nIGZhaWxzLCBzLT5pcV9oZWFk
IHN0YXlzIGJlaGluZCBzLT5pcV90YWlsLCBhbmQNCj4+Pj4+IHZ0ZF9xdWV1ZWRfaW52X2Rpc2Fi
bGVfY2hlY2soKSBjb25kaXRpb24gcy0+aXFfaGVhZCA9PSBzLT5pcV90YWlsDQo+Pj4+PiBjYW4g
bmV2ZXIgaG9sZCBpbW1lZGlhdGVseSBhZnRlciBhIGZhaWx1cmUsIGhlbmNlIHRoZSBwcmVtYXR1
cmVseQ0KPj4+Pj4gdXBkYXRlZCB2YWx1ZSBpcyBuZXZlciBhY3R1YWxseSByZWFkIGluIHRoYXQg
Y2FzZS4NCj4+Pj4NCj4+Pj4gU28gd2UgY2FuIGRyb3AgaXQgc2FmZWx5Pw0KPj4+DQo+Pj4geWVh
aCwgZmV0Y2hpbmcgZmFpbHVyZSBtZWFucyB0aGUgdGFpbCBhbmQgaGVhZCBpcyBub3QgZXF1YWwu
IFNvIGRyb3ANCj4+PiB0aGUgc2V0IHdoZW4gZmV0Y2hpbmcgZGVzYyBmYWlsZWQgaXMgZmluZSBh
cyB0aGlzIGZpZWxkIGlzIG5vdCBjaGVja2VkDQo+YXQgYWxsLg0KPj4+DQo+Pj4+IEknbSBub3Qg
c3VyZSBpZiB0aGUgY2hlY2sgaW4NCj4+Pj4gdnRkX3F1ZXVlZF9pbnZfZGlzYWJsZV9jaGVjaygp
IGlzIGNvcnJlY3QsIGltYWdpbmUgd2UgZW5hYmxlIFFJIHRoZW4NCj4+Pj4gZGlzYWJsZSBpdCBp
bW1lZGlhdGVseSwgdGhlIGNoZWNrIHJldHVybnMgZmFsc2UsIHdlIHdpbGwgZmFpbCB0bw0KPj4+
PiBkaXNhYmxlDQo+Pj4gUUk/DQo+Pj4NCj4+PiBhaGEsIGdvb2QgcXVlc3Rpb24uIFRoaXMgc2Vl
bXMgdG8gYmUgYW5vdGhlciBxdWVzdGlvbi4gVGhlIGV4aXN0aW5nDQo+Pj4gbG9naWMgZG9lcyBu
b3Qgd29yayBpbiB0aGUgY2FzZSB5b3UgcmFpc2VkLiBJZiB3ZSB3YW50IHRvIG1ha2UgdGhpcw0K
Pj4+IGxvZ2ljIHdvcmssIHdlIG5lZWQgdG8NCj4+Pg0KPj4+IDEuIGluaXRpYWxpemUgcy0+aXFf
bGFzdF9kZXNjX3R5cGUgdG8gYmUgVlREX0lOVl9ERVNDX1dBSVQNCj4+Pg0KPj4+IDIuIHJlc2V0
IHRoaXMgZmllbGQgdG8gYmUgVlREX0lOVl9ERVNDX1dBSVQgd2hlbiBJUSBnZXRzIGRpc2FibGVk
Lg0KPj4NCj4+ICBGcm9tIHRoZSBjb2RlLCBJIHNlZSB3ZSBjYW4gb25seSBkaXNhYmxlIFFJIHdo
ZW4gbGFzdCBkZXNjcmlwdG9yIGlzDQo+PiBXQUlUIGFuZCBJUSBoZWFkPXRhaWwsIGlzIHRoaXMg
ZGVmaW5lZCBpbiBzcGVjPyBJIGRpZG4ndCBmaW5kIGl0Lg0KPg0KPnllcy4gc2VjdGlvbiA2LjUu
MiBoYXMgYmVsb3cgd29yZHM6DQo+DQo+T25jZSBlbmFibGVkLCB0byBkaXNhYmxlIHRoZSBxdWV1
ZWQgaW52YWxpZGF0aW9uIGludGVyZmFjZSwgc29mdHdhcmUgbXVzdDoNCj7igKIgUXVpZXNjZSB0
aGUgaW52YWxpZGF0aW9uIHF1ZXVlLiBUaGUgaW52YWxpZGF0aW9uIHF1ZXVlIGlzIGNvbnNpZGVy
ZWQNCj5xdWllc2NlZCB3aGVuIHRoZSBxdWV1ZSBpcyBlbXB0eSAoaGVhZCBhbmQgdGFpbCByZWdp
c3RlcnMgZXF1YWwpIGFuZCB0aGUNCj5sYXN0IGRlc2NyaXB0b3IgY29tcGxldGVkIGlzIGFuIElu
dmFsaWRhdGlvbiBXYWl0IERlc2NyaXB0b3IgKHdoaWNoDQo+aW5kaWNhdGVzIG5vIGludmFsaWRh
dGlvbiByZXF1ZXN0cyBhcmUgcGVuZGluZyBpbiBoYXJkd2FyZSkuDQo+4oCiIERpc2FibGUgcXVl
dWVkIGludmFsaWRhdGlvbi4gVGhlIHF1ZXVlZCBpbnZhbGlkYXRpb24gaW50ZXJmYWNlIGlzDQo+
ZGlzYWJsZWQgdGhyb3VnaCB0aGUgR2xvYmFsIENvbW1hbmQgUmVnaXN0ZXIuIFdoZW4gZGlzYWJs
ZWQsIGhhcmR3YXJlDQo+cmVzZXRzIHRoZSBJbnZhbGlkYXRpb24gUXVldWUgSGVhZCBSZWdpc3Rl
ciB0byB6ZXJvLCBhbmQgY2xlYXJzIHRoZSBRSUVTDQo+ZmllbGQgaW4gdGhlIEdsb2JhbCBTdGF0
dXMgUmVnaXN0ZXIuDQoNClRoYW5rcyBmb3Igc2hhcmluZy4NCg0KPg0KPlRoYXQgc2FpZCwgSSB0
aGluayB0aGlzIGlzIG1vcmUgbGlrZSBndWlkYW5jZSBmb3Igc29mdHdhcmUsIHJhdGhlciB0aGFu
IGENCj5zdGF0ZSBoYXJkd2FyZSBleHBvc2VzIHRvIGluZGljYXRlIHRoZSBJUSBpcyBxdWllc2Nl
ZCDigJQgdGhlcmUncyBubyByZWdpc3Rlcg0KPmJpdCBmb3IgImxhc3QgY29tcGxldGVkIGRlc2Ny
aXB0b3Igd2FzIGEgd2FpdCBkZXNjcmlwdG9yIiwgc28gaXQncyBvbg0KPnNvZnR3YXJlIHRvIHRy
YWNrIGl0IGlmIGl0IHdhbnRzIHRvIGVuZm9yY2UgdGhpcyBiZWZvcmUgZGlzYWJsaW5nIFFJLg0K
DQpBZ3JlZS4NCg0KPg0KPj4gSSdtIHRoaW5raW5nIGlmIHdlIGNhbiBqdXN0IHJlbW92ZSBpcV9s
YXN0X2Rlc2NfdHlwZT8NCj4NCj5SZW1vdmluZyBpdCBpcyBhbiBvcHRpb24sIGJ1dCBJJ2QgbGVh
biB0b3dhcmRzIGtlZXBpbmcgaXQgYXMgYSBzYWZlIGd1YXJkDQo+aW4gdnRkX3F1ZXVlZF9pbnZf
ZGlzYWJsZV9jaGVjaygpLCB3aXRoIGp1c3QgYSBtaW5vciBmaXggdG8gdXBkYXRlIGl0IGF0DQo+
dGhlIHJpZ2h0IHRpbWUgKGFmdGVyIGNvbXBsZXRpb24sIG5vdCBhZnRlciBmZXRjaCkuIFdlIGNv
dWxkIGFsc28gYWRkIGEgbG9nDQo+dG8gd2FybiB3aGVuIHNvZnR3YXJlIGZhaWxzIHRvIGZvbGxv
dyB0aGUgc3BlYyBndWlkYW5jZS4NCg0KTWFrZSBzZW5zZS4NCg0KVGhhbmtzDQpaaGVuemhvbmcN
Cg==

