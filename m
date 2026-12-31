Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E577606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=WD1dj7t7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5SR-0002yQ-5o; Wed, 30 Dec 2026 20:59:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S9-0002oy-2F; Wed, 30 Dec 2026 20:59:41 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xj5S6-0007ER-2K; Wed, 30 Dec 2026 20:59:40 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ysCEgn+jAls927uJfC2a5uR9ywbLDpxyBZEyDQgmutY8NoWwE0D4jN2dhK10sfwt8evaUyUFovqRv+HJjloa5pSSGio9UuCEC8GU3dQ6/66J15ug4W2hK4ym2zkSXDONvHTnXCmO8Ykby4njx5dkcSbkzhE9W2Ent8PyLSr0JxROPy3HvRfPkAEkCzVGUzECpSJ2HJSmyGQPUal1QbaX1gFPrFjPMoOQyWJ8BgLnY3HSo1KuVicKsbO0Wx2+lCaxxM/RBUIIlfBgeERfiTvUu9Nn3SrEst7IgSoPkNpqlzzSQp7FFSnzqEHIaYiSULk3WJWn8j7k7Ri+K4PF/6y7Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pZhxLWOiGtzSIS3y5lqmp6RYDkXXe68z2yd+BSuEbaw=;
 b=C5PkrHqeXkkVXiqEDGaIx2CGJEejFLF8KyQ+eItiEcOvQw6VVrkqkQfOQOaw7FCctgL3+mMtDoK4lW6wcL5DLvpnzoVq7R4KgSYDng9wdQndKX5J+04N2Wyl92LmefdbAvfym8vVZpebP5bgUIephKiDRghcUpHaN6wNEhFPY4o+zTHobyxSXwHxXSGPKldWWD7JoLC7WuZwb84JNoOOzfsgVPZF4SLYEjLBeoXVN0UEAhmeWjoYQtlnb4A1CZedUOyyoJa6gZ0n79X4pUaCTQHbg6/L4I+WyjbR9M2VMQOETwJdaRLX8Kz3HZVppVxJQ98WCsW2gkrEjcwLUxmjZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pZhxLWOiGtzSIS3y5lqmp6RYDkXXe68z2yd+BSuEbaw=;
 b=WD1dj7t7QptPaij0xyhlkUVMnAJIvFmmyk8REAFPItOMTxQobTmHGGfIpLOv/ho6ZWNmENPgGU2Mz0IP+9sL3lQvVwGVrFZ0dnyIU8eq70zPjd1qEvYVPJDO8wIJ6z6XgGPyfBQTF1CxRhCmo5eoUhjkzw8tMxULE38AKbIyjaGIGDoVxy6MzXzESWNCbxtRDY+yOwebRjFFWazl5MPXDmfIMMD/foeKzFuWTyhkl4X/zVcwTJUClAMXx1Jsgmxn77cmkcGDDgDHwR/3bIrwy/zG/lKoP83acy8DMw1AqwBHQYWE4B8vrIqCB6q9AgZt8z47IEml1y+KxRXcFEDQHw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by TYSPR06MB6945.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 01:59:25 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:59:24 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: "junjie.cao@linux.dev" <junjie.cao@linux.dev>, "kraxel@redhat.com"
 <kraxel@redhat.com>, "marcandre.lureau@redhat.com"
 <marcandre.lureau@redhat.com>, "clg@kaod.org" <clg@kaod.org>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>,
 =?iso-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>, Tyrone
 Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>, Zhao Liu
 <zhao1.liu@intel.com>, Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>, Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>, "Edgar E. Iglesias"
 <edgar.iglesias@gmail.com>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>, "open list:ASPEED BMCs" <qemu-arm@nongnu.org>, "open
 list:X86 Xen CPUs" <xen-devel@lists.xenproject.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v10 08/19] hw/arm/npcm7xx: Keep the automatic hub
