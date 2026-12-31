Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFCE606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=YNkFcQ6r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjGvx-0004GI-2E; Thu, 31 Dec 2026 09:15:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <v-yidalee@microsoft.com>)
 id 1xj9rJ-0002XQ-Do
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 01:41:57 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <v-yidalee@microsoft.com>)
 id 1xj9rH-0006LR-I2
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 01:41:57 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gaz+azLgFfuhgCQRwgtte922TC90E1VAGSfN5ifIbATnJdL9oabdaER57/Be543N1iShAbSqW7Pm/qQGgOEPhAufp8fLDqavvbo+PW0iS5N3V+Zm8naeUn6Me55Yk3gGrTtxiucpNJt7wh5WiQCWS25hms/0CgvKgPljcj0lxgJlqRiwrcyhPYY+zSeT0An7soHY0TpjgxMUGsySpzF6s5KHDaR6UZ6bMjsflnlV+hyHJJ8vjrSKOpPm6C/I2qJmH+ahGOsYTb/HspQbndovGHvhrpQizJlw2T0LgElWlCbNzzwOX3ZcyyWZcplPLHyDhB9LzhaepB66rywWLoLpVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:MIME-Version; 
 bh=gwj9hPrfp6k6LxnVnxeWF9oDeoSq78RxjocGfgNntPA=;
 b=YIHj0XqNUDikyOTIQ/cZsPuOxiEqxdELFj4t7yG8haZiWjgggkEo0HrgsLnFUUg5THnMZRYwgH2DtoqLf0IDuxZDGtShN+spr/LEMrqQU9rUMCqhNtstIxDlS68Q2WU6eMdY20Y8x/7R1mtfrs1+GfukOCyotQjnYAtiYaaWBXta/cvS2zIZ5c9lzjB6DbyQKH3ajZqQJzI4ffB9QLKmaDUsFylIarvQ87Ap0nkzHSQLZK31rMiHRBJdfPMJbDOihoVMaqzjE21bKgrRBzRybpumuE3fGzgo3Zf1z6B6cMVbtBqWP/mt+2efUR2Bq4jr8GPv5n/IpFW2ipyLHJfCHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gwj9hPrfp6k6LxnVnxeWF9oDeoSq78RxjocGfgNntPA=;
 b=YNkFcQ6r12xXlrwpHVIr0QqylsYcCMJtI1SZWZokVECo94CeiHRupTWk5/CKRHhCoJWYzdbrjGTOn0WM1FYSm0LnyFF++A17JXZKq7rWDgFL7L3G8Khup2QsshuwqctX8sofCcnvcsk6a5CqM1KS1ghdOTFSeyjKT1KRzlymIAM=
Received: from PSAP153MB0600.APCP153.PROD.OUTLOOK.COM (2603:1096:301:58::9) by
 SE3P153MB2147.APCP153.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 31 Dec 2026 06:41:48 +0000
