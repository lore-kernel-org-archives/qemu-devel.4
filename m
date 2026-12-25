Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEEE606A322
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 20:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=mFdMuDc9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhC6K-0001LR-Mi; Fri, 25 Dec 2026 15:41:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <john@morkel.me>)
 id 1xhBxT-0000TK-5J; Fri, 25 Dec 2026 15:32:11 -0500
Received: from mail-southcentralusazon11022074.outbound.protection.outlook.com
 ([40.93.195.74] helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <john@morkel.me>)
 id 1xhBxR-0002nD-EE; Fri, 25 Dec 2026 15:32:10 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ionSqSLDfFg9qlAslrqhgZzsdvsvTOU5WSyvdQ8GdEXvuYeoijdOgjXF1bFTmlYkUhOvUvWULzGX3Fk/XKn6HsH+3TugUlsd7A+xip81pAXyrtnX9Vic/JY8wiTAKYW/HgH11ucEYzKVcDqtfgufHjw0q42gyZp/doREAY8Q+gWGcz0EZK/8RAuczfy3BEVg1/nrG+M9kHf9g4Jt3gubckVTd0N7XE+qXrUSBXZ90n0I691dRs9nd9TSVpCksZEtWzqSk8XEwQcoGB2F/6KtHoPrzfZFAhqzQhxey+EOaCy7JmsZ9StYdT6F11CpQ4444W6BQ8mftNAabErMl7yyLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CMe7+Zo61zuk/+bGs6uONlL+RhVGmAoUdqbzE/3+ByY=;
 b=oyu0XMlngFUDbNE8VC7T0d2TbQxJQYt0ASvgZd9bKwTKImbj0gbNhIP6XW/khpGyiCpkZKITdQZusYFFVeuxtnZnrk6cR7ExLbNgd0SY8F3sL4MojmkakHVWGNQfctqSAFi/nqkamNfwAMlOuP7YmotOLFL0R7+f1KWjZQlNtRYCOWkOnbRU3Yd6RMFb6rxY8iB2Ymm26YF9kO6PZmYnwX/AJR6CTEU1cdCXdY5LDs5tRkcROWi1kAARnAE9icgsdonvLmp8QpfnTKT1jSC3aa0t+mbJzOkBJu9lqV8soRrBK6UG+WAOXa9pE2fM9ZMwUKd1Y6EzRNExOr+frsM91A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CMe7+Zo61zuk/+bGs6uONlL+RhVGmAoUdqbzE/3+ByY=;
 b=mFdMuDc9kvn6q1Pn5tq5M8jQMbo9ap7a7sX3cnELA3N9IbvzQWlicVZuEzWK+I+JaZ+X3lJ3yTERvWrspiukiyWtCaYwryCw+qzQpl2YhUMWRHR3uRdjV+4eyaWWqUjJhY1Cx+ldglCy33ccWtL+qaYePxArdQnmmDZOwhAB4PFbBofHqXPZn/unV5Z8mSbfFjSnKWhZedLHeCml9IxzWDQvlgFtb/R4TMoQJfXjgbGntXHzpS7G3DLmejZHn1Vk4as+9XECroKDgffAJQvrpe/Xfojq+wc0HDfSjC4Lwx9JAV55GJ8Q4AD5u1oyNOlIqRhCfShX0UGmvzOi9SufdQ==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by DS7PR12MB8321.namprd12.prod.outlook.com (2603:10b6:8:ec::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 20:27:02 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 20:27:02 +0000
From: John Morkel <john@morkel.me>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-rust@nongnu.org" <qemu-rust@nongnu.org>,
 "manos.pitsidianakis@linaro.org" <manos.pitsidianakis@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>, "2319317080@qq.com"
 <2319317080@qq.com>
Subject: [PATCH 0/2] Fix truncated log messages from Rust devices
Thread-Topic: [PATCH 0/2] Fix truncated log messages from Rust devices
Thread-Index: AQHdlK5MzE5GOEPNakafSTZqj1YJCA==
Date: Fri, 25 Dec 2026 20:27:01 +0000
Message-ID: <20261225202655.90090-1-john@morkel.me>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=morkel.me;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB7696:EE_|DS7PR12MB8321:EE_
x-ms-office365-filtering-correlation-id: 6f360e23-298d-48e9-9f07-08df62c56eea
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|39510400006|34096008|376014|586017|261223233116899003|23010399003|366016|1800799024|18002099003|38070700021|10067099003|261022075727099003|261022105027099003|7055299009|261021121427099003|261021123027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|56012099006;
x-microsoft-antispam-message-info: +pB4O6+1gItMkus0HHCmpbnLS6JeE9x5kumG/vOTyDjFIxJxdR7kkRRzzuAHk2wMiqZ+0icTOMo1EYfXaDwWiUdwk1F3SEGvhDQPKIoxpPVfbrc0X5czNQBkNyUHKUsZd059ZnSxGbCtJpkS+Cwukmmfu8tIJ37eKSR3WGnx08EAS0Td+1GlqC126WFYSA0+XmrxYrvpiRFaFqgSjTkZiKvTI3P2BcmYErGkxWq6670r8E/yeukwtY3CS1o25ywF8FM/xpAdrAEcrAJsfZDffXfOSggIY0t623iz639dUAyiL+kViJALmsxbHKdYGBXUvoLUoTSWnFcR07PQTCjGrBvo54ANX9eJOQhKq5HHAnMKsDs1yGTOe6ci+kokJT1VxC2eZXj0CQUYUt2gI99i+FV7zGP62T0BBqad2XeddZJPh0MaRImJSLQlHS444a2pT0AKou02vPfKTUEsrmYJTYrfamX0IKlhKQdQ8HiHheusPiS1eyJfJudv/CcuMnqxwpXwn6dxTMugPbb7HOcvIw+PHOU7PC1we17sET027DyeJX+nIEugZ2NCXxrMrxRYwjmGh/+UsMX1a++V1JplCFGr+VieOck+mQ5NmxUQby/5UMltVt2c04coA1AqP22Rxnf+r+yIkwHLMkdqiCMUGNWei+9geuhKCqXuUxGQCRwlbH2Nf7fzzT5vUBU6hHWTbtgNhqBl/PdUCYG2GBrWlA==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB7696.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(39510400006)(34096008)(376014)(586017)(261223233116899003)(23010399003)(366016)(1800799024)(18002099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(7055299009)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?c2x1K2YwajZERXVHaEpMRktVU3FOV213OWk0dDhQNVBKOUt5WCtqK3c2SFdM?=
 =?utf-8?B?YlNRWHFPSlJxa1YyUmtKeEJlcFhQUVdmbEJTUVVmb2ZaV2llVmU3ZG5Ybmlx?=
 =?utf-8?B?WUphT1pvR0szaEpWb1IzZEZRV2xSSkZOK2FmVTA2T01vdXFCVlF0TXhYV2g4?=
 =?utf-8?B?VDQ1OFRpWWpvaFZQd3ovN0pzYnlSbGwxYVhMZjRJMytsd0FYbTAvNFNKeFU0?=
 =?utf-8?B?UHdTYUdqaXZTRGdPb1hGWC9TaUVhUE90TVAwN1psN0RvczVmaXFrdDNrYVBO?=
 =?utf-8?B?Z2NEVGpYcEpRQ3Z6bkVjUGxoOGVOZDkzSlp1cTFMd3FPTjYvakxnWmNaSHRi?=
 =?utf-8?B?OVJiRGZ3ekhvQmIwdFVaYm82bTZwTlNQU3F3eWZiUHJ2czlkQXdPQThrdmFl?=
 =?utf-8?B?anE5dEJBa3ZOaG1nUWVtR1hKdk4wQW52WEV2VkxWbDZVUXhsUmd3ZUY4Q0ln?=
 =?utf-8?B?N2ZkbUdCLzFreGQyOGkzWUtRTndBWUR3MXNYY3VmeVBzQTFHVSt4QzB6OUtP?=
 =?utf-8?B?TlU5dUlHaGJMYmFyRW1hclhKdkRROWZ3cXRGT2s1OVJBL0krcC9tcWJmSGs1?=
 =?utf-8?B?Ukh3MkhYU2VMRFozN09RM01SVzdMcVhyK2xhYmVlSjNoRkhXbldrcTNtYUlY?=
 =?utf-8?B?QU1uRWRHcUdCaHN5VmE2TWs5MVJuTVV2cE93N0FDUDBJcFNDSWd1d3FkaXp2?=
 =?utf-8?B?V0tENmN3VXU5bHllQlk0ZFBxTENoTEYyUXg3TXdiRXQ4S0ppNWlGeWE4c2NS?=
 =?utf-8?B?SE1NeDZPTFl6b1ZUeEJyUWdNalFaRnFzQUZ0VDJIT3VOUHEyQ21seERsV1hl?=
 =?utf-8?B?K0JqdGpLeDJsZDl0MWtwbUNjQzZScXg2akI0T1B4blU4aytYVm1tWWEzVERL?=
 =?utf-8?B?YWUrQWZiY3dES3hyY2pic3lyUlp2M2xJVG5nbTFLV0s4TldjVGZPTWIrVG1s?=
 =?utf-8?B?SHNPVDdlZEdqcld6bEt6bDVTTlR5aUdUbzBPQXd3S2graEdZdmJJYldYSmJ3?=
 =?utf-8?B?Vy9PY2NUSkNFSXJNT2dOdHh2MUgrVS9DUzBwQTEwU3hUTEI4VGUvYXJLNjhB?=
 =?utf-8?B?V25HT2MzK1d4U0swZ21SQ0NzQkRvRHdzK3RKeVNVSlRWWm5hNE5WejNUdVMx?=
 =?utf-8?B?ZVNqdmloRWFEK0V2a3ZXTjlQcHUzL0M5cUpoR24rVFRETlo0ZWpya3BHSktF?=
 =?utf-8?B?R29zdjNGUkxuUDFBU2NpZjFJU2g0ZkhweWdLVUQwekpLbjYvekFyRFAyNTJt?=
 =?utf-8?B?Zms1YWY5bHJLZi9OK0VTYjFzeWRCYlEzVGRqZzNuU3Y3Zm9tN0M3SG1qOVFX?=
 =?utf-8?B?WWhUWHpQdEY0OWdMNitxV3pGSHNTWklBSlA5dC9Femw5RUtMZFR3MjJNMHFX?=
 =?utf-8?B?aEV4NFI4bXV5Ym5DQ1NwYmNIUUlHTVBNNVNMQXo2Z2JFWFk2S3VRd1lubmQ0?=
 =?utf-8?B?YkJHZTRoMmhjeVJLSmluejhleWV0c2g0SkhtKzZLSzNxdG9lK3BWbkxvdjJY?=
 =?utf-8?B?L3g4Zjdvb1VwamF5d0JzL3dQZDE4aTM2blVoUHlQdzFSeUZ6dkJYYTl5WG5k?=
 =?utf-8?B?TlRJeDA2YitWbEJtMDlpZmVXLzI5ZXUrdEloUm95T21iKzdaUnduVmtLR0hm?=
 =?utf-8?B?MXJNN3ZEQ0hmcmN5ZHNPRFRkdThTQ3ZzTjJ0T3BSLy9VYTc2N1ZNdVNJNGRO?=
 =?utf-8?B?bUl4Z3pRei9sdFY1SElMSXpnVWtESmtrU3QxZzFHRThrU2NITm56OHZrSi8y?=
 =?utf-8?B?dnNOK1pQZmJ4T1pIMDg3eDROZXRacHlaWEtrVi9UcFNnaEJuVVlsWUpEV29w?=
 =?utf-8?B?cTJZTklVWVZERmY0YVYzQjNZS1ZGTnI0VjNiTlA3Zm9LQXFRMzVjc2lmck5V?=
 =?utf-8?B?RUdwbG5aZStTeHV2ZXFWbVBQd3F2WVlkeEhvREdTT0VoUTFXaXcyMm5wamts?=
 =?utf-8?B?YWY2SUt4eTlQQ1R1YjZUdTdWWUswU3FGdFZKMXZtZkk4OWNMcGJqWHhmYzla?=
 =?utf-8?B?SU1DNFlDVE11NmJnY3JkYVVZandyeVQ2bWMxYnJJU1NHU2NZMENsL2JDbDMr?=
 =?utf-8?B?ci8xK3pocTBXblh1UWg1M0xoOFVJNEEzTWs1c2hDeGJOU0lZYWNiKzBhY0or?=
 =?utf-8?B?WE1BTlFmYmdGRDdpU0VXR1hkelpqQjd5bHE2T0d6bUFJT0UwdjU3Z1laeWxw?=
 =?utf-8?B?cnVnQlcwblRVNW1pZE1ZK2pqNVFZRm5uUGdhaThNT0xOUm1iR2R4ZmVaM2lp?=
 =?utf-8?Q?FmcWOYws+sdpGCUsOBqSXHKvp2oonOrNk7pDmKh9p8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: morkel.me
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB7696.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f360e23-298d-48e9-9f07-08df62c56eea
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 20:27:01.8485 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hWL9o/fBG/dN0RiB6IJhpDDmeSoH1MQJi51LbCW9pji9cK6Kj2jYU7wSlMR14LHU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8321
Received-SPF: pass client-ip=40.93.195.74; envelope-from=john@morkel.me;
 helo=SN4PR2101CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGV5CgpJIHJhbiBpbnRvIHRoaXMgd2hpbGUgcG9ydGluZyBhbiBvdXQtb2YtdHJlZSBtb2RlbCBv
ZiBhbiBJMkMgY29udHJvbGxlcgphbmQgbGFzZXIgZHJpdmVyIGZyb20gQyB0byBSdXN0LiBJbiBt
eSBidWlsZCwgbG9nX21hc2tfbG4hKCkgcHJpbnRlZApvbmx5IHRoZSB0ZXh0IGJlZm9yZSB0aGUg
Zmlyc3QgdmFsdWUsIHdpdGhvdXQgYSB0cmFpbGluZyBuZXdsaW5lLgoKSSByZXByb2R1Y2VkIHRo
aXMgb24gbWFzdGVyIHdpdGggUUVNVSdzIG93biBQTDAxMSBVQVJULiBJIHRoZW4gY2FtZQphY3Jv
c3MgaXNzdWUgIzQwNjUgWzFdLCByZXBvcnRlZCBpbiBKdWx5IHVzaW5nIHRoZSBzYW1lIFVBUlQu
CgpDTW9tZW50cyBwb3N0ZWQgYSBmaXggZm9yIHRoZSB0cnVuY2F0aW9uIGluIEF1Z3VzdCBbMl0u
IFRoaXMgc2VyaWVzCmFsc28gY29ycmVjdHMgdGhlIGVycm9yIGNoZWNrIGluIHJ1c3RfZndyaXRl
KCkgYW5kIGFkZHMgYSByZWdyZXNzaW9uCnRlc3QgZm9yIExvZ0d1YXJkOjpsb2dfZm10KCkgYW5k
IGxvZ19tYXNrX2xuISgpLgoKSSd2ZSBpbmNsdWRlZCBhIHJlZ3Jlc3Npb24gdGVzdCB0aGF0IGZh
aWxzIG9uIG1hc3RlciwgYnV0IHBhc3NlcyB3aXRoCnRoaXMgZml4LgoKSm9obgoKWzFdIGh0dHBz
Oi8vZ2l0bGFiLmNvbS9xZW11LXByb2plY3QvcWVtdS8tL2lzc3Vlcy80MDY1ClsyXSBodHRwczov
L2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL3FlbXUtZGV2ZWwvMjAyNi0wOC9tc2cwNDI1MC5o
dG1sCgpKb2huIE1vcmtlbCAoMik6CiAgdXRpbC9sb2c6IGZpeCB0cnVuY2F0ZWQgbG9nIG1lc3Nh
Z2VzIGZyb20gUnVzdCBjb2RlCiAgcnVzdC91dGlsOiB0ZXN0IGxvZyBtZXNzYWdlcyB0aGF0IG5l
ZWQgbXVsdGlwbGUgd3JpdGVzCgogcnVzdC9iaW5kaW5ncy9od2NvcmUtc3lzL2xpYi5ycyAgfCAg
MiArLQogcnVzdC9iaW5kaW5ncy9zeXN0ZW0tc3lzL2xpYi5ycyAgfCAgMiArLQogcnVzdC9iaW5k
aW5ncy91dGlsLXN5cy93cmFwcGVyLmggfCAgMSArCiBydXN0L3V0aWwvc3JjL2xvZy5ycyAgICAg
ICAgICAgICB8IDc1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiB1dGlsL2xvZy5j
ICAgICAgICAgICAgICAgICAgICAgICB8IDExICsrKy0tCiA1IGZpbGVzIGNoYW5nZWQsIDg1IGlu
c2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgoKYmFzZS1jb21taXQ6IDA5NmIwNjg3ZTYwOGQ4
YjI5ZmIxNjc2OGFmMjdjNDZiYjRhNDRkYTEKLS0gCjIuNTQuMCAoQXBwbGUgR2l0LTE1NykKCg==

