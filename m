Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25F3606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=i1zYw2nu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjGwC-0004Lp-6t; Thu, 31 Dec 2026 09:15:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <v-yidalee@microsoft.com>)
 id 1xjApX-0001d6-6S
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:44:11 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <v-yidalee@microsoft.com>)
 id 1xjApV-0000Kj-Mb
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:44:10 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=az8JHIqJbURXzmttXO96HpGVHqamb+b6pbZv0BtcKmRJTCNKRdbJhPYrOdY9Z75p7JnN06hNpLIK6FrmnDkzhi35meXNdcZFmD1JRWqQXZEF2F+pPRGpMKwONOh7V4uxFw1LBjKgV+SE2I99I/UDZc29WsccCzGH9x193YYNMPjf+dXlsl9ORQN/uvMbb/iEHD5RhSqJeG2NNB/OelUm9CZilKJOzi9DBFXkF57WzTiAdSG0Gf9+/QOIExbJjqa7QPlGuPFQkCSs9tl5omghH/1bP/6zPSUnc4UNjdphDVO7PXVBJxfm2sJrSSwaZae7k6aE00ESNctxbIgeRrtKKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:MIME-Version; 
 bh=bUHLtNn3oZ6OwanykiHM9L5i1htSHPm2c81Mzq2R4Rs=;
 b=mGAnJvwT1qhXpgQNp3BlnZC9UeLF9Vl+4f0jed/3fSjm6taLy5p3a83THwFFQXMeRMM6a6a+YwHolD+2uawIuGQ5d+Jn166TXOMecyy8KWn/qmKFbfhmMAwmJJjqtmGTg1D8vuDcICUnKSNt4BOC52RqslUVg4X0Ao5o/GgzzOBUb0Y77JWthYrW5cn7M2gJBMEYTeNP83h/YqCwDbH94RTVj6rWFakHElQm5kxIeKOS/0CXJLTrEdOTnD0grno3nlYUHCo9zAxHKn2ZbIra2WUCa1hjHSmV6wGCkKFDnWU5Powq8xL0vIqqm8kPf0MF9V9oNiGh1ns4NLTr4VEPiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bUHLtNn3oZ6OwanykiHM9L5i1htSHPm2c81Mzq2R4Rs=;
 b=i1zYw2nu6xgnlJ4IhA1ejPmPZzVH6z1+RvBoZv8+VcNVkARfdfahjFO6NsUV3B3YmgtZ8MKOxMGRM9GMJ4z2i/dDo2tC0+juhhgLfy79Pr2XPKKpfe6h1E8+GCSR/GB9ZhSGuzxXG6NwEswMdl0xsFQ76OULIAi6ubBpYH3fDJs=
Received: from PSAP153MB0600.APCP153.PROD.OUTLOOK.COM (2603:1096:301:58::9) by
 PUZP153MB0785.APCP153.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 31 Dec 2026 07:43:59 +0000
