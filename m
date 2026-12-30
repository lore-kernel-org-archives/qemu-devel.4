Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F6C606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=VysDb01w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximc2-0006xS-OC; Wed, 30 Dec 2026 00:52:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZa-00050n-2w; Wed, 30 Dec 2026 00:50:06 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZX-0006LF-J2; Wed, 30 Dec 2026 00:50:05 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ME5NsBXv+DQqbNvSQ0coXmXnfDLWt2o+30vHHjQWyWugVK9X6SRTMeCBVoWleO2+AkNE3OwXYwTXIyz9ao0O/s75gBLZrFKbDWHCuVT8xWvF1Xcq0GYPNRK1BEH1WWGTrW8xaeRe1a0Rn7xxXiZWhKfmpLfB7q12xRk3XJL5i3drM5dsdud2KbrMQNCiyKil6LOfAPXHdvcrrEKrRT65SYGd9izaruv59BoqV6+bSFvqIvsnbqb4bau2pYMOJP+tewDvjoJyZyRqK1n1mwAIThUnqHxi5BVKwP8qSallawCMXXIJoTxEmWcguKehugqGuM/W/9rUkrO+5yZt/OVUEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ryZxPW/tNvDMUez4nESD2mMQySH1NU6Mgr3Myoy0bAs=;
 b=vfenL85zRmZ2dvx3y2tlqJ6N7qqKwF7TMizzQ/onrMQ5d5DO/eZuVNmXgcslpQyBQTbBxV/M6C9w635XFcdiHKI1n2nK8MdOMoMJRYU+lXzAgWOhjSjLeNcNLJu9upn68BHzxkwaEWyM9CMiY5a4Wf5nUWGhkbScLh4CosBRcyhPOoDZuhHwkqzWdkNRhmsUpS1jzUIeAPtYKvP2v9F9wIOA2vnB/e/Cx3awZK9od2FM3b4QT7M82CzNIrhjBuI4Ev4FuxyTC6Meca8XXp9cC5dotwUSSPtTGXm5zz/zBA3/uIslFy++p1taLBaW+jpcOkYtdydM2CoEx3cIoXM32Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ryZxPW/tNvDMUez4nESD2mMQySH1NU6Mgr3Myoy0bAs=;
 b=VysDb01wNFsDJmEJq6eHQpCvDSIOAaadmJVcm360FKIWOR1CCJ8KGA98F02ldVQoo8Wzjc4e4567R27Yl3vhVVpxT/ncZa+7cXdmmWGxIfl5ywngE3cRj8mJlP90OQ+aPkMQuZjq8QdaWuOTu4vsY5XkEBOLRq0DBrsjHmEOB3T0RCMFE/RXS6D+eKFRLAmN0WNJHqKEICyTnfFHA/lyXugEIST+XdhZPMwcmVmLX8zzlzA/OGGZh1n+/gFwCHM2GPvg0CyiXjp+JcGNNyNOs6gcbxaW9WPFwt8+/9Idnvm58xTAEai2bDITI1+lXdRpnG6QoJs0jji9mlFUgsDA4w==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SE3PR06MB711427.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:49:59 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:49:59 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 15/27] hw/arm/aspeed_ast27x0-ssp: Remove the interrupt
 tables
Thread-Topic: [PATCH v1 15/27] hw/arm/aspeed_ast27x0-ssp: Remove the interrupt
 tables
