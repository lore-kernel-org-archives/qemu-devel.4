Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A5C606A320
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 20:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=PSy7K5Ap
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhC6J-0001Km-BB; Fri, 25 Dec 2026 15:41:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <john@morkel.me>)
 id 1xhBtM-0008Sb-8R; Fri, 25 Dec 2026 15:27:56 -0500
Received: from mail-eastusazlp17011000f.outbound.protection.outlook.com
 ([2a01:111:f403:c100::f] helo=BL2PR02CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <john@morkel.me>)
 id 1xhBtK-0000OH-02; Fri, 25 Dec 2026 15:27:56 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RqpihuDCgi9hPjneDUsxUM6KoO9enFR5uiEXUBLmQ0jnVkAwRs150IMDSNJpCsCkvQsg/zhl8ktQnVvts+t47Q+plAd0kpjz6+eZsUsLHFi7Mx52eKIgBn6ulDd+Jn9diaHfuzu/xtpGMMbTZJHnDn5NjurXW34GZILH+QjajMRY3CEDRQUhTUnvvUrksSmHMLYStsKmI1jPonEaK0+KpSvjLabcWpH35mDWkTgE0N0rx4qQGWPCq7w+Fe2JEO66mF1OmThb3eI3xz5JP9R3MArM8q/LPONeQBDgAaUxkkVIZbuycqxM61W28zLTmp99uB/iQ1USx/FydSoqTSz1vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tn7V0JHk1hV57WqAjZjVnawf9+QvWP7UZOavOeWwczI=;
 b=quzePW2TTjmuPSsVbF0MgBCUY1Ettr7XHDaG6Ea/0/EODikNWR+lr4ucFa+QHwT2AO0dfuJSLCdlsj3rkYwmPNtugKKRKXqskdCdKdord4iaUUJDhrpM8WaYme45mqmOko6Eg4DkOrS74Yzew7pmBrclIcd6DyLMm9UVUeAa38JmIL+vPUbG29OoCrSfTIDaLxJ0HQ5G4vKbTWJHTp7RoTRtpCMxHAZZmzhB2CrLkC/Yl941WLRcb9PJRGZRLmRcyZNvM4DjJh6wQf/lDeuDf9TWSsuBNMAF8Y+EA1hobfwvHsW0fZMOGZIH7GBGQb1ebdSCSXnL9faEl9C6DRsrMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tn7V0JHk1hV57WqAjZjVnawf9+QvWP7UZOavOeWwczI=;
 b=PSy7K5ApkYbcJw6QAOTqvSTX1+mumcZhAgw1QWixsxR9ac9mVA5rdsSZPcCdh/neSJfHr4vKw1FPVPMPvWpgA2Sv5/Z7osWp9nYu8dgzGKt+t797k/9t/xCNGjihLTuZwzRSa0moFW2ovWVVhi2JFDcrRZ12iIlLecpC8sfnRoDZkQlDCZmKOfq+NeGBBAR+7GHxSLT98GMfi44Ul8TN/sMDUqCJMj82KHbcpYsBt8LrLJHZzSFN1FK/P/elPYW6vVNdqrZIRvNM45dKb7BuiMr0ae6eqdzyjz6HNBjIn/okJ9hUs2xo6SupWR97jGfW0CTRSNS5RputOEMVceGHTg==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by DS7PR12MB8321.namprd12.prod.outlook.com (2603:10b6:8:ec::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 20:27:20 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 20:27:20 +0000
From: John Morkel <john@morkel.me>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-rust@nongnu.org" <qemu-rust@nongnu.org>,
 "manos.pitsidianakis@linaro.org" <manos.pitsidianakis@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>, "2319317080@qq.com"
 <2319317080@qq.com>, "qemu-stable@nongnu.org" <qemu-stable@nongnu.org>
Subject: [PATCH 1/2] util/log: fix truncated log messages from Rust code
Thread-Topic: [PATCH 1/2] util/log: fix truncated log messages from Rust code
Thread-Index: AQHdlK5XFVXMGUCNfka9+ZYEJ+voVg==
Date: Fri, 25 Dec 2026 20:27:20 +0000
Message-ID: <20261225202655.90090-2-john@morkel.me>
References: <20261225202655.90090-1-john@morkel.me>
In-Reply-To: <20261225202655.90090-1-john@morkel.me>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=morkel.me;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB7696:EE_|DS7PR12MB8321:EE_
x-ms-office365-filtering-correlation-id: b3bcc428-b9ef-4eb0-a8da-08df62c57a12
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|39510400006|34096008|376014|586017|261223233116899003|23010399003|366016|1800799024|22082099003|18002099003|38070700021|10067099003|261022105027099003|7055299009|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|5023799004|56012099006|3023799007;
x-microsoft-antispam-message-info: 6Mm8VoGA20Fke9NBfwkaDpJxLZp4Zg0ynw8/sjUXtlikLrl55t8aGs73Sy/OZ75sbpb8wO22Nwb2wATduJx1iUutvgogB5cOyyMrWvC+emaIIJReKIm+HB4CsksyDSgmfYmRbhTc8SB97PykH+RTAbNFNBfutZOf1JIMR3e09cgwIcsBoUO4dYOxQ7Ss2Wd6tM1TAERomwokXczLX29+tRBZL9Q5bFMsfMrk7zELpLGghuBjLe3e33drPqEZFmqB6PivBZKtYSrlBY6/DoaUDAlqsQFejIV8vGx5T2AH+xYJFUKUmjKNucunFzxlaJyDK6llqqFlxwZ0DWGJZHh18ZrRtBwUKcrwGfTrIno40mAFV8w+Ql4el6WazKSlFtxs3iPQtBW0WZt5SBXQwKT1l9jFjr4Po4/kntyASaWE/qyQMavAcF95kLvXEtjmOIn+mxn+P7QLv+mDqmTzsNZ5xvQxQptxnfdSwsqhjtzojmWeVnyQ7LTm0fM/7+xJ16j3ff9UTRTeZJS7TJx6PUpiiSEZy7Rmm/OMtJKzkaQiq3TlUJJJB3Ik3oCOLrkkgz42nSWCN+tE+rfcrzS6rrfdTe6NHGeoEeJq0mOFBELP/ZIlQtN2DnRQUuM/Ej9uJYucveQQoNZISa9TaJ/J6yNesCQcoN3bHTHKddCFe4a9RPzuYlzy5iV031vmSBnqRJa1DF5XjWXNlFI7fC1dMXeC/mzdxdUuxmOe3tEV59O2ElfOq6TAXnimjy28Nb/Xqc9B
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB7696.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(39510400006)(34096008)(376014)(586017)(261223233116899003)(23010399003)(366016)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(7055299009)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cGdDaFpOM2R2QVJ6bjQ5TUdRU1ROOFRDbG13cEJkZElOTUZ4NjY3QUZPUThL?=
 =?utf-8?B?NHNtS0o5REJ6bGpZODlTczRoL1JOcEgyc2hoekN4RWtoL0M4Z3F2aDdmMThr?=
 =?utf-8?B?Q3RVRzdrUERZd2FkNmU1RU9qeWl4UGc0dStIMDhrZjY3Zzd3eldOZ2w2UHB0?=
 =?utf-8?B?cXBBWXpYZ2QyWWdzQUFnd3dCSytMSGZ4UWgreGNUdTltUHlKYTE4cHlaLysr?=
 =?utf-8?B?aUx3dThjbUZBaGM3SkVkOVVIV01VMDJrZnp1WFB2VGFqWlRBaDh6RHpWc0Jy?=
 =?utf-8?B?ZFlBWGtiY09URXd5OUJBM20rT2RVdk5OT3ZqSzhyQTAzMGd2VThYdXNBMm9M?=
 =?utf-8?B?RUtjRGpWdXhsZnprRWxIWTI5TGMwd3ZKRHk1NWJRODFvNVplcWtKK2szejBo?=
 =?utf-8?B?VzlxMk5yTnZkTG12ZlVYYndNbjd2MXZNcXIxdUhLWnN4MGJ6aFQ5ekZJZ0o4?=
 =?utf-8?B?c0g5Rlc3YmpaTHFWb2FIQVR0eWNPSjlKbDJ3Y2tpZGJyNTlBSzBmQkxKMFFM?=
 =?utf-8?B?UE5yQ0pUN0xLL1oxd2Y0eldKMnQ5R0l0SGw2bVRmczQzZGI5YkhTbHRkZTY4?=
 =?utf-8?B?WmtRZktNMVVLMTV1bThZTlY0SHFkWnhoWUF2amoyeVFvdjRUam1OaGY1azZl?=
 =?utf-8?B?V3VpYWxBTURNRzQ1dTRIZUZFbm9pMktaVlNyZGUvVW5zd0lyUnF2SEV1Rjhm?=
 =?utf-8?B?R1o2WjJCSVZwczcxNzVEWE9raU5Ga3ZpWWlZdW1LNmN2SGdON2d4VVNiN2FT?=
 =?utf-8?B?NE5PVjd4S3VDMjFPZ2F6bTZWZzN5bmlCSlB2U25hbDhVS1N4VGo3Y0pFQ0RR?=
 =?utf-8?B?SkF2WTVLMmxGcXhoeU0rb2Zra3NPL3VUYWRmZmtZWjkrUkdIQmNQUGl2NHpm?=
 =?utf-8?B?K2d1TlRlcmlGc2ltdVArQkZJcGFzK21lMXNXaU9RdU85ZEhBbHNNQWpLaGZv?=
 =?utf-8?B?L09tMnRqcnBRczhoc09PeUxmbi94Nnp6OXhRNHpsNGRnV1VXWTQ1WFkrRkJi?=
 =?utf-8?B?NjhQT0xNRU4rOVErUlltcmRybTN6b09xQ1AyK3pwWmRwbmRGVDRCQmR6Zmha?=
 =?utf-8?B?Y0pSRStyU015bFc1ZGVvVUlQN1p0cjZ4aW0wSUNwRUx0MWIwWm8rTEU1enJ2?=
 =?utf-8?B?YWM1MFU1dERyZ1UxYjFUT1lrc2V1OUxYSjJwZ0U0REpPTjhPdy9yMFBNM2pv?=
 =?utf-8?B?YW10N0pTZHg4L3lHV3N1TnNWaHJPQ05lejlHak5vZXlPUlNEd25KeTNzeHNq?=
 =?utf-8?B?YXB6UnZ0R00zMDhoLzdteUF4ZTlKUFRYTDRRS2J5VnVBelRaTkV6ZzVxcVBB?=
 =?utf-8?B?M3FUcVFpeFlISGVTVVppWUNMdWdPeUJwYWNCcHVuMUZGTG5aam9sY0NhcEgw?=
 =?utf-8?B?enBuMExoYUlRVU8xZ3ZZeUNmc2ZwTjJqV29BSjdsZWJ5azRNVEMrWjYvZTYw?=
 =?utf-8?B?UDBWWHlubWtubXZZbnlsTWlrWm5QUnZRNGdyZzhEZERwYndGcndIK2VJVWVM?=
 =?utf-8?B?Y3c2cXc5WkM0cDd2emRYdHlVZnFxQnpOb05jbXgzTkVXa1hldGRva0JtUHNl?=
 =?utf-8?B?WU1QOTczTzFWOFVXM0ViVFI4bWpaOHEwcjAwNDE4RXMrRCs3WE9DVDQxRjVG?=
 =?utf-8?B?UHlwb0E0NE5Ybk5uSjZwS1krUHI5K2NkMnh0dVJOYnNaejI4bFJOelJsL1Ry?=
 =?utf-8?B?SHBZZGdXaVM0Snp3ZWc3MVNzUS9BNzI4MkFuajJaOXBDVmRsaThBOXNOL1lt?=
 =?utf-8?B?NEhFUTlwT1U5QTQ3ei95YmxLUWgzM2x6b1lmQzM0aXpidElKWWZKOU1qQVNq?=
 =?utf-8?B?eGxSektVemJ3TC9tdUVtYXRVUm1jOHdwTStQb3dkMktuNm9qWmxyZm1admF6?=
 =?utf-8?B?K2p6WUV0SGo4bFFkVGhKNTM0aWhUUktTanRTZURQaG0vY1plSmhiMXJ4YnpT?=
 =?utf-8?B?RjJxOXF3WXBzZyt3R0JVdEthamRBVGwxd0RTMHREZ1VSa1MvUTBiL0s4RmhL?=
 =?utf-8?B?eWtuak1tRmZlczR3dlBpSjQ4YjVUbHVkT3B6ck96bkJyRis5Y2VhVXpCdTJr?=
 =?utf-8?B?NHdHMlFBZzJkbGt6MWNSNjEvMmxrVFpUeWtidFRUaCsvZzJ0d3lkZWd6bXUv?=
 =?utf-8?B?ZFRQSTdCMUdZNGlaQmkwanNrZk9ldHVQN2VMellOSyt2NEdGeE9xYnFkdFdj?=
 =?utf-8?B?Wkc4aDBpWXk3K3djMkM1azZveTBYN2VwQ0h1NWtEb1dzVTgwb3JHUXBMRWJn?=
 =?utf-8?B?YnpKZEphVm9zbWp1VmVwSjJkM1ZRL2EwTnllVmwwdmdJc1l5RnZBaEROWllm?=
 =?utf-8?Q?RgFkJ1rkp/tK+CLjfy?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: morkel.me
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB7696.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3bcc428-b9ef-4eb0-a8da-08df62c57a12
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 20:27:20.5492 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qDcGz2mpFjetEBgPJ7qJT0nVpETFOlbtlFraorxRI7WS8R0N9QOjh4LE5H+zCkDt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8321
Received-SPF: pass client-ip=2a01:111:f403:c100::f;
 envelope-from=john@morkel.me;
 helo=BL2PR02CU003.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 25 Dec 2026 15:41:17 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TG9nIG1lc3NhZ2VzIGZyb20gUnVzdCBjb2RlIGNhbiBiZSB0cnVuY2F0ZWQgd2hlbiBmb3JtYXR0
aW5nIHRoZW0KcmVxdWlyZXMgbW9yZSB0aGFuIG9uZSBjYWxsIHRvIHdyaXRlKCkuIEZvciBleGFt
cGxlLCB3cml0aW5nIHRvIGFuCmludmFsaWQgUEwwMTEgb2Zmc2V0IGxvZ3MKCiAgUEwwMTFTdGF0
ZTo6d3JpdGU6IEJhZCBvZmZzZXQKCmluc3RlYWQgb2YKCiAgUEwwMTFTdGF0ZTo6d3JpdGU6IEJh
ZCBvZmZzZXQgMjU2IHZhbHVlIDMwNTQxOTg5NgoKTG9nR3VhcmQ6OmxvZ19mbXQoKSB1c2VzIHdy
aXRlX2ZtdCgpLCB3aGljaCBjYW4gY2FsbCB3cml0ZSgpIHNlcGFyYXRlbHkKZm9yIHRoZSBsaXRl
cmFsIHRleHQgYW5kIGVhY2ggZm9ybWF0dGVkIGFyZ3VtZW50LiBydXN0X2Z3cml0ZSgpIHJldHVy
bnMgMApvbiBzdWNjZXNzLCB3aGljaCBpbzo6V3JpdGUgdGFrZXMgdG8gbWVhbiB0aGF0IG5vdGhp
bmcgd2FzIHdyaXR0ZW4sIHNvCnRoZSByZXN0IG9mIHRoZSBtZXNzYWdlIGlzIGRyb3BwZWQuCgpU
aGlzIGNoYW5nZSByZXR1cm5zIHRoZSBudW1iZXIgb2YgaXRlbXMgd3JpdHRlbiwgYW5kIC1lcnJu
byBvbmx5IGlmIHRoZXJlCndlcmUgbm9uZS4gVGhlIGV4aXN0aW5nIGNoZWNrIG1pc3NlcyB3cml0
ZSBlcnJvcnMgYmVjYXVzZSBmd3JpdGUoKSBkb2VzIG5vdApyZXR1cm4gYSBuZWdhdGl2ZSB2YWx1
ZSBvbiBmYWlsdXJlLgoKRml4ZXM6IGVkN2Y2ZGEyODJlMiAoInJ1c3QvcWVtdS1hcGk6IGxvZzog
aW1wbGVtZW50IGlvOjpXcml0ZSIpClJlc29sdmVzOiBodHRwczovL2dpdGxhYi5jb20vcWVtdS1w
cm9qZWN0L3FlbXUvLS9pc3N1ZXMvNDA2NQpDYzogcWVtdS1zdGFibGVAbm9uZ251Lm9yZwpBSS11
c2VkLWZvcjogY29kZQpTaWduZWQtb2ZmLWJ5OiBKb2huIE1vcmtlbCA8am9obkBtb3JrZWwubWU+
Ci0tLQogdXRpbC9sb2cuYyB8IDExICsrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNl
cnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvbG9nLmMgYi91dGls
L2xvZy5jCmluZGV4IDdjZmZiYzFiZjguLmZlNmM0MzRhY2YgMTAwNjQ0Ci0tLSBhL3V0aWwvbG9n
LmMKKysrIGIvdXRpbC9sb2cuYwpAQCAtNTg5LDEwICs1ODksMTMgQEAgdm9pZCBxZW11X3ByaW50
X2xvZ191c2FnZShGSUxFICpmKQogc3NpemVfdCBydXN0X2Z3cml0ZShjb25zdCB2b2lkICpwdHIs
IHNpemVfdCBzaXplLCBzaXplX3Qgbm1lbWIsIEZJTEUgKnN0cmVhbSkKIHsKICAgICAvKgotICAg
ICAqIFNhbWUgYXMgZndyaXRlLCBidXQgcmV0dXJuIC1lcnJubyBiZWNhdXNlIFJ1c3QgbGliYyBk
b2VzIG5vdCBwcm92aWRlCi0gICAgICogcG9ydGFibGUgYWNjZXNzIHRvIGVycm5vLiA6KAorICAg
ICAqIFNhbWUgYXMgZndyaXRlLCBidXQgcmV0dXJuIC1lcnJubyBpZiBub3RoaW5nIGNvdWxkIGJl
IHdyaXR0ZW4sIGJlY2F1c2UKKyAgICAgKiBSdXN0IGxpYmMgZG9lcyBub3QgcHJvdmlkZSBwb3J0
YWJsZSBhY2Nlc3MgdG8gZXJybm8uIDooCiAgICAgICovCi0gICAgaW50IHJldCA9IGZ3cml0ZShw
dHIsIHNpemUsIG5tZW1iLCBzdHJlYW0pOwotICAgIHJldHVybiByZXQgPCAwID8gLWVycm5vIDog
MDsKKyAgICBzaXplX3QgcmV0ID0gZndyaXRlKHB0ciwgc2l6ZSwgbm1lbWIsIHN0cmVhbSk7Cisg
ICAgaWYgKHJldCA9PSAwICYmIG5tZW1iID4gMCkgeworICAgICAgICByZXR1cm4gLWVycm5vOwor
ICAgIH0KKyAgICByZXR1cm4gcmV0OwogfQogI2VuZGlmCi0tIAoyLjU0LjAgKEFwcGxlIEdpdC0x
NTcpCgo=

