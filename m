Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8BC606A684
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=TQj0goXi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjGvw-0004GZ-HA; Thu, 31 Dec 2026 09:15:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <v-yidalee@microsoft.com>)
 id 1xj9rJ-0002XM-3u
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 01:41:57 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <v-yidalee@microsoft.com>)
 id 1xj9rG-0006DQ-Sz
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 01:41:56 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DHMr5EUy0zmgkGFrWPHR5Wu5Qx2bJ8t6xEQY1IFxuhMctuA7rtoWxGrT9tljWrd+xsqt3o8/JRCWI3zyl1ECf2p+Gg4DyRzQ1L8JM66QNQrEyQ+y3RGqeDAZkd+Yuv2dY4fGiwAhQEXEdfJ3Z/gXUQ2e3uyf9awLw3bwi+k07kOyvY9aCgC5/R2qH4gvOW4StJI3sFg4ZyWlKow/RS+VHCGU/MhnRpwe9PFhCZhEhVBP1MkwDpVlnKNxdMSzlt1VdRlv3xAURFlsGuRym/hZfGsJcquwuiceej1nj72SbTcKhOymuh8Ecsz8acshtyiPyW6rsb5/geMudHVTi5fgMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:MIME-Version; 
 bh=c26zQYDHQcEIAIoTz2SgUUFtieQkhtNlJOg50vd6H1o=;
 b=EeoBmkDfQrUZNYfVnVi+eWTB2+9OmfuoJ1Zu6Pf1JYnYylsoOIoSVydhTFBFPdYUEXPcGR5voBdlSfPRT/e+gyL+qIP5tHpRmualMFuwIBx8hoNLs7DJ1vm53yUsveOhCkLF+idPviTGj6G9QLTM/ncR6ZrWNOH7IzFXe39AQ+0F6RugENABIAIdTQa4iRmGiyFLQanc5gSFXwnNETDGu0q5gbFmXOwLcqsZ+X69ryQPm/ddQ1u3H7HXZ8jHEb5uaqOFVndGJFx9uilhLlWzs/Rc3i2oNbopnHRHOUALTAEPfd5E2/PZb2l5ntWYxvGYJpRzFgX0rWZx/iQlyYvhRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c26zQYDHQcEIAIoTz2SgUUFtieQkhtNlJOg50vd6H1o=;
 b=TQj0goXiMwZaH/KoxGI0d/2p7e9/ASkM0RlbvjZ9jtscPfoZxW07TBpbn40p032L3NHUhNZDbr3+KW+GzHw6K7C0CHCpHk9ph6RwK+l7QrB+Fx81yRUxZLzuCEaWqEJE9m0wpGAm4kxDj0TEf8WE+iaFVFnoaQX/UptP9dwMkkI=
Received: from PSAP153MB0600.APCP153.PROD.OUTLOOK.COM (2603:1096:301:58::9) by
 TYNP153MB1820.APCP153.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 31 Dec 2026 06:41:46 +0000
