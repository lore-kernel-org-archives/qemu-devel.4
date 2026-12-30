Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19354606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=ZsHJS4C2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinOG-0007pT-NM; Wed, 30 Dec 2026 01:42:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xinOB-0007mB-Ql; Wed, 30 Dec 2026 01:42:24 -0500
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xinO9-00015c-3j; Wed, 30 Dec 2026 01:42:23 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GRQbStAIAByr2oseBnqKzMNhGw7ztqEulYRrkpUPPJ96kq8o2fhzMmOzeqdmnrsC1vkl/UJfJOkan/MTRXa4F20paeC04IUBuaN2tqfVnpdISi0TfVPtVdWxVCm/+h3QlGauOqTqXhJM6QG2OrwZOlxzBj9b6WvNBaCvkD35SdbZxCpSfJ8wnQolX4tZ9pA6DMxiXXXTxhqwoKDVsNPETMXrn0+zBCXLIjy2GZU2KdWQtBJXJmCXxUBOnxsoJD01egvYfjjFfG/N9dOhlDaQ4erwpQop/LMeWXqIc4GrXQyMDOhq+WZYwyqK0TbHGi9lXX3liuTW0m3nocyIlVUaFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sNASe4v70aVd1SAlvBnz6zp+ZWjHGwUvd0m08ZpDU6w=;
 b=bQCrfOswAzEfvnqvjvjPaEQWTYhXLV4xa6bQhdkXiECSMFeIW17hbHjiB5OhO2UJa1wa3ShuzDgrGqnMWldd2Hevnyg1+VzSaUdIVSCGI6lkQAy+Liki9SnjnP90NLS7VORlCI7Itr+ku2wYuerTLadgS85a0Qm6r89x5h8mw5GWgcfjgUohlIzNRrLTnF16VLaF+K1KYVvmE+6Q8ebkT+cgVZH8rgTKE+dE/RwWZqvjr1RoBDHvQQS6mC9C7JALD634M7lzYCvDtRaG34zLdQwD3ye6J5iyRvbfq1IPY3n0eVdYq0xp1MUf0TeIjBaw+/s3deZkTn3kbWUBdKAn9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sNASe4v70aVd1SAlvBnz6zp+ZWjHGwUvd0m08ZpDU6w=;
 b=ZsHJS4C203LXFe2LK64hqEvMV3+aKGBKU6DPxP3Rhz388pZUTjF4FsOkA2xu/4meweFzC1D9Qw2Y5N/qXfwcOu5RYqTzVH68ja6jWDW7AofkFnokldC+SRZ6tDnKCxecn+8SV9IBwIivOWAdmJbP4kjlLflmEQWJhUGkPzZf9JRSkswB4NkGkNDEFMGbuyHhD7a1ozfq8m81/CDrq7IT3HOT7rYZTde/3SuIjICZyy/enlZyoW2jxJYCzS5Wj9uX03mWaSlNSjwYSXVMwKMQsfJi3POIaHz406EZ3OY1qLjutCzuBccxFl07XQ9+PitHmM8s4O4nTTQpT2XPIFITGg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by KL1PR02MB7750.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 06:42:12 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 06:42:12 +0000
From: Chao Liu <chao.liu@processmission.com>
To: WX Chen <wxchen0913@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
Subject: Re: [PATCH RFC] target/riscv: fix mstatus.FS dirty tracking across
 chained TBs
Date: Wed, 30 Dec 2026 14:41:50 +0800
Message-ID: <20261230064152.5750-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225-test-riscv-fs-tb-flags-v1-1-716a59b0267a@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR05CA0029.namprd05.prod.outlook.com
 (2603:10b6:a03:254::34) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|KL1PR02MB7750:EE_