Thread-Index: AQHdmCGahhPBE/Jfk0yo/v/OPJZ1MA==
Date: Wed, 30 Dec 2026 05:49:59 +0000
Message-ID: <20261230054939.2760302-16-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SE3PR06MB711427:EE_
x-ms-publictraffictype: Email
client-request-id: 55df990a-9ea4-449e-98bd-94ad0133348e
request-id: e01bd5b9-cf66-4ef9-3878-08df6638bd6a
x-ms-office365-filtering-correlation-id: e01bd5b9-cf66-4ef9-3878-08df6638bd6a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|56012099006|3023799007|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261009221227099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: cccVvk1H+0Q586SksLkHQ9c0p5XCgkWXooluQjv8UPsIaXizq2jN78Y4YVgJ3jj4tTVrShc0+UTC8vRBfOXkG1WVQNgwiDDxlEhXnNavzG2Ykr/AuPzbKougqwXna4UfyLBwuZmH3A3ok9TKRmNDlFTahh24fUOlJnWg55KgQwBU8iAjxNck6SO+WAjvkUC/87vOdzwv6KhRCe9AS89iTRfOdoR7AiFcvia+Ok1NkLF2xDFB6zP2S2nImK8ZW9rKObu99iS2aqIap38xwofm1KeBAAYaW1wZcBzVL011P4f5MSeoH8QVnv7taUJspp9jblrdq6+Ci8Mo81SN23PM7/VOtsubt+W/sG2JSv6E/aBarSA28XWZTzS76WjS2ObjDKzBmEbycsgP/Qz3dpatNHUX4PRKXXIaBcQJw/8NIALDlN1f6dgBj9HTylg4ZC9U0nJ5yxqcWY/05pk6thVnolVR+qNRUQnGDtOfIk8nXqBUquH1UY5KeYEtI+LZzC9CfNnMSHsuGwQ3buiKBupc8F7UOHC2IpQBwkE1jVEnGPGJP8SS/JSnl3WF2pay4QYDu7gLQYnhFxBirplyIT3N09f/PpCJBU/ZmUXlqIP3nOOXA2ySF470CwkjddJoKRrhwoS8R0t8ZOEH6ekOYWomvCGC9LRZ4Ng0EZVJkbczteMQgcVHwcpj0vzKa2hNBMYziWImT9hC+yQb6wDRC9J2vaoWlQin9FkoY+ZqBgJxHYs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(56012099006)(3023799007)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261009221227099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?zzlzv5zmq8Z2DaflrTUOTHiCKHynfT0N2n3HJMDqy0C8tUqiAxAP7S1+QS?=
 =?iso-8859-1?Q?DR3n09y5BunKOmDrRuQSKICH9n9Moa7FSkI5Zb7+wqyiQxcxOtANJ2ce0m?=
 =?iso-8859-1?Q?T/5SDKS8IXSPBv3kfpOtZOsLtisG8VJX3CE4hTmjZqUA6HGSxoJL8eVnWG?=
 =?iso-8859-1?Q?+4guAW3Tx3vn+TQnl0etE+U/AKZRnbHQBlPKGZg7t3xPUiocBNq+FgikNJ?=
 =?iso-8859-1?Q?14WrUA3lSXgFk0qGE4X+hd8qEKxHiU40viphV8SG682SNdZRJCgf/5OH2e?=
 =?iso-8859-1?Q?zxBcduMARhKIbz9a52aAJb3nTRJZppM2N+Ij+AkKGgOdilfD7dlmHskun+?=
 =?iso-8859-1?Q?9yEQ/D/wMJ2cbezqlB1VaghZGdYndWcfWH/tE0Ay7XN5Remb7hpgCGS8Km?=
 =?iso-8859-1?Q?4YZ9UqZ5GJw2sw2fLFLTu4xN8jF8apC8wM/u/a/6Ky8RyZ7FfJ5BulqUIR?=
 =?iso-8859-1?Q?457qZ0r869QY+04GsipsvSZ4JD7JMeTcj7N0HiUCuAr2HCRSl/YS8jO7Sk?=
 =?iso-8859-1?Q?YP5odYb8yub1TEl4jf8rUePzDfYQJlmnRH/YR9mBLYTSbNqhtDTmebxBdW?=
 =?iso-8859-1?Q?UEg5Vz1sLPbx106NjIgu6PfH2roOzSKyj36smmZKjFPlMPX8sFfEPU3Bde?=
 =?iso-8859-1?Q?Zmc+GVcZViZMulf94X5oIpssrJ5GyH8bdQrgMvdE8xj136TiRy6l+mYw6e?=
 =?iso-8859-1?Q?D5p5YZNRrPHs3IXtQycDbhg45lQTNOhT6WB/RSITvxYh6tOwaoo3f2Y/cP?=
 =?iso-8859-1?Q?jRZVTjFMqfvdARzRo9t0jvqfkUrcuM9LNeteeiJgP9MknFNnlj0TESCMLh?=
 =?iso-8859-1?Q?0cQs85aGzBm67opN9WUE4josb9YygOvcqigKuBW14iAJONNnwDnrWd4Vi3?=
 =?iso-8859-1?Q?JS8WC3Nl+NpzpQntvVBSz/k/UvwGsAYA6K/sgPNbZA/XqxplhAuqwXmvWs?=
 =?iso-8859-1?Q?6dJZ7ySQjtSfSAmepeWqlWowRU2pCOxWdhL4uIbuYmf3tzr0bTVV3TA6mq?=
 =?iso-8859-1?Q?qNkNIhYBVZvfx46MFohKxqmBifjBQawPki1rTJOaZ63s1zuG0UjvRFhfzN?=
 =?iso-8859-1?Q?hsSw6suFN46eIqrI7wP4duyMcWnp34OR2un68Yn8iyOLd9xPM/fKa53hwF?=
 =?iso-8859-1?Q?wLjbH486ABWbgM98DhbZuBf5HWtdMpiiEuGax5aBRVo9mg0MEV6bkdhMpv?=
 =?iso-8859-1?Q?TnV2k6WtGFcIvYTprMIiS/lP/fgEqyeZQEXlDrZ9b3qHNSUbnzbrsB7TOO?=
 =?iso-8859-1?Q?WaUmIZtLtMsLdxOj/Jru0SohauEvQO2eak52tvUbZ1IpB3bnpV9fWQN4l9?=
 =?iso-8859-1?Q?/Jwgcgf0fHf9apyxfwtFFViCnHDxNl62lGi8R8Q/MQ2EVWAonHNboJI+Pm?=
 =?iso-8859-1?Q?51toqedJTuCQPDnrFmGwCbkjb3MlX0TpVG0oXMte2YSWDUDnWqwf843yvM?=
 =?iso-8859-1?Q?tcSMikH5ClqQn51vru41htXhnxCNNz8OEauxkFCbZ0TbACDi4cIzV012h+?=
 =?iso-8859-1?Q?QkJnD/SpapCZNlbkMw6VAvOqhxydyW0gYVa/rlCUk9hYDtI8hEXDW+T3D7?=
 =?iso-8859-1?Q?kCXecA39atdNqfUNGaREZ+ppoTG2Zuk3KYHj2mJbflCrzKsHpLj5ePyKeL?=
 =?iso-8859-1?Q?telO1JJ5Y5HopThfpfCaFHc2IVnoCEUY3pDuD/iwRGQdMxZr5r5rUGEeta?=
 =?iso-8859-1?Q?BujwVrkHxdkzp1hbyewxx+vIdoZUo9EGl/f4wlBAwaHWgouks4GKiMc7l7?=
 =?iso-8859-1?Q?DNJx9SxQewsZurNksEyPeovHy0azqwokb4CCQ3aFBElwAzB2d7riWr/MSo?=
 =?iso-8859-1?Q?ivhOrKxDQA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e01bd5b9-cf66-4ef9-3878-08df6638bd6a
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:49:59.1932 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SiqmUlpSShPaSnXEXMN412pkhNmT4lZ8NLoLRM4WTP7ZiQmCPqkWpoQIBdlM+Wpz0s6GGoMLnepb4f6qCL+fc7p2qgaSkrxelYvSjeoFhkI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR06MB711427
Received-SPF: pass client-ip=2a01:111:f403:c405::7;
 envelope-from=jamin_lin@aspeedtech.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