Received: from PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
 ([fe80::f8ce:80d1:9c42:c06f]) by PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
 ([fe80::f8ce:80d1:9c42:c06f%5]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 06:41:48 +0000
From: "Derek Lee (UST Global Inc)" <v-yidalee@microsoft.com>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "stefanb@linux.ibm.com" <stefanb@linux.ibm.com>, "armbru@redhat.com"
 <armbru@redhat.com>, "eblake@redhat.com" <eblake@redhat.com>, Paolo Bonzini
 <pbonzini@redhat.com>, "marcandre.lureau@redhat.com"
 <marcandre.lureau@redhat.com>, "berrange@redhat.com" <berrange@redhat.com>,
 "James.Bottomley@HansenPartnership.com"
 <James.Bottomley@HansenPartnership.com>, Marc Chen <Marc.Chen@microsoft.com>
Subject: [PATCH 3/3] docs: Document the mssim TPM backend
Thread-Topic: [PATCH 3/3] docs: Document the mssim TPM backend
Thread-Index: AQHdmPICLhbrvIjkcE6HC478P4o6qw==
Date: Thu, 31 Dec 2026 06:41:48 +0000
Message-ID: <PSAP153MB06001D2482FB813BFF3D4FA4E32FA@PSAP153MB0600.APCP153.PROD.OUTLOOK.COM>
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
x-ms-traffictypediagnostic: PSAP153MB0600:EE_|SE3P153MB2147:EE_
x-ms-publictraffictype: Email
client-request-id: d9b62b5d-d622-4770-93fc-70f767eb021c
request-id: 5aa41f6a-e162-4232-3ea0-08df67092551
x-ms-office365-filtering-correlation-id: 5aa41f6a-e162-4232-3ea0-08df67092551
x-ld-processed: 72f988bf-86f1-41af-91ab-2d7cd011db47,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|6049299003|366016|261223233116899003|18002099003|22082099003|38070700021|7146999003|10067099003|261022105027099003|261026140227099003|261028144727099003|11063799006|56012099006|4053099003;
x-microsoft-antispam-message-info: qSYqUHYtGiJStkAq3dTfzIIqXVJFMP5Nqd3Otf0MxZ7lVBFzjxjgIvO1f6OW1b70zLsvzahQTUVnzpA7u53oac2ty9dZDVRa0NEWTDdGri8nTyoafKvUCskMdLBh26/8TQ70XBVSN0a3PQnDtLABjX5//7PVX8a6m6RV+g+izF9mQa2/C7z4XozpR8vROz164siNbcAPAHEekTm47g6hLXsIvrZ4T8qwkmJEN81HILW7OW9lDwa6NhP09hZU3AwYt2zAACNdOmjKqwyo7N0Zkk4BGtne43f1JbOcUYh98q+XRrq5KnfMNunkHwNxWCs7DbE9C5XMCnRysrqhxzozit4VkcwcKXS5hzjfyDXOu6WNzECbQWoEQUj9z/zXgqvUYv+DrQELakCTcEyRb+uejf1NkJUyEnx6KWvRaTGcnSCrrwejf1OYjANopSNFGPXbiyS+03yNYhdyxhtNzQZbqfA5YzlShZ+fUmsKRmOwSfLuhmLyBvXex8KEw5nYTkDO0adk/gCIQoEXX5CDDQ4h1yED2jjBB1O8AdmZIzOfrfE5sWWI7Sc9jUzn6Yy1Db1dPLf8JxiRsDcwmhlbC4r9wqgmGUEzxogCV13DWzrJzFPsWM4QljINkWsgWX12gOy1msKq/G2PgixJZa0S6p2epHXRRDiDmAsnyMpac0ixb1M=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(6049299003)(366016)(261223233116899003)(18002099003)(22082099003)(38070700021)(7146999003)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006)(4053099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?sm/3DDALCzWrIcHyTY3O9qN8Fef46Qp6tVe65xbGL3zjAn0yI4psaphSQGSv?=
 =?us-ascii?Q?SNnMpa8gHjlv2ZtR2a5oeMBu2UHQ62g4MB+TFU9LqYBLhzubNe3M/vjGgvd8?=
 =?us-ascii?Q?SbWOoeheZy2c+Mr3RVY02GBZ8T/mwJzyqzA3LfcYnSk7hEp6/Ft5ABH8Bp41?=
 =?us-ascii?Q?gi6193pllHMHzdgDIT2Rk5dD/zYq/owW6LNjEukxsk287rCvMsqqf7+KkMYt?=
 =?us-ascii?Q?OBsyXSWgpbz1c1kWTg/YdHX19Xcgp6mK7OeLval3cDYp7eYdcjHQhYZaL9wI?=
 =?us-ascii?Q?Ryth+YZNNY8hNM0b/amSQDRIlUi8tyr5GRTvwcK+Yf+M7I8Mlq+8IcskRcNu?=
 =?us-ascii?Q?fCzuu6kDYuVn+2xPIX2M+G6vpPKYpVAdzspQm88pOsOlJ/TwZfxqpJ7VSeF8?=
 =?us-ascii?Q?T+ORlUGe+GHTIFPkpHTkp1BON9AlWqzxEa3kaizDp3aCq8iy0k8cT1FXKtuG?=
 =?us-ascii?Q?8KwIpmj9bK6j0YAdvjchDQWbirLs6u4nu3tXbPORd/O2bu1tdgI2gZvyqOhZ?=
 =?us-ascii?Q?JKXR1xO8I/8Unr19TWDWMKUg49eKBmQl4JHl7HfJYof+Usq/O/ljqWlNip5f?=
 =?us-ascii?Q?f6KHEmy/Qbc4ywjYmTsIWZG8iqhvTjV464ageiOh7QMOQnxhEZsb2Nfyw5VI?=
 =?us-ascii?Q?a5EeX0SPNPG/waK62CIOQPU+oU7USsy7qY7qY+im5zEniunNn5+xzf+RN++G?=
 =?us-ascii?Q?IN6niFbZEVYiAvmRX9v/W/ZBL+dLtD2CcpTeMJPfhpLy68iHPCy81qxikDso?=
 =?us-ascii?Q?aLSKH05XNEj+Lun/bBRD46hUm5WqaiINNCRrg4r2eeXn6QCQOD/vrS4whL0D?=
 =?us-ascii?Q?4O8nchXQ/ECZEFP/tZn8nJ7nVVhDr08PviEPp4gh8Ww0atXXAjfXORNBel8s?=
 =?us-ascii?Q?+K3QJM0RjwoI7kAU2rSF+zHP4D0iircrJSDEprMzebZc+nJ+FUll5rxVOMRX?=
 =?us-ascii?Q?E7IriLjjk2MxjRkneDf50Sl2DRQoXN4xRZX2FAhtJe2zDf8F+iMl6GcodIZ+?=
 =?us-ascii?Q?xaSANqtTXshECIjLEq1gSmGYefr35txrcZN2iZzmC0fI/7d/VjCm4tdFD5Xt?=
 =?us-ascii?Q?k1XusVF4xKJYQqYFL6o42XNmwW+Mkges7vE1T5spriKyMip3y8vJQkY24hiz?=
 =?us-ascii?Q?CyivnfUSCI49qeo594vgVYIy00hcb8ioFefGili1gtLdKSv9f9vZBrTsXMwW?=
 =?us-ascii?Q?+sYxIWamcc/OOPYt3eMCIFbxVkMrWsYvoVZxOAz+ttbfPureryEdvuPs494b?=
 =?us-ascii?Q?wMt+zrRTB5WOtMeHT4qyJfgErrPV88SfePieHyeBDBEY1p+YHU0tE+JSyAlr?=
 =?us-ascii?Q?ZQGJwkjX4TS3AqoKS/p+vbTdLfoLR7QawWlaPT8jPzZjnOFeJhtI8sLtzFq4?=
 =?us-ascii?Q?Ph9ZUauivSRibLX36DG+9nWFV7LDiSGgDYu/PaGNC2AFKZ56/U69WYv2BkVA?=
 =?us-ascii?Q?PFmrsiamgL5Jwize8ZACDjhdqZHArjtoo8ij7d5pnhfM1wMYw7qvTc1Xs1Xs?=
 =?us-ascii?Q?8WHMUyu+2LnKBqGpf86Lv0u4efIWm1EQOwFbddWUPctfl/Aplo7cTAzc9noJ?=
 =?us-ascii?Q?sEHhmBE07BxaJRVpFu12Jpdyodyjb0kQoP3Cebm8Nbrj/0OzBn4EGi9oxnGJ?=
 =?us-ascii?Q?TorRnq2E09MHpCF0hIaltXfMJ3BjHJfltrQTHAAG91e+CD+c3qH6kfF5LVe4?=
 =?us-ascii?Q?CrjhGQ=3D=3D?=
Content-Type: multipart/mixed;
 boundary="_002_PSAP153MB06001D2482FB813BFF3D4FA4E32FAPSAP153MB0600APCP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 5aa41f6a-e162-4232-3ea0-08df67092551
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 06:41:48.7869 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yKkCJUDylB6yPKGfMu8ddrMppgmpJnj0FVqLepMKPS6809QeOS06ZxDAz7vZfWKY83dWI0H+qbnj0RT8QbbCpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3P153MB2147
Received-SPF: pass client-ip=2a01:111:f403:c406::3;
 envelope-from=v-yidalee@microsoft.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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

--_002_PSAP153MB06001D2482FB813BFF3D4FA4E32FAPSAP153MB0600APCP_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Patch attached as plain text (my mail client cannot send patches inline wit=
hout mangling them).

Describe the "-tpmdev mssim" option in qemu-options.hx and add a section
on the mssim device to the TPM specification.

Signed-off-by: Yi Ta Lee <v-yidalee@microsoft.com>=

--_002_PSAP153MB06001D2482FB813BFF3D4FA4E32FAPSAP153MB0600APCP_
Content-Type: application/octet-stream;
	name="0003-docs-Document-the-mssim-TPM-backend.patch"
Content-Description: 0003-docs-Document-the-mssim-TPM-backend.patch
Content-Disposition: attachment;
	filename="0003-docs-Document-the-mssim-TPM-backend.patch"; size=4080;
	creation-date="Wed, 30 Dec 2026 10:52:39 GMT";
	modification-date="Thu, 31 Dec 2026 06:41:48 GMT"
Content-Transfer-Encoding: base64

RnJvbSBhNTUxNTllODYxZTFhYTM3MTE2ZjExYzJkZjJkYWVkOGUzNWU4OGM5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBZaSBUYSBMZWUgPHYteWlkYWxlZUBtaWNyb3NvZnQuY29tPgpE
YXRlOiBXZWQsIDMwIERlYyAyMDI2IDEzOjQxOjA2ICswODAwClN1YmplY3Q6IFtQQVRDSCAzLzNd
IGRvY3M6IERvY3VtZW50IHRoZSBtc3NpbSBUUE0gYmFja2VuZAoKRGVzY3JpYmUgdGhlICItdHBt
ZGV2IG1zc2ltIiBvcHRpb24gaW4gcWVtdS1vcHRpb25zLmh4IGFuZCBhZGQgYSBzZWN0aW9uCm9u
IHRoZSBtc3NpbSBkZXZpY2UgdG8gdGhlIFRQTSBzcGVjaWZpY2F0aW9uLgoKU2lnbmVkLW9mZi1i
eTogWWkgVGEgTGVlIDx2LXlpZGFsZWVAbWljcm9zb2Z0LmNvbT4KLS0tCiBkb2NzL3NwZWNzL3Rw
bS5yc3QgfCAzNCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBxZW11LW9wdGlv
bnMuaHggICAgfCAyMCArKysrKysrKysrKysrKysrKysrLQogMiBmaWxlcyBjaGFuZ2VkLCA1MyBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9zcGVjcy90cG0u
cnN0IGIvZG9jcy9zcGVjcy90cG0ucnN0CmluZGV4IGJhMmIwZDcyLi41YzBkYTk3NiAxMDA2NDQK
LS0tIGEvZG9jcy9zcGVjcy90cG0ucnN0CisrKyBiL2RvY3Mvc3BlY3MvdHBtLnJzdApAQCAtNDI5
LDYgKzQyOSwzNyBAQCBhdmFpbGFibGUgYXMgYSBtb2R1bGU6CiAgIC9zeXMvZGV2aWNlcy9MTlhT
WVNURU06MDAvTE5YU1lCVVM6MDAvTVNGVDAxMDE6MDAvdHBtL3RwbTAvcGNyLXNoYTI1Ni85CiAg
IC4uLgogCitUaGUgUUVNVSBUUE0gbXNzaW0gZGV2aWNlCistLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tCisKK1RoZSBUUE0gbXNzaW0gZGV2aWNlIGNvbm5lY3RzIHRvIGEgVFBNIDIuMCBzaW11bGF0
b3IgdGhhdCBpbXBsZW1lbnRzIHRoZQorVENHICJtc3NpbSIgVENQIHByb3RvY29sLCBzdWNoIGFz
IHRoZSBgVENHIFRQTSAyLjAgcmVmZXJlbmNlCitpbXBsZW1lbnRhdGlvbmBfLiBUUE0gY29tbWFu
ZHMgYXJlIHNlbnQgb3ZlciBhIFRDUCBjb25uZWN0aW9uIHRvIHRoZQorc2ltdWxhdG9yJ3MgY29t
bWFuZCBwb3J0LiBQbGF0Zm9ybSBzaWduYWxzIHN1Y2ggYXMgcG93ZXIgb24gYW5kIHBvd2VyCitv
ZmYgYXJlIHNlbnQgb3ZlciBhIHNlY29uZCBUQ1AgY29ubmVjdGlvbiB0byB0aGUgY29tbWFuZCBw
b3J0IHBsdXMgb25lLgorCitVbmxpa2UgdGhlIFRQTSBlbXVsYXRvciBkZXZpY2UsIHRoZSBtc3Np
bSBwcm90b2NvbCBuZWVkcyBuZWl0aGVyCitVTklYLWRvbWFpbiBzb2NrZXRzIG5vciBmaWxlLWRl
c2NyaXB0b3IgcGFzc2luZywgc28gdGhlIG1zc2ltIGRldmljZSBpcworYWxzbyBhdmFpbGFibGUg
b24gV2luZG93cyBob3N0cy4KKworVGhlIHNpbXVsYXRvciBtdXN0IGJlIHJ1bm5pbmcgYmVmb3Jl
IFFFTVUgc3RhcnRzLiBRRU1VIHBvd2VyLWN5Y2xlcyB0aGUKK3NpbXVsYXRvciB3aGVuIHRoZSBn
dWVzdCBzdGFydHMgb3IgcmVzZXRzIHRoZSBUUE0sIHNvIHRoZSBndWVzdCBmaXJtd2FyZQorbXVz
dCBzZW5kIFRQTTJfU3RhcnR1cCwgYXMgaXQgd291bGQgZm9yIGEgaGFyZHdhcmUgVFBNLgorCitR
RU1VIGZpbGVzIHJlbGF0ZWQgdG8gdGhlIFRQTSBtc3NpbSBkZXZpY2U6CisgLSBgYGJhY2tlbmRz
L3RwbS90cG1fbXNzaW0uY2BgCisgLSBgYGJhY2tlbmRzL3RwbS90cG1fdXRpbC5jYGAKKyAtIGBg
aW5jbHVkZS9zeXN0ZW0vdHBtX3V0aWwuaGBgCisKK0NvbW1hbmQgbGluZSB0byBzdGFydCBRRU1V
IHdpdGggdGhlIFRQTSBtc3NpbSBkZXZpY2UgY29tbXVuaWNhdGluZyB3aXRoCithIHNpbXVsYXRv
ciBsaXN0ZW5pbmcgb24gdGhlIGRlZmF1bHQgcG9ydCAyMzIxICh4ODYpOgorCisuLiBjb2RlLWJs
b2NrOjogY29uc29sZQorCisgIHFlbXUtc3lzdGVtLXg4Nl82NCAtbSAxMDI0IFwKKyAgICAtdHBt
ZGV2IG1zc2ltLGlkPXRwbTAsaG9zdD0xMjcuMC4wLjEscG9ydD0yMzIxIFwKKyAgICAtZGV2aWNl
IHRwbS1jcmIsdHBtZGV2PXRwbTAgdGVzdC5pbWcKKwogTWlncmF0aW9uIHdpdGggdGhlIFRQTSBl
bXVsYXRvcgogPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQogCkBAIC01NzEsNSArNjAy
LDggQEAgdGhlIGZvbGxvd2luZzoKIC4uIF9QUEkgc3BlY2lmaWNhdGlvbjoKICAgIGh0dHBzOi8v
dHJ1c3RlZGNvbXB1dGluZ2dyb3VwLm9yZy9yZXNvdXJjZS90Y2ctcGh5c2ljYWwtcHJlc2VuY2Ut
aW50ZXJmYWNlLXNwZWNpZmljYXRpb24vCiAKKy4uIF9UQ0cgVFBNIDIuMCByZWZlcmVuY2UgaW1w
bGVtZW50YXRpb246CisgICBodHRwczovL2dpdGh1Yi5jb20vVHJ1c3RlZENvbXB1dGluZ0dyb3Vw
L1RQTQorCiAuLiBfU1dUUE0gcHJvdG9jb2w6CiAgICBodHRwczovL2dpdGh1Yi5jb20vc3RlZmFu
YmVyZ2VyL3N3dHBtL2Jsb2IvbWFzdGVyL21hbi9tYW4zL3N3dHBtX2lvY3Rscy5wb2QKZGlmZiAt
LWdpdCBhL3FlbXUtb3B0aW9ucy5oeCBiL3FlbXUtb3B0aW9ucy5oeAppbmRleCA1ZmU5ZDczZS4u
NDdiOTQwMjIgMTAwNjQ0Ci0tLSBhL3FlbXUtb3B0aW9ucy5oeAorKysgYi9xZW11LW9wdGlvbnMu
aHgKQEAgLTQ0ODQsNyArNDQ4NCw5IEBAIERFRigidHBtZGV2IiwgSEFTX0FSRywgUUVNVV9PUFRJ
T05fdHBtZGV2LCBcCiAgICAgIiAgICAgICAgICAgICAgICB1c2UgY2FuY2VsLXBhdGggdG8gcHJv
dmlkZSBwYXRoIHRvIFRQTSdzIGNhbmNlbCBzeXNmcyBlbnRyeTsgaWZcbiIKICAgICAiICAgICAg
ICAgICAgICAgIG5vdCBwcm92aWRlZCBpdCB3aWxsIGJlIHNlYXJjaGVkIGZvciBpbiAvc3lzL2Ns
YXNzL21pc2MvdHBtPy9kZXZpY2VcbiIKICAgICAiLXRwbWRldiBlbXVsYXRvcixpZD1pZCxjaGFy
ZGV2PWRldlxuIgotICAgICIgICAgICAgICAgICAgICAgY29uZmlndXJlIHRoZSBUUE0gZGV2aWNl
IHVzaW5nIGNoYXJkZXYgYmFja2VuZFxuIiwKKyAgICAiICAgICAgICAgICAgICAgIGNvbmZpZ3Vy
ZSB0aGUgVFBNIGRldmljZSB1c2luZyBjaGFyZGV2IGJhY2tlbmRcbiIKKyAgICAiLXRwbWRldiBt
c3NpbSxpZD1pZFssaG9zdD1ob3N0XVsscG9ydD1wb3J0XVxuIgorICAgICIgICAgICAgICAgICAg
ICAgY29ubmVjdCB0byBhIFRQTSAyLjAgc2ltdWxhdG9yIHVzaW5nIHRoZSBtc3NpbSBUQ1AgcHJv
dG9jb2xcbiIsCiAgICAgUUVNVV9BUkNIX0FMTCkKIFNSU1QKIFRoZSBnZW5lcmFsIGZvcm0gb2Yg
YSBUUE0gZGV2aWNlIG9wdGlvbiBpczoKQEAgLTQ1NDgsNiArNDU1MCwyMiBAQCBUaGUgYXZhaWxh
YmxlIGJhY2tlbmRzIGFyZToKICAgICA6OgogCiAgICAgICAgIC1jaGFyZGV2IHNvY2tldCxpZD1j
aHJ0cG0scGF0aD0vdG1wL3N3dHBtLXNvY2sgLXRwbWRldiBlbXVsYXRvcixpZD10cG0wLGNoYXJk
ZXY9Y2hydHBtIC1kZXZpY2UgdHBtLXRpcyx0cG1kZXY9dHBtMAorCitgYC10cG1kZXYgbXNzaW0s
aWQ9aWRbLGhvc3Q9aG9zdF1bLHBvcnQ9cG9ydF1gYAorICAgIEVuYWJsZSBhY2Nlc3MgdG8gYSBU
UE0gMi4wIHNpbXVsYXRvciB0aGF0IGltcGxlbWVudHMgdGhlIFRDRworICAgICJtc3NpbSIgVENQ
IHByb3RvY29sLCBzdWNoIGFzIHRoZSBUQ0cgVFBNIDIuMCByZWZlcmVuY2UKKyAgICBpbXBsZW1l
bnRhdGlvbi4gVGhpcyBiYWNrZW5kIGlzIGFsc28gYXZhaWxhYmxlIG9uIFdpbmRvd3MgaG9zdHMu
CisKKyAgICBgYGhvc3RgYCBzcGVjaWZpZXMgdGhlIGhvc3QgbmFtZSBvciBJUCBhZGRyZXNzIG9m
IHRoZSBzaW11bGF0b3IgYW5kCisgICAgZGVmYXVsdHMgdG8gYGAxMjcuMC4wLjFgYC4gYGBwb3J0
YGAgc3BlY2lmaWVzIHRoZSBzaW11bGF0b3IncworICAgIGNvbW1hbmQgcG9ydCBhbmQgZGVmYXVs
dHMgdG8gYGAyMzIxYGAuIFRoZSBwbGF0Zm9ybSBwb3J0IGlzIGFsd2F5cworICAgIHRoZSBjb21t
YW5kIHBvcnQgcGx1cyBvbmUuCisKKyAgICBUbyBjcmVhdGUgYSBUUE0gYmFja2VuZCBkZXZpY2Ug
Y29ubmVjdGVkIHRvIGEgbG9jYWwgc2ltdWxhdG9yOgorCisgICAgOjoKKworICAgICAgICAtdHBt
ZGV2IG1zc2ltLGlkPXRwbTAgLWRldmljZSB0cG0tdGlzLHRwbWRldj10cG0wCiBFUlNUCiAKIERF
RkhFQURJTkcoKQotLSAKMi41Ni4xLndpbmRvd3MuMQoK

--_002_PSAP153MB06001D2482FB813BFF3D4FA4E32FAPSAP153MB0600APCP_--

