Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE96B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LCiPbes5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftiV-0003Vt-DF; Tue, 22 Dec 2026 01:51:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xftiR-0003Vc-Uh
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:51:20 -0500
Received: from mail-centralusazon11011061.outbound.protection.outlook.com
 ([52.101.62.61] helo=DM5PR21CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xftiP-0002fq-QY
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 01:51:19 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GrB0iaHg3T5q0pNKctohJ5yO8dKAAM25Dbi6OybU5TWfZOr6k1KiapbfRQ9S/jW1kxN47157elAfKvP8017FSdqTKIKpLIsPiL81L6t2NALhP6L+9vgQEugbOUDp/cmUpPfU8wEfKdmPAnh6BovRagPW7mICE3Axf8Op+ks9HQ04j3R7egSm6m7zFEeYIkpwBKpLZc70pPUR+njlYkUCAiKGT7R7nye+n6QCFVxnK8j89hwtRQT3L0m+tpVOIROockEIw9Qq9nnCxla3Pgh3Cs2xYuo6G0M6mO2vIeZkXhocdgd7qvUr3maOTPrupVVkk31XFEM4TX+1IlgiYp1uNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g5Y3NB8fK9P7V+Jv4LSR7n7UVgz+MiqEcovaruAPHo0=;
 b=ggUPVB3548y1mMBHmrblGITud+Ts7SJ1wXIkrZgP3XMpR4UoCM2yqCcE2apKB1qhuUwmb2kSEpmVOv0oqjXnb3vUrgnOVinc+128RzJ+04RN0r79/IwWqbWyoN5pqy0J2dkcAdHlqp/G+mYnqHOXZJopjqj+gxr28RRzoQ9tD4WzTpq0x6lU8BrvwUQ+DeU6ql+0hhwMmByJUJUcA2UXhUQm1QHSQaEaKN1GwQ5mYq9QT/JKXF3T8QTEJNXrlqpvGadvezLKMilxwyJFevlM0FsPIgXsJN0RcYa8pjLn6JHH6ww1yy5TKaMOxBna/n9zGT48TtQPai+MVIo2ayevVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g5Y3NB8fK9P7V+Jv4LSR7n7UVgz+MiqEcovaruAPHo0=;
 b=LCiPbes5hdUxk+Y7iFZIm1q4+0btec/ljG+deDMKE1dvAt0vSTniAgXuLxL/L66IrIH3sV0XcFlkfc+sxdtbGoRGCvbf1GS7kXfiTMWWVrw7UjWcnXNrv6aRWJEFOpid1p1QGCMK0fmdbG7u+A1NYxjeMjkPpW1vHickGOhMY2uZkPi9ARiVdFQG9Z+d5eOt8CBhWm3ow1QqkcxoV9EWg/EIO2OLec9dLoecKhtnwmxBJH5ORUdbeCNQUwOY3Tg/FPtTe3ZNSh+SmkwNuUjIOwv3NJeXr3X8kCa8lCU+qr+KIzWxSKpM0YaNlQPcaJVrHcxsX2TlYdj/ZvZLeYwPTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by IA4PR12MB243497.namprd12.prod.outlook.com (2603:10b6:207:12b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 06:46:13 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:46:13 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: jonathan.cameron@oss.qualcomm.com
Cc: qemu-devel@nongnu.org, jic23@kernel.org, junjie.cao@linux.dev,
 anisa.su@samsung.com, linux-cxl@vger.kernel.org, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com
Subject: Re: [PATCH 1/2] hw/cxl: Handle DWORD writes to the mailbox Command
 Register
Date: Tue, 22 Dec 2026 14:45:57 +0800
Message-ID: <20261222064557.71974-1-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221093949.00004247@oss.qualcomm.com>
References: <20261221093949.00004247@oss.qualcomm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0025.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::12) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|IA4PR12MB243497:EE_
X-MS-Office365-Filtering-Correlation-Id: 927f6ddb-b304-4e18-f51e-08df5ff744ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|22082099003|18002099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: TWAyLVk4EClGr5FsS1pmwSBMI7xnC11aSg3IiOzSqq5S91JkmnrCw+AvlnLuS7MVmtqEdQULggM45J+OWZwP96scUIl+cBDUTGhSKIPG6PygtHb6mOvLBJHfllany8dEl2VTMQjr8FxJfrSIRt/TkoVV8KfbG67ExOVzW+EACwO/Jwb07mrI/ThSsgjEaxPJfIzZj0GK2eFiMtvihbygFqXxqohJ1DtRX8GWEYKybMHyGkedDTokbpmitmfO9DhYmsZl8hov+bI57aybat2R3UiKSQPzpXYjXVZpnASkM+jArgN0hcDw7iNBJ6+7/NYb2PoN+LBuT16g9XXGgTXFf3zdraEleUX/rcMUzxWuBRQZk9F7TRrwTTME5WNcFZRiNPrrxOzNSh8cU068KJF+LUlimEA2FuWUg20HkAKKwjf3rYCabPkx1WAupBQv95sbrwVBXygWFNe5DOs0/pTNkJyHUXbp4rtAZE92E23LCl4lMys7qLLe44wgRGY28q2tpLFeNyRR/8PHB20P91zqRsoqK+Bu39aG2h/rzCW7uirfWbALXIVY5oWKnV9UEnVY6krUJh4kdnr4Z7OnKJU3rjE1SrD2UHaGOZSlT4rUHEnDdJR2YkUZS51XRPe+SBxKJRaQhS9XAISqCk/7MDAfjxbxDK0xhy4HTSwaiQCIW/Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9358.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PI+luXBh00S3vTlLcjw8VzTWO847MmVWGMPE13Uw3ChcWiKBDh6ZrBngsDeD?=
 =?us-ascii?Q?e3OrIno7gzzFng8arlZQRP80pPks/jq+wEMuDFAwfXBOBgXNKZKqZ4Iufqdf?=
 =?us-ascii?Q?Udds3ueiqjJU0L4hgD/zmBA37InkBPZbUanYkEykS/ouX7tHFlA6GN9EtlDP?=
 =?us-ascii?Q?9ZZDc3AQGtlPAAlPY9qlxiC+e650lO6KwcXUyKYts124Mv3OctcUIqrFL33G?=
 =?us-ascii?Q?7EE/bEQn80jKF60s3VfQT+NKWS9vSA3+X3LZ35JzDUUAWH+Bj1nlCA2g1S0g?=
 =?us-ascii?Q?UfuMHbEHA1y7d3qC6RYezjlbXLuyt6fpiS2WyqruRY3KhzqRCUyMTrnUmFC1?=
 =?us-ascii?Q?BgolsFHUNGB6C2X3pZjY8slVdXNDxp1B8VbixqzC1/b1Yi5/G3MDfhFw2vR7?=
 =?us-ascii?Q?EChBFxbcTy6U5t/cmPNUTMjbKAMoVrQieM8iB61uUM+6iPqM1fM2ARtNHMhD?=
 =?us-ascii?Q?L/HQWP+YauwCIcUabt4YVoDo1bZnhupT9sjxknBkvmowOfc0A1jZVtQe0+8e?=
 =?us-ascii?Q?TrmUk0vuhIShrn/dx77fFptw9ORZWB0hrmAMDnfnaxCqMZ7ZlP1znrZm4wt4?=
 =?us-ascii?Q?7vtZr2FoZLXoAqIObV4+yw8drKGArl4Ol38cpODZR/PnMH9NL6lZ+Op0TMFV?=
 =?us-ascii?Q?nDMrghGsIGDvYGY0yOLEEXevAqGnVdhCW8pvH+H3Hl/RWf1Bw2GQZEsO/LKw?=
 =?us-ascii?Q?7X6B4RSlHwju6awoZnC30LHCoDEvht4JW/PtOLZBuFR1ApN53DB6xO3aYFom?=
 =?us-ascii?Q?dJVO018vsfNYJhhEhbEKuRLCTlBj1ljuP6t/4NNcAcbDD+gPSAWwlDn+0xm9?=
 =?us-ascii?Q?c572ycHfREMTzQGZFesFSweQ5le/xsu1TWCYR+r9WuOhS1zsaw9dytDnMG1s?=
 =?us-ascii?Q?gdvsPNr/iDkaSCk5RlToVxfg41my2ZG5iYaImyE7jIwIxpC4UCZKtdX1IVf4?=
 =?us-ascii?Q?3Ptsza3kCyKsMmqn7FTH6N5BMntFoLPec5Kxz8MvkIPfT4/4cV97OD9oihmc?=
 =?us-ascii?Q?O2iNQ3g+KmmhFvTiMgeEUrdHv3JOyRiikGdKZnMyFeT2Gc5FhdEoe5DjUP7G?=
 =?us-ascii?Q?3UFwN+puILRPpBfQGx9XC1vxQdAoXhY/C1TjJzCDmU2ZYO8nNHKWjcWZFJPJ?=
 =?us-ascii?Q?RHoWRhJ91vmV0lj+VRbkzGXyji91GKH8kXml9nQsRaVIOFUWqTzTme1uYm0E?=
 =?us-ascii?Q?06k3WfZrY1fZDqlWzufn7UQlqG2R7unAJ079dSOY4L4u5vhHRhH7W1q5A+g/?=
 =?us-ascii?Q?K0LxNWjTQkcLGAoAAE4lkvSKTTSOvoIlQ5a7I1qOdrAx9XPNs4hmHUZiDssZ?=
 =?us-ascii?Q?4QJz5HJzzu0mkrLerX9cNGEecXWhglIK9EsnODG5Bsha3hMaIx8XL9CSCxwS?=
 =?us-ascii?Q?axVfYldTmpvayc1sYvm6WGZbSA+s7NRjWAh9HV00S52bGmwSO4of4hCksu9j?=
 =?us-ascii?Q?s9Wi6Ma9nFLtQztOwA9HFFHXGfZODki0D3UV5khI5l0vxSp8+HXuTPvBX7qg?=
 =?us-ascii?Q?6Q6jlYN94JgpFjUncPTrv7k7eD7ssdgU886c01G2K92dt98+EC0ZKcaNd/uy?=
 =?us-ascii?Q?EhonoGvIlUjabhs8mDHbix0EANsTGaFrp7kUIBbyul89A4AM1P+JVN/oBDtG?=
 =?us-ascii?Q?X4kXrq1fuievLK77Aty2t6syU9L1ZI05LygkEqkNsnKvBC7j6EPqWjftsstN?=
 =?us-ascii?Q?b7bHwRJA3935iebSEpe53yLSpFIw90g26eXE3jX9mUerGqCxDJyPEppzxEMy?=
 =?us-ascii?Q?uH2C79H+IQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 927f6ddb-b304-4e18-f51e-08df5ff744ea
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:46:12.8890 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QCD/e1filKKGGcysbwPjbC2KoBcsaLNa3CdwYGbfpg9pEbx5ah54ejZ0+di9XoH6GIkva7VqnT1iFWdXkZ7LaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB243497
Received-SPF: pass client-ip=52.101.62.61; envelope-from=kevinhuan@nvidia.com;
 helo=DM5PR21CU001.outbound.protection.outlook.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Why not fix it in maibox_mem_writel()?

Good point. In v2 I'll keep the size dispatch in mailbox_reg_write()
and handle the two Command Register offsets in mailbox_mem_writel().

> The reg_state32 and reg_state64 arrays are in a union.

I'll keep the deposit64() update there. On a big-endian host, a plain
reg_state32[] store at the low DWORD offset would update the upper
half of the uint64_t used for command dispatch.

