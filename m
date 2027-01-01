Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA8C606A684
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tnt.co.za header.i=@tnt.co.za header.a=rsa-sha256 header.s=selector1 header.b=MugEYoa9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjc0l-0006Ek-GZ; Fri, 01 Jan 2027 07:45:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jens@tnt.co.za>) id 1xjZM7-0007pq-0t
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 04:55:27 -0500
Received: from mail-norwayeastazon11023100.outbound.protection.outlook.com
 ([40.107.159.100] helo=OSPPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jens@tnt.co.za>) id 1xjZM3-0004tE-Lt
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 04:55:26 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mbc6O/nscP4MO0v+ATg5DUZwvwnQf1LqnzMeejZD11Hmd8dLNmEPmgD1I8m0HVai7mNLIEzmSXS5/MrNoYf/8nvmJXDCDys6jzbcVm/H/SNCDlqCwsTr+/ohXY1GFByzYRMN4rKW2Wi1/FHPKO9A6gfRG2Vnjp7tKdhAr3J4Bz1udc8G7j3hP7E9OuhQd+sUaFxrc77OxvJa7ty5U1S7Z+ZxFWyjA5aEnMPdTGFdy/+8ofhPOHuuEL0zyagfkn6tByer7QlNzCJR8kCSN+eVXD2VVIv3UpJJv3ilzTBz9UNFwFkYenFJSqSyUUet2ldQSlVLTl00jZC3KBzL6WNL1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dt3YmHU368Vg17i4+nv05nemjiwCitEurVE7aNq213M=;
 b=DLp2cWFV0vJQrim6QDJBoQsPxIlbhEKgHNsIW6iXRwWx1fOcq46VO8UD4Gjwx+hrCKELHlU9e9f4ksv3XOe2lTX+bcPymfQU7OEptQYQH4RgJb9clZ6WxSStYXIb7E9MsSklJymKDX5JFqzJhSCM+ai8W338Ma6ETyobOA4TdJ5j8VmNBEQzmCNtPUbjHyFG45PDsV09C1frpD8673R9rSDzBFZNAG9Vmw6eIDB5yhqMeTgORKhjmaObDpxveXSRwo+nVd2dRXjzoHkwu4Khs62Rg9RYR7clXuKlfaXMH7nSvXr/OjvZBZMvHgydKG7tRxZyxLfw6hFHhc6+TWHeGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tnt.co.za; dmarc=pass action=none header.from=tnt.co.za;
 dkim=pass header.d=tnt.co.za; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tnt.co.za; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dt3YmHU368Vg17i4+nv05nemjiwCitEurVE7aNq213M=;
 b=MugEYoa9OEXrUgx0IVDyxDB9Pf+3xxUoy36M4xELt+nOBLm6SBi8do1XBuJNM2pRdkJDQH4Ue9OoLXNXNhk8/jUIowBmH9Tno10lzl7vIXbmnf4h6dmxRgkWmZIBhxSjC/MCi/xnMKfSxQQ8MmTm5XgAIUGJ2vR1Hjbk71bG1wc=
Received: from VI1PR01MB4270.eurprd01.prod.exchangelabs.com
 (2603:10a6:803:65::23) by CPHPR01MB768755.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Fri, 1 Jan 2027 09:50:15 +0000
Received: from VI1PR01MB4270.eurprd01.prod.exchangelabs.com
 ([fe80::14a9:26ba:9005:1a9f]) by VI1PR01MB4270.eurprd01.prod.exchangelabs.com
 ([fe80::14a9:26ba:9005:1a9f%5]) with mapi id 15.21.0779.008; Fri, 1 Jan 2027
 09:50:14 +0000
From: =?iso-8859-1?Q?Jens_von_B=FClow?= <jens@tnt.co.za>
To: BALATON Zoltan <balaton@eik.bme.hu>, Helge Deller <deller@kernel.org>
CC: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, Fabiano Rosas
 <farosas@suse.de>, Alexander Bulekov <alxndr@bu.edu>, Stefan Hajnoczi
 <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>, Paolo Bonzini
 <pbonzini@redhat.com>, Darren Kenny <darren.kenny@oracle.com>, Laurent Vivier
 <lvivier@redhat.com>, Craig Lalley <mr_lalley@yahoo.com>,
 =?iso-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 =?iso-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@mailo.com>, Helge Deller
 <deller@gmx.de>
Subject: RE: [PULL 1/7] hw/scsi/lsi53c895a: Factor out
 lsi_reset_operating_registers()