Thread-Topic: [PATCH v10 08/19] hw/arm/npcm7xx: Keep the automatic hub
Thread-Index: AQHdmMqPWsls6IVQUEeKRUXivYKxng==
Date: Thu, 31 Dec 2026 01:59:24 +0000
Message-ID: <20261231015913.1659458-9-jamin_lin@aspeedtech.com>
References: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261231015913.1659458-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|TYSPR06MB6945:EE_
x-ms-publictraffictype: Email
client-request-id: 945189bd-385a-41b4-824d-617d405637eb
request-id: 0c44ae3c-4e58-4fd6-64b1-08df66e1b1eb
x-ms-office365-filtering-correlation-id: 0c44ae3c-4e58-4fd6-64b1-08df66e1b1eb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|38070700021|921020|10067099003|261021121427099003|261102123227099003|261009223027099003|56012099006;
x-microsoft-antispam-message-info: /Sx1Z1bZpcEUyVvQbRYXCOxwRKPszcrP/KlXAf2E4eEkka0RhY1HV9UwtpTgu9LjryXIKXI13yNO4kvoynlmeg5DzzSyyO1MipVIy03EHZha3OKy2eUVY/EVYidMnouHkibBjZfnBJZhe8WVNdf+cKMuE7frwTjmm/Y81e7nK9GMB7q0ikGEos1po1O4TsM8bkreBNMfFSb9ah/LoauToqELyHN4i5kXToTTEihbWL0X5scPGubYQkMwQfA3STWLoLkK4K/V7HQylW6rBK7pYDy5oWfxa+oUueS/RK34XUBGwtvGiLf5p+1YUVQD69XTfd02K2/APJoLzLpSW+MeJ0SXOFudgQkzXQcn2RLDhVoHu2yJoK53nGECnamdsTEuXwVcFpskdPi01q7uC/nTxaE+N37pazJwPM3Rmz/jW2t3r55+GLxFi+44SXTgGjvQCNAR6M54qetHdngnRwu22Votf23+7P8IHR9KcquVGmzdgfjcnCvyz4aSbfs+u56I2/rHAOAQNndnyYn22KIjD3BQJ53nLNAV5aycmkHX9g7sJWjGAW9NroBSIwJHfM4lbHmECSwYXTZL3Mt8JSWSkIJfmBrLPgbTjqM1Cr7czV7LWIq0a/I/ls2KJWQ7WRL7FAR2fEJDpxa4mPFqug2m0+2lJfpJ6j59051ixywRnsH84gEezF/v5Or19LpeVlEHAbJzYTScH7oaHJVG2swC3BpetkKGAb5xpjzojUreRaUawWadArslSmiM+YLNiGQg
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(38070700021)(921020)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?WkfI9sCL9/oq5Tc2aawKct4SwjrDKi8ZDalxTLpiWOOcUSZ7I1Vs2nPm9C?=
 =?iso-8859-1?Q?P3MEmThZ5O/HTEbIR41RrfFfEha4Vz/BYPebmUpSsqfmaQN2/CGYlYbcvW?=
 =?iso-8859-1?Q?6Gmh91UvYBkwz+MK+FCpqU3uJfTYvmfeQJNhkgudhourydNAI1ozRn0Y/R?=
 =?iso-8859-1?Q?0Kv7lxSBwcYtlT1iNMO+vDWPJAUW7UMMh2ggc1YPTI5PoGMLbrnYemaKQj?=
 =?iso-8859-1?Q?eEnbTEtwRXIIj1byn3gHxBistIXHZTCYf1d+IzOe+HskAd425zgHiV5RjW?=
 =?iso-8859-1?Q?heazulUEQZ2nDU1u01F4m6pEk6yUCk+QRFXJEj6QWvgeIJ5pk9hOW7gyPK?=
 =?iso-8859-1?Q?SISz7knd9gEQiP5urqV7THN8OBwTy3OzjODMUi3rInFP7NzEEvPoUqKY+B?=
 =?iso-8859-1?Q?0B9PeZcGqpv7jxk1zlQ2KuSGPDuxklzPqhPPe7rvI0kneoE6jgWbM2W9mr?=
 =?iso-8859-1?Q?U1spe2cl220D4GE0f4inDMjuxsFc5r6KDUTf4WzsIvnp4k3/yg3uMsWhuf?=
 =?iso-8859-1?Q?DkzNgtUUDkVr8vg8gGCmhznyUvO5J3aYcN7oQo8jIfLSwMv5V2LJ1qBAdJ?=
 =?iso-8859-1?Q?V1KG0JWc4bumzU4Ddn6AQ4c1pY0jAYwwibV1Zs2tkuJlV8j58XaHNJN2O6?=
 =?iso-8859-1?Q?kwwjQXOkz1fretIEsqOvwchAP1ZZ8Qx6nECSIoxBxOoEp2pNfhg69Fyf/w?=
 =?iso-8859-1?Q?HNzVwIQ9hxZwraQ2m7ohvrM2pEw9GCqmBIwMU5044kChkjr241R3JZt7lc?=
 =?iso-8859-1?Q?Ehe6bsfzTTOThtxCQ+HIDnr95q1ov+OMyXIELwDGiR8FeaxEob/N4qEhYn?=
 =?iso-8859-1?Q?r4YLUL2QrLcT9x/6RimRGt831nUbNs3rjfys2e5ZZodeZ4dgzo0BaIf0ci?=
 =?iso-8859-1?Q?Suw2jwHiJ2NSM8HRtxtm/BnlLlvYbMgHNUgdaRD6votsMq1b1XcRqMq9VO?=
 =?iso-8859-1?Q?jgjlJB1xIDPapotPZIXEYF8edXJEnF+nCJfFIXIIeZLayErm5SWgzXV8a0?=
 =?iso-8859-1?Q?WyZoMPgH1GxpkHaj7gwl2/PiTfvIdzKAcHmGLWHniiln1yHbNKWZV4V2Uh?=
 =?iso-8859-1?Q?XSAzO1ZbFFqXc18FVucdCLCW/eiXwCvlGntruc9JM0Xdd/YdOxj87YIKL+?=
 =?iso-8859-1?Q?qTkCSi066bxzojSFGlIbxoNxs2+b0mikdktdLhsnhkE91QGEzQDG65LJ54?=
 =?iso-8859-1?Q?asul1e5KA3dpUBy0O9/JNvQScU2H7qnqoMK2VF9OP1MFaAqqrt3ViYgZgj?=
 =?iso-8859-1?Q?ToJU/v82KG5SUUFHUeVSYyWJyN+jiyiZsFFlpXPDX1khARCkv7alXXXCkn?=
 =?iso-8859-1?Q?kA06H7NUzw7MeH3/tMnzo2Mbfa7F21BHaRMH+PGsiKrWeLpaswSbokJuzA?=
 =?iso-8859-1?Q?y26zY+tl7Gso7GVrdeyNTYfnpN9ERvq7/qTSD/gjIp2vRwfKuRvQNA7oBK?=
 =?iso-8859-1?Q?imAKJVjtfUx9/gH9/66OshrXwQbxplxJQjzSpQaYKYc7CzjkJSbz2m3jjY?=
 =?iso-8859-1?Q?ivecmQV8cq1OMI39a6Sr47BlJimbiDEmJaL5csXHpiB4XgOF+jPNjNQXZU?=
 =?iso-8859-1?Q?6ifFV+lqIhd5JMWjwsaxLAZKWDRRiape+W5V6ptEuPS28HjyyXLy2JcEde?=
 =?iso-8859-1?Q?SvnPrQq/XAR1urZyU2izlhSmsnUkksrNpWsgwHvsRP8QpQT90/+rx/PE0E?=
 =?iso-8859-1?Q?YNr1VkvkvuFX3sq2pb3SzKTRvh0yla76Pqs1F+Bj77fzTEZFD4am9UPAhv?=
 =?iso-8859-1?Q?PDSeMyV0Dfj1RJENZZK7R0IvY9kbX/t4FALknJarDINbz/TO39P3n4tzdh?=
 =?iso-8859-1?Q?tXWvDDTkzw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: aHz9IK2glEZG2pEkZlLKcu8/PUehdVzLNiZ1NlWki2cm9wqYKNziTcprKplMSd3oYGhUBClsx19fzRylBWTwkxPbj4aMLfORa/xJbb/8IYHA4KNVTgBRkGXxEX4JhFNfPRPX+2zFyrzERsfpoXHJ5aDega9to+W5h2Hf0fc9OGSrhN1zWLuTqpRFipJNT+sM8BZ6pQBOMHxDP9mWYElv3wu5K3/M8HSGP+NO04ZGYS/4yorVdz8qnr/UV2MKDDR4+GZhKj/T/TrUAzHwUjM9iKHMpd4gyttxfDycaizETOvvcklo+fMMcix346h48aYSZ5b/3dXSaeCp7iJ+1a86SQ==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c44ae3c-4e58-4fd6-64b1-08df66e1b1eb
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:24.7992 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ep38OuuIIMMcLZvGDpWK9FmFENZ4DHvFMXE+ruJOWJavzmlPInn5j62/kgV+MDo4AtOEhVDDlKRoXxRjEDYx1IOf0OIo3T4EQobPJWZPTpQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB6945
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OHCI companion has one port, so a second device only fits behind=0A=
the hub.=0A=
=0A=
npcm7xx has no versioned machine type, so compat cannot reach it. Turn=0A=
the property on here instead. The companion shares the EHCI bus, so=0A=
the EHCI carries the property.=0A=
=0A=
Suggested-by: Gerd Hoffmann <kraxel@redhat.com>=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
Reviewed-by: Marc-Andr=E9 Lureau <marcandre.lureau@redhat.com>=0A=
Reviewed-by: Junjie Cao <junjie.cao@linux.dev>=0A=
Tested-by: Junjie Cao <junjie.cao@linux.dev>=0A=
---=0A=
 hw/arm/npcm7xx.c | 2 ++=0A=
 1 file changed, 2 insertions(+)=0A=
=0A=
diff --git a/hw/arm/npcm7xx.c b/hw/arm/npcm7xx.c=0A=
index 695f30a0dc..3f5b33d7e3 100644=0A=
--- a/hw/arm/npcm7xx.c=0A=
+++ b/hw/arm/npcm7xx.c=0A=
@@ -628,6 +628,8 @@ static void npcm7xx_realize(DeviceState *dev, Error **e=
rrp)=0A=
     /* USB Host */=0A=
     object_property_set_bool(OBJECT(&s->ehci), "companion-enable", true,=
=0A=
                              &error_abort);=0A=
+    object_property_set_bool(OBJECT(&s->ehci), "auto-hub", true,=0A=
+                             &error_abort);=0A=
     sysbus_realize(SYS_BUS_DEVICE(&s->ehci), &error_abort);=0A=
     sysbus_mmio_map(SYS_BUS_DEVICE(&s->ehci), 0, NPCM7XX_EHCI_BA);=0A=
     sysbus_connect_irq(SYS_BUS_DEVICE(&s->ehci), 0,=0A=
-- =0A=
2.43.0=0A=