Received: from PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
 ([fe80::f8ce:80d1:9c42:c06f]) by PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
 ([fe80::f8ce:80d1:9c42:c06f%5]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 07:43:59 +0000
From: "Derek Lee (UST Global Inc)" <v-yidalee@microsoft.com>
To: =?utf-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
CC: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "stefanb@linux.ibm.com"
 <stefanb@linux.ibm.com>, "armbru@redhat.com" <armbru@redhat.com>,
 "eblake@redhat.com" <eblake@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 "berrange@redhat.com" <berrange@redhat.com>,
 "James.Bottomley@HansenPartnership.com"
 <James.Bottomley@hansenpartnership.com>, Marc Chen <Marc.Chen@microsoft.com>
Subject: Re: [PATCH 0/3] tpm: Add Microsoft TPM simulator (mssim) backend
Thread-Topic: [PATCH 0/3] tpm: Add Microsoft TPM simulator (mssim) backend
Thread-Index: AQHdmPqyTwtCA6gLzkqhM02nnGT6Qw==
Date: Thu, 31 Dec 2026 07:43:59 +0000
Message-ID: <PSAP153MB0600FC99891E11FFFA7ABDEEE32FA@PSAP153MB0600.APCP153.PROD.OUTLOOK.COM>
References: <PSAP153MB0600D204B835C6EB27685519E32FA@PSAP153MB0600.APCP153.PROD.OUTLOOK.COM>
 <CAMxuvayqJ0qMxdk=P-j0UPeHi035ngesX+Rt53qrYrKz9YC3-w@mail.gmail.com>
In-Reply-To: <CAMxuvayqJ0qMxdk=P-j0UPeHi035ngesX+Rt53qrYrKz9YC3-w@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=8e68aca4-86e1-45fc-9326-cc81002c0688;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-31T07:36:57Z;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10, 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: PSAP153MB0600:EE_|PUZP153MB0785:EE_
x-ms-publictraffictype: Email
client-request-id: 1b67a6f2-b95f-4014-9bbe-b6f882c99887
request-id: 809fef0f-93dc-408e-c209-08df6711d4e2
x-ms-office365-filtering-correlation-id: 809fef0f-93dc-408e-c209-08df6711d4e2
x-ld-processed: 72f988bf-86f1-41af-91ab-2d7cd011db47,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|4143699003|56012099006|22082099003|18002099003|261022075727099003|261022105027099003|38070700021|261028144727099003|3023799007|261026121527099003|261026140227099003|10067099003|7146999003;
x-microsoft-antispam-message-info: YnD54ssIHGa3tNbK4R/8V3nmYMHwkxYbB+9ca34O2/DzBQ+9sw6d3tnyRk5byi0Y/iP8Z2pKpPMvTqZN9G2UeEdJvFKKBw+1d27g2PAd7lFHd3YcBkk6mRWZG7jFT1JSTy24yc4N/y2AuHqpzVpp0Hfu/UPYwHgwHkV+ECVw52mhEg6DqWTida8YKYpTHtb2NljBhRKZqUzB3f4nLWHEPcOKYVjQSkizswkT/vBbaU/eG4E4vDiADrJyyqsWj7kgd0A5swLOJAXRYfQ9v4IhFaudQfKQDJI521BRRv/F6VkEgITgZMvyCyBQKlXRAx+LSyAigUqpl9uMh/GR01cvGH2KaBtmexRFSPNm4sg2DXbYSWfNhQtjbB0O6JvyapVxq6GkpEBq9EnRnh0o8WTqTmfG9Y0KNq/M6AmprUtFQBEcFJA2Qf+02v9hxS08Z+VWrqxCyNynlftGEjpVj5x2Ms0CK5kT+lpzdga65dWX/UuNy5m00v/x5/Be2EXNpcRf9uQzNS77nZLuO3ddxrTkaQdVfiwQw3fMkL9WogVaBK2c2YT8ErIIH6HUHkmPCTtWfOFNImjPzJYW041zKI4vomYboqD0REwrzy2B7EEFbhpBg/xP0ImTgNEIoQwHeV2jyj5gQ4a9J0e/oLFguLo+d70Iu1YRWA3fs7kGVValPOg5OUhIjKTwxYQ6tmUrrov0TG0OuWN6flTf/MWCVSN0hvnd1Xep1GXqf9S4XWwr/xw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-tw; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(38070700021)(261028144727099003)(3023799007)(261026121527099003)(261026140227099003)(10067099003)(7146999003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NDlXdEJUdG5scFp0T3pnRk91aXBSWmcrQThpSEtZWW9nbURiam9nUUZ2YlFk?=
 =?utf-8?B?UHBNMURFaXlVbkRiY2NmbzVwR3dleEZQTXl0ekZGdEVINndtdkNrWTNiVXRZ?=
 =?utf-8?B?RjBTaWhQL0MrbldQSVpKdnJyY0M3WnlpK3V3dlliNVdJZjFyUW5QTTRTSFdl?=
 =?utf-8?B?SGFoQWVDTFZZcDBUNlU4T3RvT3FwbFRNMzFsclExbGRaZVVtWmdBVytYanFL?=
 =?utf-8?B?VzdsMDNQNGlUZCt4NHZLMjd5MjRsNDkvYmh4RWRlTHNMZkxNK1kyM0tiWmNJ?=
 =?utf-8?B?TjZEcW53eEtrdSt2QVBHSngwelFCajJTNStSbFJ3WHUzSGlsUW9nMmltNzJM?=
 =?utf-8?B?MTlHeXFvQlcxVGdwYmhLNzcxcCt5eGFMQnpPL0JITUNqT0JWdlU3MWZGQllI?=
 =?utf-8?B?RmpuN254T2RBSjR2Q0lFYlVuK0ZIMGVncC8yWXlTc3JablR5a2FXN1YzMjJa?=
 =?utf-8?B?SFVZQ0o5dWswUys4emtDbDg3Zkg3QS9pdklaTUI4SkdRdVVTTmEyM2RzZ2FG?=
 =?utf-8?B?Vk9BanRjWXIwMWFPWHJnZ1F0bmpuWUFPQmpyeW9aRzl0TzlzSmFxcFcvZE9Z?=
 =?utf-8?B?YXNOT05wSHdiTkhRM2dROXlDdDZZV3BNTVJnSlFESmlpa0RZVGd3Q2toeWU5?=
 =?utf-8?B?MitIQmp3eVB3R1o5aGp4b2ZmZHdoY01jRlFpQTJoTkRUeklPNC9tdjF3dlZj?=
 =?utf-8?B?MXFOcUJaSCtLb0NISHJBa1IwMkxYc2t2THhyS0tWVzBKc1V1RVI1TUFzOVho?=
 =?utf-8?B?RHVKbU1yeDhrOXdhUld4RlN3akw5ZUxFRFI4SzRlb2t6WDRHaFdtWlk4SDNx?=
 =?utf-8?B?Y3Q2REo1NmJBNllCN2VtVURyZzBWYTJ4NHZFcmZobnRnSFpUYnByWkkxWWxt?=
 =?utf-8?B?RmVCdy9rRGw3TDFoU1dzbS9SdkxQem5tdEk0QVk1bUJBNjV5cTFDUTVZeU9F?=
 =?utf-8?B?RDk4QVRYc3JoNVFsbnpyak4vM2Y4NXlBeGlSZUxOUUpRSGErYnhTdjZGZDJT?=
 =?utf-8?B?SjlmSndyNEJHY3dCWXY5cUtxdzRaSG13WEJ1MTVHdWMrdjVFT3cvSUVJblFp?=
 =?utf-8?B?SlRjYTZXMzl0cVBGUmRyS0pUSlpTdHZvTjY4Z0NuNGdUZk4wUVJBSmRIYWNi?=
 =?utf-8?B?QW1mK0FuMTIvblhWY0xBL09kc00vUVpabVZRUGxxMnNmUEJKRStSR2U4dDNW?=
 =?utf-8?B?bnZxclkyaXFkSytLWDY1Rkg3RG9vYnZqeEJlZGJLT3BrdG8zY0twZTJiQkV5?=
 =?utf-8?B?dVV0alhmRG9nZXQxUEJlc0N4d1ZUd0pXeGdlWE9KbXNKZDM4SnBVWGRodHpB?=
 =?utf-8?B?SHBZYlJkNmd3QnZ4Um1BYlFEY2ZQSzZIZDI4dnRITGtqampwcFllVW4xUzBP?=
 =?utf-8?B?cGZvVG42c1lmMG5RZkhseTVEd1Qvd051eU00U2RsTFlzSnZRZGhUQ3FvN3F6?=
 =?utf-8?B?dEJCRnY4Tm9nck85dFJrdTdRTzR2VkQwM1ZPMHZWd2MzbTVMK2lzMUkxcFBY?=
 =?utf-8?B?OHFQdm5hQXdqcWx0dGFRLy9GK0ZrUzBvQUxRSGVrQ0FnRmw4NUsyaWFVNkZq?=
 =?utf-8?B?ZE1RVG1DZHJXMkluM3lFZ3RkbDY4S29VdWs5NEoyLzNobzJ0SWdQQlNwWG4w?=
 =?utf-8?B?YlJ5NDBnMDA2bUZxbGFza3JkSFlWQVBGc29PUndSTFcwa1REN1ZPbWpLVGhl?=
 =?utf-8?B?RFRZamZZUFFYcmxleEhaSk5zdS9hRW10TDQvdVRhZUJGSS92L0N4UnRCb3pv?=
 =?utf-8?B?UUxVbXZ5Tms5bklXcnlRN1hlNHJqdGI0MWNaMFFTOVp2N1MydTVwNDZSekV4?=
 =?utf-8?B?QlFWelVOYW5Qc014WXlKTjBkN3NKMmp1TmV2VDlPZ01EYmJ2UlVVbDVTUkV4?=
 =?utf-8?B?amNFdkRJb3VPUlI1NHZadVZtNnorWVRwaVhNSE9DQjlOQ3Z0Z2lhSno0ZXl4?=
 =?utf-8?B?eFJ4bUhBUzdLR0RidnhXMmltMm1aSEVjZHgzcXlXNmVwUTJVUVVha1ErbTJy?=
 =?utf-8?B?NGIvVjI4VVJjVXBNTXZicDJPNWtpQ0Jzc1RSR0p3bXlhcFcvMUpOOWRvQ2dr?=
 =?utf-8?B?a3dLR0QxS3IyWWRuNi8rdWlNNmkwWUZXOUlIMm5RQzFlMVBOeVBEcDNmeUVw?=
 =?utf-8?B?TnZWWlhaTEhRSXpjKzc0aFhsMnhhMWxMdVR3bFA2RHRKWklYTjNaV25iZTRH?=
 =?utf-8?B?VHZwUHRIU1E4M3RuSXBac2J6L0tkcGo0Uk9XT0xpSEN3c004Nml3WE5pWGlP?=
 =?utf-8?B?V2pza1BHTXRJNnEwRkpjanBISkR3PT0=?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 809fef0f-93dc-408e-c209-08df6711d4e2
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 07:43:59.3268 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 88L7+BxbkJErKkdGdhifm9LLD+q0fuWnRGk3AzJ2zbd8oKIoS9WzsfplxjRGTOO325Re6chk/k/6f4lhIudniw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PUZP153MB0785
Received-SPF: pass client-ip=2a01:111:f403:c405::7;
 envelope-from=v-yidalee@microsoft.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 31 Dec 2026 09:15:10 -0500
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

SGkgTWFyYy1BbmRyw6ksDQoNCk9uIFRodSwgRGVjIDMxLCAyMDI2IE1hcmMtQW5kcsOpIEx1cmVh
dSA8bWFyY2FuZHJlLmx1cmVhdUByZWRoYXQuY29tPiB3cm90ZToNCj4gT24gVGh1LCBEZWMgMzEs
IDIwMjYgYXQgMTA6NDIgQU0gRGVyZWsgTGVlIChVU1QgR2xvYmFsIEluYykgPHYteWlkYWxlZUBt
aWNyb3NvZnQuY29tPiB3cm90ZToNCj4+IFRoZSBleGlzdGluZyBzd3RwbSAiZW11bGF0b3IiIGJh
Y2tlbmQgbmVlZHMgVU5JWC1kb21haW4gc29ja2V0cyBhbmQNCj4+IGZpbGUtZGVzY3JpcHRvciBw
YXNzaW5nLCBzbyBUUE0gc3VwcG9ydCBpcyBkaXNhYmxlZCBvbiBXaW5kb3dzIGhvc3RzLg0KPg0K
PiBXaW5kb3dzIGhhcyBBRl9VTklYIHNpbmNlIERlY2VtYmVyIDIwMTcuIEhvd2V2ZXIsIGl0IGxh
Y2tzIFNDTV9SSUdIVFMsDQo+IGJ1dCB0aGF0IGNhbiB1c3VhbGx5IGJlIHdvcmtlZCBhcm91bmQg
d2l0aCBXU0FEdXBsaWNhdGVTb2NrZXRXKCkuDQo+DQo+IEFzIGFueW9uZSB0cmllZCB0aGlzIGFw
cHJvYWNoPw0KDQpUaGFua3MgZm9yIHRoZSBwb2ludGVyLiBObywgd2UgaGF2ZSBub3QgdHJpZWQg
aXQuDQoNCk1ha2luZyB0aGUgZW11bGF0b3IgYmFja2VuZCB3b3JrIG9uIFdpbmRvd3Mgd291bGQg
bmVlZCBjaGFuZ2VzIG9uDQpib3RoIHNpZGVzOiBRRU1VJ3MgY29udHJvbCBjaGFubmVsIChDTURf
U0VUX0RBVEFGRCkgd291bGQgaGF2ZSB0byBwYXNzDQphIGR1cGxpY2F0ZWQgc29ja2V0IGluc3Rl
YWQgb2YgdXNpbmcgU0NNX1JJR0hUUywgYW5kIHN3dHBtIHdvdWxkIG5lZWQgYQ0KbmF0aXZlIFdp
bmRvd3MgcG9ydCwgd2hpY2ggYXMgZmFyIGFzIEkga25vdyBkb2VzIG5vdCBleGlzdCB0b2RheS4N
Cg0KVGhlIG1zc2ltIHByb3RvY29sIGlzIGFsc28gdXNlZnVsIGluZGVwZW5kZW50bHkgb2YgV2lu
ZG93czogaXQgaXMgdGhlDQpuYXRpdmUgaW50ZXJmYWNlIG9mIHRoZSBUQ0cgVFBNIDIuMCByZWZl
cmVuY2UgaW1wbGVtZW50YXRpb24sIHNvIHRoZQ0KYmFja2VuZCBsZXRzIFFFTVUgdGFsayB0byB0
aGUgcmVmZXJlbmNlIHNpbXVsYXRvciBkaXJlY3RseSBvbiBhbnkgaG9zdCwNCmFzIGluIEphbWVz
IEJvdHRvbWxleSdzIGVhcmxpZXIgbXNzaW0gc2VyaWVzLg0KDQpJJ20gaGFwcHkgdG8gbG9vayBp
bnRvIHRoZSBBRl9VTklYIGFwcHJvYWNoIHNlcGFyYXRlbHksIGJ1dCBJIHdvdWxkDQpwcmVmZXIg
dG8ga2VlcCBpdCBvdXQgb2YgdGhpcyBzZXJpZXMuDQoNClRoYW5rcywNCllpIFRhIExlZQ0K

