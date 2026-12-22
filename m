Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C483606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=EyfxMAFA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfqZx-0007i1-6q; Mon, 21 Dec 2026 22:30:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xfqZv-0007h1-Ly; Mon, 21 Dec 2026 22:30:19 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xfqZt-00044d-Um; Mon, 21 Dec 2026 22:30:19 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LhjCsY/AbuYz/3CtG1mB0KKubEFnY8eXVS4wKNo6k8fOzifb//XvfGZcimaySLCLa/Org9kwiZRi3JU+qe8dCYiep46+/ef8IcGEp3wZ7KApvXaKjRKB+Gxqi1ynblCPeZiCZKyrtsMEwrvpj5AJc7kIbPvsq27Jk+/wO+BWGhnD1Uez9hLNl7sdtC0uwia9yALbdYz+XaiXiE6jJZyYH4vjAmHAvB/5W6lAVSh/Runrv/3JbsWFXtgI4ftfgKEI7CnEdh19QMgX3QKNTqPMI68QRYcHKHNlxTzDj0fG+YGSVcNw+g5XXMGDrfrl2SBuVf+wtzuwjeNrqz9OI6dgzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=czVRc8JZSR5RdUtfUbmqmuBWCmgfShDECRBbOiwnVm8=;
 b=f7mhnZ7JWe5J6CZfX7lmszzPmDp/bz9PMHH+VFWws9GC7Fq26V2aioRWRaOBZoaawZNlowmQZK4M3VA9yY5MeF/vus5bkhMn6Bub6F89aFqhQGywCu9q9CRM4Ymzl1kHWROG0zZleJwDASknNmjsU7A7Nrhybxx05osCzfPAD9bOFR51ukrbzG8xRH1wIR/rg536+5oL4RZfNJsAzLLJWgO6EmV7xHwMfR7e0lg+KV2/639R4md064VDq7zVFkB2dPsMZ98/oTj03oYPP7JXCVX6qUaddJ6U23DPQhkOgJtpw6tNBd93sXeHslZeTPV+QQKx1Ejhll8DaBvSuwHeKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=czVRc8JZSR5RdUtfUbmqmuBWCmgfShDECRBbOiwnVm8=;
 b=EyfxMAFAS0Xf/N0nVRWDAJt6gWlp/RdNISaLcg46QWKMlDd3vOCMI+6HDjTHG3HacOO3mbxrtHOlVPv/7oIoDLtFW25lbk42V6BbSBOM3nT89QveUYJZ27TPA22H4R/VbyGkk43c3TCiyic6fkDC/v73ddb/p8BipqMjx8A1Bwg6E5kh2rxV6R5ukD6ewtFsldqbAKXgZga9bpSs6x/9omzLc1KXU+Aw6gZolH87Fxdy1cOmi+e5FlVPUZ5Fvs2os4O08kDS4hIcm+FSs/mvwsp/MMxCuVIPcpFlvzlMMsgmx00ZA4hpD7PNojlkMGvtEiNp/41hYh01aL/uQpEUag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by TYZPR02MB5689.apcprd02.prod.outlook.com with HTTP via P2P;
 Tue, 22 Dec 2026 03:30:12 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 03:30:12 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Chunyao Li <2799485837@qq.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH RESEND 4/4] tests/functional: Test Linux boot on MusePi Pro
Date: Tue, 22 Dec 2026 11:29:56 +0800
Message-ID: <20261222032956.9097-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <tencent_1874099060603AF81A9DB84D8651DB06520A@qq.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR20CA0010.namprd20.prod.outlook.com
 (2603:10b6:510:23c::7) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|TYZPR02MB5689:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9fb566e9-eb54-4349-a076-90abcdb7c90e
