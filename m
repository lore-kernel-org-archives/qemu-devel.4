Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8C7606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=XArIRNjs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjGvw-0004GM-Fl; Thu, 31 Dec 2026 09:15:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <v-yidalee@microsoft.com>)
 id 1xj9w9-0003Zo-HE
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 01:46:57 -0500
Received: from mail-japanwestazon11022082.outbound.protection.outlook.com
 ([40.107.75.82] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <v-yidalee@microsoft.com>)
 id 1xj9w7-0001Xs-SZ
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 01:46:57 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hbt+FBAl8dDyeLIJmwx7uspaFbMCC+EjtxSCsjbZmB9eEKfC47zGJhQO8L9c0rBJas4abA599b2TogPg4/CoYbRBX5BjEhNJMrD0DKq7E3yi7kfZcq3wLw5RR57RP0rjdqNqOs74MpABploOmISX4DARiv7o5mriX/b7tNopCnH7O/qjPYzkVCM6Wf3m+SFDPq49O9bRJONmygpAfBvER5vX4E7toHWt+qbn9tCO9Gtb+tCo70d4B1RHzvE5iVI+FGq4YvFbnAnR2Bo0L9or8seRnfKI1sNpPCcd3m7CF+IbUcjK6VaCZAlsqW6ZtaWRjGKDi8mnCMrX+B0eg3M7qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:MIME-Version; 
 bh=YiDpPt0bbz3U2Azq0DzQZGQLDsKfQ4JTLV2Z1vY2PJE=;
 b=LfBpvP0RwSD4nS8k3DGIqtPJXSpbvTx92qRpLTo/FxBvL5Y65oohUo3jjYMj6SLWu/lv5SOAgbB3PmJXDTwy5Lb9FAAlNLN4+CIkL9+V7aPE2mbqondXdtmvWqP1/7zYkFbInVtkTln7L06m+ooDoQn/aZQOlBksfP5uY5OqddIcQ84lTo0QjTG1glY52adQq3vpdN5ZGUsWim0lbJVhCzbyKRyDRjeUSI+3wWWyJ8LSlUGuz5rTS7uKu5/lGc/SCCvfdS5TV8SfbUrYfZXVqKKm4r47nDJ0MMDLBPsemneikZCRZpjY1vkmsa2ZoFJ3g/1Mbm6NTIK2GAkrUdpI8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YiDpPt0bbz3U2Azq0DzQZGQLDsKfQ4JTLV2Z1vY2PJE=;
 b=XArIRNjsdV6Zs9BKDkADqIeEWJJhI8O5Bv5j2ozE7BVIHpne04f2OwdwYmGBsODu0L43Ah93+jJ8gamfQVfvOMqOhK/oaMWKXuNFKplQyoKiTfxX3lGacpxVICXFdCwW0C4jYkCHOxqSDfg2lqI5BEVGVIKn/1ZwUyupBPmnS4Y=
Received: from PSAP153MB0600.APCP153.PROD.OUTLOOK.COM (2603:1096:301:58::9) by
 KUYP153MB1974.APCP153.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 31 Dec 2026 06:41:41 +0000
