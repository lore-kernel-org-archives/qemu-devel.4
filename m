Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75957606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=fFvl3RCW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1ximcp-0000oO-J5; Wed, 30 Dec 2026 00:53:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1xima1-00058C-RN; Wed, 30 Dec 2026 00:50:42 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamin_lin@aspeedtech.com>)
 id 1ximZm-0000Rb-6v; Wed, 30 Dec 2026 00:50:20 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gUmbfM1hLSuUKvQx6/GAT1IR+i8CusrsHlxwoLKLDjHiOnf71NPVedVUbXAOitScx+tEFr6/yFz7YfJEMwZ+tvpylSFMK+F06FY1m+dZTppVl8zyjHgKkmASYGPmMglPFa4GJ33sVSDS4/SyI7vX8g9frcCI4Hpk1WUkWdr/iohcnCfaC9M74LVqyrPgWal/MKqSOZKdY2OZ869Fsfb1j41Pp74OdTbOlhN6TlYIxOLi0iBu/DmMKcNwajXofQdO3rcjVyciGb1rqsip3mzs3CDSPQkRBwV3mGxV5SjoVWNML3likPFKQNLiL3Pa5H/kHB14umvtDOVwf09V3QV9PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=daSCcsjmoJtI1KTps7p7HPn8yUjZVkhE7LV1gzSSrrI=;
 b=ouK06neqnke757fwn5ua2MnUZzeABpSrjw/s8iDG2kxhlT7g7WdzihGlgI+nUaWq5ipc/90klSX2xpLaJ2F9nWN6GAcrI8VDe9HD5+x1s3BbkGwtO0wjh3U0MFEvXjn9i8IhWPqx6Eu53uPOxdkrTqMSAr7zc6KRF+zlmpzTnXdDp7Tu9aw1Pa6w66iczYZQkI+Goii3aWqsJb64GFM9vkmVKZp0uD4CK4TiZ5cUXmBp4GhNGoZkNWc6Dzt0/RfRkEDGBDG3XnNfuxj+tmvcrys80DXjRhhp1q7mIakgf5IWJCSUw5zx9tLND2va/mnReyeL/lWLa1GEnS9T36TRpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=daSCcsjmoJtI1KTps7p7HPn8yUjZVkhE7LV1gzSSrrI=;
 b=fFvl3RCWvoPtcVN3tclxerQC9B17H/ebVX94Q4fFPjeu2Y8NCf9bdob2ZoBq4q9+OD3p6zYOfHFhJx70s6Ppwnm7I5YYS6GgujCVsj64PAfQ3nT0iV3QbS0tJgagqOWGWlkGYmtvTaSusgNUnfcKBplErUat4E5u4OW+JX8W4m8+rbl2Uqn9hklVuz6jM9TIXTKxLyeJ3JlXShDifLYOrQhM2C5Qh60J8EvXAY9nYu+BXkLUSEFUtBhWfCpJra1SPGmJo51w55Egz0gJIaRE9ONcf6hJ7TVqrViKsXEcTTflES2+UuPOTC7zEJGdD/xGj0xuQfrkUXC2FrbUY9FTgw==
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com (2603:1096:101:253::10)
 by SE1PPFBC4139AE6.apcprd06.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:50:12 +0000