Thread-Topic: [PULL 1/7] hw/scsi/lsi53c895a: Factor out
 lsi_reset_operating_registers()
Thread-Index: AQHdl9SASFsz20wicECEqJf/eU5K57d1t/0AgAK77fo=
Date: Fri, 1 Jan 2027 09:50:14 +0000
Message-ID: <VI1PR01MB427044587F290E210EEF36D8912EA@VI1PR01MB4270.eurprd01.prod.exchangelabs.com>
References: <20261229203750.48144-1-deller@kernel.org>
 <20261229203750.48144-2-deller@kernel.org>
 <68aa9bf5-51b2-d88a-13cf-f8e50a0f508b@eik.bme.hu>
In-Reply-To: <68aa9bf5-51b2-d88a-13cf-f8e50a0f508b@eik.bme.hu>
Accept-Language: en-ZA, en-US
Content-Language: en-ZA
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-reactions: allow
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tnt.co.za;
x-ms-traffictypediagnostic: VI1PR01MB4270:EE_|CPHPR01MB768755:EE_
x-ms-publictraffictype: Email
client-request-id: 67512a16-d580-4084-bbf9-a90821748b1c
request-id: 5146c120-dd7c-4344-dea8-08df67eca2a9
x-ms-office365-filtering-correlation-id: 5146c120-dd7c-4344-dea8-08df67eca2a9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|19092799006|7416014|261223233116899003|376014|22082099003|18002099003|38070700021|10067099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261102123227099003|261021135927099003|261009223027099003|6133799003|4143699003|56012099006|13003099007|8096899003;
x-microsoft-antispam-message-info: TnCO6My/HBvv/bVBFWwnaHQ0dixnPlJXe9Skif4uzEwiIeYNcBD2AyxxnvXeuLQlMSlfvachfp6FCVrqXYWGu6i7D7Gfu/m1SJSx3kUcPpQsmH5wZ942mDRYBtqCQyiv64brbUZg+KY2Brz0zxNCPBvC196x1E0W7FmiLeRAacDveHgGYZM9RKDcOitVvrbIPSR7Jy0HoBDWauLN4eDpvuEjIRMWnV69eDjHQNtBqekkGa/KzCi9xgiAZvXpRHx2mYpuSwi8XV4E7IqSN/39kZ6547AwYpZpGhxmhegPRLINQsAItag44W1WlmCxFpWUVzNxa/3Zm/X05D0q0Emh/GI5Oict51JamK9ys5BPu8jxJ9l9e8seyhb3Xp7ERs6bfhbz6MoGCib12ebxYr8lXpJSPM1v7Gpu9UhQcDb/Ikwa2DkOr9s6cjBDIoipTPuKEHJbtegDs1cWaMv41t3JEnRCTkX/lgLVvnImvXu6jyYmw5sH4LB7NYFTvzxV093H9U3IAGDsav5KWq4C2Yb7IYvtOEvv10LjOTTPj1AFQCohcqREQRempTO5Hom6pxmhmYqX8GwOt8l4wjxvZC7esUbhDTYsijHO8vZ1yVLk5P2O2qzDYbtkyBo0zTs4SlFm2MKIez/y/w7jpMsTDGIOCqaCSkQnny93dQXpPsmN7VI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(7416014)(261223233116899003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261102123227099003)(261021135927099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(13003099007)(8096899003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?CVSMcwn5gWu2/DjTyp0wo3eYrbBBYxJpm5bkFQKPDcl/TtWJYfmpaFgAA/?=
 =?iso-8859-1?Q?iPjI0AZ/8JjH7sEcmaDVtI7mbd0k0ANJwge9Nf+ZUlv2k+L+rkTnqPCua0?=
 =?iso-8859-1?Q?QBU4X0tJOUpwsi2t0iwYzGudiyaPNWjUFCen1qplv1jhUCjJBxTy4aOU8F?=
 =?iso-8859-1?Q?i9uGchoFMA1N5qC/zdo+z98iOSwv57POJWuJaSXv+FQBDRIh6Sl3DrnDbT?=
 =?iso-8859-1?Q?UkJn69wN1qECcZNxHD7IsgLib9nYFh12lFBZbI2qUn5u4gu8eN39yWnjm6?=
 =?iso-8859-1?Q?ckupMcjQNV/lkKlpsgIE085mewu1lQcH79vA4dcohvpp042FSgUWqX/qfI?=
 =?iso-8859-1?Q?SPaSAOi44HTGNL+lykT57XIJcJVsupBGIYayv40ue9y093Ir3iU/IY7FLd?=
 =?iso-8859-1?Q?JCtsbuGkH5xdGDl0IhWZFiPTBSAzv/uMyLFz1mn2inCkUbPjB4/OO6KQOk?=
 =?iso-8859-1?Q?GbiQ4ulvX+p+ZEG74lZUBIH9CCmCOuBR7sfEDEBXMIzJ1cQ/dHRDeWgGGD?=
 =?iso-8859-1?Q?fdrOuCbDcjBII73D3HcGt+Tnw82VLENjj0lkK10pImUlfVn4Ezz/lTNss+?=
 =?iso-8859-1?Q?lEA0mhT7hLMSCDJyIUDhawSEeJvtsd7KRDWnDG2QtmMjAI1wq3R6SRz4JT?=
 =?iso-8859-1?Q?B0jkz5UDcH6hlUXsW7wNzx+31VKRyv52aBFvtq9G+JJNXCP27bH8K7dchl?=
 =?iso-8859-1?Q?4U8Xjo+H/Jr5hDFHJsuP5HQ5UnyIGA5GplVVKhZjcVvHT2yqF3haqOJvQ8?=
 =?iso-8859-1?Q?zbFpgIsM4DhOyiY56cjo4EVtbQmMfiC9KG8Z7FPV8ncwNRf92uJXweqKVq?=
 =?iso-8859-1?Q?IIEHNsX0AN1kB1KY2CpFAmptGiVfmhyGESaJxasw25krFnkVI0kdc+ss6Y?=
 =?iso-8859-1?Q?tyCiUL9D777b9uDQ5Pm5XjRLil7YOstOXM0NF/epyllQnXlhvCObYfR7PS?=
 =?iso-8859-1?Q?/iQgkYpl02PmqYrcTzOLFiRlrtZyJrMGGeYS/H4hOHMsHUpGagzhQiidGv?=
 =?iso-8859-1?Q?htagC0QYVqF3YmqV1OFVLaadeyj6XRLHmYv2NYfAGpjPPxtaLKhzefEOhc?=
 =?iso-8859-1?Q?Hsnwy8SBNnEZ066Jm9Vsd5ywVFtoQiO1E8ySlqLwTrwDnqTGwwwpbW/GcN?=
 =?iso-8859-1?Q?d/fX71Zp1yYbl/2WGyhkzkBKFeNTgl885+kCX4C4lhN2JCBpSqjlJQfm40?=
 =?iso-8859-1?Q?wP69oSPhf0SZlWunUOL36el0mnaNQzQIFM+O69OjxB8ncqYsQlo4sDeobF?=
 =?iso-8859-1?Q?tzBYXkEojpbPBzof9Ay4/Wm+RttOshGyuQE0wPEsS4QDpKyeC5Ppx1SYsN?=
 =?iso-8859-1?Q?ZatjQp/t8BYyFqiFJ/sJ5yqKfPwawUHip8irehp3+lmatgD+0/6T2zSqoR?=
 =?iso-8859-1?Q?nwwfDKV1StJS0yr6SbF9kEdV9EUVvgt7FjmehIWnQHbD4MEfLSIe4dHrpt?=
 =?iso-8859-1?Q?At0GpuRXYrSXY1h7ai9sb0izvha9Yt6OucEdA0O0oBrrwkxMYI3+e221XJ?=
 =?iso-8859-1?Q?zNxzZD/g9yEXGANqQwQodfnYRWHHJ2AxLItnL1gWPzxb5DsCRoW+tCkxq5?=
 =?iso-8859-1?Q?yaN2/NQDpwphhRURjP44UXp67IVjcNhAfaS9sbcXcTA4nnv9D3bUSSbfXJ?=
 =?iso-8859-1?Q?8yKCMPMrP+6d6vvlt7Q+DtWrk474A3DSKpzqb7FbWSSVYirssrUR7MPuiu?=
 =?iso-8859-1?Q?enBpGNYDhOUdMszo8rPabF3BV+AcPhULTnFR+j/TRGGOS7e910vcUjohFF?=
 =?iso-8859-1?Q?RtMXw44v15s2SlzuY5bXeKz2rc8Wsa86XVYU87PO/QlmFhUG//9tPwQ7FN?=
 =?iso-8859-1?Q?gpsTGL4b7A=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_VI1PR01MB427044587F290E210EEF36D8912EAVI1PR01MB4270eurp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: tnt.co.za
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI1PR01MB4270.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5146c120-dd7c-4344-dea8-08df67eca2a9
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 09:50:14.8853 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 781de22c-6db3-446a-a3f4-a1c4f71c2e62
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KgeJUsTgt38M/mHOSoO323P/kHNc3rfvZgZvTj7L3xOpHnAMXTG95FfiTrgpe7DE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR01MB768755
Received-SPF: pass client-ip=40.107.159.100; envelope-from=jens@tnt.co.za;
 helo=OSPPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 01 Jan 2027 07:45:29 -0500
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_VI1PR01MB427044587F290E210EEF36D8912EAVI1PR01MB4270eurp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Zoltan,

Thanks for raising this.

Patch 2 helps explain the split. The device reset path expects the requests=
 to have been drained by the time lsi_soft_reset() runs. ISTAT0.SRST cancel=
s the controller's own requests without resetting the targets, then resets =
the same registers and restores DCNTL.COM.

I agree that the placement of the assertions deserves a closer look. Should=
n't s->current be NULL and s->queue be empty after lsi_cancel_all_requests(=
) too? If both callers guarantee that, could we check those conditions at e=
ntry to lsi_reset_operating_registers(), before changing any state?

I reported the original reset behaviour, so I'm happy to check this. I'll w=
rite and run a qtest with a SCSI request outstanding when SRST is issued. I=
'll check that the controller clears the request and that the next command =
succeeds without a new UNIT ATTENTION. I'll also check the queue and curren=
t request on both reset paths and report back here with the results.

Thanks,
Jens



________________________________
From: BALATON Zoltan <balaton@eik.bme.hu>
Sent: Wednesday, 30 December 2026 15:38:32
To: Helge Deller <deller@kernel.org>
Cc: qemu-devel@nongnu.org <qemu-devel@nongnu.org>; Fabiano Rosas <farosas@s=
use.de>; Alexander Bulekov <alxndr@bu.edu>; Stefan Hajnoczi <stefanha@redha=
t.com>; Fam Zheng <fam@euphon.net>; Paolo Bonzini <pbonzini@redhat.com>; Da=
rren Kenny <darren.kenny@oracle.com>; Laurent Vivier <lvivier@redhat.com>; =
Craig Lalley <mr_lalley@yahoo.com>; Jens von B=FClow <jens@tnt.co.za>; Phil=
ippe Mathieu-Daud=E9 <philmd@oss.qualcomm.com>; Philippe Mathieu-Daud=E9 <p=
hilmd@mailo.com>; Helge Deller <deller@gmx.de>
Subject: Re: [PULL 1/7] hw/scsi/lsi53c895a: Factor out lsi_reset_operating_=
registers()

On Tue, 29 Dec 2026, Helge Deller wrote:
> From: Craig Lalley <mr_lalley@yahoo.com>
>
> Move the register reset code to its own function, so a software
> reset can use it without going through lsi_soft_reset().
>
> No functional change.

This is too late for this series but it would be nice to wait for review
before a pull. At least 1-2 weeks is usual especially when there's no rush
before a freeze.

> Reported-by: Jens von Bulow <jens@tnt.co.za>
> Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>

Please use AI-used-for tag if needed as described in
https://www.qemu.org/docs/master/devel/llm-usage.html
(The reason is that LLMs tend to make different mistakes than people so it
helps review to know what to look for.)

One more comment below at the end.

> Signed-off-by: Philippe Mathieu-Daud=E9 <philmd@oss.qualcomm.com>
> Signed-off-by: Philippe Mathieu-Daud=E9 <philmd@mailo.com>
> Signed-off-by: Helge Deller <deller@gmx.de>
> ---
> hw/scsi/lsi53c895a.c | 16 +++++++++++++---
> 1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
> index 2a7c6e9c8d..ebc83cc60d 100644
> --- a/hw/scsi/lsi53c895a.c
> +++ b/hw/scsi/lsi53c895a.c
> @@ -270,9 +270,13 @@ static lsi_request *get_pending_req(LSIState *s)
>     return NULL;
> }
>
> -static void lsi_soft_reset(LSIState *s)
> +/*
> + * Reset the controller's own operating registers and sequencer state to
> + * their defaults without touching PCI configuration space, the SCSI bus=
,
> + * or attached SCSI devices.
> + */
> +static void lsi_reset_operating_registers(LSIState *s)
> {
> -    trace_lsi_reset();
>     s->carry =3D 0;
>
>     s->msg_action =3D LSI_MSG_ACTION_COMMAND;
> @@ -339,9 +343,15 @@ static void lsi_soft_reset(LSIState *s)
>     s->sbc =3D 0;
>     s->csbc =3D 0;
>     s->sbr =3D 0;
> +    timer_del(s->scripts_timer);
> +}
> +
> +static void lsi_soft_reset(LSIState *s)
> +{
> +    trace_lsi_reset();
> +    lsi_reset_operating_registers(s);
>     assert(QTAILQ_EMPTY(&s->queue));
>     assert(!s->current);
> -    timer_del(s->scripts_timer);
> }