Received: from PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
 ([fe80::f8ce:80d1:9c42:c06f]) by PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
 ([fe80::f8ce:80d1:9c42:c06f%5]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 06:41:46 +0000
From: "Derek Lee (UST Global Inc)" <v-yidalee@microsoft.com>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "stefanb@linux.ibm.com" <stefanb@linux.ibm.com>, "armbru@redhat.com"
 <armbru@redhat.com>, "eblake@redhat.com" <eblake@redhat.com>, Paolo Bonzini
 <pbonzini@redhat.com>, "marcandre.lureau@redhat.com"
 <marcandre.lureau@redhat.com>, "berrange@redhat.com" <berrange@redhat.com>,
 "James.Bottomley@HansenPartnership.com"
 <James.Bottomley@HansenPartnership.com>, Marc Chen <Marc.Chen@microsoft.com>
Subject: [PATCH 2/3] meson: Allow TPM backends on Windows hosts
Thread-Topic: [PATCH 2/3] meson: Allow TPM backends on Windows hosts
Thread-Index: AQHdmPIBQB0SzXWGkUiR1TVJ5NcZ2Q==
Date: Thu, 31 Dec 2026 06:41:46 +0000
Message-ID: <PSAP153MB06001FA59426464CBDACE4C3E32FA@PSAP153MB0600.APCP153.PROD.OUTLOOK.COM>
References: <PSAP153MB0600D204B835C6EB27685519E32FA@PSAP153MB0600.APCP153.PROD.OUTLOOK.COM>
In-Reply-To: <PSAP153MB0600D204B835C6EB27685519E32FA@PSAP153MB0600.APCP153.PROD.OUTLOOK.COM>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=ee42d82e-4135-4698-96d7-507505b9c7c7;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-31T06:41:39Z;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10, 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: PSAP153MB0600:EE_|TYNP153MB1820:EE_
x-ms-publictraffictype: Email
client-request-id: 98582bd9-55f0-47b5-9946-f4ea920285b6
request-id: 96b4bbfb-ab89-4cbd-1bbd-08df6709240f
x-ms-office365-filtering-correlation-id: 96b4bbfb-ab89-4cbd-1bbd-08df6709240f
x-ld-processed: 72f988bf-86f1-41af-91ab-2d7cd011db47,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|6049299003|1800799024|261223233116899003|376014|22082099003|18002099003|38070700021|10067099003|7146999003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|11063799006|56012099006|4053099003;
x-microsoft-antispam-message-info: GLWYtZ+G4bLCqhJ1gvnfXWvxiGy7rYWa69Q9P3ymy4oCgU7gQe/6Qgb9kyDomDpDLtQ7Ahd7GMyVUYYC+Si9WwfCff3cMmbLX7B0S6nGcMdrQulT51b9o87SYRY+njDVABFQKxQxOqvc8waOEp9m2107s/c3u9gjAUmSSMVY8v8QL0z7qjPsjFnvlDqS+GbJERjYHOyMmcLSbiVByuBp02omo9s1in92z1qw++jI7bTgGNdHA+SDlWSRoUEbMqzQWihzP4s4TLL/eMODRCFa09+4QPAg879Lb9Q1UGv9hPDNtupL+6b1PaY8xDpKq+4o9dpEQk2iT3n5Iofvj7HcJIghSNmZtsVOBrG13Hj+Kv5+MqkGQ76nTs6RjvhG1ZARDVUm4KvjM0VpWOCvJGzrpR2zvakHr1lQTdWGV2oKk33Iqg6FrMWe2G5ZScq3FPq2HkBJ5ChIbb2SniYrQV4OOysWnUZRtSbpE49hHV1J9HLm6IXrdGx/uYd9yoiCmsanJTV6m0tsYRSG3hhavrQhQVZjgLYjmr9HNPRdurcGz5knNajuzvFCG/RUw9tZN2SgMdgUAXPd3/FWV6TaqXLP0soji9zSlq26fN/8Qh+5MU7I5Lkzm0iPtuKqVOC8VWbwH5al7z+02aSZetnmkjO7oiRx8r+fVz2PpIAxt5aKNThpf+Uq80bUKOuprPu7UlwwPtTCQakVWbzpmFqD46RSfB3t9lI9o374fykuADNDSYI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(6049299003)(1800799024)(261223233116899003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(7146999003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006)(4053099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?oGeSosds4DRf9+hAu7tZrCHetG7NF9Gkygn8zRN5MhSSWJPccPJKlexqJtUU?=
 =?us-ascii?Q?WwcGHEuoC7AlsEiQem+1jw19U6KBC/WTsSye621Owd/qBrNqQJ/8yaixtfBt?=
 =?us-ascii?Q?vw8AzY2nq05twYpUORD9K+O+NYUo3OZJhqVSo+MjHAszHFqZoA4TlRti78o+?=
 =?us-ascii?Q?mFYqwOEHoq5YX8oecAjzc1RQnVmyen7tLyr6Pvw6JLhgAHYvQMt5wg7z949h?=
 =?us-ascii?Q?SSpvCOonuIyRUEZMQZrC9j48SfXRW7PzzhYgwD/V1TNzhSJ1KO/NIP+seMOM?=
 =?us-ascii?Q?OGScQyWI+6XSxQw842SR41Hn8RlwJWjjhCC6y1Cqsw75Fs7G9kat/2e0I1dN?=
 =?us-ascii?Q?kcJZ0ECznf3FpYg2AsNv/k6iuCax3vUKOdmKQhUh+Nj7TxqH5QEgXLg5sQmF?=
 =?us-ascii?Q?p1Xo+vSLrCNHc9lAS41VJYTjQ+gth2THXzUySeW6mTt5U7uCmQ+t2MeRyVVp?=
 =?us-ascii?Q?HgybwwdtTCXs1x+OCHqercL89I461/2UMTcl3QcNv2cpeEKCq+2Xyl+JKMTU?=
 =?us-ascii?Q?BdA17SOIXJbdg3MOa323LP/z6sv3AEisKuc0pm1UGI95y+AWxojb4ZPWLkh2?=
 =?us-ascii?Q?2bmL5dM6NUk/UxKWxXIXKAULXly8rtxdM5xX0iP5i9Eo2s6gs+lG0iFd8C4l?=
 =?us-ascii?Q?QQSJaJ7neS3313WuyjehGJfnnfemjTAtW07zKDgEP77zwOmmGEYm/ygJsmMt?=
 =?us-ascii?Q?ky/LSb+h6DeEdEgiBjaG39HMbmMc3Jbca5Hiiz1x0X+LKMHW3qbDUR+ASV0Z?=
 =?us-ascii?Q?lywCCYcu7oXrb0PAkuxGyyvXFZQE3/gYAf0sPFDMwzdWaHr6KpB4aenTVhOO?=
 =?us-ascii?Q?Z2y2DuqBdU0gNKTnCxuPvshWR0HmkzVgdxPPStNNv/rflMUxSwuDpv9i++W4?=
 =?us-ascii?Q?pPGhVTQ6CmG8QRN/j2jxASog+whTPcVPLc70uPpFSokf8It6knSHUIt3UXTp?=
 =?us-ascii?Q?V3t10+rVsa3q5BiwVWrG6Jzw2oI1dnz/xT7wwyuHOIJEDPe2vcHY1sI2Zu91?=
 =?us-ascii?Q?Xw7SghyFb4jo7r9bP9Th6g2HUgepgFOZkOjO9LMgUJKrCutjU4Pn1XH9rR6t?=
 =?us-ascii?Q?0BMVPrnSDou9vu2ZEuk+X6lHhbkc+reJlRkKXSyZ7iVcbma+j4svqCgvVJS4?=
 =?us-ascii?Q?Eb7MTMbYyP2PoTseIEUficB2Y54a0W+IV8oWXwhP/LJf1qxSSmoDFbwMZXAs?=
 =?us-ascii?Q?HkDPdiEA3G43wTOtWC4N429xstWmpV5Kg9w+SFb2znViWrpXKwjVuh8a4Uya?=
 =?us-ascii?Q?R8LQIp/n130U++5Zu3OmB1VCycEOT0RDYcqWyzjxs2WzZcD9y9GoTqlFbS5j?=
 =?us-ascii?Q?YkbtzEnRL8OsJql5oVdI8OCAnW/svv1xTIDhXsL7mjGesvCOoayyXjMrB4Z3?=
 =?us-ascii?Q?fbNO22+MZSIN3kWiQu1Fx8yFYrdtyJ3uA4jYxlvt13iybA1P1OroUchnLb7g?=
 =?us-ascii?Q?+gqkPBArsCrkWFBvAyaZd9ps7e3qbRTVRogKGHDFnXC3GXkGn2Eah17/nwJL?=
 =?us-ascii?Q?qLZWfXId9Qkj7Gyu9xHszqf6qnuI+RCa7F0daIPp4Suqjzidh6Qgl/gCtjEw?=
 =?us-ascii?Q?udCNErnsJOtXdcpkJY8SkuLO2jUGqfg5NQcyAruSdMNmMKqo1b6XDMjF/GVu?=
 =?us-ascii?Q?cyTEBy2Fcym9Hq1jDfjRXUuEsW3qN2PgxfPi7tT0SGezfFZQxGiVr/HMY1XN?=
 =?us-ascii?Q?N0Nakw=3D=3D?=
Content-Type: multipart/mixed;
 boundary="_002_PSAP153MB06001FA59426464CBDACE4C3E32FAPSAP153MB0600APCP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 96b4bbfb-ab89-4cbd-1bbd-08df6709240f
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 06:41:46.6741 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Hivd8FE3ELJjabMLasI8fQQZx9x7hru+HykgbONJP5JLq1VV6r/vlSsuZp8Sd65nfr8UZ3TThyXwu0waLu+CWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNP153MB1820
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_002_PSAP153MB06001FA59426464CBDACE4C3E32FAPSAP153MB0600APCP_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Patch attached as plain text (my mail client cannot send patches inline wit=
hout mangling them).

TPM support was disabled on Windows because the passthrough and swtpm
"emulator" backends rely on POSIX facilities. The mssim backend only
needs TCP sockets, so enable TPM support on all hosts. The passthrough
and emulator backends are still built only on POSIX hosts.

The TPM qtests use the swtpm-based emulator, so skip them on Windows.

Originally written by Kun Qin while at Microsoft. He has since left
Microsoft and could not provide a Signed-off-by. Submitted with
Microsoft's authorization as copyright holder.

Signed-off-by: Yi Ta Lee <v-yidalee@microsoft.com>=

--_002_PSAP153MB06001FA59426464CBDACE4C3E32FAPSAP153MB0600APCP_
Content-Type: application/octet-stream;
	name="0002-meson-Allow-TPM-backends-on-Windows-hosts.patch"
Content-Description: 0002-meson-Allow-TPM-backends-on-Windows-hosts.patch
Content-Disposition: attachment;
	filename="0002-meson-Allow-TPM-backends-on-Windows-hosts.patch"; size=5322;
	creation-date="Wed, 30 Dec 2026 10:52:39 GMT";
	modification-date="Thu, 31 Dec 2026 06:41:46 GMT"
Content-Transfer-Encoding: base64

RnJvbSBkZDlhZmQxZjEyZjZhN2E1ZGNjOTQ5ZDc1ZTMwYzQ0MjZkYzYyYzVhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBLdW4gUWluIDxrdXFpbjEyQGdtYWlsLmNvbT4KRGF0ZTogV2Vk
LCAzMCBEZWMgMjAyNiAxMzo0MTowNSArMDgwMApTdWJqZWN0OiBbUEFUQ0ggMi8zXSBtZXNvbjog
QWxsb3cgVFBNIGJhY2tlbmRzIG9uIFdpbmRvd3MgaG9zdHMKClRQTSBzdXBwb3J0IHdhcyBkaXNh
YmxlZCBvbiBXaW5kb3dzIGJlY2F1c2UgdGhlIHBhc3N0aHJvdWdoIGFuZCBzd3RwbQoiZW11bGF0
b3IiIGJhY2tlbmRzIHJlbHkgb24gUE9TSVggZmFjaWxpdGllcy4gVGhlIG1zc2ltIGJhY2tlbmQg
b25seQpuZWVkcyBUQ1Agc29ja2V0cywgc28gZW5hYmxlIFRQTSBzdXBwb3J0IG9uIGFsbCBob3N0
cy4gVGhlIHBhc3N0aHJvdWdoCmFuZCBlbXVsYXRvciBiYWNrZW5kcyBhcmUgc3RpbGwgYnVpbHQg
b25seSBvbiBQT1NJWCBob3N0cy4KClRoZSBUUE0gcXRlc3RzIHVzZSB0aGUgc3d0cG0tYmFzZWQg
ZW11bGF0b3IsIHNvIHNraXAgdGhlbSBvbiBXaW5kb3dzLgoKT3JpZ2luYWxseSB3cml0dGVuIGJ5
IEt1biBRaW4gd2hpbGUgYXQgTWljcm9zb2Z0LiBIZSBoYXMgc2luY2UgbGVmdApNaWNyb3NvZnQg
YW5kIGNvdWxkIG5vdCBwcm92aWRlIGEgU2lnbmVkLW9mZi1ieS4gU3VibWl0dGVkIHdpdGgKTWlj
cm9zb2Z0J3MgYXV0aG9yaXphdGlvbiBhcyBjb3B5cmlnaHQgaG9sZGVyLgoKU2lnbmVkLW9mZi1i
eTogWWkgVGEgTGVlIDx2LXlpZGFsZWVAbWljcm9zb2Z0LmNvbT4KLS0tCiBtZXNvbi5idWlsZCAg
ICAgICAgICAgICB8ICA1ICsrLS0tCiB0ZXN0cy9xdGVzdC9tZXNvbi5idWlsZCB8IDEzICsrKysr
KystLS0tLS0KIDIgZmlsZXMgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL21lc29uLmJ1aWxkIGIvbWVzb24uYnVpbGQKaW5kZXggNTRiOWNhZmQu
LjYwMmU0YWFjIDEwMDY0NAotLS0gYS9tZXNvbi5idWlsZAorKysgYi9tZXNvbi5idWlsZApAQCAt
MjIxLDkgKzIyMSw4IEBAIHZmaW9fdXNlcl9zZXJ2ZXJfYWxsb3dlZCA9IGdldF9vcHRpb24oJ3Zm
aW9fdXNlcl9zZXJ2ZXInKSBcCiAgIC5yZXF1aXJlKGhvc3Rfb3MgPT0gJ2xpbnV4JywgZXJyb3Jf
bWVzc2FnZTogJ3ZmaW8tdXNlciBzZXJ2ZXIgaXMgc3VwcG9ydGVkIG9ubHkgb24gTGludXgnKSBc
CiAgIC5hbGxvd2VkKCkKIAotaGF2ZV90cG0gPSBnZXRfb3B0aW9uKCd0cG0nKSBcCi0gIC5yZXF1
aXJlKGhvc3Rfb3MgIT0gJ3dpbmRvd3MnLCBlcnJvcl9tZXNzYWdlOiAnVFBNIGVtdWxhdGlvbiBv
bmx5IGF2YWlsYWJsZSBvbiBQT1NJWCBzeXN0ZW1zJykgXAotICAuYWxsb3dlZCgpCisjIFRQTSBi
YWNrZW5kcworaGF2ZV90cG0gPSBnZXRfb3B0aW9uKCd0cG0nKS5hbGxvd2VkKCkKIAogIyB2aG9z
dAogaGF2ZV92aG9zdF91c2VyID0gZ2V0X29wdGlvbigndmhvc3RfdXNlcicpIFwKZGlmZiAtLWdp
dCBhL3Rlc3RzL3F0ZXN0L21lc29uLmJ1aWxkIGIvdGVzdHMvcXRlc3QvbWVzb24uYnVpbGQKaW5k
ZXggMGIyYjI3YTAuLjNkODM4NmVkIDEwMDY0NAotLS0gYS90ZXN0cy9xdGVzdC9tZXNvbi5idWls
ZAorKysgYi90ZXN0cy9xdGVzdC9tZXNvbi5idWlsZApAQCAtOTEsMTAgKzkxLDEwIEBAIHF0ZXN0
c19pMzg2ID0gXAogICAoY29uZmlnX2FsbF9kZXZpY2VzLmhhc19rZXkoJ0NPTkZJR19VU0JfVUhD
SScpIGFuZCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCiAgICBjb25m
aWdfYWxsX2RldmljZXMuaGFzX2tleSgnQ09ORklHX1VTQl9FSENJJykgPyBbJ3VzYi1oY2QtZWhj
aS10ZXN0J10gOiBbXSkgKyAgICAgICAgICAgIFwKICAgKGNvbmZpZ19hbGxfZGV2aWNlcy5oYXNf
a2V5KCdDT05GSUdfVVNCX1hIQ0lfTkVDJykgPyBbJ3VzYi1oY2QteGhjaS10ZXN0J10gOiBbXSkg
KyAgICAgICAgXAotICAoY29uZmlnX2FsbF9kZXZpY2VzLmhhc19rZXkoJ0NPTkZJR19UUE1fQ1JC
JykgPyBbJ3RwbS1jcmItdGVzdCddIDogW10pICsgICAgICAgICAgICAgICAgICBcCi0gIChjb25m
aWdfYWxsX2RldmljZXMuaGFzX2tleSgnQ09ORklHX1RQTV9DUkInKSA/IFsndHBtLWNyYi1zd3Rw
bS10ZXN0J10gOiBbXSkgKyAgICAgICAgICAgIFwKLSAgKGNvbmZpZ19hbGxfZGV2aWNlcy5oYXNf
a2V5KCdDT05GSUdfVFBNX1RJU19JU0EnKSA/IFsndHBtLXRpcy10ZXN0J10gOiBbXSkgKyAgICAg
ICAgICAgICAgXAotICAoY29uZmlnX2FsbF9kZXZpY2VzLmhhc19rZXkoJ0NPTkZJR19UUE1fVElT
X0lTQScpID8gWyd0cG0tdGlzLXN3dHBtLXRlc3QnXSA6IFtdKSArICAgICAgICBcCisgIChob3N0
X29zICE9ICd3aW5kb3dzJyBhbmQgY29uZmlnX2FsbF9kZXZpY2VzLmhhc19rZXkoJ0NPTkZJR19U
UE1fQ1JCJykgPyBbJ3RwbS1jcmItdGVzdCddIDogW10pICsgICAgICAgICAgICAgICAgICBcCisg
IChob3N0X29zICE9ICd3aW5kb3dzJyBhbmQgY29uZmlnX2FsbF9kZXZpY2VzLmhhc19rZXkoJ0NP
TkZJR19UUE1fQ1JCJykgPyBbJ3RwbS1jcmItc3d0cG0tdGVzdCddIDogW10pICsgICAgICAgICAg
ICBcCisgIChob3N0X29zICE9ICd3aW5kb3dzJyBhbmQgY29uZmlnX2FsbF9kZXZpY2VzLmhhc19r
ZXkoJ0NPTkZJR19UUE1fVElTX0lTQScpID8gWyd0cG0tdGlzLXRlc3QnXSA6IFtdKSArICAgICAg
ICAgICAgICBcCisgIChob3N0X29zICE9ICd3aW5kb3dzJyBhbmQgY29uZmlnX2FsbF9kZXZpY2Vz
Lmhhc19rZXkoJ0NPTkZJR19UUE1fVElTX0lTQScpID8gWyd0cG0tdGlzLXN3dHBtLXRlc3QnXSA6
IFtdKSArICAgICAgICBcCiAgIChjb25maWdfYWxsX2RldmljZXMuaGFzX2tleSgnQ09ORklHX1JU
TDgxMzlfUENJJykgPyBbJ3J0bDgxMzktdGVzdCddIDogW10pICsgICAgICAgICAgICAgIFwKICAg
KGNvbmZpZ19hbGxfZGV2aWNlcy5oYXNfa2V5KCdDT05GSUdfRTEwMDBFX1BDSV9FWFBSRVNTJykg
PyBbJ2Z1enotZTEwMDBlLXRlc3QnXSA6IFtdKSArICAgXAogICAoY29uZmlnX2FsbF9kZXZpY2Vz
Lmhhc19rZXkoJ0NPTkZJR19NRUdBU0FTX1NDU0lfUENJJykgPyBbJ2Z1enotbWVnYXNhcy10ZXN0
J10gOiBbXSkgKyAgICBcCkBAIC0yNzAsNyArMjcwLDcgQEAgcXRlc3RzX2FybSA9IFwKICAgKGNv
bmZpZ19hbGxfZGV2aWNlcy5oYXNfa2V5KCdDT05GSUdfTlBDTTdYWCcpID8gcXRlc3RzX25wY203
eHggOiBbXSkgKyBcCiAgIChjb25maWdfYWxsX2RldmljZXMuaGFzX2tleSgnQ09ORklHX1pZTlEn
KSA/IFsneGlsaW54LXp5bnEtc2RoY2ktdGVzdCddIDogW10pICsgXAogICAoY29uZmlnX2FsbF9k
ZXZpY2VzLmhhc19rZXkoJ0NPTkZJR19HRU5FUklDX0xPQURFUicpID8gWydoZXhsb2FkZXItdGVz
dCddIDogW10pICsgXAotICAoY29uZmlnX2FsbF9kZXZpY2VzLmhhc19rZXkoJ0NPTkZJR19UUE1f
VElTX0kyQycpID8gWyd0cG0tdGlzLWkyYy10ZXN0JywgJ3RwbS10aXMtaTJjLXN3dHBtLXRlc3Qn
XSA6IFtdKSArIFwKKyAgKGhvc3Rfb3MgIT0gJ3dpbmRvd3MnIGFuZCBjb25maWdfYWxsX2Rldmlj
ZXMuaGFzX2tleSgnQ09ORklHX1RQTV9USVNfSTJDJykgPyBbJ3RwbS10aXMtaTJjLXRlc3QnLCAn
dHBtLXRpcy1pMmMtc3d0cG0tdGVzdCddIDogW10pICsgXAogICAoY29uZmlnX2FsbF9kZXZpY2Vz
Lmhhc19rZXkoJ0NPTkZJR19WRVhQUkVTUycpID8gWyd0ZXN0LWFybS1tcHRpbWVyJ10gOiBbXSkg
KyBcCiAgIChjb25maWdfYWxsX2RldmljZXMuaGFzX2tleSgnQ09ORklHX01JQ1JPQklUJykgPyBb
J21pY3JvYml0LXRlc3QnXSA6IFtdKSArIFwKICAgKGNvbmZpZ19hbGxfZGV2aWNlcy5oYXNfa2V5
KCdDT05GSUdfU1RNMzJMNFg1X1NPQycpID8gcXRlc3RzX3N0bTMybDR4NSA6IFtdKSArIFwKQEAg
LTI4Niw3ICsyODYsNyBAQCBxdGVzdHNfYXJtID0gXAogIyBUT0RPOiBvbmNlIGFhcmNoNjQgVENH
IGlzIGZpeGVkIG9uIEFSTSAzMiBiaXQgaG9zdCwgbWFrZSBiaW9zLXRhYmxlcy10ZXN0IHVuY29u
ZGl0aW9uYWwKIHF0ZXN0c19hYXJjaDY0ID0gXAogICAoY3B1ICE9ICdhcm0nIGFuZCB1bnBhY2tf
ZWRrMl9ibG9icyA/IFsnYmlvcy10YWJsZXMtdGVzdCddIDogW10pICsgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgXAotICAoY29uZmlnX2FsbF9hY2NlbC5oYXNfa2V5KCdDT05GSUdfVENHJykg
YW5kIGNvbmZpZ19hbGxfZGV2aWNlcy5oYXNfa2V5KCdDT05GSUdfVFBNX1RJU19TWVNCVVMnKSA/
ICAgICAgICAgICAgXAorICAoaG9zdF9vcyAhPSAnd2luZG93cycgYW5kIGNvbmZpZ19hbGxfYWNj
ZWwuaGFzX2tleSgnQ09ORklHX1RDRycpIGFuZCBjb25maWdfYWxsX2RldmljZXMuaGFzX2tleSgn
Q09ORklHX1RQTV9USVNfU1lTQlVTJykgPyAgICAgICAgICAgIFwKICAgICBbJ3RwbS10aXMtZGV2
aWNlLXRlc3QnLCAndHBtLXRpcy1kZXZpY2Utc3d0cG0tdGVzdCddIDogW10pICsgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKICAgKGNvbmZpZ19hbGxfZGV2aWNlcy5o
YXNfa2V5KCdDT05GSUdfWExOWF9aWU5RTVBfQVJNJykgPyBbJ3hsbngtY2FuLXRlc3QnLCAnZnV6
ei14bG54LWRwLXRlc3QnXSA6IFtdKSArIFwKICAgKGNvbmZpZ19hbGxfZGV2aWNlcy5oYXNfa2V5
KCdDT05GSUdfWExOWF9WRVJTQUwnKSA/IFsneGxueC1jYW5mZC10ZXN0JywgJ3hsbngtdmVyc2Fs
LXRybmctdGVzdCddIDogW10pICsgXApAQCAtMjk0LDYgKzI5NCw3IEBAIHF0ZXN0c19hYXJjaDY0
ID0gXAogICAoY29uZmlnX2FsbF9kZXZpY2VzLmhhc19rZXkoJ0NPTkZJR19SQVNQSScpIGFuZCBo
b3N0X29zICE9ICd3aW5kb3dzJyA/CiAgICAgWydiY20yODM4LWdlbmV0LXRlc3QnXSA6IFtdKSAr
IFwKICAgKGNvbmZpZ19hbGxfYWNjZWwuaGFzX2tleSgnQ09ORklHX1RDRycpIGFuZCAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAorICAgaG9zdF9vcyAhPSAnd2lu
ZG93cycgYW5kICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBcCiAgICBjb25maWdfYWxsX2RldmljZXMuaGFzX2tleSgnQ09ORklHX1RQ
TV9USVNfSTJDJykgPyBbJ3RwbS10aXMtaTJjLXRlc3QnLCAndHBtLXRpcy1pMmMtc3d0cG0tdGVz
dCddIDogW10pICsgXAogICAoY29uZmlnX2FsbF9kZXZpY2VzLmhhc19rZXkoJ0NPTkZJR19BU1BF
RURfU09DJykgPyBxdGVzdHNfYXNwZWVkNjQgOiBbXSkgKyBcCiAgIChjb25maWdfYWxsX2Rldmlj
ZXMuaGFzX2tleSgnQ09ORklHX05QQ004WFgnKSA/IHF0ZXN0c19ucGNtOHh4IDogW10pICsgXAot
LSAKMi41Ni4xLndpbmRvd3MuMQoK

--_002_PSAP153MB06001FA59426464CBDACE4C3E32FAPSAP153MB0600APCP_--

