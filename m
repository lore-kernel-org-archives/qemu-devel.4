Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACF1606A321
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 20:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=cl2bj5Bi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhC6J-0001Kl-9e; Fri, 25 Dec 2026 15:41:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <john@morkel.me>)
 id 1xhBtO-0008Su-Iy; Fri, 25 Dec 2026 15:27:59 -0500
Received: from mail-eastusazlp17011000f.outbound.protection.outlook.com
 ([2a01:111:f403:c100::f] helo=BL2PR02CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <john@morkel.me>)
 id 1xhBtM-0000OH-O6; Fri, 25 Dec 2026 15:27:58 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FkQQEEfEHJ7P8LdA1zd4jtmMBu9y7agANQ0sow9IYdwXUki+/WI6FL0vHrnUmV3LGn9ql6Wg5ffQHrsld6Z7jfV7romaUEAqHmINXRSRUy++7vynziwM0dWVYSzt1ibBpBeXKMQluN4Het6rdImog8/4KNFrz5MxQoAfd3aOz4IR+Lvc3yFeihTP+FznbTI+7IE6cDcecZaqkN60ZSdCQFgdWuHRd/dX2cJ3M9rHwoInRM1IqlDAvFttexoc87CUBQ/n0FLJJYHfO2qJCfATT5jCMvSq/wufXnpy3m8wxsR/6RRmfMt9n8TMuDc8LFZZbg1+LZ33QzDKPvkqXMjsYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U02KF3b5aCKTPmfC/F4VssKCVWWiPanadE3KaTBNY4Q=;
 b=Hb1RCBVJY4EWE6POIj43833HyNW1/QFFYIVPtVV48gRUVjuBDs3HeyrEVkkXWxNqTwZlLK2u6zkWyOz2JljMBqWPoBwYzYm2c/TTTo3eUhMvYR2I5g6H2rhpck+8CVq55N2leGT5g2/wVC+TpTFRYkW64onThQO8Orr0b8LvxaqB1W8RiK4DaK/ZxVPsR9MYtvqtpKjUwm1OVraPttHLdQYnvDr7T4LMb7F0g2ZC9UFt4IB80K5DPW+2toWuLjMNob9UMv8bynWQdfTFfvM0ot1YlQWCcYhB7S4Rm53YBpobAMbmuFXH4TOo+Vz4yUuK8zseYL1QLTAJBARXV76Whw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U02KF3b5aCKTPmfC/F4VssKCVWWiPanadE3KaTBNY4Q=;
 b=cl2bj5BiHx4WX0C867OC24euWVaQd3mg+AemWi/F1TFeTkUYqtHyIDocx5wCbCswSHAyVxokF3eCd8wLoafcrGrq39Qx7NT7Dibch0MFLCxLAdjh5AR+l8uj1dIISV2KU04J4mNdor20saM3uQFPUVgslMRQv3GUvIs7qPuX9tTds/uqJL1akDLIHgZe2TjTJ77WPqfh/sY2sA/P61gmZv9t/sWGa0vi2583AapEIMesFiSx+jp3/B5tpWwWDAKwprwiAVxXTeiI0gFOeOSzIpFC6YZWENZ70rT+TbeJkOs/beXjLbIIWAnVh4xe8gLZyoeEkx9neKxdxHbiPpH/3A==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by DS7PR12MB8321.namprd12.prod.outlook.com (2603:10b6:8:ec::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 20:27:24 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 20:27:24 +0000
From: John Morkel <john@morkel.me>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-rust@nongnu.org" <qemu-rust@nongnu.org>,
 "manos.pitsidianakis@linaro.org" <manos.pitsidianakis@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>, "2319317080@qq.com"
 <2319317080@qq.com>
Subject: [PATCH 2/2] rust/util: test log messages that need multiple writes
Thread-Topic: [PATCH 2/2] rust/util: test log messages that need multiple
 writes
Thread-Index: AQHdlK5ZSoiZkQxODE6R1rnwyijBFQ==
Date: Fri, 25 Dec 2026 20:27:24 +0000
Message-ID: <20261225202655.90090-3-john@morkel.me>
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
x-ms-office365-filtering-correlation-id: 111ced99-ef95-46c7-bb11-08df62c57c2e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|39510400006|34096008|376014|586017|261223233116899003|23010399003|366016|1800799024|22082099003|18002099003|38070700021|10067099003|261022075727099003|260925021311599003|260925021911599003|260925022911599003|261022105027099003|7055299009|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|5023799004|56012099006|3023799007;
x-microsoft-antispam-message-info: lmQBe2+jcfrvWqZJlWjsQk90AVxJPnNP0bJY0UHQl8L7Q8CCVw+Kv9oy6eSrN/lJE+8Pyd/ejBAUG1+d4QA+pOROVbwwXggBMx0+Y3n8zgo0mGzhC3ksYo2qzYmMhLzRyi95KQ/TLz842sXlkg0LaPjCV8t7T2G54Res1T2WEjIhz4RU7BXBx/Se54zZAbhX9O1uXdTGWjO919/wIOKbRyo/WJJ/RUluGbWsSGT9tPvnqi/x/xhjkJw5ITNO+q6EdVkijiETqZSq+s3xJm5go5/0WfOrNYT9olYE3iUrdZK9j7dZPc6xzwD9qYTbkTR7+e2GtbMK8VSSlQbkuCb9ur0SeL0Vp3NUvyyXXnZcpARNQ1QlJRZZWtwqm9oupJ1DwpHdCM5xypr0mCR3KvqRuiQI97xHdzlsal45t6ctpm29nml+qFQqFIds5qtult2ivBmesTsDQ1wMeVGpPfRej9cA+dXyWGOL3n73Op+RXqPmk7vRZDqcMsFNHIsLVgPMg77zmdMVgTMhOGIGXbzcssf4MeKZHWIu4aLz+xJlc7nvj8DQET9MuGtz3cLxVY+yXpiwJNFSz5S2Di0QjNjK7ON8BlmDCFDZxMRlX7TOnzZ1wyUFr9hK83n+woK4vVd1YJAdL5snpLi+568a9OZWMNSrj6nolcAFpOcPELuKgPoSWE4baaF7oW5w1zR7jLpatPWh9FZAGFWzaxk8ZiBc+Gv1gGqtTakO+Sv/D1FZaOijdegTYzY2htKz9FIilUHa
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB7696.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(39510400006)(34096008)(376014)(586017)(261223233116899003)(23010399003)(366016)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022105027099003)(7055299009)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SzJpaStkSis0bnducldCTlpOZWF3QVZ0djJMSjVHOHJuZmtMRjNMN09Rd1Qv?=
 =?utf-8?B?Yjc5N3pMamFrNlFkOElkd3hYVU92a09ZSzlPdEpzd0gvUjIva3M0WEt6YmUy?=
 =?utf-8?B?SXpIVEZuckt1WVhId3d1WWZpQ2FwSW5HcHBrdjcvZ1l1TVVlK1hvams0d0Vs?=
 =?utf-8?B?NkN2OW4yZ3dBYVM5eGU3WGNqbDNEVTVHU2tDdDVldGNSWW9yM2prM1lGZ2lm?=
 =?utf-8?B?dkVHbGIvcjJTMWdRK0dtUkVWSWlVYThCTDcrUjk0YlpKMWo0KzcxeXcyRldy?=
 =?utf-8?B?U3hjNG1GTE83eEE1RHl5eEpwL3crUXdibS9ueHRUTTE4OTBzVzFwSkFJa1dm?=
 =?utf-8?B?Mlg0d1hidjNEc3RmdzhZMjcrRmJ0eWdhV2lLN0JWYmdvbnRlR2N1amhrT2Ja?=
 =?utf-8?B?TjBCbE9qN1JRS3JGNVRIRlUxeW4vcDdlVDJLUWJKcVlPUG5ZL3NoZ21pTk9I?=
 =?utf-8?B?SWp0aTNLYUJXUlNrQmdRQXJpVG83WUpPNFdWdmx2dGtVWGo5R1ViS1lxcDFG?=
 =?utf-8?B?YU1ZamR5UmxhdUY1WkkvYmU1czAzT0cveTJibERuc1pzcVpZbHZ5eUdWY1Y2?=
 =?utf-8?B?UEVXVjR1OEU3MjN3Wjc1NTRrVnZ3STVOSVd1bHZUQXk1NFdBZzdDekt3Z2dq?=
 =?utf-8?B?YTdSZFZiV1NqYnVzVytCMENjSGpPU2ZtOUlUR1RyZWUyWHFUU2dJNTlya29Z?=
 =?utf-8?B?TU5HOTlTNlFCd3J5T0h0YXIxS3gwSTFFc2dxalFickg0ZVJGSGJLRkVFMERw?=
 =?utf-8?B?QWJPbFNNTmUzUlZSZlVzeXd2MDNEbWxpOElIQ3dQNnY4ckhsSCtHZWNRYnpm?=
 =?utf-8?B?Uk1JRWlBamlDalNsK2FISEZiRWpFWlkrQXNBZWlaYjBGZUVYREUxQWlMckg5?=
 =?utf-8?B?Vzd5T0kweXhKTXR6MFArcVNyeFBaUU50UGMxT3lJTGs5NnhBcFJEUW9SM3Z0?=
 =?utf-8?B?ZnFEUlMzdUU5REJiSjkzeHNTa2JGQTZqRCszNUZOMWtwcmd5ak9Hakc0S0FH?=
 =?utf-8?B?aG5ZQjF0OWJpaGNPaUY5dkU1RUYxanBmbUt6MGFtNGR6ZDN3ZVZ3SXJMbU11?=
 =?utf-8?B?NElXVlA3RzN3NnBxWkxCS3hZWTBZd2MwOFJUNWkycFZhUkp5UWpjYTdjTHFl?=
 =?utf-8?B?bEJOc1hlUVFOTDkvWERpaUdFMjdINFgxN0E2eUpnVkVHNFZibzg5MHZzNTU1?=
 =?utf-8?B?eFJnNXR5WlRnT3VxN29ZaldkZ1ZsczRFUENsbnFYRjJGWW1LRm5lc2Q0V3lr?=
 =?utf-8?B?WURkbFVaK0Y2OVNZOEpndWMwMVVGWlh6TS8vbVVVTlppREJabmlDN3JkcFJh?=
 =?utf-8?B?WXY4VlVBV3NyL2dXWlRYS3NNZHJicGtJQ3FzYVM1MWF1N1BKeUptem9wYysv?=
 =?utf-8?B?a1RJQW1XRVpXeUlpNmVFWG1KSkxHa09JQU9BSGpnRXFpMWorQkE1b09aNXFF?=
 =?utf-8?B?dnk1UENjTnY4WEJKRi9yNkFFcE5JdTQvVDdTbUdPSDYzeXlwaHRmKzJIZVIw?=
 =?utf-8?B?WVJLVHYyckRBbm5CWHpBVlBPaGs5VkRFYllOejhWYkwxc01ab2VzTzh6U0ZC?=
 =?utf-8?B?Umlra2FkZ2E4YzExbXRZd1FGS05vc0xtSFRsRlpxZlI0bmVKNFVVSzZ1UC9B?=
 =?utf-8?B?clJFSndRSksxN2J2M2lTa2NLTkZYcWZ4K0VmamtwSmc3T1djQXhZSnh3dFB4?=
 =?utf-8?B?L29HTC9INmNVS0wvN3I4OUhqemJic3VVUUNjQ1NyRkRTcERIR0UzdTRwejg0?=
 =?utf-8?B?NC85cCtHenNyWTErcEpUVXZSWCtRSXpuRkk4bGNsNitWa3YzN3AxaUt4T3U5?=
 =?utf-8?B?UXRUeEoyd1VqSGRXbCszYzBXZDJpd0xxVWo4cGxtSndzMURjWTliQVBoRkNZ?=
 =?utf-8?B?aGJNNlErRkdDQWdzajVOVDRJWW5lNFphOU9UUmpZaXA5ZGV1UXlUaWRQVGJF?=
 =?utf-8?B?dXpFaEdnSXk1cUd5L1FwdzcrNXcwb1VwZ1hYZng4K0s5aVhSdG9jbzdpenpE?=
 =?utf-8?B?OTdhcm45NHNpd3U5SVY2a1Z1WE54a3B3aGdlNUpFeFBMV2hXdUFURmVzM0xT?=
 =?utf-8?B?RGhBSHN4U0hEYkY4bVNteU1melFmVjBxTkFZS0xFQ1lTb2FrdEtJWHMyVEZu?=
 =?utf-8?B?SWthZ2d3WFZqa3Nxa1grQnVUby8yN2tnTVg4Sks3c3o0UkdOMmxjdWh5a1dO?=
 =?utf-8?B?Y1R6eXkvd1FzelVxU1Rkd0dxQ3llY0x6Y0tQbjBxMkhJU21HUytsVWVLZFFW?=
 =?utf-8?B?WFhQY3FjNEZpMk53N0VEejk1dUJuTHp0UndsREpGRnFKckRDT2NOUURLMVFT?=
 =?utf-8?Q?/bNXEeasTybzHmQRBW?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: morkel.me
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB7696.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 111ced99-ef95-46c7-bb11-08df62c57c2e
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 20:27:24.1070 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: s6vjLHr+dPyhk4bzAdq5keg0Kq3ybu7EYfFJcgujlfMgS7AMmx6JTqfLKiX2swHc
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q2hlY2sgdGhhdCBhIG1lc3NhZ2Ugd2l0aCBzZXZlcmFsIGFyZ3VtZW50cyByZWFjaGVzIHRoZSBs
b2cgZmlsZSBpbiBmdWxsLApib3RoIHRocm91Z2ggTG9nR3VhcmQ6OmxvZ19mbXQoKSBhbmQgdGhy
b3VnaCBsb2dfbWFza19sbiEoKS4KCkFJLXVzZWQtZm9yOiBjb2RlLCB0ZXN0cwpTaWduZWQtb2Zm
LWJ5OiBKb2huIE1vcmtlbCA8am9obkBtb3JrZWwubWU+Ci0tLQogcnVzdC9iaW5kaW5ncy9od2Nv
cmUtc3lzL2xpYi5ycyAgfCAgMiArLQogcnVzdC9iaW5kaW5ncy9zeXN0ZW0tc3lzL2xpYi5ycyAg
fCAgMiArLQogcnVzdC9iaW5kaW5ncy91dGlsLXN5cy93cmFwcGVyLmggfCAgMSArCiBydXN0L3V0
aWwvc3JjL2xvZy5ycyAgICAgICAgICAgICB8IDc1ICsrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrCiA0IGZpbGVzIGNoYW5nZWQsIDc4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvcnVzdC9iaW5kaW5ncy9od2NvcmUtc3lzL2xpYi5ycyBiL3J1c3QvYmlu
ZGluZ3MvaHdjb3JlLXN5cy9saWIucnMKaW5kZXggY2VjYmY4MDhkZC4uZjIyYzE1NDFlNyAxMDA2
NDQKLS0tIGEvcnVzdC9iaW5kaW5ncy9od2NvcmUtc3lzL2xpYi5ycworKysgYi9ydXN0L2JpbmRp
bmdzL2h3Y29yZS1zeXMvbGliLnJzCkBAIC0yNyw3ICsyNyw3IEBACiAgICAgSW50ZXJmYWNlQ2xh
c3MsIE9iamVjdCwgT2JqZWN0Q2xhc3MsIE9iamVjdFByb3BlcnR5LCBPYmplY3RQcm9wZXJ0eUFj
Y2Vzc29yLAogICAgIE9iamVjdFByb3BlcnR5UmVsZWFzZSwKIH07Ci11c2UgdXRpbF9zeXM6OntF
cnJvciwgUURpY3QsIFFMaXN0fTsKK3VzZSB1dGlsX3N5czo6e3JjdV9oZWFkLCBFcnJvciwgUURp
Y3QsIFFMaXN0fTsKIAogI1tjZmcoTUVTT04pXQogaW5jbHVkZSEoImJpbmRpbmdzLmluYy5ycyIp
OwpkaWZmIC0tZ2l0IGEvcnVzdC9iaW5kaW5ncy9zeXN0ZW0tc3lzL2xpYi5ycyBiL3J1c3QvYmlu
ZGluZ3Mvc3lzdGVtLXN5cy9saWIucnMKaW5kZXggMmRkNWM3ZmM5Mi4uMzFjNDVjMjY0ZCAxMDA2
NDQKLS0tIGEvcnVzdC9iaW5kaW5ncy9zeXN0ZW0tc3lzL2xpYi5ycworKysgYi9ydXN0L2JpbmRp
bmdzL3N5c3RlbS1zeXMvbGliLnJzCkBAIC0yMiw3ICsyMiw3IEBACiB1c2UgY29tbW9uOjpaZXJv
YWJsZTsKIHVzZSBod2NvcmVfc3lzOjp7cWVtdV9pcnEsIERldmljZUNsYXNzLCBEZXZpY2VTdGF0
ZX07CiB1c2UgcW9tX3N5czo6e09iamVjdCwgT2JqZWN0Q2xhc3N9OwotdXNlIHV0aWxfc3lzOjp7
RXJyb3IsIEV2ZW50Tm90aWZpZXIsIFFFTVVCSH07Cit1c2UgdXRpbF9zeXM6OntyY3VfaGVhZCwg
RXJyb3IsIEV2ZW50Tm90aWZpZXIsIFFFTVVCSH07CiAKICNbY2ZnKE1FU09OKV0KIGluY2x1ZGUh
KCJiaW5kaW5ncy5pbmMucnMiKTsKZGlmZiAtLWdpdCBhL3J1c3QvYmluZGluZ3MvdXRpbC1zeXMv
d3JhcHBlci5oIGIvcnVzdC9iaW5kaW5ncy91dGlsLXN5cy93cmFwcGVyLmgKaW5kZXggZTljNDMz
ZTdkYy4uMDc4YWY2NDhlZSAxMDA2NDQKLS0tIGEvcnVzdC9iaW5kaW5ncy91dGlsLXN5cy93cmFw
cGVyLmgKKysrIGIvcnVzdC9iaW5kaW5ncy91dGlsLXN5cy93cmFwcGVyLmgKQEAgLTI2LDYgKzI2
LDcgQEAgdHlwZWRlZiBzdHJ1Y3QgVmlzaXRvciBWaXNpdG9yOwogI2luY2x1ZGUgInFlbXUvbG9n
LmgiCiAjaW5jbHVkZSAicWVtdS9tb2R1bGUuaCIKICNpbmNsdWRlICJxZW11L29wdGlvbi5oIgor
I2luY2x1ZGUgInFlbXUvcmN1LmgiCiAjaW5jbHVkZSAicWVtdS90aW1lci5oIgogI2luY2x1ZGUg
InFhcGkvdmlzaXRvci5oIgogI2luY2x1ZGUgInFvYmplY3QvcWJvb2wuaCIKZGlmZiAtLWdpdCBh
L3J1c3QvdXRpbC9zcmMvbG9nLnJzIGIvcnVzdC91dGlsL3NyYy9sb2cucnMKaW5kZXggMTExNjU3
MDc5MC4uZmQ4OGVhNDZlZCAxMDA2NDQKLS0tIGEvcnVzdC91dGlsL3NyYy9sb2cucnMKKysrIGIv
cnVzdC91dGlsL3NyYy9sb2cucnMKQEAgLTE1NSwzICsxNTUsNzggQEAgbWFjcm9fcnVsZXMhIGxv
Z19tYXNrX2xuIHsKICAgICAgICAgfQogICAgIH19OwogfQorCisjW2NmZyh0ZXN0KV0KK21vZCB0
ZXN0cyB7CisgICAgdXNlIHN0ZDo6eworICAgICAgICBmZmk6OntDU3RyLCBDU3RyaW5nfSwKKyAg
ICAgICAgZnMsCisgICAgICAgIHBhdGg6OlBhdGhCdWYsCisgICAgICAgIHB0ciwgdGhyZWFkLAor
ICAgIH07CisKKyAgICB1c2Ugc3VwZXI6Oio7CisKKyAgICAjW3Rlc3RdCisgICAgZm4gdGVzdF9s
b2dfd2l0aF9hcmd1bWVudHMoKSB7CisgICAgICAgIGxldCB0bXAgPQorICAgICAgICAgICAgdW5z
YWZlIHsgZ2xpYl9zeXM6OmdfZGlyX21ha2VfdG1wKGMicWVtdS1ydXN0LWxvZy1YWFhYWFgiLmFz
X3B0cigpLCBwdHI6Om51bGxfbXV0KCkpIH07CisgICAgICAgIGFzc2VydCEoIXRtcC5pc19udWxs
KCkpOworICAgICAgICBsZXQgbmFtZSA9IHVuc2FmZSB7IENTdHI6OmZyb21fcHRyKHRtcCkgfTsK
KyAgICAgICAgI1tjZmcodW5peCldCisgICAgICAgIGxldCBkaXIgPSB7CisgICAgICAgICAgICB1
c2Ugc3RkOjp7ZmZpOjpPc1N0ciwgb3M6OnVuaXg6OmZmaTo6T3NTdHJFeHR9OworICAgICAgICAg
ICAgUGF0aEJ1Zjo6ZnJvbShPc1N0cjo6ZnJvbV9ieXRlcyhuYW1lLnRvX2J5dGVzKCkpKQorICAg
ICAgICB9OworICAgICAgICAjW2NmZyh3aW5kb3dzKV0KKyAgICAgICAgbGV0IGRpciA9IFBhdGhC
dWY6OmZyb20obmFtZS50b19zdHIoKS51bndyYXAoKSk7CisgICAgICAgIHVuc2FmZSB7CisgICAg
ICAgICAgICBnbGliX3N5czo6Z19mcmVlKHRtcC5jYXN0KCkpOworICAgICAgICB9CisgICAgICAg
IGxldCBwYXRoID0gZGlyLmpvaW4oInFlbXUubG9nIik7CisgICAgICAgIGxldCBjX3BhdGggPSBD
U3RyaW5nOjpuZXcocGF0aC5hc19vc19zdHIoKS5hc19lbmNvZGVkX2J5dGVzKCkpLnVud3JhcCgp
OworICAgICAgICBhc3NlcnQhKHVuc2FmZSB7CisgICAgICAgICAgICBiaW5kaW5nczo6cWVtdV9z
ZXRfbG9nX2ZpbGVuYW1lX2ZsYWdzKAorICAgICAgICAgICAgICAgIGNfcGF0aC5hc19wdHIoKSwK
KyAgICAgICAgICAgICAgICBiaW5kaW5nczo6TE9HX0dVRVNUX0VSUk9SIGFzIGkzMiwKKyAgICAg
ICAgICAgICAgICBwdHI6Om51bGxfbXV0KCksCisgICAgICAgICAgICApCisgICAgICAgIH0pOwor
CisgICAgICAgIC8vIFVzZSBhIGZyZXNoIHRocmVhZCBzbyB3ZSBrbm93IGl0IGlzbid0IGFscmVh
ZHkgcmVnaXN0ZXJlZCB3aXRoIFJDVS4KKyAgICAgICAgbGV0IHJlc3VsdCA9IHRocmVhZDo6c3Bh
d24ofHwgeworICAgICAgICAgICAgdW5zYWZlIHsKKyAgICAgICAgICAgICAgICBiaW5kaW5nczo6
cmN1X3JlZ2lzdGVyX3RocmVhZCgpOworICAgICAgICAgICAgfQorICAgICAgICAgICAgbGV0IChh
LCBiKSA9ICgxLCAyKTsKKyAgICAgICAgICAgIGxldCByZXN1bHQgPSBMb2dHdWFyZDo6bG9nX2Zt
dChmb3JtYXRfYXJncyEoImEge2F9IGIge2J9IGVuZFxuIikpOworICAgICAgICAgICAgbG9nX21h
c2tfbG4hKExvZzo6R3Vlc3RFcnJvciwgImEge2F9IGIge2J9IGVuZCIpOworICAgICAgICAgICAg
dW5zYWZlIHsKKyAgICAgICAgICAgICAgICBiaW5kaW5nczo6cmN1X3VucmVnaXN0ZXJfdGhyZWFk
KCk7CisgICAgICAgICAgICB9CisgICAgICAgICAgICByZXN1bHQKKyAgICAgICAgfSkKKyAgICAg
ICAgLmpvaW4oKQorICAgICAgICAudW53cmFwKCk7CisKKyAgICAgICAgLy8gUUVNVSBjbG9zZXMg
dGhlIG9sZCBsb2cgZmlsZSBpbiBhbiBSQ1UgY2FsbGJhY2suCisgICAgICAgIHVuc2FmZSB7Cisg
ICAgICAgICAgICBhc3NlcnQhKGJpbmRpbmdzOjpxZW11X3NldF9sb2dfZmlsZW5hbWVfZmxhZ3Mo
CisgICAgICAgICAgICAgICAgcHRyOjpudWxsKCksCisgICAgICAgICAgICAgICAgMCwKKyAgICAg
ICAgICAgICAgICBwdHI6Om51bGxfbXV0KCksCisgICAgICAgICAgICApKTsKKyAgICAgICAgICAg
IGJpbmRpbmdzOjpkcmFpbl9jYWxsX3JjdSgpOworICAgICAgICB9CisgICAgICAgIGxldCB0ZXh0
ID0gZnM6OnJlYWRfdG9fc3RyaW5nKCZwYXRoKTsKKyAgICAgICAgZnM6OnJlbW92ZV9maWxlKHBh
dGgpLnVud3JhcCgpOworICAgICAgICBmczo6cmVtb3ZlX2RpcihkaXIpLnVud3JhcCgpOworCisg
ICAgICAgIHJlc3VsdC51bndyYXAoKTsKKyAgICAgICAgLy8gVGhlIGxvZyBpcyBhIHRleHQgZmls
ZTogb24gV2luZG93cyBpdHMgbGluZXMgZW5kIGluICJcclxuIgorICAgICAgICBhc3NlcnRfZXEh
KAorICAgICAgICAgICAgdGV4dC51bndyYXAoKS5yZXBsYWNlKCJcclxuIiwgIlxuIiksCisgICAg
ICAgICAgICAiYSAxIGIgMiBlbmRcbmEgMSBiIDIgZW5kXG4iCisgICAgICAgICk7CisgICAgfQor
fQotLSAKMi41NC4wIChBcHBsZSBHaXQtMTU3KQoK