This leaves only two asserts in this function which looks odd. Why are
these only needed here and not in other resets? It looks like these
asserts should be moved elsewhere and this function (thus this patch) is
not necessary. It's still not too late to clarify this and maybe fix it as
a follow up.

Regards,
BALATON Zoltan

--_000_VI1PR01MB427044587F290E210EEF36D8912EAVI1PR01MB4270eurp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
</head>
<body>
<div dir=3D"auto">Hi Zoltan,<br>
<br>
Thanks for raising this.</div>
<div dir=3D"auto" style=3D"font-family: Aptos, Aptos_MSFontService, -apple-=
system, Roboto, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(3=
3, 33, 33);">
<br>
</div>
<div dir=3D"auto">Patch 2 helps explain the split. The device reset path ex=
pects the requests to have been drained by the time lsi_soft_reset() runs. =
ISTAT0.SRST cancels the controller's own requests without resetting the tar=
gets, then resets the same registers
 and restores DCNTL.COM.<br>
<br>
I agree that the placement of the assertions deserves a closer look. Should=
n't s-&gt;current be NULL and s-&gt;queue be empty after lsi_cancel_all_req=
uests() too? If both callers guarantee that, could we check those condition=
s at entry to lsi_reset_operating_registers(),
 before changing any state?<br>