request-id: 19e355a6-e716-4041-0442-08df5fdbe2f1
X-MS-Office365-Filtering-Correlation-Id: 19e355a6-e716-4041-0442-08df5fdbe2f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261022115727099003|261021121427099003|261021135927099003|261021123027099003|261102123227099003|261009223027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info: YULhMcNBWw52qi7OyXLsbyyg/i2LC1NsnOcOCdii4TTagekwsds7JvHi/rXdVzrFUnRWehjxMzPzyioSRPJIVUSbeX6lx7bc62GiVf2AP1dbI/gRMnde8AUC/8hSHhNCN/xCIYLnSafMYmTVh04lX08mqrr3v6/Iaa7wHJbu5zZVeu6O4roiof2sgjjDrRKeFUTQsv89fkTNvopjcOTslr8rniKoiag9G3Xo9QA3bIvHzoXJBgvBOb9URaFaPtwKhW13yypmyEf2FkS7BXBhmuX3gBzecdRKJn1qPFzeE9pdS4bSQeiLpb6539X6S3x8LCeAuMvaVRbwPW/fjQgIVLVKZdkTSYM1+HywhLecwRaJz4DuvkLVqkmr2BuvjDkhiQl39+LyXg+kOQPh3gethZL6Q4PUeqTYvjq7apf9VmeS0d1Bl9RDMmbBQiKP7j/nPnrWXhsK6SdjJRWEL0o8TH3DTQG/ZXK6HpP8p+ZXiEUkYbkmXk2XaX7Q9zZq/lG2ZyErNnme3r9OLs8j3R/g3IyOb14szrQe6QDdGTakhQORVDh977b+ayuQvshUQfMRw7Rjly52IdQgJoV2A+3T6jJeoSQfvscp4PL6u9TKrpeCj7egilWredspInyK5xkRZ8Q2nSNorKx7R5+gQZy3FIojVaiJMaGl7kNw99JMOds=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YtdsPLYoz0yv7UMRr1Ty3/3OwGe8vvO+410NchcV6occc3rumYBicAuEBo9s?=
 =?us-ascii?Q?GIOAykcrsJigcV2GFFW22fsupVYw3c678ZsvUsW6sA/tojShV6Y0eU7wp2ru?=
 =?us-ascii?Q?6DrOLwUFvtEGw5kQv5lj0L/N/K4DilLAM0fKYMmGoOdilWoeI4/u/vyJ0/ym?=
 =?us-ascii?Q?5Rb91NMU8VepoHxk9sIkoHas2ZM8yn0D16efbAbEFG7aVAIFh3RZkUVo32ju?=
 =?us-ascii?Q?lkaKHkI0jDLxRwjTVs+E22hbBlAmCEKkKSgVUGpjX7Zj7CIXXFbiOaSC+nDk?=
 =?us-ascii?Q?I+X/I1i3hUsCwAdBluiD5fT3wLGGPjhzx/3kUqZ9o4C/6tCmYfkStspzRR4g?=
 =?us-ascii?Q?uSZfGwWiQogkGNxKIKtCXbW9ejVpU4ylyCZewlRVByi/9grmzZ2LzWWMg5yl?=
 =?us-ascii?Q?Qi737iNTLREEGm+cfxCczG2z3smwcuqirpZHppYpfBopag+tdymElEUvs+cw?=
 =?us-ascii?Q?2hBTf3fCX7UOS3xgQ0527dBqbqpphFk4BLsvfSz6eE56Op0UEL7nn5u2zhWW?=
 =?us-ascii?Q?9/Oqx5pETu6VSXJzJoRRLb7izt0G8GLMKsqYZlgiSAL4NlOjW4OdTxyN9ktp?=
 =?us-ascii?Q?7K+mEgm7wmtPxa0l70mWRR+uQ/EpECM34TkViL29y00DRKhxNvib8MleKegT?=
 =?us-ascii?Q?TyIv26mR1qZbfVicsw1z9PUt+TLckcn3ZRu4f6+aQSt0scUlwEAl1M1/kHQB?=
 =?us-ascii?Q?uAem6t+rcqTZCOEe+ubnJPH9uT/mDQts4GFkYW4U+/eNCJT8DizLfibTE8N0?=
 =?us-ascii?Q?zdSUQpiVuITe4sTvvyNAtW8+1bt+fLBOvqkMTHlbhzJ61gTlGE81vIYz5Opn?=
 =?us-ascii?Q?teNX5qHz+Oxved9nDgeExTtCQUfDCcNvR00aNbBLE+k3tnGB/7DfqIWbF5AS?=
 =?us-ascii?Q?tTzq7zpIqNMglzCLj31UsqFdGplE2bQClSWaw8TndTqjDrUixJIF/1cWSiiZ?=
 =?us-ascii?Q?+s10YsMgL8ZXfh4cPtdKzD6VPbQ120bBbcs0LDajEnqGEltg4Z/oug7YInAw?=
 =?us-ascii?Q?WU2kSmTRuz3lmtQ9BcAFJSzkBvDz8u9xNzc2rX1J52anRMsi5EILN/0/gFB3?=
 =?us-ascii?Q?63f1dU+cSE34iTpN0TSyeJDJUluSpHD7YG5auWcBcKvydaN3eNKDzyY8ZwK+?=
 =?us-ascii?Q?rPBwVJmXuL6ShSV14vipXDlkljgHLxtCrEdX0kv7k1nQzGdKXJPIUkMI8pcO?=
 =?us-ascii?Q?Z4wpJ5hK5Imkq7ZF5NAv2zZ7Xisv0Z5of/9qqhCtxUTc2ZUfZ8HCnAqHXwT2?=
 =?us-ascii?Q?4YnXJZfbt7PrWhI5R31Fjo7frTr34Er4Csrhzbi0o2kdmjos40fY3AGPDKrF?=
 =?us-ascii?Q?drDfK1rVGTPI8Att84If84ZgmnDAlAjz9+TywR49MibGgooO0iZO+glqIh4K?=
 =?us-ascii?Q?7gN6xBOmVjt9pglmTXULFXATVjM2860uCZxEarqXiCLDBDetLYGvGog7QItb?=
 =?us-ascii?Q?/znzfrZGUdmrPpXp8rNbjgcdnSMMptMsuuf5UACk2DqghRgjG270mK6h6a/9?=
 =?us-ascii?Q?IUCsU3bRCkf3EEiXDXEomXukk/i4Mej0YdIHGhk+3Vypo+nnT+1DaijvYt8u?=
 =?us-ascii?Q?Uxe3SUQD+hxbgBeL3cvFNyVgtZis1b/tcy4S8vUzgWjOm4KMG7pRwmAC4EQk?=
 =?us-ascii?Q?S7BVlSTNKX/gDrdbuN8YWp2WmXKYQm9amJlJkclRG7v66AazABq8/Mtvyldd?=
 =?us-ascii?Q?KhG6suRoeAlx6FtoTKcGp3HGnHFm0lwDxyT/mHtErIBpqzHdRvQhSsciPv/8?=
 =?us-ascii?Q?5kUcwsfLQlxNKYnn3XEReQTogEdYWnU=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19e355a6-e716-4041-0442-08df5fdbe2f1
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 03:30:12.1616 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +QQ5Dg7W5QrhZIPOX28wq+EoLCdT9uIOBiwuThdogWXS/3o7bzKP1dgW+81OlWS71XzVhsou9NPfa4l+fGDKKQwn7ffARGLADbVG+2qPZIU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR02MB5689
Received-SPF: pass client-ip=2a01:111:f403:c405::5;
 envelope-from=chao.liu@processmission.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 16:15:30 +0800 Chunyao Li <2799485837@qq.com> wrote:

> Boot Linux 7.3.7 using OpenSBI, an external device tree and
> an initramfs. Verify that all eight CPUs come online and that
> uname -a can be executed from the serial console shell.
> 
> Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Chunyao Li <2799485837@qq.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  tests/functional/riscv64/meson.build         |  2 +
>  tests/functional/riscv64/test_spacemit_k1.py | 58 ++++++++++++++++++++
>  2 files changed, 60 insertions(+)
>  create mode 100644 tests/functional/riscv64/test_spacemit_k1.py
> 
> diff --git a/tests/functional/riscv64/meson.build b/tests/functional/riscv64/meson.build
> index 211ea9a..f62c225 100644
> --- a/tests/functional/riscv64/meson.build
> +++ b/tests/functional/riscv64/meson.build
> @@ -4,6 +4,7 @@ test_riscv64_timeouts = {
>    'boston' : 120,
>    'k230' : 120,
>    'server_ref' : 120,
> +  'spacemit_k1' : 180,
>    'tuxrun' : 120,
>  }
>  
> @@ -18,6 +19,7 @@ tests_riscv64_system_thorough = [
>    'k230',
>    'server_ref',
>    'sifive_u',
> +  'spacemit_k1',
>    'tt_atlantis',
>    'tuxrun',
>    'milkv_duo',
> diff --git a/tests/functional/riscv64/test_spacemit_k1.py b/tests/functional/riscv64/test_spacemit_k1.py
> new file mode 100644
> index 0000000..02f7bc7
> --- /dev/null
> +++ b/tests/functional/riscv64/test_spacemit_k1.py
> @@ -0,0 +1,58 @@
> +#!/usr/bin/env python3
> +#
> +# Functional test for the SpacemiT K1 MusePi Pro machine
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +"""Boot pinned SpacemiT QEMU firmware and Linux assets from a GitHub release."""
> +
> +from shutil import which
> +
> +from qemu_test import Asset, QemuSystemTest
> +from qemu_test import exec_command_and_wait_for_pattern
> +from qemu_test import wait_for_console_pattern
> +
> +
> +class SpacemitK1Test(QemuSystemTest):
> +    """Test the QEMU-configured vendor firmware and Linux boot path."""
> +
> +    ASSET_IMAGES = Asset(
> +        'https://github.com/processmission/qemu-machine-images/releases/'
> +        'download/v1.3.0/riscv64-musepi-pro-v1.3.0.tar.zst',
> +        '08e0aa5b3837370b328dfa44e32f4ad7f34eba9a5c18d311896de8c8f57a6348')
> +
> +    def test_linux_boot(self):
> +        if which('zstd') is None:
> +            self.skipTest('zstd not found in $PATH')
> +        archive = self.uncompress(self.ASSET_IMAGES)
> +        self.archive_extract(archive, format='tar')
> +        self.set_machine('musepi-pro')
> +        self.vm.add_args('-m', '8G',
> +                         '-bios', self.scratch_file('images/fw_dynamic.bin'),
> +                         '-kernel', self.scratch_file('images/Image'),
> +                         '-initrd', self.scratch_file('images/rootfs.cpio'),
> +                         '-dtb',
> +                         self.scratch_file('images/k1-musepi-pro-qemu.dtb'),
> +                         '-append',
> +                         'console=ttyS0,115200 '
> +                         'earlycon=uart8250,mmio32,0xd4017000,115200 '
> +                         'rdinit=/init',
> +                         '-no-reboot')
> +        self.vm.set_console()
> +        self.vm.launch()
> +
> +        panic = 'Kernel panic - not syncing'
> +        for pattern in ('OpenSBI v1.3',
> +                        'Machine model: SpacemiT MusePi Pro',
> +                        'SBI implementation ID=0x1',
> +                        'smp: Brought up 1 node, 8 CPUs',
> +                        'K1 MusePi Pro Linux interactive shell',
> +                        '~ #'):
> +            wait_for_console_pattern(self, pattern, panic)
> +
> +        exec_command_and_wait_for_pattern(self, 'uname -a',
> +                                         'Linux (none) 7.3.7', panic)
> +
> +
> +if __name__ == '__main__':
> +    QemuSystemTest.main()
> -- 
> 2.34.1
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