Received: from PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
 ([fe80::f8ce:80d1:9c42:c06f]) by PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
 ([fe80::f8ce:80d1:9c42:c06f%5]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 06:41:41 +0000
From: "Derek Lee (UST Global Inc)" <v-yidalee@microsoft.com>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "stefanb@linux.ibm.com" <stefanb@linux.ibm.com>, "armbru@redhat.com"
 <armbru@redhat.com>, "eblake@redhat.com" <eblake@redhat.com>, Paolo Bonzini
 <pbonzini@redhat.com>, "marcandre.lureau@redhat.com"
 <marcandre.lureau@redhat.com>, "berrange@redhat.com" <berrange@redhat.com>,
 "James.Bottomley@HansenPartnership.com"
 <James.Bottomley@HansenPartnership.com>, Marc Chen <Marc.Chen@microsoft.com>
Subject: [PATCH 0/3] tpm: Add Microsoft TPM simulator (mssim) backend
Thread-Topic: [PATCH 0/3] tpm: Add Microsoft TPM simulator (mssim) backend
Thread-Index: Ad2Y8f1znp7iLco6SkypuUva782J9Q==
Date: Thu, 31 Dec 2026 06:41:41 +0000
Message-ID: <PSAP153MB0600D204B835C6EB27685519E32FA@PSAP153MB0600.APCP153.PROD.OUTLOOK.COM>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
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
x-ms-traffictypediagnostic: PSAP153MB0600:EE_|KUYP153MB1974:EE_
x-ms-publictraffictype: Email
client-request-id: cf1db1ff-06fe-49a8-8748-6820f4b3d40b
request-id: 724b7c2a-d2a1-49ef-0f53-08df670920bd
x-ms-office365-filtering-correlation-id: 724b7c2a-d2a1-49ef-0f53-08df670920bd
x-ld-processed: 72f988bf-86f1-41af-91ab-2d7cd011db47,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|18002099003|38070700021|261028144727099003|7146999003|10067099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223327099003|261009221727099003|261009220027099003|261102123227099003|261009223027099003|261009221227099003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: bnQk6fCu372YL7HuGEFR4m+9vGHBIRFK5OulBYqTCKtKAbKQ0mYibYLwM5mO+fQQDwYFDAty/jbXGVXRs+0zhGiZ9sReWsqw0ii5ujvhKwuoW2g3DWsI0WEcRjNpygIG/+GmE5foFNikFNe2wnIGp8oXwaFCOEKWUKooO+BGcGYcnatS0E0CdinalsjXZsjTK1j5NV2VWpWX2/aeyATh9DAyYw0RqEWTi8dd7Ax96PsPLY6dXxexI6/fLpOgM3wHliHjTE1+HxJN5y/J9uRNBhtzcIqq77eIA/jN1vSH9IzwkIlL74x4JeydIsmOANJrbFlipR18xOJyUiBnTo9QQsIG29Kv8ixQf9j/h8r9aPKjC1qT3KTCsRFYvKJZw3Da8HOK0RwJggtTi1ihH48ASHDoz+F8HBBop4X3TjX/TyixzjrXyZ068B/NG9iYlDqGoa8/qx64PJj5ykkk3ZiohXuwKEDbrN89drICu/S71k7GJfWBJUk2RQu0Fnw9E7Td6W+ihRkmjFL+0J1GEpiFO5teLIHtBxRJk454B+ngQ+pbxnMCNRdfF9SAjJj7mzdTs/z8SXXjvri8kfk8IwlvM1r13yJ0I8qEs51fjK2bOT7YxfCg8Z9y6aQO+vRfCBWfyZxp8CDR2kU+mbu71p/ZZL8aZFAZfeHC798dRFxKQe8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(18002099003)(38070700021)(261028144727099003)(7146999003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223327099003)(261009221727099003)(261009220027099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?DVQaRLG/y8xNoM1WlD57QNHEH37ndOgzq0MKPklfkIdivRw24hDzOykFHXSu?=
 =?us-ascii?Q?A9HERNW9aw4GUU90+FPYFbRuOHPP7Y42zwpiawwKycwl8ANBZl5VgC4OUL2Q?=
 =?us-ascii?Q?8JPvTcFM+oXOtBEX7u0RaAXE6MGEwUeZD7hQoV0aQPROGrRe8IAMFpuWOEFo?=
 =?us-ascii?Q?KFy7srQVqfobVepFK+FmtwqHgCn8OUowrGaR9K79pmg9MxaQZUxuF3XtUzfs?=
 =?us-ascii?Q?nNPhw1Muj44tyKA3IFxdJd1EgKIxdQms2DSmHeM2BGhiKObS+/68LxY7pikA?=
 =?us-ascii?Q?8BwV8DwqUDG47axfB5UlPc2IqPnm6ICytUWNsIpCzaBB3hK6ofnyKtr0tRKj?=
 =?us-ascii?Q?bmpoX8xfyIitNbKgWt6yBwYLpfI0St30YO9nedLL6QQBTqMAOu+z71Pp+2sB?=
 =?us-ascii?Q?1kIGyt8stTARQ9OF/CR2PuXJtHvWW3iA0CFR9H2U+I1ml31PcvPr7MRuXqyo?=
 =?us-ascii?Q?g1Y58tzW3Cc3EWWaHAvzJqz3967yMmfNRXQ5dAcg547iPIKzPePpmQteSozU?=
 =?us-ascii?Q?sH+ADT7gHfnRoVRQqq+xiPEj4leyGCCZli9eyGqbJOIgenj/OFaT8BhY+Cc+?=
 =?us-ascii?Q?3B1nTvHnL6vHNdE082Eb0Te+2v+znG62lJCtJBa5DLZq8rIVhqkWCVCm060f?=
 =?us-ascii?Q?vTYgLId2+fs/6i+brexgkuG3z4doIFNUV3IuAL+bLz136IAePID2EDMfNMM4?=
 =?us-ascii?Q?w/xzc4Du/jKrzCI4sKPfvtVsvNzK3Dw2ziD3HFWYdhFZZ076+hvDiUcb1+YW?=
 =?us-ascii?Q?wHS8GIJlNP/oe0n/aHaQCFZIe7j77NVpXKvtPAc/YX0l8oZsaVAcegNbwpXG?=
 =?us-ascii?Q?xBep2S8oK8owOjAb8OexlAL0mt0Zzz/iNCToAlu5M7Uui/a9Wu/t3zt+Q8Ip?=
 =?us-ascii?Q?jN5jRH6vMwqqz8bAqqDG0b0y4pnIPAuX4pRglZKsX7ZfVWT+xzlksMLiXQZZ?=
 =?us-ascii?Q?W2Wq4U3FSvzCUw30wwHJDhIWpzdj2hWEvPZQEtzoHRDTK2ur2wiaa8knLIiO?=
 =?us-ascii?Q?fdNLbieiEmhMmBLZVcmhssNe5zs4oSp1o7i35QhNvV3ooFohkQumDt21qtYZ?=
 =?us-ascii?Q?398FZVcQIk5E3RZIB5QSwMTixsnGUVh7cEJCH6b3QdjVsP9G+pCcCnckU0YT?=
 =?us-ascii?Q?gXSNWhICbZM9A0S8KdyIJC4UY0j/jER5ByVEBkBBAid+NNoET504LD9XH7OC?=
 =?us-ascii?Q?WOFaDEaMWnGeNr7WwAGv2PtrIh7PMxpW7fA3LtEkz2b+4GDzdRsZMLocFpWR?=
 =?us-ascii?Q?jdqTREVVMkKMCXLmDfUW3xukYAfwI9B/aJvb3x1+nyXM8D4GYHVNDhCuKZ8q?=
 =?us-ascii?Q?x2peViGPR481R99aCexAbGmeIE3fNINVuExX9JX1r8uFytxGzG0ODEnutWZV?=
 =?us-ascii?Q?yUkon2gvE/PvEc53u9dGq6TtmJJ5jrivGEzMf+sPJ+N/hKhTqODQmobqwixd?=
 =?us-ascii?Q?x3I/lnOLt2z3dpMMog/Nu7mY5Se8P+jcHm86R5ZettM03wdGca1yhg7v9hJ+?=
 =?us-ascii?Q?XQ5Y8x7iYorGBef8Q6E9sMuvjQCn7uSG2Qd54h41LpftvGjp0O+sbk8nwQKE?=
 =?us-ascii?Q?VNvOtVA3olUFax6FiuOzxsG/K0/LH1mLCWPS+HH/zp2PvhkN7ythHWdkWI2v?=
 =?us-ascii?Q?ZYaWAE8hxvas5JhTRxmc+kIwokY3bwkn9VpAm4UJXi5aAKWNS5HihaX+g6fq?=
 =?us-ascii?Q?H1KdyQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PSAP153MB0600.APCP153.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 724b7c2a-d2a1-49ef-0f53-08df670920bd
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 06:41:41.0870 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mspxUDCrZGK20qnHInpZ1bmo7oOaMR4PPHNGHQkjB98iwhEZ229rX0xXbeGGq9PLq9blGGgH5AXpH/X5pAHbmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYP153MB1974
Received-SPF: pass client-ip=40.107.75.82;
 envelope-from=v-yidalee@microsoft.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a "mssim" TPM backend that connects QEMU's TPM
frontends to a TPM 2.0 simulator speaking the TCG "mssim" TCP protocol,
such as the TCG TPM 2.0 reference implementation
(https://github.com/TrustedComputingGroup/TPM).

The existing swtpm "emulator" backend needs UNIX-domain sockets and
file-descriptor passing, so TPM support is disabled on Windows hosts.
The mssim protocol is a plain TCP stream, so this backend also works on
native Windows hosts. We use it to validate UEFI firmware TPM support
with qemu-system-x86_64 on Windows.

Patch 1 adds the backend, its QAPI options, trace events and "info tpm"
output. Patch 2 enables TPM support on Windows hosts while keeping the
passthrough and emulator backends POSIX-only, and skips the swtpm-based
qtests on Windows. Patch 3 documents the new backend.

This continues James Bottomley's "tpm: add backend for mssim" series,
last posted as v11:
https://lists.gnu.org/archive/html/qemu-devel/2025-01/msg00541.html
It is an independent implementation of the same protocol, and it
addresses the review comments on v11: the copyright holder is stated,
no reference-implementation header is copied, byte swapping uses
cpu_to_be32()/be32_to_cpu(), types are registered with DEFINE_TYPES()
and the QAPI version is 12.0. In addition, it supports Windows hosts
and power-cycles the simulator on guest reset so that firmware can
re-run TPM2_Startup after a system_reset.

Patches 1 and 2 were written by Kun Qin while at Microsoft. He asked
me to submit them upstream but has since left Microsoft, so his
Signed-off-by could not be obtained. They are submitted with
Microsoft's authorization as copyright holder; please let me know if
anything more is needed for this.

Usage:

  -tpmdev mssim,id=3Dtpm0[,host=3D127.0.0.1][,port=3D2321] \
  -device tpm-crb,tpmdev=3Dtpm0

Kun Qin (2):
  backends/tpm: Add Microsoft TPM simulator (mssim) backend
  meson: Allow TPM backends on Windows hosts

Yi Ta Lee (1):
  docs: Document the mssim TPM backend

 backends/tpm/Kconfig      |   5 +
 backends/tpm/meson.build  |   9 +-
 backends/tpm/tpm_mssim.c  | 454 ++++++++++++++++++++++++++++++++++++++
 backends/tpm/trace-events |   4 +
 docs/specs/tpm.rst        |  34 +++
 meson.build               |   5 +-
 qapi/tpm.json             |  37 ++-
 qemu-options.hx           |  20 +-
 system/tpm-hmp-cmds.c     |   9 +
 tests/qtest/meson.build   |  13 +-
 10 files changed, 576 insertions(+), 14 deletions(-)
 create mode 100644 backends/tpm/tpm_mssim.c

--=20
2.56.1.windows.1