<br>
I reported the original reset behaviour, so I'm happy to check this. I'll w=
rite and run a qtest with a SCSI request outstanding when SRST is issued. I=
'll check that the controller clears the request and that the next command =
succeeds without a new UNIT ATTENTION.
 I'll also check the queue and current request on both reset paths and repo=
rt back here with the results.<br>
<br>
Thanks,<br>
Jens</div>
<div dir=3D"auto" style=3D"font-family: Aptos, Aptos_MSFontService, -apple-=
system, Roboto, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(3=
3, 33, 33);">
<br>
</div>
<div dir=3D"auto" style=3D"font-family: Aptos, Aptos_MSFontService, -apple-=
system, Roboto, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(3=
3, 33, 33);">
<br>
</div>
<div style=3D"font-family: Aptos, Aptos_MSFontService, -apple-system, Robot=
o, Arial, Helvetica, sans-serif; font-size: 12pt; color: rgb(33, 33, 33);" =
dir=3D"auto">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div id=3D"x_divRplyFwdMsg" dir=3D"auto"><span style=3D"font-family: Calibr=
i, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);"><b>From:</b> BALATON =
Zoltan &lt;balaton@eik.bme.hu&gt;<br>
<b>Sent:</b> Wednesday, 30 December 2026 15:38:32<br>
<b>To:</b> Helge Deller &lt;deller@kernel.org&gt;<br>
<b>Cc:</b> qemu-devel@nongnu.org &lt;qemu-devel@nongnu.org&gt;; Fabiano Ros=
as &lt;farosas@suse.de&gt;; Alexander Bulekov &lt;alxndr@bu.edu&gt;; Stefan=
 Hajnoczi &lt;stefanha@redhat.com&gt;; Fam Zheng &lt;fam@euphon.net&gt;; Pa=