Received: from SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6]) by SEZPR06MB7362.apcprd06.prod.outlook.com
 ([fe80::cd2d:35d2:a702:1de6%7]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:50:12 +0000
From: Jamin Lin <jamin_lin@aspeedtech.com>
To: =?iso-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, Peter Maydell
 <peter.maydell@linaro.org>, Kane Chen <kane_chen@aspeedtech.com>, Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>, "open list:ASPEED BMCs"
 <qemu-arm@nongnu.org>, "open list:All patches CC here"
 <qemu-devel@nongnu.org>
CC: Jamin Lin <jamin_lin@aspeedtech.com>, Troy Lee <troy_lee@aspeedtech.com>
Subject: [PATCH v1 26/27] hw/arm/aspeed_ast1700: Connect the AST1700 ADC to
 the AST1700 INTCIO
Thread-Topic: [PATCH v1 26/27] hw/arm/aspeed_ast1700: Connect the AST1700 ADC
 to the AST1700 INTCIO
Thread-Index: AQHdmCGjrfdDAILamEyPKSRAZQdgGg==
Date: Wed, 30 Dec 2026 05:50:12 +0000
Message-ID: <20261230054939.2760302-27-jamin_lin@aspeedtech.com>
References: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
In-Reply-To: <20261230054939.2760302-1-jamin_lin@aspeedtech.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB7362:EE_|SE1PPFBC4139AE6:EE_
x-ms-publictraffictype: Email
client-request-id: a6990b72-a0d8-452f-80dc-4e35d9578030
request-id: 8abd8481-287c-4855-347d-08df6638c57e
x-ms-office365-filtering-correlation-id: 8abd8481-287c-4855-347d-08df6638c57e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|56012099006|38070700021|18002099003|22082099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261009221227099003|10067099003;
x-microsoft-antispam-message-info: KXjEMcLXSwlZCEukUjU8rupaXPgpnCV8U1aqlDDQGi3vS37ziPBSA9+vlSvB3ETqWNttm4eiw//NMZxv6PImi7gPI4sV0VrkeuYxA2GzKI7+URgISzS48FPOB4C5DCPAvXLfQi1XMgVqmGgBClNOPhW7eIuW4dY22Qzg/9bhkGwtpQs/JeQ7co/RvTnvmkbpuNjw3X2l+OdaOVd9qB+4VWJkMX7xDjw4wyXuFLXXY0FhqjLgkd790WcjcvMmA187dSK4o379LUQMgHzCz/1HfWaJrLzVuSMcBOS7wvUfCfbQl6nNlExMvioIq+7B9Wmr2KXg+LoW/S6Kij69sqgDd/fPQExZA4QaYog/kqsA3uEyYxpocHNPqWWboIsH41+m3oJFTJDNwXpKRcnAqz33si28ooHaQ5IwCNe1aybRQc/wDOBd6bptkL3xCoIlgc6Xr/+VlHTzLh9B35Vs1EBNKF/LFxkZFK7Ao0u4eAjCb3VBnsYIoZO7wg+1IWs9z6HW+PUg0c74XlIwsy3G7SVfUFUuSovjd707SssO6bM0QqBQBRJgctkqgDF3jL02aWztdCV1+FU4sl6JLh2PdgJ6QvJHf5NtXeuNOShKiXeNbMjQ9O1vZfOOMufCaXPmANLXPgHgymSXiYE3JVGlvuOt56LLQQur4twMBU806xBcdCGkJ2UK7lDK3ir1/Cs4igHIbPB/5WEmUMoqnl2c4odF/g==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(56012099006)(38070700021)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?QmrJGM1CIVCULRSSkxzFH+AC+qget/UrgxAvffRjRLK1cnJQyHMAbBCmBw?=
 =?iso-8859-1?Q?9xfWWQNGXDHNZ82LC7PDGXpq1op4t5huU5XJ8SjreEf8SfKAMh7ky7f2OX?=
 =?iso-8859-1?Q?A4140fd2EyHkq//TLQclJ13vblbtnfNS4gvsgMf7kNJosYRZPKiWjPyIVu?=
 =?iso-8859-1?Q?K1A/LbXG5u73a6ZhH37HWgDuUXkKEQVnA9OYc5SIasS54EWh6oEY/LtvLs?=
 =?iso-8859-1?Q?aFiFqIFuIRoq37ZzQtxNsmyqmcir4ay4VRAadm4koVS/CVcQpmEMfi+nU9?=
 =?iso-8859-1?Q?Gr0bE7I2QM2Tt+vZxhWw79cK8LYJNx49LLM5FjSylOIi/+DkoAldWf6OMr?=
 =?iso-8859-1?Q?ZUjtVV1n0JIqIHnrqsZveV9FNOm6EVU6P1du2ueqP1ebn/Auv/0+rXhHsy?=
 =?iso-8859-1?Q?HKnZr3y5tLbdTkR3+CSEpbYzDSjR34RMPEitlxq+drU09qf3tWN0rH9gT/?=
 =?iso-8859-1?Q?dsZIwOXAcC4KxVM59lKv9pEKNTFIC0frELkHHYB8X60Al0KkcpQKycqfQ7?=
 =?iso-8859-1?Q?Xc/hZsiWDhdN41Pkc6fJu0ze7WQT/5ebk0ER0e5zThs7L3AD0Pr/QcxOAk?=
 =?iso-8859-1?Q?ES6eanBDx9vjs+q+BGMJ5CT9LEe8oOpmZagp1M4N551rzBHvI69WhnRBYF?=
 =?iso-8859-1?Q?q4apWLg22FijOMSkHiplEER8x5k5hNSceBewjzgKdc1xhnLcHomQ22MeR+?=
 =?iso-8859-1?Q?IpUxPCaVwf3s58vvr/32IyY4NUr2FYLG+gKNQKv/pB1cH2xib9P2alMp6o?=
 =?iso-8859-1?Q?QOBdzs6B9DTFfwqUMH/loTuAsTuVgNXZh+Lhd4eFQ7T6KIU8p7/LU0JAux?=
 =?iso-8859-1?Q?+a2awd170RGvpXXhzJNibpUOtyplxfhJUc7UYp0fUEbziOQCLWE3Bxz19w?=
 =?iso-8859-1?Q?+hC5vS7OVfDYpXPWI19cwxrQ9a3To36j7AkbiHwslxUcuH+Yv4OzlDGwdW?=
 =?iso-8859-1?Q?wCzOkkgepOdfFk9MWCQzITWcixu0i1Fm3f+z6/tLLQfyztmi2ON3rGMvpR?=
 =?iso-8859-1?Q?iZT8KCEXuHW+1xv5692COebwaEdegPJ+9bOIqk3QiE80j8/iVYRfSuLG1Q?=
 =?iso-8859-1?Q?3n/a4kflcCtRoi3U52j8ul4BhDCcwL/XuWu3kXrQcezzNiP/udsMYEZpGa?=
 =?iso-8859-1?Q?kMMHKJTktajDTS+3B2Uh47KSB3WnmfP1AyY8vqKNtkQeInQwK8V2xnTjKt?=
 =?iso-8859-1?Q?kt9ESzMBiZXRnWJpVXsuY2kyneVQ4orRqX3l4jl1vWB8rQrMG90HDbCLr8?=
 =?iso-8859-1?Q?oWX4XWf5/cMSrfTfqQLaBi8ueTizQdGb54RoYZxQKVS5afJ6yLesyeZ2yY?=
 =?iso-8859-1?Q?GSqRNbVhxFgGPA3UyOgKrcrXiME9EJ9DPjtMT6iNBqeV+GRuIxMq6UgbDF?=
 =?iso-8859-1?Q?LBXKTF16SoGqdjYitHnI1RutXFIuRjvL1WRLm2jn7si7JNp5Md5C76Btv8?=
 =?iso-8859-1?Q?yN1VZWmfw+OR2ZORIfeG3W/xiSElUEhsJN4P4JnEwuLP2jPPCXaipQGJje?=
 =?iso-8859-1?Q?qpbW2QuEDbBsuxA60MU7J3jXecymCT8zerfErHycFhqqSbDCqtVgcOstOJ?=
 =?iso-8859-1?Q?IrITPyzApDTgMdK/7Q1h0uRi6Sysy0fsJrrcy7JD5V+Rl3KO/yAYOWVNkt?=
 =?iso-8859-1?Q?xjY5/Vd5AgjSyOaucPhdbtdsFEEBtVI5HssXARzAF3+i2WX5RYDSKbDz0J?=
 =?iso-8859-1?Q?1LoZu4InLxWDwE2uDayU0+ANbevkh3Jx/6mx++RBZNtVyMXLPxVrdwRuUZ?=
 =?iso-8859-1?Q?CKBrXcSuMiP9AVAVpoh/hGrOmwDu7pJYz2238Ogps0w/62g+WTblEsbCYd?=
 =?iso-8859-1?Q?m5cGE5tCaA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB7362.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8abd8481-287c-4855-347d-08df6638c57e
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:50:12.7406 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H+dBLYiMPpiFEIGghHi5mpu0oCejvn03RpqjgW+csRc9aXyUQj2W4oxKKG8ILFtsK4c/hkFz5WxPF/0TPziggsLLkVrLLiMAdGjgbSzYphc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE1PPFBC4139AE6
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

The ADC of the AST1700 is connected to the INTCIO of the AST2700, on the=0A=
same input pin as the ADC of the AST2700. So its interrupt goes to GIC=0A=
194.=0A=
=0A=
According to the datasheet, the interrupts of the AST1700 go through its=0A=
own INTCIO to GIC 198 to 201. Connect the ADC to bit 24 of this INTCIO, so=
=0A=
the interrupt goes to GIC 198 for the first AST1700, and GIC 200 for the=0A=
second one.=0A=
=0A=
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>=0A=
---=0A=
 hw/arm/aspeed_ast1700.c | 8 ++++++++=0A=
 hw/arm/aspeed_ast27x0.c | 4 ----=0A=
 2 files changed, 8 insertions(+), 4 deletions(-)=0A=
=0A=
diff --git a/hw/arm/aspeed_ast1700.c b/hw/arm/aspeed_ast1700.c=0A=
index dbefa3f66e..fe744aa51e 100644=0A=
--- a/hw/arm/aspeed_ast1700.c=0A=
+++ b/hw/arm/aspeed_ast1700.c=0A=
@@ -55,6 +55,7 @@ static const hwaddr aspeed_ast1700_io_memmap[] =3D {=0A=
 /* INTCIO input pin number of each device */=0A=
 static const int aspeed_ast1700_irqmap[] =3D {=0A=
     [ASPEED_AST1700_DEV_I2C]       =3D  0,  /* 0 - 15 */=0A=
+    [ASPEED_AST1700_DEV_ADC]       =3D  24,=0A=
     [ASPEED_AST1700_DEV_I3C]       =3D  32, /* 32 - 47 */=0A=
 };=0A=
 =0A=
@@ -63,6 +64,11 @@ static const UnimplementedDeviceConfig aspeed_ast1700_un=
imp_devs[] =3D {=0A=
     { }=0A=
 };=0A=
 =0A=
+static qemu_irq aspeed_ast1700_get_irq(AspeedAST1700SoCState *s, int dev)=
=0A=
+{=0A=
+    return qdev_get_gpio_in(DEVICE(&s->intcio), aspeed_ast1700_irqmap[dev]=
);=0A=
+}=0A=
+=0A=
 static void aspeed_ast1700_realize(DeviceState *dev, Error **errp)=0A=
 {=0A=
     AspeedAST1700SoCState *s =3D ASPEED_AST1700(dev);=0A=
@@ -129,6 +135,8 @@ static void aspeed_ast1700_realize(DeviceState *dev, Er=
ror **errp)=0A=
     memory_region_add_subregion(&s->iomem,=0A=
                         aspeed_ast1700_io_memmap[ASPEED_AST1700_DEV_ADC],=
=0A=
                         sysbus_mmio_get_region(SYS_BUS_DEVICE(&s->adc), 0)=
);=0A=
+    sysbus_connect_irq(SYS_BUS_DEVICE(&s->adc), 0,=0A=
+                       aspeed_ast1700_get_irq(s, ASPEED_AST1700_DEV_ADC));=
=0A=
 =0A=
     /* SCUIO */=0A=
     qdev_prop_set_uint32(DEVICE(&s->scuio), "silicon-rev",=0A=
diff --git a/hw/arm/aspeed_ast27x0.c b/hw/arm/aspeed_ast27x0.c=0A=
index c0b0385695..0a7e7a1f5a 100644=0A=
--- a/hw/arm/aspeed_ast27x0.c=0A=
+++ b/hw/arm/aspeed_ast27x0.c=0A=
@@ -1061,10 +1061,6 @@ static void aspeed_soc_ast2700_realize(DeviceState *=
dev, Error **errp)=0A=
                             j, irq);=0A=
         }=0A=
 =0A=
-        /* ADC */=0A=
-        sysbus_connect_irq(SYS_BUS_DEVICE(&s->ioexp[i].adc), 0,=0A=
-                           aspeed_soc_ast2700_get_irq(s, ASPEED_DEV_ADC));=
=0A=
-=0A=
         /* GPIO */=0A=
         sysbus_connect_irq(SYS_BUS_DEVICE(&s->ioexp[i].gpio), 0,=0A=
                            aspeed_soc_ast2700_get_irq(s, ASPEED_DEV_GPIO))=
;=0A=
-- =0A=
2.43.0=0A=