X-MS-PublicTrafficType: Email
client-request-id: b9953ca5-33f1-40ca-9319-cb46baa53cfc
request-id: 373e461f-98c7-47f7-4ca7-08df6640087e
X-MS-Office365-Filtering-Correlation-Id: 373e461f-98c7-47f7-4ca7-08df6640087e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|56012099006|6133799003|3023799007|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261021123027099003|261102124527099003|261009223027099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6+ezmN6itF8LrBNFnO5sDsAwbDi7iEjYFoQlmCrPeYGDAocfEVnroKKJSKeNrXRpVpUpnfC/xVZ0o/u6/IW8sCG+/khuMSAhFZQf1v0KgMjZkGyMIDY+S2aao26LDIoVkHTnPqqt+m7HgptVyNY3b7cIZKvP57Eb81rrOKpCRRvNYwXSJT+Qb+toCnoLRyfbQYMhw7kAxjIGSMFmzbm9wb2dnzO67TEGv3DLxn0nMRBpkXkOoxt9bkCi8M9FGFJrYlpztvn85xpaL9YzbirtXZek9PuWVnA/6KjpHUpoSo26/TucuWCo0ITY5WxD5yGYUpIdRpYDY3kmn8tQkdcpJOQsMbFoAzAqK4MCEWoaKk3bYh2EpTrzuMn79f74C/Ig82VjIVzTLgMeXoegIbZRbc8lY+6Zt1sOIffcWMsmh48wbaM7i8gyVjJO5UUteBAIaI4E+uZkQCEeSVkKMBaH9Er03qDn/C7bcr7/rIryLbcQOG8tVWe6W6vB987pRkz+lyzv4+FGJZ+LxbtKyxi93x0kKXtXN2ODl9JNE0beTNKww4MNRuXCq9t3Se+LYpOFoegpSgZIDpBOXNmFyuOAaB/Eutijih1RqhN2cHhgXQsNuRuyKMaIq6YNUq3l9hERoyMlqU7dcSKM5carodVJY6hvtfqVTC37pFwfwsKLlDw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021123027099003)(261102124527099003)(261009223027099003)(261102123227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PjPBuD9vcCjTG7sNlknukCTk5+uASBfhkUHVnUSOzLzslzEj8hXaxeciepOw?=
 =?us-ascii?Q?dyYhLtOHZXdUG9QK914F7mZQDtICIkKKLqQRxbtPn7LVjZokNZOTJE46QEK+?=
 =?us-ascii?Q?CmILRuq4Eza+4SYr+ZepaKoSezBqXms3zZHhTGyBTW8o60PKr5S6CBOzlTG7?=
 =?us-ascii?Q?QtDF8gIBmcGDy2amOxXVgk1TuEGs9/0hHQd12p+OKWpEs+5wgm/40dDEG6Yg?=
 =?us-ascii?Q?L0rejMRMAxRQGitcLe48g12WABP+k2JdhBnPRCgpzwTrm6vVvTWHz8THK8lV?=
 =?us-ascii?Q?TJJn3VKB3+lqeZVUXGhvY9UkjQAAGAXwlgW3W66K9OC+rxVn4RIFFOzZmcp3?=
 =?us-ascii?Q?e8WnoCTWlX1gfIzPJQsAtAPZqqpFrw9rOwSc5Fph1y5w1Et3BU96lrwtGu/O?=
 =?us-ascii?Q?KSmQpLpXq4ckag1FA1FMcp5dZAQAocwyZEaTymWkbEPC3jQmPGQk14GivcZE?=
 =?us-ascii?Q?j9ZrFr9E3+idh/PEHRqscG4upCvuestb2vXzkicIhFG062QZv32xcWq2C4BC?=
 =?us-ascii?Q?imEzm0PQTxlLoJWdm+YG4DTrMwJWmHt/WcDDQw1KP0zQxWrcFdFeI288UPOR?=
 =?us-ascii?Q?rC1MdhAe/P35UUw22c+NhpVS/JpWyDHDLyVyznLQIuFMzrAGzmBOcN3b6JhU?=
 =?us-ascii?Q?XfyvjqJ2Y0w447XlqXZi8o2oE+nRoZzS4x0KscURRVX4ncbhfuYG7OcbfKyB?=
 =?us-ascii?Q?160Xkq6gfJkWURM1BSB2UuQ21NdakOWHALCImk2SJPH9n0BTbtYPi1xrw/G+?=
 =?us-ascii?Q?teo1ImrOmao5C3EgCb3U8t6KrfBRjX7iQJWIP2SJSrJ6ExwhlyNh+zhs5M1B?=
 =?us-ascii?Q?n8aO1NVfvPxMf9y1aKEwKkyVANyB0ItMVoKiqE5pHSMxEyHqWtKdO+jJDSUG?=
 =?us-ascii?Q?MZxKUOE7T7mXdnCWSgA2cog1kTn9mfYrwxuuh23hi88nGnHmSFtgc4tlzTFk?=
 =?us-ascii?Q?ajJEUVtMZcoycRdLIrilKlvjwl0TfUbaviyMvvPFkBoaIJtnPTdGulD1UFry?=
 =?us-ascii?Q?Ecq1X9ON+9BmU600z9X0vfOUItX1jeXYeHM+if17v1COxGKAOvS2dJ7Ik7f8?=
 =?us-ascii?Q?x9WXtAJeh7IEj12wz69gMTF4LGtotw6ObDeHRC7UiPXMtRbDWMj5UR2A0rvx?=
 =?us-ascii?Q?j741bfnEniE/dOgjIhMctBB9bGr5gPQiZ4JviIRO6eR08W6i1Qk7ECueWZjQ?=
 =?us-ascii?Q?3EMLGR1Uoji2OsVhw0dQ+qNmAj5iO0+6bIHXYrdL0rtSPwLYyOjOJ0BwQRTz?=
 =?us-ascii?Q?knND2DnLIZMV7X2sIWKU1WRGPw2+4rWtdZRUqY6/gOXILR2KNqZ+9AIqrzhN?=
 =?us-ascii?Q?4TAt+mhs8ZaacCnRTDYjipM/o94bCRC4ZrQ2QnNFMvHs88YR8g9mkC7Vfne1?=
 =?us-ascii?Q?qPRqiMhGjozZQVJD/pWhZP0jEMgwsr9mrTX4aeQjUzOpbqhvRCSm3WTM73lR?=
 =?us-ascii?Q?I09KChkaw63i3I9+jWODc/J5GZLcm5VAT3L584sMn7JAkTHLm/xK55Yewn9v?=
 =?us-ascii?Q?j/VzhMVtgGF80NnPFiFB+X4GqSCoqPAs8E8gY993TJkdbwdIljLwxtzSz3g+?=
 =?us-ascii?Q?H2a7fETZUdxoo+BuFwPRvuhaX2wEadXOPjlbgOvrg25qGP9rBAEviIWTMqaL?=
 =?us-ascii?Q?2oM2i/tRVML+Y++g2SJ7URyLOu7+wsxN1Cvh1GG4H55NPmIgjTmg9MNFiJA/?=
 =?us-ascii?Q?Y9tCdCgpdnAaXT2MH0jEZ+JKAAban6Ghkei7sc7AvIam1T5MusgRwXDX/0wE?=
 =?us-ascii?Q?Q3QQOp+CJv3M32VPBYJwXFjaqvWRevI=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 373e461f-98c7-47f7-4ca7-08df6640087e
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 06:42:12.1139 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9D+IC9NTGWsnJ2MthoCs2ktzV8B0JPs0kThWU60Ykr/UsUiKmxvZ02miymuFsn82WwQuth5jqaxVZbMeMsD7CP4gDWPyKTJXoDb2Oi0/7P0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR02MB7750
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=chao.liu@processmission.com;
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 25 Dec 2026 11:29:17 +0800 WX Chen <wxchen0913@gmail.com> wrote:

> The mstatus.FS field is part of the TB lookup key. FS can change
> during TB execution in several ways:
> 
>   1. Unconditional dirtying on floating-point register writes.
>   2. Conditional dirtying when new floating-point exception flags
>      are set.
> 
> When a TB contains an instruction that conditionally dirties FS
> and ends with a direct jump, such as JAL, the same exit slot may
> be reached with different FS values across executions.
> 
> For example, run the following code twice. On each run, start TB_A
> with FS = Clean, fflags = 0, ft1 = +0.0 and a0 = 0x3f800000.
> 
>     TB_A:
>         flt.s   t0, ft0, ft1        # may set FS to Dirty
>         j       TB_B                # direct chaining to TB_B
> 
>     TB_B:
>         fmv.w.x ft2, a0
>         csrr    t1, mstatus
> 
> On the first run, ft0 holds a quiet NaN. FLT.S sets NV, making FS
> Dirty. TB_A's exit slot is linked to a translation of TB_B that
> assumes FS is Dirty.
> 
> On the second run, ft0 holds +0.0. FLT.S sets no new flags, so FS
> remains Clean. The direct link reuses the same translation of TB_B
> without rechecking FS.
> 
> This is okay when TB_B assumes that FS is Clean, because in this case,
> mark_fs_dirty() will emit code to set FS to Dirty. The problem is that
> when TB_B assumes that FS is Dirty, mark_fs_dirty() will simply be a
> no-op. As a result, if FS is actually Clean on entry to TB_B, it will
> remain Clean even after FMV.W.X modifies ft2, potentially leading to the
> loss of floating-point state during a context switch.
This patch looks good to me.

One small note (not blocking this patch): right now, setting FS dirty is
done in many different places, so it is easy to miss one. In the future,
it would be nice to have a shared way (like a common helper or macro) to
check and set FS dirty, so new FP or vector extensions will not miss it.


Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao

> 
> Fix this by replacing the FS field in the TB lookup key with a single
> FS_ENABLED bit. This way, runtime changes to FS from Initial or Clean
> to Dirty no longer affect the TB lookup key.
> 
> In system emulation with the F extension, the first call to
> mark_fs_dirty() in each TB now emits code to set FS to Dirty, even
> if FS is already Dirty on entry. Subsequent calls within the same
> TB remain no-ops.
> 
> In system emulation tests, SQLite ran faster and required
> fewer TB translations. However, regressions were also observed. The
> regression was more pronounced in tight loops like the one below:
> 
>     loop:
>         fmv.w.x ft0, a0
>         addi    t0, t0, -1
>         bnez    t0, loop
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---
> SQLite 3.45.1 (RV64GCV)
>   speedtest1 is a benchmark suite in the official SQLite source tree.
>   speedtest1 --memdb --testset main --size N --verify
>   Host: AMD Ryzen AI 9 H 365, pinned to CPU 3
>   Guest: RV64 Linux 6.11.9, TCG, 1 vCPU, 1 GiB, fresh boot per run
> 
>   Size   Base median (ms)   Patched median (ms)                      %
>      1              493.8                 425.5                -13.83%
>      5             1368.4                1294.8                 -5.38%
>     10             2526.9                2408.3                 -4.69%
>     25             6246.5                6070.8                 -2.81%
>     50            13183.6               13083.5                 -0.76%
>    100            28392.2               27809.8                 -2.05%
> 
> NAS Parallel Benchmarks 3.0 (OpenMP C port, 1 thread)
> 
>   Test   Base median (ms)   Patched median (ms)                      %
>   IS.S               87.1                  85.0                 -2.41%
>   CG.W             1660.4                1691.7                 +1.89%
>   LU.S              291.9                 296.8                 +1.68%
>   FT.S              797.2                 809.5                 +1.54%
>   SP.S              423.3                 427.0                 +0.87%
>   MG.S               75.2                  75.3                 +0.13%
>   EP.S             5477.8                5498.6                 +0.38%
>   BT.S              807.1                 811.2                 +0.51%
> 
> The tight loop shown above and its variants (RV64 bare metal)
>   FS initially Dirty, 100 million iterations, medians of 12 pairs
> 
>   FMV.W.X per iteration   Base (ms)   Patched (ms)        %
>                       1       61.84          80.25  +29.77%
>                       4       80.30          86.02   +7.12%
>                      16      229.11         236.56   +3.25%
> ---
>  target/riscv/cpu.h           |  2 +-
>  target/riscv/tcg/tcg-cpu.c   | 24 +++++++++++++++++-------
>  target/riscv/tcg/translate.c |  3 ++-
>  3 files changed, 20 insertions(+), 9 deletions(-)
> 
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index d0e2a6584d90bfcef35907b92b3ea477e176e8be..b1d67b7961fdba85b163fad582b3a6148ff74c5a 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -754,7 +754,7 @@ void cpu_set_exception_base(int vp_index, uint64_t address);
>  #endif
>  
>  FIELD(TB_FLAGS, MEM_IDX, 0, 3)
> -FIELD(TB_FLAGS, FS, 3, 2)
> +FIELD(TB_FLAGS, FS_ENABLED, 3, 1)
>  /* Vector flags */
>  FIELD(TB_FLAGS, VS, 5, 2)
>  FIELD(TB_FLAGS, LMUL, 7, 3)
> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
> index 5834ec1524f1616a8b18a4ce87a46441f8d9a815..93ec9316e956aa6a79dd3a1ca20eaa126eb23f1a 100644
> --- a/target/riscv/tcg/tcg-cpu.c
> +++ b/target/riscv/tcg/tcg-cpu.c
> @@ -103,7 +103,8 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>  {
>      CPURISCVState *env = cpu_env(cs);
>      RISCVCPU *cpu = env_archcpu(env);
> -    RISCVExtStatus fs, vs;
> +    RISCVExtStatus vs;
> +    bool fs_enabled;
>      uint32_t flags = 0;
>      uint64_t ext_flags = 0;
>      bool pm_signext = riscv_cpu_virt_mem_enabled(env, false);
> @@ -156,13 +157,12 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>      }
>  
>  #ifdef CONFIG_USER_ONLY
> -    fs = EXT_STATUS_DIRTY;
> +    fs_enabled = true;
>      vs = EXT_STATUS_DIRTY;
>  #else
>      flags = FIELD_DP32(flags, TB_FLAGS, PRIV, env->priv);
>  
>      flags |= riscv_env_mmu_index(env, 0);
> -    fs = get_field(env->mstatus, MSTATUS_FS);
>      vs = get_field(env->mstatus, MSTATUS_VS);
>  
>      if (env->virt_enabled) {
> @@ -171,14 +171,24 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>           * Merge DISABLED and !DIRTY states using MIN.
>           * We will set both fields when dirtying.
>           */
> -        fs = MIN(fs, get_field(env->mstatus_hs, MSTATUS_FS));
>          vs = MIN(vs, get_field(env->mstatus_hs, MSTATUS_VS));
>      }
>  
>      /* With Zfinx, floating point is enabled/disabled by Smstateen. */
>      if (!riscv_has_ext(env, RVF)) {
> -        fs = (smstateen_acc_ok(env, 0, SMSTATEEN0_FCSR) == RISCV_EXCP_NONE)
> -             ? EXT_STATUS_DIRTY : EXT_STATUS_DISABLED;
> +        fs_enabled =
> +            (smstateen_acc_ok(env, 0, SMSTATEEN0_FCSR) == RISCV_EXCP_NONE);
> +    } else {
> +        /*
> +         * Only track whether FS is enabled (non-Off), not whether it is
> +         * already Dirty.  Instructions that raise FP exceptions can
> +         * conditionally dirty FS at runtime via riscv_cpu_check_fflags(),
> +         * so assuming FS == Dirty across direct TB chaining is unsound.
> +         */
> +        fs_enabled = (env->mstatus & MSTATUS_FS) != 0;
> +        if (env->virt_enabled) {
> +            fs_enabled &= (env->mstatus_hs & MSTATUS_FS) != 0;
> +        }
>      }
>  
>      if ((cpu->cfg.debug || cpu->cfg.ext_sdtrig)
> @@ -187,7 +197,7 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>      }
>  #endif
>  
> -    flags = FIELD_DP32(flags, TB_FLAGS, FS, fs);
> +    flags = FIELD_DP32(flags, TB_FLAGS, FS_ENABLED, fs_enabled);
>      flags = FIELD_DP32(flags, TB_FLAGS, VS, vs);
>      flags = FIELD_DP32(flags, TB_FLAGS, XL, env->xl);
>      flags = FIELD_DP32(flags, TB_FLAGS, AXL, cpu_address_xl(env));
> diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
> index fdf9c39bef64e717c42f6b4723ddb85a6125432e..1b0a665f58f1da846f740ed11bf3ea6e68552033 100644
> --- a/target/riscv/tcg/translate.c
> +++ b/target/riscv/tcg/translate.c
> @@ -1331,7 +1331,8 @@ static void riscv_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cs)
>      ctx->pc_save = ctx->base.pc_first;
>      ctx->priv = FIELD_EX32(tb_flags, TB_FLAGS, PRIV);
>      ctx->mem_idx = FIELD_EX32(tb_flags, TB_FLAGS, MEM_IDX);
> -    ctx->mstatus_fs = FIELD_EX32(tb_flags, TB_FLAGS, FS);
> +    ctx->mstatus_fs = FIELD_EX32(tb_flags, TB_FLAGS, FS_ENABLED)
> +                      ? EXT_STATUS_INITIAL : EXT_STATUS_DISABLED;
>      ctx->mstatus_vs = FIELD_EX32(tb_flags, TB_FLAGS, VS);
>      ctx->priv_ver = env->priv_ver;
>      ctx->virt_enabled = FIELD_EX32(tb_flags, TB_FLAGS, VIRT_ENABLED);
> 
> ---
> base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
> change-id: 20261225-test-riscv-fs-tb-flags-f883693ac466
> 
> Best regards,
> -- 
> WX Chen <wxchen0913@gmail.com>
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