olo Bonzini &lt;pbonzini@redhat.com&gt;; Darren Kenny &lt;darren.kenny@orac=
le.com&gt;;
 Laurent Vivier &lt;lvivier@redhat.com&gt;; Craig Lalley &lt;mr_lalley@yaho=
o.com&gt;; Jens von B=FClow &lt;jens@tnt.co.za&gt;; Philippe Mathieu-Daud=
=E9 &lt;philmd@oss.qualcomm.com&gt;; Philippe Mathieu-Daud=E9 &lt;philmd@ma=
ilo.com&gt;; Helge Deller &lt;deller@gmx.de&gt;<br>
<b>Subject:</b> Re: [PULL 1/7] hw/scsi/lsi53c895a: Factor out lsi_reset_ope=
rating_registers()</span>
<div dir=3D"auto">&nbsp;</div>
</div>
<div dir=3D"auto" class=3D"PlainText" style=3D"font-size: 11pt;">On Tue, 29=
 Dec 2026, Helge Deller wrote:<br>
&gt; From: Craig Lalley &lt;mr_lalley@yahoo.com&gt;<br>
&gt;<br>
&gt; Move the register reset code to its own function, so a software<br>
&gt; reset can use it without going through lsi_soft_reset().<br>
&gt;<br>
&gt; No functional change.<br>
<br>
This is too late for this series but it would be nice to wait for review<br=
>
before a pull. At least 1-2 weeks is usual especially when there's no rush<=
br>
before a freeze.<br>
<br>
&gt; Reported-by: Jens von Bulow &lt;jens@tnt.co.za&gt;<br>
&gt; Signed-off-by: Craig Lalley &lt;mr_lalley@yahoo.com&gt;<br>
<br>
Please use AI-used-for tag if needed as described in<br>
<a href=3D"https://www.qemu.org/docs/master/devel/llm-usage.html">https://w=
ww.qemu.org/docs/master/devel/llm-usage.html</a><br>
(The reason is that LLMs tend to make different mistakes than people so it<=
br>
helps review to know what to look for.)<br>
<br>
One more comment below at the end.<br>
<br>
&gt; Signed-off-by: Philippe Mathieu-Daud=E9 &lt;philmd@oss.qualcomm.com&gt=
;<br>
&gt; Signed-off-by: Philippe Mathieu-Daud=E9 &lt;philmd@mailo.com&gt;<br>
&gt; Signed-off-by: Helge Deller &lt;deller@gmx.de&gt;<br>
&gt; ---<br>
&gt; hw/scsi/lsi53c895a.c | 16 +++++++++++++---<br>
&gt; 1 file changed, 13 insertions(+), 3 deletions(-)<br>
&gt;<br>
&gt; diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c<br>
&gt; index 2a7c6e9c8d..ebc83cc60d 100644<br>
&gt; --- a/hw/scsi/lsi53c895a.c<br>
&gt; +++ b/hw/scsi/lsi53c895a.c<br>
&gt; @@ -270,9 +270,13 @@ static lsi_request *get_pending_req(LSIState *s)<=
br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; return NULL;<br>
&gt; }<br>
&gt;<br>
&gt; -static void lsi_soft_reset(LSIState *s)<br>
&gt; +/*<br>
&gt; + * Reset the controller's own operating registers and sequencer state=
 to<br>
&gt; + * their defaults without touching PCI configuration space, the SCSI =
bus,<br>
&gt; + * or attached SCSI devices.<br>
&gt; + */<br>
&gt; +static void lsi_reset_operating_registers(LSIState *s)<br>
&gt; {<br>
&gt; -&nbsp;&nbsp;&nbsp; trace_lsi_reset();<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; s-&gt;carry =3D 0;<br>
&gt;<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; s-&gt;msg_action =3D LSI_MSG_ACTION_COMMAND;<b=
r>
&gt; @@ -339,9 +343,15 @@ static void lsi_soft_reset(LSIState *s)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; s-&gt;sbc =3D 0;<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; s-&gt;csbc =3D 0;<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; s-&gt;sbr =3D 0;<br>
&gt; +&nbsp;&nbsp;&nbsp; timer_del(s-&gt;scripts_timer);<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void lsi_soft_reset(LSIState *s)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp; trace_lsi_reset();<br>
&gt; +&nbsp;&nbsp;&nbsp; lsi_reset_operating_registers(s);<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; assert(QTAILQ_EMPTY(&amp;s-&gt;queue));<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; assert(!s-&gt;current);<br>
&gt; -&nbsp;&nbsp;&nbsp; timer_del(s-&gt;scripts_timer);<br>
&gt; }<br>
<br>
This leaves only two asserts in this function which looks odd. Why are<br>
these only needed here and not in other resets? It looks like these<br>
asserts should be moved elsewhere and this function (thus this patch) is<br=
>
not necessary. It's still not too late to clarify this and maybe fix it as<=
br>
a follow up.<br>
<br>
Regards,<br>
BALATON Zoltan</div>
</body>
</html>

--_000_VI1PR01MB427044587F290E210EEF36D8912EAVI1PR01MB4270eurp_--