The interrupt tables are in the PSP code. The PSP code uses them to connect=
=0A=
the devices to the input pins of INTC and INTCIO.=0A=
=0A=
The SSP code only needs to connect the INTC output pins to the SSP NVIC:=0A=
=0A=
  INTC "ssp-group-out" 0 to 9 -> NVIC160 to NVIC169=0A=
=0A=
So the SSP code does not need its own interrupt tables. Remove them.=0A=
=0A=
The SSP code also connects UART4 directly to the SSP NVIC. The interrupt=0A=
always goes to the SSP, even if the firmware sets the route to the PSP or=
=0A=
the TSP. Remove this connection, so UART4 uses the route in INTC.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/arm/aspeed_ast27x0-ssp.c | 89 ++-----------------------------------=0A=
 1 file changed, 4 insertions(+), 85 deletions(-)=0A=
=0A=
diff --git a/hw/arm/aspeed_ast27x0-ssp.c b/hw/arm/aspeed_ast27x0-ssp.c=0A=
index faf6588c8c..1727f70580 100644=0A=
--- a/hw/arm/aspeed_ast27x0-ssp.c=0A=
+++ b/hw/arm/aspeed_ast27x0-ssp.c=0A=
@@ -18,6 +18,9 @@=0A=
 =0A=
 #define AST2700_SSP_SDRAM_SIZE (512 * MiB)=0A=
 =0A=
+/* INTC output pin group 0 is connected to NVIC160 */=0A=
+#define ASPEED_INTC_GROUP_NVIC_BASE 160=0A=
+=0A=
 static const hwaddr aspeed_soc_ast27x0ssp_memmap[] =3D {=0A=
     [ASPEED_DEV_SDRAM]     =3D  0x00000000,=0A=
     [ASPEED_DEV_SRAM0]     =3D  0x70000000,=0A=
@@ -47,59 +50,6 @@ static const hwaddr aspeed_soc_ast27x0ssp_memmap[] =3D {=
=0A=
     [ASPEED_DEV_IPC1]      =3D  0x74C39000,=0A=
 };=0A=
 =0A=
-static const int aspeed_soc_ast27x0ssp_irqmap[] =3D {=0A=
-    [ASPEED_DEV_UART4]     =3D 8,=0A=
-    [ASPEED_DEV_SCU]       =3D 12,=0A=
-    [ASPEED_DEV_TIMER1]    =3D 16,=0A=
-    [ASPEED_DEV_UART0]     =3D 164,=0A=
-    [ASPEED_DEV_UART1]     =3D 164,=0A=
-    [ASPEED_DEV_UART2]     =3D 164,=0A=
-    [ASPEED_DEV_UART3]     =3D 164,=0A=
-    [ASPEED_DEV_UART5]     =3D 164,=0A=
-    [ASPEED_DEV_UART6]     =3D 164,=0A=
-    [ASPEED_DEV_UART7]     =3D 164,=0A=
-    [ASPEED_DEV_UART8]     =3D 164,=0A=
-    [ASPEED_DEV_UART9]     =3D 164,=0A=
-    [ASPEED_DEV_UART10]    =3D 164,=0A=
-    [ASPEED_DEV_UART11]    =3D 164,=0A=
-    [ASPEED_DEV_UART12]    =3D 164,=0A=
-};=0A=
-=0A=
-/* SSPINT 164 */=0A=
-static const int ast2700_ssp164_intcmap[] =3D {=0A=
-    [ASPEED_DEV_UART0]     =3D 7,=0A=
-    [ASPEED_DEV_UART1]     =3D 8,=0A=
-    [ASPEED_DEV_UART2]     =3D 9,=0A=
-    [ASPEED_DEV_UART3]     =3D 10,=0A=
-    [ASPEED_DEV_UART5]     =3D 11,=0A=
-    [ASPEED_DEV_UART6]     =3D 12,=0A=
-    [ASPEED_DEV_UART7]     =3D 13,=0A=
-    [ASPEED_DEV_UART8]     =3D 14,=0A=
-    [ASPEED_DEV_UART9]     =3D 15,=0A=
-    [ASPEED_DEV_UART10]    =3D 16,=0A=
-    [ASPEED_DEV_UART11]    =3D 17,=0A=
-    [ASPEED_DEV_UART12]    =3D 18,=0A=
-};=0A=
-=0A=
-struct nvic_intc_irq_info {=0A=
-    int irq;=0A=
-    int inpin_group_idx;=0A=
-    const int *ptr;=0A=
-};=0A=
-=0A=
-static struct nvic_intc_irq_info ast2700_ssp_intcmap[] =3D {=0A=
-    {160, 0, NULL},=0A=
-    {161, 1, NULL},=0A=
-    {162, 2, NULL},=0A=
-    {163, 3, NULL},=0A=
-    {164, 4, ast2700_ssp164_intcmap},=0A=
-    {165, 5, NULL},=0A=
-    {166, 6, NULL},=0A=
-    {167, 7, NULL},=0A=
-    {168, 8, NULL},=0A=
-    {169, 9, NULL},=0A=
-};=0A=
-=0A=
 static const UnimplementedDeviceConfig aspeed_soc_ast27x0ssp_unimp_devs[] =
=3D {=0A=
     { "timerctrl", "aspeed.timerctrl", 0x72C10000, 0x200, -1000 },=0A=
     { "ipc0", "aspeed.ipc0", 0x72C1C000, 0x1000, -1000 },=0A=
@@ -110,29 +60,6 @@ static const UnimplementedDeviceConfig aspeed_soc_ast27=
x0ssp_unimp_devs[] =3D {=0A=
     { }=0A=
 };=0A=
 =0A=
-static qemu_irq aspeed_soc_ast27x0ssp_get_irq(AspeedCoprocessorState *s,=
=0A=
-                                              int dev)=0A=
-{=0A=
-    Aspeed27x0CoprocessorState *a =3D ASPEED27X0SSP_COPROCESSOR(s);=0A=
-    AspeedCoprocessorClass *sc =3D ASPEED_COPROCESSOR_GET_CLASS(s);=0A=
-    AspeedINTCClass *aic;=0A=
-=0A=
-    int inpin_idx;=0A=
-    int i;=0A=
-=0A=
-    for (i =3D 0; i < ARRAY_SIZE(ast2700_ssp_intcmap); i++) {=0A=
-        if (sc->irqmap[dev] =3D=3D ast2700_ssp_intcmap[i].irq) {=0A=
-            assert(ast2700_ssp_intcmap[i].ptr);=0A=
-            aic =3D ASPEED_INTC_GET_CLASS(a->intcio);=0A=
-            inpin_idx =3D ast2700_ssp_intcmap[i].inpin_group_idx * aic->nu=
m_lines;=0A=
-            inpin_idx +=3D ast2700_ssp_intcmap[i].ptr[dev];=0A=
-            return qdev_get_gpio_in(DEVICE(a->intcio), inpin_idx);=0A=
-        }=0A=
-    }=0A=
-=0A=
-    return qdev_get_gpio_in(DEVICE(&a->armv7m), sc->irqmap[dev]);=0A=
-}=0A=
-=0A=
 static void aspeed_soc_ast27x0ssp_init(Object *obj)=0A=
 {=0A=
     Aspeed27x0CoprocessorState *a =3D ASPEED27X0SSP_COPROCESSOR(obj);=0A=
@@ -296,8 +223,7 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState *=
dev_soc, Error **errp)=0A=
 =0A=
     /* INTC -> NVIC160 - NVIC169 */=0A=
     for (i =3D 0; i < intc->num_outpin_groups; i++) {=0A=
-        assert(i < ARRAY_SIZE(ast2700_ssp_intcmap));=0A=
-        irq =3D qdev_get_gpio_in(armv7m, ast2700_ssp_intcmap[i].irq);=0A=
+        irq =3D qdev_get_gpio_in(armv7m, ASPEED_INTC_GROUP_NVIC_BASE + i);=
=0A=
         qdev_connect_gpio_out_named(DEVICE(a->intc),=0A=
                         intc->outpin_group_names[ASPEED_INTC_ROUTE_SSP],=
=0A=
                         i, irq);=0A=
@@ -309,12 +235,6 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState =
*dev_soc, Error **errp)=0A=
                              memory_region_size(mr));=0A=
     memory_region_add_subregion(s->memory, sc->memmap[s->uart_dev],=0A=
                                 &s->uart_alias);=0A=
-    /*=0A=
-     * Redirect the UART interrupt to the NVIC, replacing the default rout=
ing=0A=
-     * to the PSP's GIC.=0A=
-     */=0A=
-    sysbus_connect_irq(SYS_BUS_DEVICE(s->uart), 0,=0A=
-                       aspeed_soc_ast27x0ssp_get_irq(s, s->uart_dev));=0A=
 =0A=
     /* FMC */=0A=
     memory_region_init_alias(&a->fmc_alias, OBJECT(a), "fmc.alias",=0A=
@@ -358,7 +278,6 @@ static void aspeed_soc_ast27x0ssp_class_init(ObjectClas=
s *klass,=0A=
     device_class_set_props(dc, aspeed_27x0_coprocessor_properties);=0A=
 =0A=
     sc->valid_cpu_types =3D valid_cpu_types;=0A=
-    sc->irqmap =3D aspeed_soc_ast27x0ssp_irqmap;=0A=
     sc->memmap =3D aspeed_soc_ast27x0ssp_memmap;=0A=
     sc->unimp_devs =3D aspeed_soc_ast27x0ssp_unimp_devs;=0A=
 }=0A=
-- =0A=
2.43.0=0A=

